/*
Annotations:
file_name: "06_dataiku_aar_current_12m_ca_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)"
  - "bank_initiated_codes_processed (This is an uploaded file and need to understand from SDM how it will be ingested. For now assume MAPS TO my_edev_vr_cddc.v_tx_bank_initiated_codes)"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_current_12m_ca_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/03_ent_dv_txn_dtl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.DV_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L295-680).
- Consolidates 7 dev CASA Activity scripts (06, 06a, 06b, 07, 07a, 07b, 09) into a single
  24-month, transaction/daily-grain base table, eliminating:
    * The catastrophic 3x Current Account triple-counting bug (06, 06a, and 06b all scanned the
      identical date window '2025-08-01'..'2026-07-31' and were all UNION ALLed in 09).
    * Monthly pre-aggregation (which forced downstream BR6/BR10/WL3 to re-scan raw CBS/SVG tables).
    * Hardcoded dates ('2025-08-01' AND '2026-07-31') and missing per-account review-window filtering.
- Subquery-to-CTE mapping in 03_ent_dv_txn_dtl.sql:
    * subquery b (cust_acct_info_review_entity)      -> CTE casa_accts (L25-50, ENT_CUST_ACCT_REL_DLY_SNAP)
    * subquery c (bank_initiated_codes_processed)    -> CTE bank_init_codes (L52-55, my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code)
    * subquery a (si100001_cbs_medtl + tran_ref_core)-> CTE ca_txns (L57-92, transaction grain; NO monthly GROUP BY)
    * UNION ALL with CTE sa_txns (L94-118)           -> CTE combined_txns (L120-124)
    * outer SELECT                                   -> Final SELECT (L126-166)
- Key standardization (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL):
    * Account join/output key: CAST(m.acct_number AS STRING) AS acct_num (L302-303 & Col 13 ACCT_NUM, L377-382).
    * Transaction amount: CAST(m.amount AS DECIMAL(18,6)) AS txn_amt (Col 37 AMT, L504).
*/

-- [PROD -> Final SELECT (03_ent_dv_txn_dtl.sql L126-166) after CTE combined_txns (L120-124)]
-- [PROD] New columns added on ENT_DV_TXN_DTL to mirror AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (DV_TXN_DTL) & serve 24m/daily BRs:
--        * ca.cal_dt (Col 1, L309), ca.rview_prd (Col 2, L314), DATE_FORMAT(t.txn_dt, 'yyyy-MM') AS rview_mo (Col 3, L319-320)
--        * t.txn_dt (DATE; Col 5, L330-334), t.txn_mo (DATE), prd_lbl ('current_12_months' / 'prior_12_months', L132-136)
--        * t.src_tbl AS chnl ('CA'/'SA'; Col 7, L346), ca.cust_id (Col 10, L362), ca.wrkf_id (Col 11, L367), ca.acct_id (Col 12, L372)
--        * ca.acct_24m_elig_ind, t.valid_txn_ind (TINYINT: reversal_code = 0 AND trans_type_code IN ('1','3'), L77-82)
SELECT
    a.acct_number                                                           -- [PROD] t.acct_num = CAST(m.acct_number AS STRING) (Col 13 ACCT_NUM, L377-382)
    , b.gcif                                                                -- [PROD] ca.gcif (9-char LPAD STRING; Col 8 GCIF, L352)
    , b.v_ucif_id                                                           -- [PROD] ca.ucif (BIGINT; Col 9 UCIF, L357)
    , b.review_period_start_dt                                              -- [PROD] ca.txn_strt_dt (DATE)
    , b.review_period_end_dt                                                -- [PROD] ca.txn_end_dt (DATE)
    , b.previous_12months_start_dt                                          -- [PROD] ca.p12m_strt_dt (DATE)
    , b.previous_12months_end_dt                                            -- [PROD] ca.p12m_end_dt (DATE)
    , a.txn_month                                                           -- [PROD] t.txn_mo (DATE) + t.txn_dt (DATE) + DATE_FORMAT(t.txn_dt,'yyyy-MM') AS rview_mo
    , a.transaction_description                                             -- [PROD] t.txn_desc (from r.tran_desc; mirrors Col 35 TXN_CAT L490-495)
    , a.transaction_type                                                    -- [PROD] t.dr_cr_ind (Col 32 DR_CR_IND, L474-479)
    , a.transaction_remarks_1                                               -- [PROD] t.txn_rmrk_1
    , a.transaction_remarks_2                                               -- [PROD] t.txn_rmrk_2
    , a.transaction_remarks_3                                               -- [PROD] t.txn_rmrk_3
    , a.txn_code                                                            -- [PROD] t.txn_cd = COALESCE(r.tran_cd, m.external_trans_code)
    , a.counterparty_name                                                   -- [PROD] t.cntpty (Col 30 CNTPTY, L463-468)
    , a.ttl_txn_count                                                       -- [PROD] Dropped (table is now transaction-level grain, not pre-aggregated by month)
    , a.ttl_txn_amt                                                         -- [PROD] Replaced by per-row t.txn_amt = CAST(m.amount AS DECIMAL(18,6)) (Col 37 AMT, L504)
    , a.trans_type_code                                                     -- [PROD] t.trans_type_cd
    , a.reversal_code                                                       -- [PROD] t.reversal_cd (plus centralized t.valid_txn_ind TINYINT)
    -- [PROD] Explicitly cast to TINYINT and renamed to bank_init_txn_ind (03_ent_dv_txn_dtl.sql L160):
    --        CAST(CASE WHEN bi.txn_code IS NOT NULL THEN 1 ELSE 0 END AS TINYINT) AS bank_init_txn_ind
    , CASE
         WHEN c.txn_code is not null
             THEN 1
         ELSE 0
      END AS bank_initiated_txn_ind
FROM
(
    -- [PROD -> CTE: ca_txns (03_ent_dv_txn_dtl.sql L57-92)]
    -- [PROD] Monthly GROUP BY pre-aggregation removed; retains individual transaction rows (daily/txn grain)
    --        so downstream BR6, BR10, and WL rules reuse ENT_DV_TXN_DTL without re-scanning raw si100001_cbs_medtl.
    SELECT
         a.acct_number                                                      -- [PROD] CAST(m.acct_number AS STRING) AS acct_num
        , txn_month                                                         -- [PROD] CAST(m.process_date AS DATE) AS txn_dt + TRUNC(CAST(m.process_date AS DATE), 'MM') AS txn_mo
        , b.tran_desc as transaction_description                            -- [PROD] r.tran_desc AS txn_desc
        , a.transaction_type                                                -- [PROD] dr_cr_ind
        , a.transaction_remarks_1                                           -- [PROD] m.oth_pymt_dtls AS txn_rmrk_1
        , a.transaction_remarks_2                                           -- [PROD] m.recipient_ref AS txn_rmrk_2
        , a.transaction_remarks_3                                           -- [PROD] m.serial_number AS txn_rmrk_3
        -- [PROD] Bugfix: COALESCE(r.tran_cd, m.external_trans_code) AS txn_cd (L72)
        --        (prevents txn_cd from becoming NULL when tran_ref_core lookup does not match).
        , b.tran_cd as txn_code
        , a.counterparty_name                                               -- [PROD] m.counterparty_name AS cntpty
        , count(*) as ttl_txn_count                                         -- [PROD] Removed (transaction-level grain)
        , SUM(amount) as ttl_txn_amt                                        -- [PROD] Replaced by CAST(m.amount AS DECIMAL(18,6)) AS txn_amt (L74)
        , a.trans_type_code                                                 -- [PROD] m.trans_type_code AS trans_type_cd
        , a.reversal_code                                                   -- [PROD] m.reversal_code AS reversal_cd
    FROM
    (
        -- [PROD] Flattened directly into CTE ca_txns (03_ent_dv_txn_dtl.sql L57-92); adds 'CA' AS src_tbl and valid_txn_ind.
        SELECT
            acct_number                                                     -- [PROD] CAST(m.acct_number AS STRING) AS acct_num (L59)
            , amount                                                        -- [PROD] CAST(m.amount AS DECIMAL(18,6)) AS txn_amt (L74)

            , trans_type_code
            , CASE
                WHEN trans_type_code IN ('1', '2')
                    THEN 'D'
                WHEN trans_type_code IN ('3', '4')
                    THEN 'C'


                ELSE NULL
            END AS transaction_type                                         -- [PROD] Aliased AS dr_cr_ind (Col 32, L474-479)
            , oth_pymt_dtls AS transaction_remarks_1
            , recipient_ref AS transaction_remarks_2
            , serial_number AS transaction_remarks_3
            , counterparty_name
            , trans_source_code
            , external_trans_code
            , product
            , TRUNC(process_date, 'MM') as txn_month                        -- [PROD] CAST(m.process_date AS DATE) AS txn_dt + TRUNC(CAST(m.process_date AS DATE), 'MM') AS txn_mo
            , reversal_code                                                 -- [PROD] Also derives valid_txn_ind = CAST(CASE WHEN m.reversal_code = 0 AND m.trans_type_code IN ('1','3') THEN 1 ELSE 0 END AS TINYINT)
        -- [PROD] View schema my_eprd_vr_si -> table schema my_eprd_tb_si.si100001_cbs_medtl m
        --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L303).
        FROM my_eprd_vr_si.si100001_cbs_medtl

        -- [PROD] Hardcoded 12m dates replaced with parameterized 24-month partition window (L91):
        --        WHERE concat_ws('-', m.year, m.month, m.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}'
        WHERE concat_ws('-', year, month, day) between '2025-08-01' AND '2026-07-31'


        -- [PROD] Replaced IN (SELECT DISTINCT ...) subquery with direct INNER JOIN casa_accts ca (L84-86):
        --        ON CAST(m.acct_number AS STRING) = ca.acct_num
        --        AND CAST(m.process_date AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
        --        (Fixes missing per-account review-period date filtering in dev!)
        AND acct_number in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA')
    ) a
    LEFT JOIN
    (
        -- [PROD] Wrapper subquery removed; direct LEFT JOIN my_eprd_tb_utl.tran_ref_core r (L87-90)
        --        (View schema my_eprd_vr_utl -> table schema my_eprd_tb_utl; AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L304).
        SELECT
            tran_cd
            , src_chnl_cd
            , tran_desc
            , prod_type
        FROM my_eprd_vr_utl.tran_ref_core
    ) b
    ON a.trans_source_code = b.src_chnl_cd
     AND a.external_trans_code = b.tran_cd
     AND a.product = b.prod_type
    GROUP BY                                                                -- [PROD] GROUP BY removed; transaction-level rows retained
        a.acct_number
        , b.tran_desc
        , a.txn_month
        , a.transaction_type
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , a.counterparty_name
        , b.tran_cd
        , a.trans_type_code
        , a.reversal_code
) a
LEFT JOIN
(
    -- [PROD -> CTE: casa_accts (03_ent_dv_txn_dtl.sql L25-50)]
    -- [PROD] Replaced Dataiku table + year/month/day filter with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    --        WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'CASA' AND acct_num IS NOT NULL
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L302).
    SELECT
        acct_num
        , gcif
        , v_ucif_id
        , review_period_start_dt
        , review_period_end_dt
        , previous_12months_start_dt
        , previous_12months_end_dt
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'
) b
ON a.acct_number = b.acct_num                                               -- [PROD] Changed to INNER JOIN casa_accts ca ON t.acct_num = ca.acct_num (L162-163)
LEFT JOIN
(
    -- [PROD -> CTE: bank_init_codes (03_ent_dv_txn_dtl.sql L52-55)]
    -- [PROD] Replaced manual Dataiku upload with my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L299 & L307).
    SELECT distinct txn_code
    FROM dataiku_db.${projectKey}_bank_initiated_codes_processed


) c
ON a.txn_code = c.txn_code                                                  -- [PROD] ON t.txn_cd = bi.txn_code (L165)
;
