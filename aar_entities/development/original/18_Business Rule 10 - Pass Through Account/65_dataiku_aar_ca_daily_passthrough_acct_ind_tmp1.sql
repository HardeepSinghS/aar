/*
Annotations:
file_name: "65_dataiku_aar_ca_daily_passthrough_acct_ind_tmp1.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "dataiku_db.cddc_aar_entities_pass_through_account_daily_credit_threshold"
  - "my_eprd_vr_si.si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)ef_core"
outputs:
  - "dataiku_db.cddc_aar_entities_ca_daily_passthrough_acct_ind_tmp1"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303, L1308, L1134-1135, L1422-1423.)
- STATUS: RETIRED AS DEAD / UNREFERENCED CODE (explicitly noted in 10_ent_br10_pass_thru_dly.sql header L7).
  Downstream UNION script 71_dataiku_aar_casa_daily_passthrough_acct_ind.sql never reads
  ca_daily_passthrough_acct_ind_tmp1 (and its hardcoded window '2026-04-01'..'2026-09-30' overlaps
  68_dataiku_aar_ca_daily_passthrough_acct_ind_tmp.sql's '2026-02-01'..'2026-07-31').
- All manual CA/SA date-split scripts (65, 67, 68, 69, 70, 71) are replaced by a single unified
  transaction pass in 10_ent_br10_pass_thru_dly.sql:
    * Daily CA + SA filtering & aggregation -> CTE dly_pass_thru_txns (L65-90) reading from
      my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (which pre-merges CA si100001_cbs_medtl + tran_ref_core and SA si106006_svg_safjrn).
    * Daily threshold & ratio evaluation   -> CTE dly_hits (L92-106).
- Key bugfixes applied in prod CTEs dly_pass_thru_txns & dly_hits:
  1. Hardcoded date range removed -> t.cal_dt = '${business_date_key}' AND t.prd_lbl = 'current_12_months' AND t.valid_txn_ind = 1.
  2. NULL-safety bugfix: separate NOT RLIKE checks on nullable remarks/counterparty (silently dropping NULL rows)
     consolidated into CONCAT_WS(' ', COALESCE(...)) across cntpty, txn_rmrk_1..3, txn_desc (L77-78, L83-84).
  3. Over-exclusion bugfix: debit-only keywords (ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT) moved strictly
     inside the t.dr_cr_ind = 'D' branch instead of filtering credit rows too (L82-84).
  4. Regex bugfix: unescaped DUITNOW PAYMENT (DEBIT) and outer \b(...)\b fixed to escaped DUITNOW PAYMENT \(DEBIT\)
     without outer \b, with COALESCE(t.txn_desc, '') (L85-86).
  5. Division-by-zero guard: NULLIF(d.dly_cr_amt, 0) applied in dr_cr_ratio (L98, L105).
  6. Redundant IN subquery and double GROUP BY eliminated (single GROUP BY t.acct_num, t.txn_dt, L89).
*/

-- [PROD -> Retired dead chunk; equivalent logic unified into CTE dly_pass_thru_txns (L65-90) + CTE dly_hits (L92-106)]
SELECT
    v_ucif_id                                                   -- [PROD] Carried from elig_accts in final SELECT (as ucif)
    , acct_num
    , v_legal_structure                                         -- [PROD] Carried from elig_accts in final SELECT
    , v_industry_desc                                           -- [PROD] Carried from elig_accts in final SELECT
    , v_org_size                                                -- [PROD] Carried from elig_accts in final SELECT


    , daily_deposit_threshold                                   -- [PROD] Joined from elig_accts in CTE dly_hits as a.dly_dep_threshold (L102-104)
    , date_format(txn_date, 'yyyy-MM-dd') as txn_date           -- [PROD] DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str in CTE dly_hits (L95)
    , SUM(ttl_credit_amt) AS ttl_credit_amt                     -- [PROD] dly_cr_amt in CTE dly_pass_thru_txns (L69)
    , SUM(ttl_debit_amt) AS ttl_debit_amt                       -- [PROD] dly_dr_amt in CTE dly_pass_thru_txns (L70)
    -- [PROD] Division-by-zero bugfix in CTE dly_hits (L98): d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) AS dr_cr_ratio
    , SUM(ttl_debit_amt) / SUM(ttl_credit_amt) as debit_credit_ratio
    -- [PROD] Indicator columns replaced by WHERE filter in CTE dly_hits (L104-105):
    --        WHERE d.dly_cr_amt >= a.dly_dep_threshold AND (d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0)) >= 0.9
    , CASE
         WHEN SUM(ttl_credit_amt) >= daily_deposit_threshold
             THEN 1
         ELSE 0
      END AS exceed_credit_threshold_ind
    , CASE
         WHEN SUM(ttl_debit_amt) / SUM(ttl_credit_amt) >= 0.9   -- [PROD] Consistent >= 0.9 with NULLIF(d.dly_cr_amt, 0) (L105)
             THEN 1
         ELSE 0
      END AS exceed_debit_credit_ratio_ind
FROM
(
    -- [PROD] Intermediate 15-column GROUP BY subquery eliminated; prod aggregates once in CTE dly_pass_thru_txns (L65-90)
    SELECT
         b.v_ucif_id
        , b.acct_num
        , b.v_legal_structure
        , b.v_industry_desc
        , b.v_org_size
        , b.review_period_start_dt
        , b.review_period_end_dt
        , b.daily_deposit_threshold
        , a.txn_date
        , a.transaction_type
        , CASE
             WHEN transaction_type = 'C'
                 THEN SUM(amount)
             ELSE 0
          END AS ttl_credit_amt
        , CASE
             WHEN transaction_type = 'D'
                 THEN SUM(amount)
             ELSE 0
          END AS ttl_debit_amt
        , c.tran_desc as transaction_description
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , a.counterparty_name
    FROM
    (
        -- [PROD] Replaced raw view scan + tran_ref_core join with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L71),
        --        which pre-maps CA (my_eprd_tb_si.si100001_cbs_medtl) & SA (my_eprd_tb_si.si106006_svg_safjrn)
        --        with dr_cr_ind, valid_txn_ind, txn_desc, txn_rmrk_1/2/3, cntpty, txn_dt, and prd_lbl.
        SELECT
            acct_number
            , amount
            , CASE
                WHEN trans_type_code = '1'
                    THEN 'D'
                WHEN trans_type_code = '3'
                    THEN 'C'
                ELSE NULL
            END AS transaction_type
            , oth_pymt_dtls AS transaction_remarks_1
            , recipient_ref AS transaction_remarks_2
            , serial_number AS transaction_remarks_3
            , counterparty_name
            , trans_source_code
            , external_trans_code
            , product
            , process_date as txn_date
        FROM my_eprd_vr_si.si100001_cbs_medtl                   -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L71)
        -- [PROD] Hardcoded overlapping date slice removed; replaced with t.cal_dt = '${business_date_key}' AND t.prd_lbl = 'current_12_months' (L74-75)
        WHERE concat_ws('-', year, month, day) between  '2026-04-01' AND '2026-09-30'
        AND reversal_code = 0                                   -- [PROD] Replaced with t.valid_txn_ind = 1 (L76)
        AND trans_type_code in ('1', '3')                       -- [PROD] Handled upstream in ENT_DV_TXN_DTL (dr_cr_ind IN 'C'/'D')
        -- [PROD] Redundant IN subquery removed (already INNER JOINed to elig_accts, L72-73)
        AND acct_number in (SELECT DISTINCT acct_num FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}')
        AND
        (
            -- [PROD] NULL-safety bugfix (L77-78): consolidated into CONCAT_WS(' ', COALESCE(t.cntpty,''), COALESCE(t.txn_rmrk_1,''),
            --        COALESCE(t.txn_rmrk_2,''), COALESCE(t.txn_rmrk_3,''), COALESCE(t.txn_desc,'')) NOT RLIKE '\b(KWSP|...)\b'
            TRIM(UPPER(counterparty_name)) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            AND TRIM(UPPER(oth_pymt_dtls)) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            AND TRIM(UPPER(recipient_ref)) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            AND TRIM(UPPER(serial_number)) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            -- [PROD] Bugfix (L82-84): debit-only exclusion (ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)
            --        moved strictly inside t.dr_cr_ind = 'D' branch (dev wrongly filtered Credit rows here too) + NULL-safe COALESCE.
            AND TRIM(UPPER(counterparty_name)) NOT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
            AND TRIM(UPPER(oth_pymt_dtls)) NOT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
            AND TRIM(UPPER(recipient_ref)) NOT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
            AND TRIM(UPPER(serial_number)) NOT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
        )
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
    ON a.acct_number = b.acct_num                               -- [PROD] ON t.acct_num = a.acct_num (L73)
    AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt -- [PROD] Replaced by t.prd_lbl = 'current_12_months' (L75)
    LEFT JOIN
    (
        -- [PROD] Pre-joined upstream in 03_ent_dv_txn_dtl.sql (ENT_DV_TXN_DTL.txn_desc)
        SELECT
            tran_cd
            , src_chnl_cd
            , tran_desc
            , prod_type
        FROM my_eprd_vr_utl.tran_ref_core
    ) c
    ON a.trans_source_code = c.src_chnl_cd
     AND a.external_trans_code = c.tran_cd
     AND a.product = c.prod_type
    GROUP BY
       b.v_ucif_id
        , b.acct_num
        , b.v_legal_structure
        , b.v_industry_desc
        , b.v_org_size
        , b.review_period_start_dt
        , b.review_period_end_dt
        , b.daily_deposit_threshold
        , a.txn_date
        , a.transaction_type
        , tran_desc
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , a.counterparty_name
) sub_table
WHERE
    (
        transaction_type = 'C'
        -- [PROD] Folded into unified CONCAT_WS exclusion filter in CTE dly_pass_thru_txns (L77-80)
        AND TRIM(UPPER(transaction_description)) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
    )
    OR
    (
        transaction_type = 'D'
        AND TRIM(UPPER(transaction_description)) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
        AND TRIM(UPPER(transaction_description)) NOT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
        -- [PROD] Regex bugfix (L85-86): escaped DUITNOW PAYMENT \(DEBIT\), removed broken outer \b(...)\b,
        --        and wrapped with COALESCE(t.txn_desc, '')
        AND TRIM(UPPER(transaction_description)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
    )
GROUP BY
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
    , txn_date
;
