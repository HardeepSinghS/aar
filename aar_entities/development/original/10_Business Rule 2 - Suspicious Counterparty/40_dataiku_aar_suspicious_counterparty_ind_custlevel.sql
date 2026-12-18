/*
Annotations:
file_name: "40_dataiku_aar_suspicious_counterparty_ind_custlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "dataiku_db.cddc_aar_entities_counterparty_txn_custlevel_match"
outputs:
  - "dataiku_db.cddc_aar_entities_suspicious_counterparty_ind_custlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- RETIRED / DEAD DEV FILE (marked "(dead)" in 02_ent_br2_suspc_cntpty.sql header L14):
    * Output dataiku_db.cddc_aar_entities_suspicious_counterparty_ind_custlevel was unused downstream
      in Dataiku (file 39 supplied customer-level writeup & flag instead).
    * Its intended customer-level indicator & summary functionality is fully superseded by the
      grnlt = 'CUSTOMER' rows in the unified Final SELECT (L168-187) of 02_ent_br2_suspc_cntpty.sql.
- Dev bugs resolved by retirement & prod unification:
    * BUGFIX (non-distinct counterparty count): L25 used SIZE(collect_list(matched_counterparty_gcif_set[0]))
      instead of collect_set (unlike file 38 L24), double-counting duplicate watchlist hits or multi-name
      matches. Prod uses COUNT(DISTINCT matched_cntpty_gcif) AS tot_suspc_cntpty (L175).
    * Naming typo: L20 aliased COLLECT_LIST(ttl_debit_amount) as ttl_debit_amount (missing _list suffix).
    * Inconsistent formatting & NULL sentinel: L17-20 collected raw numeric types (no FORMAT_NUMBER) and
      L21-24 coalesced NULLs to literal 'null' instead of 'NA'. Prod standardizes on FORMAT_NUMBER(..., 0)
      for top-10 lists (L177-180) and COALESCE(..., 'NA') (L181-184).
*/

-- [PROD] RETIRED (dead in dev; superseded by Final SELECT L168-187, grnlt = 'CUSTOMER' rows in 02_ent_br2_suspc_cntpty.sql)
SELECT
    gcif                                                                -- [PROD] Plus cal_dt, grnlt ('CUSTOMER'), ucif, wrkf_id, acct_num (NULL)
    , collect_list(`counterparty_name_cleaned`) as counterparty_name_list -- [PROD] Superseded by top10_cntpty_nm_list (CASE WHEN cr_amt_rnk <= 10, L176)


    -- [PROD] Dev collected raw unformatted numerics across all rows; prod formats top-10 via FORMAT_NUMBER(..., 0) (L177-180):
    , COLLECT_LIST(`ttl_credit_count`) as ttl_credit_count_list         -- [PROD] Superseded by top10_cr_cnt_list (L179)
    , COLLECT_LIST(`ttl_debit_count`) as ttl_debit_count_list           -- [PROD] Superseded by top10_dr_cnt_list (L177)
    , COLLECT_LIST(`ttl_credit_amount`) as ttl_credit_amount_list       -- [PROD] Superseded by top10_cr_amt_list (L180)
    , COLLECT_LIST(`ttl_debit_amount`) as ttl_debit_amount              -- [PROD] Dev alias typo (missing _list); superseded by top10_dr_amt_list (L178)
    -- [PROD] Standardized NULL placeholder from literal 'null' to 'NA':
    , collect_list(COALESCE(`counterparty_industry_desc`, 'null')) as counterparty_industry_desc_list -- [PROD] Kept across all counterparties as COLLECT_LIST(COALESCE(cntpty_industry_desc, 'NA')) AS cntpty_industry_desc_list (L184)
    , collect_list(COALESCE(`counterparty_v_final_al`, 'null')) as counterparty_v_final_al_list       -- [PROD] Superseded by top10_v_final_al_list (COALESCE(..., 'NA'), cr_amt_rnk <= 10, L181)
    , Collect_list(COALESCE(`counterparty_v_info_source`, 'null')) as counterparty_v_info_source_list -- [PROD] Superseded by top10_v_info_src_list (COALESCE(..., 'NA'), cr_amt_rnk <= 10, L182)
    , collect_list(coalesce(`counterparty_v_resolution`, 'null')) as counterparty_v_resolution_list   -- [PROD] Superseded by top10_v_rsltn_list (COALESCE(..., 'NA'), cr_amt_rnk <= 10, L183)
    -- [PROD] BUGFIX: Dev used collect_list (non-distinct!) instead of collect_set; prod uses COUNT(DISTINCT matched_cntpty_gcif) AS tot_suspc_cntpty (L175)
    , SIZE(collect_list(`matched_counterparty_gcif_set`[0])) as total_suspicious_counterparty


    -- [PROD] Simplified to CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty (L185)
    , CASE
         WHEN MAX(suspicious_counterparty_custlevel_red_flag) = 1
             THEN 1
         ELSE 0
      END AS suspicious_counterparty_custlevel_red_flag

FROM dataiku_db.${projectKey}_counterparty_txn_custlevel_match a        -- [PROD] Replaced by CTE matched_suspc (no pipeline_run partition filter)
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
GROUP BY
    gcif                                                                -- [PROD] GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num (L187)
ORDER BY gcif;                                                          -- [PROD] Removed unnecessary ORDER BY on final table output
