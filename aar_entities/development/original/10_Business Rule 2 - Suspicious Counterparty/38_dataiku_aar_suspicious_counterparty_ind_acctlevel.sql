/*
Annotations:
file_name: "38_dataiku_aar_suspicious_counterparty_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "dataiku_db.cddc_aar_entities_counterparty_txn_acctlevel_match"
outputs:
  - "dataiku_db.cddc_aar_entities_suspicious_counterparty_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone indicator table dataiku_db.cddc_aar_entities_suspicious_counterparty_ind_acctlevel is retired;
  consolidated with account writeup (file 37) and customer-level equivalents (files 39, 40) into the
  single Final SELECT (L168-187, grnlt = 'ACCOUNT' rows) of 02_ent_br2_suspc_cntpty.sql.
- Key logic & naming changes:
    * Unifies all counterparty detail lists with the top-10 writeup lists from file 37
      (top10_cntpty_nm_list, top10_dr_cnt_list, top10_dr_amt_list, top10_cr_cnt_list, top10_cr_amt_list,
      top10_v_final_al_list, top10_v_info_src_list, top10_v_rsltn_list), using FORMAT_NUMBER(..., 0)
      (replaces dev's FORMAT_NUMBER(..., 2) and CAST(CAST(... AS INT) AS STRING)) and coalescing NULLs
      to 'NA' instead of the literal string 'null'.
    * Preserves full-population cntpty_industry_desc_list (COALESCE to 'NA', L184) and replaces
      SIZE(collect_set(matched_counterparty_gcif_set[0])) with COUNT(DISTINCT matched_cntpty_gcif)
      AS tot_suspc_cntpty (L175).
    * Replaces CASE WHEN MAX(...) = 1 THEN 1 ELSE 0 END with CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty
      (L185, since matched_suspc already filters to flagged rows).
    * Adds standard keys cal_dt, grnlt, ucif, wrkf_id and drops ORDER BY acct_number.
*/

-- [PROD -> Final SELECT (02_ent_br2_suspc_cntpty.sql L168-187), grnlt = 'ACCOUNT' rows]
SELECT
    gcif                                                                -- [PROD] Plus cal_dt, grnlt ('ACCOUNT'), ucif, wrkf_id
    , acct_number                                                       -- [PROD] Renamed to acct_num
    -- [PROD] Dev misnamed these collect_list(...) arrays *_set, omitted debit columns, formatted credit amount to 2 decimals,
    --        and collected all counterparties. Prod unifies with file 37 top-10 writeup lists using FORMAT_NUMBER(..., 0)
    --        and CASE WHEN cr_amt_rnk <= 10 (L176-183), plus adds top10_dr_cnt_list and top10_dr_amt_list.
    , collect_list(CAST(FORMAT_NUMBER(ttl_credit_amount, 2) AS STRING)) as credit_amount_set -- [PROD] Replaced by top10_cr_amt_list = COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN FORMAT_NUMBER(tot_cr_amt, 0) END) (L180)
    , collect_list(CAST(CAST(ttl_credit_count AS INT) AS STRING)) as credit_count_set        -- [PROD] Replaced by top10_cr_cnt_list = COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN FORMAT_NUMBER(tot_cr_cnt, 0) END) (L179)
    , collect_list(counterparty_name_cleaned) as counterparty_name_set                       -- [PROD] Replaced by top10_cntpty_nm_list = COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN cntpty_nm_cleaned END) (L176)


    -- [PROD] Standardized NULL placeholder from literal 'null' to 'NA' across all lists:
    , collect_list(COALESCE(counterparty_industry_desc, 'null')) as counterparty_industry_desc_set -- [PROD] Kept across all counterparties as COLLECT_LIST(COALESCE(cntpty_industry_desc, 'NA')) AS cntpty_industry_desc_list (L184)
    , collect_list(COALESCE(counterparty_v_final_al, 'null')) as counterparty_v_final_al_set       -- [PROD] Replaced by top10_v_final_al_list (COALESCE(..., 'NA'), cr_amt_rnk <= 10, L181)
    , collect_list(COALESCE(counterparty_v_info_source, 'null')) as counterparty_v_info_source_set -- [PROD] Replaced by top10_v_info_src_list (COALESCE(..., 'NA'), cr_amt_rnk <= 10, L182)
    , collect_list(coalesce(counterparty_v_resolution, 'null')) as counterparty_v_resolution_set   -- [PROD] Replaced by top10_v_rsltn_list (COALESCE(..., 'NA'), cr_amt_rnk <= 10, L183)
    -- [PROD] Simplified from SIZE(collect_set(array[0])) to COUNT(DISTINCT matched_cntpty_gcif) AS tot_suspc_cntpty (L175)
    , SIZE(collect_set(matched_counterparty_gcif_set[0])) as total_suspicious_counterparty


    -- [PROD] Simplified to CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty (L185; matched_suspc only contains flagged rows)
    , CASE
         WHEN MAX(suspicious_counterparty_acctlevel_red_flag) = 1
             THEN 1
         ELSE 0
      END AS suspicious_counterparty_acctlevel_red_flag

FROM dataiku_db.${projectKey}_counterparty_txn_acctlevel_match a        -- [PROD] Replaced by CTE matched_suspc (no pipeline_run partition filter)
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
GROUP BY
    gcif                                                                -- [PROD] GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num (L187)
    , acct_number
ORDER BY acct_number                                                    -- [PROD] Removed unnecessary ORDER BY on final table output
;
