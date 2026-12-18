/*
Annotations:
file_name: "39_dataiku_aar_counterparty_custlevel_writeup.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "dataiku_db.cddc_aar_entities_counterparty_txn_custlevel_match"
outputs:
  - "dataiku_db.cddc_aar_entities_counterparty_custlevel_writeup"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone writeup table dataiku_db.cddc_aar_entities_counterparty_custlevel_writeup is retired;
  consolidated with files 37, 38, and 40 (dead) into the unified Final SELECT of
  02_ent_br2_suspc_cntpty.sql:
    1. Inner ROW_NUMBER() ranking -> CTE matched_suspc (L148-151)
    2. Outer top-10 COLLECT_LIST  -> Final SELECT (L168-187), grnlt = 'CUSTOMER' rows
- Key logic & structural improvements:
    * Adopts this file's FORMAT_NUMBER(..., 0) formatting and COALESCE(..., 'NA') standard across
      BOTH ACCOUNT and CUSTOMER granularities in prod (resolving the mismatch with file 37).
    * Conditional top-10 collection: Replaces WHERE rnk <= 10 with COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10
      THEN ... END) (L176-183) so tot_suspc_cntpty (COUNT(DISTINCT matched_cntpty_gcif), L175) and
      cntpty_industry_desc_list (L184) are computed across ALL matched counterparties in the same pass.
    * Drops constant suspicious_counterparty_custlevel_red_flag from GROUP BY and emits
      CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty (L185).
    * Adds standard keys cal_dt, grnlt ('CUSTOMER'), ucif, wrkf_id, acct_num (NULL) and removes ORDER BY gcif.
*/

-- [PROD -> Final SELECT (02_ent_br2_suspc_cntpty.sql L168-187), grnlt = 'CUSTOMER' rows]
-- [PROD] Also emits cal_dt, grnlt ('CUSTOMER'), ucif, wrkf_id, acct_num (NULL),
--        tot_suspc_cntpty (L175), and cntpty_industry_desc_list (L184).
SELECT
    gcif
    , suspicious_counterparty_custlevel_red_flag                    -- [PROD] Replaced by CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty (L185; removed from GROUP BY)
    -- [PROD] All 8 top-10 lists use conditional COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN ... END) (L176-183)
    --        so non-top-10 rows remain available for COUNT(DISTINCT matched_cntpty_gcif) and cntpty_industry_desc_list.
    , COLLECT_LIST(counterparty_name_cleaned) as counterparty_name_cleaned_list -- [PROD] Renamed to top10_cntpty_nm_list (L176)
    , COLLECT_LIST(ttl_debit_count) as ttl_debit_count_list         -- [PROD] Renamed to top10_dr_cnt_list (L177, FORMAT_NUMBER(tot_dr_cnt, 0))
    , COLLECT_LIST(ttl_debit_amount) as ttl_debit_amount_list       -- [PROD] Renamed to top10_dr_amt_list (L178, FORMAT_NUMBER(tot_dr_amt, 0))
    , COLLECT_LIST(ttl_credit_count) as ttl_credit_count_list       -- [PROD] Renamed to top10_cr_cnt_list (L179, FORMAT_NUMBER(tot_cr_cnt, 0))
    , COLLECT_LIST(ttl_credit_amount) as ttl_credit_amount_list     -- [PROD] Renamed to top10_cr_amt_list (L180, FORMAT_NUMBER(tot_cr_amt, 0))
    , COLLECT_LIST(counterparty_v_final_al) as counterparty_v_final_al_list         -- [PROD] Renamed to top10_v_final_al_list (L181)
    , COLLECT_LIST(counterparty_v_info_source) as counterparty_v_info_source_list   -- [PROD] Renamed to top10_v_info_src_list (L182)
    , COLLECT_LIST(counterparty_v_resolution) as counterparty_v_resolution_list     -- [PROD] Renamed to top10_v_rsltn_list (L183)
FROM
(
    -- [PROD -> CTE: matched_suspc (02_ent_br2_suspc_cntpty.sql L129-166)]
    SELECT
        gcif
        , suspicious_counterparty_custlevel_red_flag                -- [PROD] Constant 1 (all rows in matched_suspc are flagged); emitted in final SELECT as CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty
        , counterparty_name_cleaned                                 -- [PROD] cntpty_nm_cleaned
        -- [PROD] FORMAT_NUMBER(..., 0) and COALESCE(..., 'NA') moved inline into final SELECT COLLECT_LIST expressions (L177-183)
        --        and standardized across both ACCOUNT and CUSTOMER granularities.
        , FORMAT_NUMBER(`ttl_debit_count`, 0) AS ttl_debit_count
        , FORMAT_NUMBER(`ttl_debit_amount`, 0) AS ttl_debit_amount
        , FORMAT_NUMBER(`ttl_credit_count`, 0) AS ttl_credit_count
        , FORMAT_NUMBER(`ttl_credit_amount`, 0) AS ttl_credit_amount
        , COALESCE(`counterparty_v_final_al`, 'NA') as counterparty_v_final_al
        , COALESCE(`counterparty_v_info_source`, 'NA') as counterparty_v_info_source
        , COALESCE(`counterparty_v_resolution`, 'NA') as counterparty_v_resolution
        -- [PROD] Unified across granularities in matched_suspc (L148-151):
        --        ROW_NUMBER() OVER (PARTITION BY a.grnlt, a.gcif, COALESCE(a.acct_num, 'CUST') ORDER BY a.tot_cr_amt DESC) AS cr_amt_rnk
        , ROW_NUMBER() OVER(PARTITION BY gcif ORDER BY ttl_credit_amount DESC) as rnk
    FROM dataiku_db.${projectKey}_counterparty_txn_custlevel_match a -- [PROD] Replaced by CTE matched_suspc (no pipeline_run partition filter)
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) a
where rnk <=10                                                      -- [PROD] Replaced by CASE WHEN cr_amt_rnk <= 10 inside COLLECT_LIST (L176-183)
GROUP BY
    gcif                                                            -- [PROD] GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num (L187)
    , suspicious_counterparty_custlevel_red_flag                    -- [PROD] Removed constant flag from GROUP BY
ORDER BY gcif                                                       -- [PROD] Removed unnecessary ORDER BY on final table output
;
