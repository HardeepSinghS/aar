/*
Annotations:
file_name: "37_dataiku_aar__counterparty_acctlevel_writeup.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "dataiku_db.cddc_aar_entities_counterparty_txn_acctlevel_match"
outputs:
  - "dataiku_db.cddc_aar_entities_counterparty_acctlevel_writeup"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone writeup table dataiku_db.cddc_aar_entities_counterparty_acctlevel_writeup is retired;
  consolidated with files 38, 39, and 40 (dead) into the final SELECT of 02_ent_br2_suspc_cntpty.sql:
    1. Inner ROW_NUMBER() ranking -> CTE matched_suspc (L148-151)
    2. Outer top-10 COLLECT_LIST  -> Final SELECT (L168-187), grnlt = 'ACCOUNT' rows
- Key bugfixes & logic improvements:
    * BUGFIX (ranking partition): Dev partitioned ROW_NUMBER() only by acct_number (omitting gcif).
      Prod partitions by (a.grnlt, a.gcif, COALESCE(a.acct_num, 'CUST')) ORDER BY a.tot_cr_amt DESC
      (L148-151).
    * Formatting standardization: Replaces CAST(CAST(... as int) as string) (which risked INT overflow
      for large amounts and lacked comma formatting, unlike custlevel file 39) with FORMAT_NUMBER(..., 0)
      across both ACCOUNT and CUSTOMER granularities (L177-180).
    * Conditional top-10 collection: Replaces WHERE rnk <= 10 with COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10
      THEN ... END) so tot_suspc_cntpty and cntpty_industry_desc_list (from file 38) are computed over
      ALL matched counterparties in the same single GROUP BY pass.
    * Drops unused inner columns (counterparty_industry_desc, counterparty_ucif were projected in subquery a
      but unused here; cntpty_industry_desc_list is now emitted in the unified final SELECT at L184) and
      removes ORDER BY acct_number.
*/

-- [PROD -> Final SELECT (02_ent_br2_suspc_cntpty.sql L168-187)]
-- [PROD] Also emits cal_dt, grnlt ('ACCOUNT'), ucif, wrkf_id, tot_suspc_cntpty (L175),
--        cntpty_industry_desc_list (L184), and CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty (L185).
SELECT
    gcif
    , acct_number                                                   -- [PROD] Renamed to acct_num
    -- [PROD] All 8 top-10 lists use conditional COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN ... END) (L176-183)
    --        so non-top-10 rows remain available for COUNT(DISTINCT matched_cntpty_gcif) and cntpty_industry_desc_list.
    , COLLECT_LIST(counterparty_name_cleaned) as counterparty_name_cleaned_list -- [PROD] Renamed to top10_cntpty_nm_list (L176)
    , COLLECT_LIST(ttl_debit_count) as ttl_debit_count_list         -- [PROD] Renamed to top10_dr_cnt_list (L177, formatted via FORMAT_NUMBER(tot_dr_cnt, 0))
    , COLLECT_LIST(ttl_debit_amount) as ttl_debit_amount_list       -- [PROD] Renamed to top10_dr_amt_list (L178, formatted via FORMAT_NUMBER(tot_dr_amt, 0))
    , COLLECT_LIST(ttl_credit_count) as ttl_credit_count_list       -- [PROD] Renamed to top10_cr_cnt_list (L179, formatted via FORMAT_NUMBER(tot_cr_cnt, 0))
    , COLLECT_LIST(ttl_credit_amount) as ttl_credit_amount_list     -- [PROD] Renamed to top10_cr_amt_list (L180, formatted via FORMAT_NUMBER(tot_cr_amt, 0))
    , COLLECT_LIST(counterparty_v_final_al) as counterparty_v_final_al_list         -- [PROD] Renamed to top10_v_final_al_list (L181)
    , COLLECT_LIST(counterparty_v_info_source) as counterparty_v_info_source_list   -- [PROD] Renamed to top10_v_info_src_list (L182)
    , COLLECT_LIST(counterparty_v_resolution) as counterparty_v_resolution_list     -- [PROD] Renamed to top10_v_rsltn_list (L183)
FROM
(
    -- [PROD -> CTE: matched_suspc (02_ent_br2_suspc_cntpty.sql L129-166)]
    SELECT
        gcif
        , acct_number                                               -- [PROD] acct_num
        , counterparty_name_cleaned                                 -- [PROD] cntpty_nm_cleaned
        , counterparty_industry_desc                                -- [PROD] Unused in dev outer SELECT; emitted in prod final SELECT as COLLECT_LIST(COALESCE(cntpty_industry_desc, 'NA')) AS cntpty_industry_desc_list (L184)
        , counterparty_ucif                                         -- [PROD] m.cntpty_ucif (used for watchlist join in matched_suspc; not emitted in final SELECT)
        -- [PROD] Standardized formatting from CAST(CAST(... as int) as string) (INT overflow risk, inconsistent with file 39)
        --        to FORMAT_NUMBER(..., 0) inline in final SELECT (L177-180).
        , CAST(CAST(ttl_debit_count as int) as string) ttl_debit_count
        , CAST(CAST(ttl_debit_amount as int) as string) ttl_debit_amount
        , CAST(CAST(ttl_credit_count as int) as string) as ttl_credit_count
        , CAST(CAST(ttl_credit_amount as int) as string) as ttl_credit_amount
        , COALESCE(counterparty_v_final_al, 'NA') as counterparty_v_final_al
        , COALESCE(counterparty_v_info_source, 'NA') AS counterparty_v_info_source
        , COALESCE(counterparty_v_resolution, 'NA') as counterparty_v_resolution
        -- [PROD] BUGFIX: Added grnlt and gcif to PARTITION BY (dev partitioned only by acct_number):
        --        ROW_NUMBER() OVER (PARTITION BY a.grnlt, a.gcif, COALESCE(a.acct_num, 'CUST') ORDER BY a.tot_cr_amt DESC) AS cr_amt_rnk (L148-151)
        , row_number() over(partition by acct_number ORDER BY ttl_credit_amount DESC) as rnk
    FROM dataiku_db.${projectKey}_counterparty_txn_acctlevel_match a -- [PROD] Replaced by CTE matched_suspc (no pipeline_run partition filter)
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) a
WHERE rnk <= 10                                                     -- [PROD] Replaced by CASE WHEN cr_amt_rnk <= 10 inside COLLECT_LIST (L176-183)
GROUP BY gcif, acct_number                                          -- [PROD] GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num (L187)
ORDER BY acct_number                                                -- [PROD] Removed unnecessary ORDER BY on final table output
;
