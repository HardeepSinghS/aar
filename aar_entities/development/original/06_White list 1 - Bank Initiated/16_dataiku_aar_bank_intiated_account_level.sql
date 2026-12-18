/*
Annotations:
file_name: "16_dataiku_aar_bank_intiated_account_level.sql"
file_type: "sql"
dataiku_zone: "White list 1 - Bank Initiated"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_bank_intiated_account_level"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/01_ent_wl1_bank_init_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL1_BANK_INIT_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_ACCT_MTRC WL2 Bank-Init slice in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
  L1064-1070 keys & L1081 BANK_INIT_MAN_IND; feeds CUST_RISK_PRFL L1322 FL_WHITELST_2_BNK_INIT_TXN).
- Fixes legacy typo in filename/output table ("bank_intiated" -> ENT_WL1_BANK_INIT_ACCT).
- Replaces 3-level nested subquery + 2-stage aggregation with 2 CTEs + final SELECT:
    1. Innermost subquery a (source scan + filter) -> CTE curr_12m_txns (L15-30), reading
       transaction-level my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL directly with valid_txn_ind = 1.
    2. Middle subquery b + outer GROUP BY          -> CTE acct_agg (L32-48), single-pass
       conditional SUM(CASE ...) aggregation over raw transaction rows.
    3. Outer SELECT                                -> Final SELECT (L50-73), with explicit
       DECIMAL(18,6) amount casts and TINYINT flag casts.
- New lineage/key columns added: cal_dt, wrkf_id (matching YR_REV_ACCT_MTRC L1064 & L1067).
*/

-- [PROD -> Final SELECT (01_ent_wl1_bank_init_acct.sql L50-73)]
-- [PROD] New columns added to final SELECT: cal_dt, wrkf_id (carried from ENT_DV_TXN_DTL).
SELECT
    acct_number                                                             -- [PROD] Renamed to acct_num (standardized string from ENT_DV_TXN_DTL)
    , gcif                                                                  -- [PROD] 9-char LPAD STRING carried from ENT_DV_TXN_DTL (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2, L5, L16)
    , v_ucif_id                                                             -- [PROD] Renamed to ucif (BIGINT; AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, YR_REV_ACCT_MTRC Col 3 L1066)


    , SUM(ttl_txn_count_bank_initiated) as ttl_txn_count_bank_initiated     -- [PROD] Computed in CTE acct_agg (L41) -> tot_bank_init_txn_cnt
    , SUM(ttl_txn_count_non_bank_initiated) as ttl_txn_count_non_bank_initiated -- [PROD] Computed in CTE acct_agg (L42) -> tot_non_bank_init_txn_cnt
    , SUM(ttl_txn_amt_bank_initiated) as ttl_txn_amt_bank_initiated         -- [PROD] Computed in CTE acct_agg (L43) -> CAST(tot_bank_init_txn_amt AS DECIMAL(18,6)) AS tot_bank_init_txn_amt (L58)
    , SUM(ttl_txn_amt_non_bank_initiated) as ttl_txn_amt_non_bank_initiated -- [PROD] Computed in CTE acct_agg (L44) -> CAST(tot_non_bank_init_txn_amt AS DECIMAL(18,6)) AS tot_non_bank_init_txn_amt (L59)
    -- [PROD] Evaluated in Final SELECT (L60-65) over acct_agg totals, cast to TINYINT, and renamed to fl_wl1_bnk_init_only:
    --        CAST(CASE WHEN tot_bank_init_txn_amt > 0 AND tot_non_bank_init_txn_cnt = 0 THEN 1 ELSE 0 END AS TINYINT) AS fl_wl1_bnk_init_only
    , CASE
         WHEN SUM(ttl_txn_amt_bank_initiated) > 0 AND SUM(ttl_txn_count_non_bank_initiated) =0
             THEN 1
         ELSE 0
      END AS acct_bank_initiated_txn_only_ind
    -- [PROD] Evaluated in Final SELECT (L66-71) over acct_agg totals and explicitly cast to TINYINT:
    --        CAST(CASE WHEN tot_bank_init_txn_amt = 0 AND tot_non_bank_init_txn_cnt = 0 THEN 1 ELSE 0 END AS TINYINT) AS acct_no_txn_ind
    , CASE
         WHEN SUM(ttl_txn_amt_bank_initiated) = 0 AND SUM(ttl_txn_count_non_bank_initiated) =0
             THEN 1
         ELSE 0
      END AS acct_no_txn_ind

FROM
(
    -- [PROD -> CTE: acct_agg (01_ent_wl1_bank_init_acct.sql L32-48)]
    -- [PROD] Collapsed middle subquery b + outer GROUP BY into a single-pass conditional aggregation
    --        directly over transaction-level CTE curr_12m_txns (counts 1 per row instead of summing ttl_txn_count).
    SELECT
        acct_number                                                         -- [PROD] acct_num
        , gcif
        , v_ucif_id                                                         -- [PROD] ucif (plus cal_dt, wrkf_id added)
        , review_period_start_dt                                            -- [PROD] Renamed to txn_strt_dt (kept in acct_agg GROUP BY, omitted from Final SELECT)
        , review_period_end_dt                                              -- [PROD] Renamed to txn_end_dt  (kept in acct_agg GROUP BY, omitted from Final SELECT)


        , CASE
             WHEN bank_initiated_txn_ind = 1                                -- [PROD] SUM(CASE WHEN bank_init_txn_ind = 1 THEN 1 ELSE 0 END) AS tot_bank_init_txn_cnt
                 THEN ttl_txn_count
             ELSE 0
          END AS ttl_txn_count_bank_initiated
         , CASE
              WHEN bank_initiated_txn_ind = 0                               -- [PROD] SUM(CASE WHEN bank_init_txn_ind = 0 THEN 1 ELSE 0 END) AS tot_non_bank_init_txn_cnt
                   THEN ttl_txn_count
               ELSE 0
           END AS ttl_txn_count_non_bank_initiated
        , CASE
             WHEN bank_initiated_txn_ind = 1                                -- [PROD] SUM(CASE WHEN bank_init_txn_ind = 1 THEN txn_amt ELSE 0 END) AS tot_bank_init_txn_amt
                 THEN ttl_txn_amt
             ELSE 0
         END AS ttl_txn_amt_bank_initiated
        , CASE
             WHEN bank_initiated_txn_ind = 0                                -- [PROD] SUM(CASE WHEN bank_init_txn_ind = 0 THEN txn_amt ELSE 0 END) AS tot_non_bank_init_txn_amt
                 THEN ttl_txn_amt
             ELSE 0
         END AS ttl_txn_amt_non_bank_initiated
    FROM
    (
        -- [PROD -> CTE: curr_12m_txns (01_ent_wl1_bank_init_acct.sql L15-30)]
        -- [PROD] First-stage GROUP BY eliminated; CTE curr_12m_txns projects raw transaction rows
        --        directly from my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL.
        SELECT
            acct_number                                                     -- [PROD] acct_num (plus cal_dt, wrkf_id selected)
            , gcif
            , v_ucif_id                                                     -- [PROD] ucif
            , review_period_start_dt                                        -- [PROD] txn_strt_dt
            , review_period_end_dt                                          -- [PROD] txn_end_dt


            , bank_initiated_txn_ind                                        -- [PROD] Renamed to bank_init_txn_ind
            , SUM(ttl_txn_count) as ttl_txn_count                           -- [PROD] Row-level grain in ENT_DV_TXN_DTL; counted via 1 in acct_agg
            , SUM(ttl_txn_amt) as ttl_txn_amt                               -- [PROD] Replaced by raw txn_amt column in ENT_DV_TXN_DTL
        -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
        FROM `dataiku_db`.`cddc_aar_entities_current_12m_casa_txn`
        -- [PROD] Partition filter replaced with: WHERE cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months'
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'

            -- [PROD] Reversal and trans_type_code filters centralized upstream into ENT_DV_TXN_DTL.valid_txn_ind = 1 (L29)
            AND (reversal_code = 0 OR reversal_code IS NULL)
            AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)
        Group by
            acct_number
            , gcif
            , v_ucif_id
            , review_period_start_dt
            , review_period_end_dt


            , bank_initiated_txn_ind
    ) a
) b
-- [PROD] GROUP BY moved to CTE acct_agg (L46-47): cal_dt, gcif, ucif, wrkf_id, acct_num, txn_strt_dt, txn_end_dt
GROUP BY
    acct_number
    , gcif
    , v_ucif_id
    , review_period_start_dt
    , review_period_end_dt


;
