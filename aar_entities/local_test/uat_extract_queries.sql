-- =============================================================================
-- AAR Entities — UAT Data Extraction Queries (All 33 Physical Input Tables)
-- =============================================================================
-- Cohort Source : aar_entities/UAT_listings.csv (200 unique Entities, V_PARTY_CLASS = 'O')
--
-- Substituted UAT Dates (derived from UAT_listings.csv):
--   * Business / Snapshot Date (VAR_HDFS_Business_Date_STD) : 2026-07-31
--     -> Daily Partition : year = '2026', month = '07', day = '31'
--     (NOTE: If your daily snapshot tables are extracted on a different run date,
--      find-and-replace '2026-07-31' / '2026' / '07' / '31' with your snapshot date
--      AND update local_test/test_params.json to match.)
--   * 12-Month Review Window (TRAN_START_DT .. TRAN_END_DT) : 2025-08-01 .. 2026-07-31
--   * Prior 12-Month Window                                 : 2024-08-01 .. 2025-07-31
--   * Full 24-Month Transaction Window (CASA / Remittance)  : 2024-08-01 .. 2026-07-31
--   * 1278-Day eSTR Lookback Window (DATE_SUB('2026-07-31', 1278)) : 2023-01-30 .. 2026-07-31
--
-- Target Local Folder Convention (for local_test/run_local_pipeline.py):
--   data/inputs/<schema>/<table>.parquet
--   IMPORTANT: Keep partition columns (year, month, day, me_dt, cal_dt) INSIDE
--   each exported Parquet file so downstream PySpark SQL WHERE clauses match.
-- =============================================================================


-- =============================================================================
-- STEP 0: BUILD REUSABLE UAT COHORT & KEY HELPER TEMP TABLES (Run Once First)
-- =============================================================================
-- Upload aar_entities/UAT_listings.csv (pipe-delimited '|') to a staging table
-- named `tmp_uat_listings` (columns: v_ucif_id, v_cust_cif_id, v_party_class,
-- workflow_id, v_workflow_type, workflow_create_dt, tran_start_dt, tran_end_dt).

-- 0.1 Normalized 200-entity UAT cohort (16-char padded UCIF, 9-char padded GCIF)
CREATE OR REPLACE TEMP VIEW uat_cohort AS
SELECT DISTINCT
    CAST(v_ucif_id AS STRING)                  AS v_ucif_id_raw,
    LPAD(CAST(v_ucif_id AS STRING), 16, '0')   AS ucif_pad,
    CAST(v_cust_cif_id AS STRING)              AS v_cust_cif_id_raw,
    LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS gcif_pad,
    v_party_class,
    workflow_id,
    v_workflow_type,
    workflow_create_dt,
    tran_start_dt,
    tran_end_dt
FROM tmp_uat_listings
WHERE UPPER(TRIM(v_party_class)) = 'O';

-- 0.2 Distinct cust_id values for the 200 UAT entities
CREATE OR REPLACE TEMP VIEW uat_cust_ids AS
SELECT DISTINCT
    CAST(c.cust_id AS STRING)                  AS cust_id_str,
    c.cust_id,
    LPAD(CAST(c.gcif AS STRING), 9, '0')       AS gcif_pad
FROM my_eprd_td_hdp_transit.cust_mo_snap c
INNER JOIN uat_cohort u
    ON LPAD(CAST(c.gcif AS STRING), 9, '0') = u.gcif_pad
WHERE c.me_dt <= DATE '2026-07-31';

-- 0.3 Distinct accounts (all product types) held by the 200 UAT entities
CREATE OR REPLACE TEMP VIEW uat_accts AS
SELECT DISTINCT
    a.acct_id,
    TRIM(CAST(a.acct_num AS STRING))           AS acct_num_str,
    CAST(a.acct_num AS BIGINT)                 AS acct_num_bigint
FROM my_eprd_td_hdp_transit.acct_mo_snap a
INNER JOIN uat_cust_ids c
    ON CAST(a.prmry_cust_id AS STRING) = c.cust_id_str
WHERE a.me_dt <= DATE '2026-07-31';

-- 0.4 Distinct credit/charge card numbers held by the 200 UAT entities on 2026-07-31
CREATE OR REPLACE TEMP VIEW uat_cards AS
SELECT DISTINCT
    CAST(d.i_cardholder AS BIGINT)             AS col_cardno
FROM my_eprd_tb_si.si640006_d_cpdcrd d
INNER JOIN uat_cohort u
    ON LPAD(CAST(d.i_gcif AS STRING), 9, '0') = u.gcif_pad
WHERE CONCAT_WS('-', d.year, LPAD(d.month, 2, '0'), LPAD(d.day, 2, '0')) = '2026-07-31';

-- 0.5 OPTIONAL BUT RECOMMENDED FOR BR2 ACCURACY (Counterparty Name -> GCIF/UCIF)
--     BR2 (PKG_ENT_YR_REV_CNTPTY_TXN_SUM) matches counterparty names from the
--     200 UAT entities' 12-month CASA transactions against cust_mo_snap.cust_nm
--     to look up counterparty risk rating (si553016) and watchlist (si553022).
--     Extracting matched counterparties ensures BR2 behaves identically to prod!
CREATE OR REPLACE TEMP VIEW uat_cntpty_names AS
SELECT DISTINCT cntpty_clean
FROM (
    SELECT TRIM(UPPER(REGEXP_REPLACE(
               TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(m.counterparty_name, '')), '*', ''), '\\s+', ' ')),
               '[^a-zA-Z0-9 ]', ''))) AS cntpty_clean
    FROM my_eprd_tb_si.si100001_cbs_medtl m
    INNER JOIN uat_accts a
        ON m.acct_number = a.acct_num_bigint
    WHERE m.trans_type_code <> 5
      AND CONCAT_WS('-', m.year, LPAD(m.month, 2, '0')) BETWEEN '2025-08' AND '2026-07'
      AND CAST(m.process_date AS DATE) BETWEEN DATE '2025-08-01' AND DATE '2026-07-31'

    UNION

    SELECT TRIM(UPPER(REGEXP_REPLACE(
               TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(s.jsdrname, '')), '*', ''), '\\s+', ' ')),
               '[^a-zA-Z0-9 ]', ''))) AS cntpty_clean
    FROM my_eprd_tb_si.si106006_svg_safjrn s
    INNER JOIN uat_accts a
        ON TRIM(s.jacct) = a.acct_num_str
    WHERE s.jcid <> 'I'
      AND CONCAT_WS('-', s.year, LPAD(s.month, 2, '0')) BETWEEN '2025-08' AND '2026-07'
      AND CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(s.jdate, 'ddMMyy')) AS DATE)
          BETWEEN DATE '2025-08-01' AND DATE '2026-07-31'
) x
WHERE LENGTH(cntpty_clean) > 1;

CREATE OR REPLACE TEMP VIEW uat_cntpty_gcif_ucif AS
SELECT DISTINCT
    c.gcif_pad,
    LPAD(CAST(cr.v_ucif_id AS STRING), 16, '0') AS ucif_pad
FROM (
    SELECT
        gcif_pad,
        TRIM(UPPER(REGEXP_REPLACE(cust_nm, '[^a-zA-Z0-9 ]', ''))) AS cust_nm_clean
    FROM (
        SELECT
            LPAD(CAST(gcif AS STRING), 9, '0') AS gcif_pad,
            cust_nm,
            ROW_NUMBER() OVER (
                PARTITION BY LPAD(CAST(gcif AS STRING), 9, '0')
                ORDER BY me_dt DESC
            ) AS rn
        FROM my_eprd_td_hdp_transit.cust_mo_snap
        WHERE me_dt <= DATE '2026-07-31'
    ) latest_c
    WHERE rn = 1
      AND cust_nm IS NOT NULL
) c
INNER JOIN uat_cntpty_names n
    ON c.cust_nm_clean = n.cntpty_clean
LEFT JOIN sg_eprd_tb_si.si553001_trt_cross_reference cr
    ON LPAD(CAST(cr.v_cust_cif_id AS STRING), 9, '0') = c.gcif_pad
   AND cr.year = '2026' AND cr.month = '07' AND cr.day = '31';


-- =============================================================================
-- GROUP A: DRIVING SEED TABLE (1 table)
-- =============================================================================

-- [1/33] my_eprd_tb_si.si943002_cddc_aar_case_gcif
-- Target Parquet : data/inputs/my_eprd_tb_si/si943002_cddc_aar_case_gcif.parquet
-- Option A (preferred for UAT): Build directly from UAT_listings.csv so all 200
-- UAT cases and their exact TRAN_START_DT / TRAN_END_DT are guaranteed present.
SELECT
    v_ucif_id_raw        AS v_ucif_id,
    v_cust_cif_id_raw    AS v_cust_cif_id,
    v_party_class,
    workflow_id,
    v_workflow_type,
    workflow_create_dt,
    tran_start_dt,
    tran_end_dt,
    '2026'               AS year,
    '07'                 AS month,
    '31'                 AS day
FROM uat_cohort;

-- Option B (if extracting from Hive table instead of UAT_listings.csv):
-- SELECT
--     s.v_ucif_id,
--     s.v_cust_cif_id,
--     s.v_party_class,
--     s.workflow_id,
--     s.v_workflow_type,
--     s.workflow_create_dt,
--     s.tran_start_dt,
--     s.tran_end_dt,
--     s.year,
--     s.month,
--     s.day
-- FROM my_eprd_tb_si.si943002_cddc_aar_case_gcif s
-- INNER JOIN uat_cohort u
--     ON LPAD(CAST(s.v_ucif_id AS STRING), 16, '0') = u.ucif_pad
-- WHERE s.year = '2026' AND s.month = '07' AND s.day = '31'
--   AND UPPER(TRIM(s.v_party_class)) = 'O';


-- =============================================================================
-- GROUP B: CUSTOMER, ACCOUNT, BALANCE & LIMIT TABLES (4 tables)
-- =============================================================================

-- [2/33] my_eprd_td_hdp_transit.cust_mo_snap
-- Target Parquet : data/inputs/my_eprd_td_hdp_transit/cust_mo_snap.parquet
-- Note: Keeps latest me_dt <= '2026-07-31' per GCIF for BOTH the 200 UAT entities
--       AND matched BR2 counterparties.
SELECT
    cust_id,
    gcif,
    cust_nm,
    sub_mkt_segmt,
    me_dt
FROM (
    SELECT
        c.cust_id,
        c.gcif,
        c.cust_nm,
        c.sub_mkt_segmt,
        c.me_dt,
        ROW_NUMBER() OVER (
            PARTITION BY LPAD(CAST(c.gcif AS STRING), 9, '0')
            ORDER BY c.me_dt DESC
        ) AS rn
    FROM my_eprd_td_hdp_transit.cust_mo_snap c
    INNER JOIN (
        SELECT gcif_pad FROM uat_cohort
        UNION
        SELECT gcif_pad FROM uat_cntpty_gcif_ucif
    ) scope
        ON LPAD(CAST(c.gcif AS STRING), 9, '0') = scope.gcif_pad
    WHERE c.me_dt <= DATE '2026-07-31'
) t
WHERE rn = 1;

-- [3/33] my_eprd_td_hdp_transit.acct_mo_snap
-- Target Parquet : data/inputs/my_eprd_td_hdp_transit/acct_mo_snap.parquet
-- Note: Keep all me_dt <= '2026-07-31' for UAT customers' cust_id so closed-account
--       ROW_NUMBER() ranking (acct_clsd_dt priority) matches production exactly.
SELECT
    a.acct_id,
    a.acct_num,
    a.acct_type,
    a.acct_sts,
    a.acct_clsd_ind,
    a.acct_opnd_dt,
    a.acct_clsd_dt,
    a.acct_sub_type,
    a.prmry_cust_id,
    a.prod_id,
    a.me_dt
FROM my_eprd_td_hdp_transit.acct_mo_snap a
INNER JOIN uat_cust_ids c
    ON CAST(a.prmry_cust_id AS STRING) = c.cust_id_str
WHERE a.me_dt <= DATE '2026-07-31';

-- [4/33] my_eprd_tb_fcc_cdd.cdd_mo_acct_bal
-- Target Parquet : data/inputs/my_eprd_tb_fcc_cdd/cdd_mo_acct_bal.parquet
-- Note: Needs 12m window (2025-08-01..2026-07-31) for AVG(avg_bal_out_globl_amt)
--       AND latest balance <= '2026-07-31' (some closed/older accounts may have
--       their latest snapshot before 2025-08-01, so keeping me_dt <= '2026-07-31'
--       for only UAT acct_ids is small and exact).
SELECT
    b.acct_id,
    b.bal_outst_globl_amt,
    b.avg_bal_out_globl_amt,
    b.record_deleted_flag,
    b.me_dt
FROM my_eprd_tb_fcc_cdd.cdd_mo_acct_bal b
INNER JOIN uat_accts a
    ON b.acct_id = a.acct_id
WHERE CAST(b.record_deleted_flag AS STRING) = '0'
  AND b.me_dt <= DATE '2026-07-31';

-- [5/33] my_eprd_tb_fcc_cdd.cdd_mo_acct_lmt
-- Target Parquet : data/inputs/my_eprd_tb_fcc_cdd/cdd_mo_acct_lmt.parquet
-- Note: Latest cal_dt <= '2026-07-31' per acct_id for UAT accounts.
SELECT
    acct_id,
    cal_dt,
    cr_lmt_utilised_globl_amt,
    record_deleted_flag
FROM (
    SELECT
        l.acct_id,
        l.cal_dt,
        l.cr_lmt_utilised_globl_amt,
        l.record_deleted_flag,
        ROW_NUMBER() OVER (PARTITION BY l.acct_id ORDER BY l.cal_dt DESC) AS rn
    FROM my_eprd_tb_fcc_cdd.cdd_mo_acct_lmt l
    INNER JOIN uat_accts a
        ON l.acct_id = a.acct_id
    WHERE CAST(l.record_deleted_flag AS STRING) = '0'
      AND l.cal_dt <= DATE '2026-07-31'
) t
WHERE rn = 1;


-- =============================================================================
-- GROUP C: TRINITY MDM PARTY & WATCHLIST TABLES (7 tables, sg_eprd_tb_si)
-- Daily Partition: year = '2026', month = '07', day = '31'
-- =============================================================================

-- [6/33] sg_eprd_tb_si.si553014_trt_party_global
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553014_trt_party_global.parquet
SELECT
    pg.v_ucif_id,
    pg.v_regd_party_name,
    pg.v_legal_structure,
    pg.d_incorporation_date,
    pg.year,
    pg.month,
    pg.day
FROM sg_eprd_tb_si.si553014_trt_party_global pg
INNER JOIN uat_cohort u
    ON LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0') = u.ucif_pad
WHERE pg.year = '2026' AND pg.month = '07' AND pg.day = '31';

-- [7/33] sg_eprd_tb_si.si553016_trt_party_local
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553016_trt_party_local.parquet
-- Note: Includes matched BR2 counterparty UCIFs for v_final_al / v_industry_code.
SELECT
    pl.v_ucif_id,
    pl.d_last_review_date,
    pl.v_industry_code,
    pl.v_final_al,
    pl.year,
    pl.month,
    pl.day
FROM sg_eprd_tb_si.si553016_trt_party_local pl
INNER JOIN (
    SELECT ucif_pad FROM uat_cohort
    UNION
    SELECT ucif_pad FROM uat_cntpty_gcif_ucif WHERE ucif_pad IS NOT NULL
) scope
    ON LPAD(CAST(pl.v_ucif_id AS STRING), 16, '0') = scope.ucif_pad
WHERE pl.year = '2026' AND pl.month = '07' AND pl.day = '31';

-- [8/33] sg_eprd_tb_si.si553001_trt_cross_reference
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553001_trt_cross_reference.parquet
-- Note: Includes matched BR2 counterparty GCIFs/UCIFs (and UAT UCIFs for eSTR CTE).
SELECT
    cr.v_ucif_id,
    cr.v_cust_cif_id,
    cr.year,
    cr.month,
    cr.day
FROM sg_eprd_tb_si.si553001_trt_cross_reference cr
INNER JOIN (
    SELECT ucif_pad FROM uat_cohort
    UNION
    SELECT ucif_pad FROM uat_cntpty_gcif_ucif WHERE ucif_pad IS NOT NULL
) scope
    ON LPAD(CAST(cr.v_ucif_id AS STRING), 16, '0') = scope.ucif_pad
WHERE cr.year = '2026' AND cr.month = '07' AND cr.day = '31';

-- [9/33] sg_eprd_tb_si.si553004_trt_party_corp_profile
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553004_trt_party_corp_profile.parquet
SELECT
    cp.v_ucif_id,
    cp.v_org_size,
    cp.year,
    cp.month,
    cp.day
FROM sg_eprd_tb_si.si553004_trt_party_corp_profile cp
INNER JOIN uat_cohort u
    ON LPAD(CAST(cp.v_ucif_id AS STRING), 16, '0') = u.ucif_pad
WHERE cp.year = '2026' AND cp.month = '07' AND cp.day = '31';

-- [10/33] sg_eprd_tb_si.si553013_trt_party_financials
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553013_trt_party_financials.parquet
SELECT
    f.v_ucif_id,
    f.n_annual_sales_turnover,
    f.n_paid_up_capital,
    f.year,
    f.month,
    f.day
FROM sg_eprd_tb_si.si553013_trt_party_financials f
INNER JOIN uat_cohort u
    ON LPAD(CAST(f.v_ucif_id AS STRING), 16, '0') = u.ucif_pad
WHERE f.year = '2026' AND f.month = '07' AND f.day = '31';

-- [11/33] sg_eprd_tb_si.si553017_trt_party_party_relationship
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553017_trt_party_party_relationship.parquet
-- Note: Do NOT filter v_relation_type_cd here — SQL checks EXDR and then
--       COLLECT_SET(v_relation_type_cd) across ALL positions ('AUSG','EXDR','UBOS').
SELECT
    r.v_prim_pty_ucif_id,
    r.v_sec_pty_ucif_id,
    r.v_relation_type_cd,
    r.year,
    r.month,
    r.day
FROM sg_eprd_tb_si.si553017_trt_party_party_relationship r
INNER JOIN uat_cohort u
    ON LPAD(CAST(r.v_prim_pty_ucif_id AS STRING), 16, '0') = u.ucif_pad
WHERE r.year = '2026' AND r.month = '07' AND r.day = '31';

-- [12/33] sg_eprd_tb_si.si553022_trt_party_watchlist_match
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553022_trt_party_watchlist_match.parquet
-- Note: Already very small once filtered to MULE/MLEX + TH; keeping the full
--       filtered partition guarantees every BR2 counterparty watchlist hit is caught.
SELECT
    w.v_ucif_id,
    w.v_info_source,
    w.v_resolution,
    w.year,
    w.month,
    w.day
FROM sg_eprd_tb_si.si553022_trt_party_watchlist_match w
WHERE w.year = '2026' AND w.month = '07' AND w.day = '31'
  AND w.v_info_source IN ('MULE', 'MLEX')
  AND w.v_resolution = 'TH';


-- =============================================================================
-- GROUP D: EXPERIAN PRODUCTION TABLES (5 tables, my_eprd_tb_si)
-- Note: PySpark SQL reads these without a partition filter. If partitioned in
--       your Hive environment, add your latest partition filter here.
-- =============================================================================

-- [13/33] my_eprd_tb_si.si943006_cddc_info_company
-- Target Parquet : data/inputs/my_eprd_tb_si/si943006_cddc_info_company.parquet
SELECT
    t.v_ucif_id,
    t.date_incorporated,
    t.update_date,
    t.status,
    t.nature_of_business
FROM my_eprd_tb_si.si943006_cddc_info_company t
INNER JOIN uat_cohort u
    ON LPAD(CAST(t.v_ucif_id AS STRING), 16, '0') = u.ucif_pad;

-- [14/33] my_eprd_tb_si.si943007_cddc_officer_company
-- Target Parquet : data/inputs/my_eprd_tb_si/si943007_cddc_officer_company.parquet
SELECT
    t.v_ucif_id,
    t.officer_position,
    t.officer_name,
    t.officer_nric,
    t.officer_old_ic
FROM my_eprd_tb_si.si943007_cddc_officer_company t
INNER JOIN uat_cohort u
    ON LPAD(CAST(t.v_ucif_id AS STRING), 16, '0') = u.ucif_pad;

-- [15/33] my_eprd_tb_si.si943008_cddc_shareholder_company
-- Target Parquet : data/inputs/my_eprd_tb_si/si943008_cddc_shareholder_company.parquet
SELECT
    t.v_ucif_id,
    t.shareholder_name,
    t.shareholder_nric,
    t.shareholder_old_ic,
    t.perc_of_shares
FROM my_eprd_tb_si.si943008_cddc_shareholder_company t
INNER JOIN uat_cohort u
    ON LPAD(CAST(t.v_ucif_id AS STRING), 16, '0') = u.ucif_pad;

-- [16/33] my_eprd_tb_si.si943009_cddc_financial_company
-- Target Parquet : data/inputs/my_eprd_tb_si/si943009_cddc_financial_company.parquet
SELECT
    t.v_ucif_id,
    t.financial_year_end,
    t.revenue,
    t.paidup_capital
FROM my_eprd_tb_si.si943009_cddc_financial_company t
INNER JOIN uat_cohort u
    ON LPAD(CAST(t.v_ucif_id AS STRING), 16, '0') = u.ucif_pad
WHERE t.financial_year_end IS NOT NULL;

-- [17/33] my_eprd_tb_si.si943010_cddc_info_business
-- Target Parquet : data/inputs/my_eprd_tb_si/si943010_cddc_info_business.parquet
SELECT
    t.v_ucif_id,
    t.registration_date,
    t.expiry_date,
    t.update_date,
    t.status,
    t.nature_of_business
FROM my_eprd_tb_si.si943010_cddc_info_business t
INNER JOIN uat_cohort u
    ON LPAD(CAST(t.v_ucif_id AS STRING), 16, '0') = u.ucif_pad;


-- =============================================================================
-- GROUP E: AUTOMATED eSTR WORKFLOW & CRR APPROVAL TABLES (2 tables, my_eprd_tb_si)
-- Daily Partition: year = '2026', month = '07', day = '31'
-- Lookback Window: 1278 days -> 2023-01-30 to 2026-07-31
-- =============================================================================

-- [18/33] my_eprd_tb_si.si557005_workflow_instance_mgr
-- Target Parquet : data/inputs/my_eprd_tb_si/si557005_workflow_instance_mgr.parquet
SELECT
    wim.v_external_instance_id,
    wim.v_primary_entity_id,
    wim.v_extn_column_1,
    wim.v_status,
    wim.d_updated_dtm,
    wim.year,
    wim.month,
    wim.day
FROM my_eprd_tb_si.si557005_workflow_instance_mgr wim
INNER JOIN uat_cohort u
    ON LPAD(CAST(wim.v_primary_entity_id AS STRING), 16, '0') = u.ucif_pad
WHERE wim.year = '2026' AND wim.month = '07' AND wim.day = '31'
  AND wim.v_extn_column_1 NOT LIKE 'CSC'
  AND wim.v_status = 'COMPLETED'
  AND CAST(wim.d_updated_dtm AS DATE) BETWEEN DATE '2023-01-30' AND DATE '2026-07-31';

-- [19/33] my_eprd_tb_si.si557001_crr_risk_rating_approval
-- Target Parquet : data/inputs/my_eprd_tb_si/si557001_crr_risk_rating_approval.parquet
SELECT
    crra.v_ucif_id,
    crra.f_estr_download,
    crra.year,
    crra.month,
    crra.day
FROM my_eprd_tb_si.si557001_crr_risk_rating_approval crra
INNER JOIN uat_cohort u
    ON LPAD(CAST(crra.v_ucif_id AS STRING), 16, '0') = u.ucif_pad
WHERE crra.year = '2026' AND crra.month = '07' AND crra.day = '31';


-- =============================================================================
-- GROUP F: TRANSACTION & CARD TABLES (6 tables, my_eprd_tb_si)
-- CASA & Remittance : 24-Month Window -> 2024-08-01 to 2026-07-31
--                     (Current 12m: 2025-08-01..2026-07-31 + Prior 12m: 2024-08-01..2025-07-31)
-- Cards             : 12-Month Window -> 2025-08-01 to 2026-07-31 (Master on 2026-07-31)
-- =============================================================================

-- [20/33] my_eprd_tb_si.si100001_cbs_medtl (Current Account Transactions — 24m)
-- Target Parquet : data/inputs/my_eprd_tb_si/si100001_cbs_medtl.parquet
SELECT
    m.tran_src_cd_id,
    m.customer_number,
    m.acct_number,
    m.process_date,
    m.process_time,
    m.amount,
    m.counterparty_name,
    m.trans_type_code,
    m.desc_1,
    m.oth_pymt_dtls,
    m.recipient_ref,
    m.serial_number,
    m.trans_source_code,
    m.external_trans_code,
    m.product,
    m.reversal_code,
    m.year,
    m.month,
    m.day
FROM my_eprd_tb_si.si100001_cbs_medtl m
INNER JOIN uat_accts a
    ON m.acct_number = a.acct_num_bigint
WHERE m.trans_type_code <> 5
  AND CONCAT_WS('-', m.year, LPAD(m.month, 2, '0')) BETWEEN '2024-08' AND '2026-07'
  AND CAST(m.process_date AS DATE) BETWEEN DATE '2024-08-01' AND DATE '2026-07-31';

-- [21/33] my_eprd_tb_si.si106006_svg_safjrn (Savings Account Transactions — 24m)
-- Target Parquet : data/inputs/my_eprd_tb_si/si106006_svg_safjrn.parquet
SELECT
    s.tran_src_cd_id,
    s.jacct,
    s.jdate,
    s.jtime,
    s.jtamt,
    s.jsdrname,
    s.jcid,
    s.jtcdesc,
    s.jcode,
    s.jdesc,
    s.jpymtdtl,
    s.jcustref,
    s.year,
    s.month,
    s.day
FROM my_eprd_tb_si.si106006_svg_safjrn s
INNER JOIN uat_accts a
    ON TRIM(s.jacct) = a.acct_num_str
WHERE s.jcid <> 'I'
  AND CONCAT_WS('-', s.year, LPAD(s.month, 2, '0')) BETWEEN '2024-08' AND '2026-07'
  AND CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(s.jdate, 'ddMMyy')) AS DATE)
      BETWEEN DATE '2024-08-01' AND DATE '2026-07-31';

-- [22/33] my_eprd_tb_si.si115004_remt_iwttext (Inward Remittances — 24m)
-- Target Parquet : data/inputs/my_eprd_tb_si/si115004_remt_iwttext.parquet
SELECT
    r.exec_date,
    r.payref,
    r.pymtccy,
    r.pymtamt1myr,
    r.src_beneacc,
    r.odrcusadd1,
    r.odrcusadd2,
    r.odrcusadd3,
    r.year,
    r.month,
    r.day
FROM my_eprd_tb_si.si115004_remt_iwttext r
INNER JOIN uat_accts a
    ON CAST(r.src_beneacc AS STRING) = a.acct_num_str
WHERE CONCAT_WS('-', r.year, LPAD(r.month, 2, '0'), LPAD(r.day, 2, '0'))
      BETWEEN '2024-08-01' AND '2026-07-31';

-- [23/33] my_eprd_tb_si.si115002_remt_fttext (Outward Remittances — 24m)
-- Target Parquet : data/inputs/my_eprd_tb_si/si115002_remt_fttext.parquet
SELECT
    r.wi_trans_date,
    r.tran_ref_no,
    r.currency,
    r.ringgit_amount,
    r.dest_country,
    r.debit_account_no,
    r.year,
    r.month,
    r.day
FROM my_eprd_tb_si.si115002_remt_fttext r
INNER JOIN uat_accts a
    ON CAST(r.debit_account_no AS STRING) = a.acct_num_str
WHERE CONCAT_WS('-', r.year, LPAD(r.month, 2, '0'), LPAD(r.day, 2, '0'))
      BETWEEN '2024-08-01' AND '2026-07-31';

-- [24/33] my_eprd_tb_si.si640006_d_cpdcrd (Card Master — TRAN_END_DT snapshot)
-- Target Parquet : data/inputs/my_eprd_tb_si/si640006_d_cpdcrd.parquet
SELECT
    d.i_gcif,
    d.i_cardholder,
    d.i_type,
    d.i_crlimit,
    d.year,
    d.month,
    d.day
FROM my_eprd_tb_si.si640006_d_cpdcrd d
INNER JOIN uat_cohort u
    ON LPAD(CAST(d.i_gcif AS STRING), 9, '0') = u.gcif_pad
WHERE CONCAT_WS('-', d.year, LPAD(d.month, 2, '0'), LPAD(d.day, 2, '0')) = '2026-07-31';

-- [25/33] my_eprd_tb_si.si640012_d_cpdstmt (Card Statements — 12m)
-- Target Parquet : data/inputs/my_eprd_tb_si/si640012_d_cpdstmt.parquet
SELECT
    s.col_cardno,
    s.col_tran_jdate,
    s.col_trn_amount,
    s.col_trn_code,
    s.year,
    s.month,
    s.day
FROM my_eprd_tb_si.si640012_d_cpdstmt s
INNER JOIN uat_cards c
    ON s.col_cardno = c.col_cardno
WHERE CONCAT_WS('-', s.year, LPAD(s.month, 2, '0'), LPAD(s.day, 2, '0'))
      BETWEEN '2025-08-01' AND '2026-07-31'
  AND s.col_tran_jdate BETWEEN DATE '2025-08-01' AND DATE '2026-07-31'
  AND s.col_trn_code IN ('19','20','21','22','23','30','35','40','65','67');


-- =============================================================================
-- GROUP G: REFERENCE & LOOKUP TABLES (8 tables — EXTRACT IN FULL, DO NOT SAMPLE)
-- =============================================================================

-- [26/33] my_eprd_td_hdp_transit.prod_mo_snap (Latest product snapshot <= 2026-07-31)
-- Target Parquet : data/inputs/my_eprd_td_hdp_transit/prod_mo_snap.parquet
SELECT
    prod_id,
    prod_level4_desc,
    prod_level5_desc,
    me_dt
FROM (
    SELECT
        prod_id,
        prod_level4_desc,
        prod_level5_desc,
        me_dt,
        ROW_NUMBER() OVER (PARTITION BY prod_id ORDER BY me_dt DESC) AS rn
    FROM my_eprd_td_hdp_transit.prod_mo_snap
    WHERE me_dt <= DATE '2026-07-31'
) t
WHERE rn = 1;

-- [27/33] sg_eprd_tb_si.si553048_trt_industry
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553048_trt_industry.parquet
SELECT
    v_industry_code,
    v_industry_desc,
    year,
    month,
    day
FROM sg_eprd_tb_si.si553048_trt_industry
WHERE year = '2026' AND month = '07' AND day = '31';

-- [28/33] my_eprd_tb_si.si943013_ref_cddc_industry_type
-- Target Parquet : data/inputs/my_eprd_tb_si/si943013_ref_cddc_industry_type.parquet
SELECT
    v_industry_code,
    industry_type
FROM my_eprd_tb_si.si943013_ref_cddc_industry_type;

-- [29/33] my_eprd_tb_utl.tran_ref_core
-- Target Parquet : data/inputs/my_eprd_tb_utl/tran_ref_core.parquet
SELECT
    src_chnl_cd,
    tran_cd,
    prod_type,
    tran_desc
FROM my_eprd_tb_utl.tran_ref_core;

-- [30/33] my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code (Latest partition)
-- Target Parquet : data/inputs/my_eprd_tb_si/si943001_ref_fcc_bank_origin_txn_code.parquet
SELECT
    b.tran_cd,
    b.tran_desc,
    b.prod_chnl,
    b.year,
    b.month,
    b.day
FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code b
INNER JOIN (
    SELECT year, month, day
    FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
    ORDER BY year DESC, month DESC, day DESC
    LIMIT 1
) lp
    ON b.year = lp.year AND b.month = lp.month AND b.day = lp.day;

-- [31/33] my_eprd_tb_si.si943004_ref_fcc_sensitive_kw (Latest partition, Entities 'O')
-- Target Parquet : data/inputs/my_eprd_tb_si/si943004_ref_fcc_sensitive_kw.parquet
SELECT
    kw.category,
    kw.sensitive_keywords,
    kw.v_party_class,
    kw.year,
    kw.month,
    kw.day
FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw
INNER JOIN (
    SELECT year, month, day
    FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
    ORDER BY year DESC, month DESC, day DESC
    LIMIT 1
) lp
    ON kw.year = lp.year AND kw.month = lp.month AND kw.day = lp.day
WHERE UPPER(TRIM(kw.v_party_class)) = 'O';

-- [32/33] my_eprd_tb_si.si943014_ref_fcc_country_list
-- Target Parquet : data/inputs/my_eprd_tb_si/si943014_ref_fcc_country_list.parquet
SELECT
    country,
    iso2,
    iso3,
    admin_name,
    city_ascii
FROM my_eprd_tb_si.si943014_ref_fcc_country_list
WHERE iso2 IS NOT NULL
  AND TRIM(iso2) <> '';

-- [33/33] my_eprd_tb_stg.s943015_aar_ref_writeup (Shared Individual/Entity WRTUP_REF)
-- Target Parquet : data/inputs/my_eprd_tb_stg/s943015_aar_ref_writeup.parquet
-- Note: Uses SELECT * to preserve all reference columns (id, cat, grnlt, param_no,
--       param_nm, fl, sub_fl, br_strong_prdct, trigr_col, trigr_val, sts, scrp,
--       dec_place, fl_wrtup, gos, oos_cncld, year, month, day, plus any entity
--       discriminator column if present in prod).
SELECT *
FROM my_eprd_tb_stg.s943015_aar_ref_writeup
WHERE year = '2026' AND month = '07' AND day = '31';
