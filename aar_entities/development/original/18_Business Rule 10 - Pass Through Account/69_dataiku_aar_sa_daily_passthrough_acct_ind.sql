/*
Annotations:
file_name: "69_dataiku_aar_sa_daily_passthrough_acct_ind.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_pass_through_account_daily_credit_threshold"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "my_eprd_vr_si.si106006_svg_safjrn MAPS TO my_eprd_tb_si.si106006_svg_safjrn"
outputs:
  - "dataiku_db.cddc_aar_entities_sa_daily_passthrough_acct_ind"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303, L1308, L1134-1135, L1422-1423.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_sa_daily_passthrough_acct_ind
  (manual 6-month SA slice '2025-08-01'..'2026-01-31') is retired; consolidated with 67, 68, 70, 71 into:
    * CTE dly_pass_thru_txns (L65-90): single unified CA + SA scan of my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    * CTE dly_hits (L92-106): daily threshold, debit/credit ratio, top-10 ranking, and hit count
- Key bugfixes & refactors in prod:
  1. Direct view scan my_eprd_vr_si.si106006_svg_safjrn replaced with pre-unified my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
     (built in 03_ent_dv_txn_dtl.sql from my_eprd_tb_si.si106006_svg_safjrn + CA si100001_cbs_medtl).
  2. Hardcoded 6-month date slice ('2025-08-01'..'2026-01-31') replaced with t.cal_dt = '${business_date_key}'
     AND t.prd_lbl = 'current_12_months' AND t.valid_txn_ind = 1 (L74-76).
  3. Threshold bugfix: ratio check > 0.9 (inconsistent with 68 & 70 which used >= 0.9) standardized to >= 0.9
     with NULLIF(d.dly_cr_amt, 0) division-by-zero protection (L98, L105).
  4. NULL-safety bugfix: separate NOT (TRIM(UPPER(col)) RLIKE ...) predicates on 5 nullable columns
     (silently dropping rows when any column is NULL) consolidated into CONCAT_WS(' ', COALESCE(...)) (L77-78, L83-84);
     debit inclusion regex also wraps t.txn_desc with COALESCE(t.txn_desc, '') (L85-86).
  5. Redundant IN subquery and double GROUP BY collapsed into single GROUP BY t.acct_num, t.txn_dt (L89).
*/

-- [PROD -> CTE: dly_pass_thru_txns (L65-90) + CTE: dly_hits (L92-106) in 10_ent_br10_pass_thru_dly.sql]
SELECT
    v_ucif_id                                                   -- [PROD] Carried from elig_accts in Final SELECT (as ucif)
    , CAST(acct_num as string) as acct_num                      -- [PROD] acct_num is already STRING upstream in ENT_CUST_ACCT_REL_DLY_SNAP & ENT_DV_TXN_DTL
    , v_legal_structure                                         -- [PROD] Carried from elig_accts in Final SELECT
    , v_industry_desc                                           -- [PROD] Carried from elig_accts in Final SELECT
    , v_org_size                                                -- [PROD] Carried from elig_accts in Final SELECT


    , daily_deposit_threshold                                   -- [PROD] Joined from elig_accts in CTE dly_hits as a.dly_dep_threshold (L102-104)
    , txn_date                                                  -- [PROD] DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str in CTE dly_hits (L95)
    , SUM(ttl_credit_amt) AS ttl_credit_amt                     -- [PROD] dly_cr_amt in CTE dly_pass_thru_txns (L69)
    , SUM(ttl_debit_amt) AS ttl_debit_amt                       -- [PROD] dly_dr_amt in CTE dly_pass_thru_txns (L70)
    -- [PROD] Division-by-zero bugfix in CTE dly_hits (L98): d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) AS dr_cr_ratio
    , SUM(ttl_debit_amt) / SUM(ttl_credit_amt) as debit_credit_ratio
    -- [PROD] Indicator columns replaced by WHERE filter in CTE dly_hits (L104-105)
    , CASE
         WHEN SUM(ttl_credit_amt) >= daily_deposit_threshold
             THEN 1
         ELSE 0
      END AS exceed_credit_threshold_ind
    , CASE
         -- [PROD] Bugfix (L105): standardized > 0.9 -> >= 0.9 (matching 68 & 70) with NULLIF(d.dly_cr_amt, 0)
         WHEN SUM(ttl_debit_amt) / SUM(ttl_credit_amt) > 0.9
             THEN 1
         ELSE 0
      END AS exceed_debit_credit_ratio_ind
FROM
(
    -- [PROD] Replaced direct SA view scan + 11-column GROUP BY with single scan of my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    --        in CTE dly_pass_thru_txns (L65-90), grouping directly by (t.acct_num, t.txn_dt).
    SELECT
        jacct AS acct_number                                    -- [PROD] t.acct_num (L67)
        , jtcdesc AS transaction_description                    -- [PROD] t.txn_desc (mapped in 03_ent_dv_txn_dtl.sql)
        , jcid AS transaction_type                              -- [PROD] t.dr_cr_ind (mapped in 03_ent_dv_txn_dtl.sql)
        , jpymtdtl AS transaction_remarks_1                     -- [PROD] t.txn_rmrk_1
        , jcustref AS transaction_remarks_2                     -- [PROD] t.txn_rmrk_2
        , jdesc AS transaction_remarks_3                        -- [PROD] t.txn_rmrk_3
        , jsdrname AS counterparty_name                         -- [PROD] t.cntpty
        , SUM(CASE WHEN jcid = 'C' THEN jtamt ELSE 0 END) AS ttl_credit_amt -- [PROD] SUM(CASE WHEN t.dr_cr_ind = 'C' THEN t.txn_amt ELSE 0 END) AS dly_cr_amt (L69)
        , SUM(CASE WHEN jcid = 'D' THEN jtamt ELSE 0 END) AS ttl_debit_amt  -- [PROD] SUM(CASE WHEN t.dr_cr_ind = 'D' THEN t.txn_amt ELSE 0 END) AS dly_dr_amt (L70)
        , jcode AS txn_code                                     -- [PROD] Dropped (unused)
        , concat_ws('-', year, month, day) AS txn_date          -- [PROD] t.txn_dt (L68)
    FROM my_eprd_vr_si.si106006_svg_safjrn a                    -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t (L71)
    -- [PROD] Hardcoded 6-month slice replaced with t.cal_dt = '${business_date_key}' AND t.prd_lbl = 'current_12_months' (L74-75)
    WHERE concat_ws('-', year, month, day) between '2025-08-01' AND '2026-01-31'
        AND jcid <> 'I'                                         -- [PROD] Replaced with t.valid_txn_ind = 1 (L76)
        -- [PROD] Redundant IN subquery removed (already INNER JOINed to elig_accts, L72-73)
        AND jacct in (SELECT DISTINCT acct_num FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}')
        AND (

            (
                jcid = 'C'                                      -- [PROD] Unified exclusion factored out before C/D branch (L77-80)
                -- [PROD] NULL-safety bugfix (L77-78): 5 separate NOT (... RLIKE ...) checks consolidated into
                --        TRIM(UPPER(CONCAT_WS(' ', COALESCE(t.cntpty,''), COALESCE(t.txn_rmrk_1,''), COALESCE(t.txn_rmrk_2,''),
                --        COALESCE(t.txn_rmrk_3,''), COALESCE(t.txn_desc,'')))) NOT RLIKE '\b(KWSP|...)\b'
                AND NOT (TRIM(UPPER(jsdrname)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jpymtdtl)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jcustref)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jdesc)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jtcdesc)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
            )
            OR

            (
                jcid = 'D'                                      -- [PROD] t.dr_cr_ind = 'D' (L82)
                -- [PROD] Common KWSP/EPF/... exclusion factored out above C/D branch with COALESCE (L77-78)
                AND NOT (TRIM(UPPER(jsdrname)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jpymtdtl)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jcustref)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jdesc)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')
                AND NOT (TRIM(UPPER(jtcdesc)) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b')

                -- [PROD] NULL-safety bugfix (L83-84): consolidated into CONCAT_WS(' ', COALESCE(...)) NOT RLIKE '\b(ESI PAYMENT DEBIT|...)\b'
                AND NOT (TRIM(UPPER(jsdrname)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b')
                AND NOT (TRIM(UPPER(jpymtdtl)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b')
                AND NOT (TRIM(UPPER(jcustref)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b')
                AND NOT (TRIM(UPPER(jdesc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b')
                AND NOT (TRIM(UPPER(jtcdesc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b')

                -- [PROD] Escaped \(DEBIT\) regex adopted uniformly for both CA and SA, wrapped with COALESCE(t.txn_desc, '') (L85-86)
                AND TRIM(UPPER(jtcdesc)) RLIKE 'CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO'
            )
        )
    GROUP BY
        jacct
        , jtcdesc
        , year
        , month
        , day
        , jcid
        , jpymtdtl
        , jcustref
        , jsdrname
        , jcode
        , jdesc
) a
INNER JOIN
(
    -- [PROD] Replaced with CTE elig_accts (L72-73)
    SELECT
        *
    FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold b
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) b
ON a.acct_number = b.acct_num                                   -- [PROD] ON t.acct_num = a.acct_num (L73)
AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt -- [PROD] Replaced by t.prd_lbl = 'current_12_months' (L75)
GROUP BY
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size


    , daily_deposit_threshold
    , txn_date
;
