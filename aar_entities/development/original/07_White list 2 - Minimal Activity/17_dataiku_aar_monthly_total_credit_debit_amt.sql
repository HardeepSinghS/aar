/*
Annotations:
file_name: "17_dataiku_aar_monthly_total_credit_debit_amt.sql"
file_type: "sql"
dataiku_zone: "White list 2 - Minimal Activity"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_monthly_total_txn_amt_acct_level"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/02_ent_wl2_min_actv_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL2_MIN_ACTV_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_ACCT_MTRC WL3 Minimal Activity slice in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
  L1064-1070 keys, Col 25 MAX_MO_CR_AMT L1088 & Col 26 MAX_MO_DR_AMT L1089).
- Standalone intermediate table dataiku_db.cddc_aar_entities_monthly_total_txn_amt_acct_level is retired;
  this entire 3-level query is collapsed into a single CTE:
    * Entire query (subqueries b, c + outer SELECT) -> CTE monthly_totals (02_ent_wl2_min_actv_acct.sql L16-32),
      consumed inline by CTE acct_max_monthly (from 18_dataiku_aar_minimal_activity_ind_acct_level.sql).
- New lineage/key columns added: cal_dt, wrkf_id (matching YR_REV_ACCT_MTRC L1064 & L1067).
*/

-- [PROD -> CTE: monthly_totals (02_ent_wl2_min_actv_acct.sql L16-32)]
-- [PROD] Collapsed 3-level nested query into single-pass conditional SUM(CASE ...) over ENT_DV_TXN_DTL.
--        New columns added to SELECT & GROUP BY: cal_dt, wrkf_id.
SELECT
    txn_month                                                               -- [PROD] Renamed to txn_mo
    , gcif                                                                  -- [PROD] 9-char LPAD STRING carried from ENT_DV_TXN_DTL (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2, L5, L16)
    , v_ucif_id                                                             -- [PROD] Renamed to ucif (BIGINT; YR_REV_ACCT_MTRC Col 3 L1066)


    , acct_number                                                           -- [PROD] Renamed to acct_num
    , ROUND(SUM(monthly_credit_amt), 2) as monthly_credit_amt               -- [PROD] Inlined: ROUND(SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END), 2) AS mo_cr_amt (L24)
    , ROUND(SUM(monthly_debit_amt), 2) as monthly_debit_amt                 -- [PROD] Inlined: ROUND(SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END), 2) AS mo_dr_amt (L25)
FROM
(
    -- [PROD] Middle subquery c eliminated; conditional CASE logic moved directly inside SUM() in CTE monthly_totals (L24-25).
    SELECT
        txn_month
        , gcif
        , v_ucif_id
        , review_period_start_dt                                            -- [PROD] Dropped (unused by outer SELECT / GROUP BY)
        , review_period_end_dt                                              -- [PROD] Dropped (unused by outer SELECT / GROUP BY)
        , acct_number
        , CASE
             WHEN transaction_type = 'C'                                    -- [PROD] Column renamed: transaction_type -> dr_cr_ind
                 THEN monthly_txn_amt                                       -- [PROD] Uses raw txn_amt directly from ENT_DV_TXN_DTL
             ELSE 0
          END AS monthly_credit_amt
         , CASE
             WHEN transaction_type = 'D'                                    -- [PROD] Column renamed: transaction_type -> dr_cr_ind
                 THEN monthly_txn_amt
             ELSE 0
          END AS monthly_debit_amt
    FROM
    (
        -- [PROD] Inner pre-aggregation subquery b eliminated; CTE monthly_totals aggregates ENT_DV_TXN_DTL in one pass.
        SELECT
             txn_month                                                      -- [PROD] txn_mo
            , gcif
            , v_ucif_id                                                     -- [PROD] ucif
            , review_period_start_dt                                        -- [PROD] Dropped (unused)
            , review_period_end_dt                                          -- [PROD] Dropped (unused)
            , acct_number                                                   -- [PROD] acct_num
            , transaction_type                                              -- [PROD] dr_cr_ind
            , SUM(ttl_txn_amt) as monthly_txn_amt                           -- [PROD] Raw txn_amt in ENT_DV_TXN_DTL
        -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L26)
        FROM `dataiku_db`.`cddc_aar_entities_current_12m_casa_txn` a
        -- [PROD] Replaced pipeline_run year/month/day filter with:
        --        WHERE cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months' (L27-28)
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'

            -- [PROD] Reversal and trans_type_code filters centralized upstream into ENT_DV_TXN_DTL.valid_txn_ind = 1 (L29)
            AND (reversal_code = 0 OR reversal_code IS NULL)
            AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)
        GROUP BY
            txn_month
            , gcif
            , v_ucif_id
            , review_period_start_dt
            , review_period_end_dt
            , acct_number
            , transaction_type
    ) b
) c
-- [PROD] Single GROUP BY in CTE monthly_totals (L30-31): cal_dt, gcif, ucif, wrkf_id, acct_num, txn_mo
GROUP BY
    txn_month
    , gcif
    , v_ucif_id


    , acct_number;
