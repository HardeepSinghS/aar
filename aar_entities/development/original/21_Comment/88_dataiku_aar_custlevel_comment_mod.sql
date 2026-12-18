/*
Annotations:
file_name: "88_dataiku_aar_custlevel_comment_mod.sql"
file_type: "sql"
dataiku_zone: "Comment"
inputs:
  - "dataiku_db.cddc_aar_entities_br_acctlevel_comment"
  - "dataiku_db.cddc_aar_entities_whitelist_acctlevel_comment"
outputs:
  - "dataiku_db.cddc_aar_entities_custlevel_comment_mod"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/13_ent_cust_risk_prfl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
  (Mirrors my_eprd_tb_fcc_cdd.CUST_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1269-1336).
- Standalone intermediate table dataiku_db.cddc_aar_entities_custlevel_comment_mod is retired;
  this file is consolidated with files 87 and 89 into 13_ent_cust_risk_prfl.sql:
    * Inner subqueries (L36-145: combining whitelist_acctlevel_comment + br_acctlevel_comment,
      computing whitelist_ind and per-account TA_COMMENT_COMBINED) -> Pushed upstream into
      my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL (12_ent_acct_risk_prfl.sql), exposing
      eff_whitelst_ind and acct_ta_comt directly per account.
    * Outer customer-level aggregation (L13-35, L146-155) -> CTE acct_agg
      (13_ent_cust_risk_prfl.sql L22-66), reading directly from
      my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL WHERE cal_dt = '${business_date_key}'.
- Key additions in CTE acct_agg (per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_RISK_PRFL L1270-1317):
    * Added cal_dt, wrkf_id, cust_id, and cust_prod_hldng AS prod_hldng_type to SELECT & GROUP BY.
    * Added account-level business rule MAX() rollups: fl_br1_excs_anl_dep,
      fl_br2_acct_suspc_cntpty, fl_br3_acct_onln_gmbl, fl_br5_irreg_fgn_inwrd,
      fl_br6_pass_thru, fl_br7_acct_min_paidup, fl_br8_new_acct_excs_dep,
      fl_br9_excs_cdm_csh_dep, fl_br10_pass_thru_dly (13_ent_cust_risk_prfl.sql L47-55).
*/

-- [PROD -> CTE: acct_agg (13_ent_cust_risk_prfl.sql L22-66)]
-- [PROD] New grouping/profile columns added: cal_dt, wrkf_id, cust_id, cust_prod_hldng AS prod_hldng_type
--        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_RISK_PRFL Cols 1-7, L1270-1280).
-- [PROD] New account-level rule rollups added via MAX(...): fl_br1..fl_br10 (L47-55).
SELECT
    gcif
   , count(acct_num) as n_accts
   , SUM(CASE WHEN product_casa_category = 'CASA' THEN 1 ELSE 0 END) as n_casa_accts             -- [PROD] Column product_casa_category renamed to prod_hldng_type (L38)
   , SUM(CASE WHEN product_casa_category = 'Non CASA' THEN 1 ELSE 0 END) as n_non_casa_accts     -- [PROD] Uses prod_hldng_type = 'Non CASA' (L39)
   , SUM(CASE WHEN product_casa_category = 'Other products' THEN 1 ELSE 0 END) as n_other_products_accts -- [PROD] Uses prod_hldng_type = 'Other products'; aliased AS n_other_prod_accts (L40)
   , v_ucif_id                                                                                   -- [PROD] Renamed to ucif (BIGINT; per CUST_RISK_PRFL Col 3 UCIF, L1272)
   , v_regd_party_name                                                                           -- [PROD] Renamed to nm (per CUST_RISK_PRFL Col 8 NM, L1281)
   , incorp_dt_consolidated                                                                      -- [PROD] Renamed to incorp_dt (L32)
   , v_legal_structure
   , v_industry_desc
   , consolidated_ast                                                                            -- [PROD] Renamed to annual_sales_turnover (L35)
   , consolidated_paidup_capital                                                                 -- [PROD] Renamed to paidup_capital (L36)
   , review_period                                                                               -- [PROD] Renamed to rview_prd (per CUST_RISK_PRFL Col 6 RVIEW_PRD, L1275)
   -- [PROD] Uses pre-built acct_ta_comt from ENT_ACCT_RISK_PRFL and aliases to acct_ta_comt_cmbn (L56-59);
   --        customer-level red flag comments are later appended in final SELECT AS ta_comt_cmbn (L156-160).
   , CONCAT('**Current scope covers ONLY (1) CASA: Savings/Current accounts (2) FD accounts (3) Loans: Floor Stocking/Hire Purchase/Mortgage (4) Credit/Charge cards**\n', CONCAT_WS('\n', COLLECT_LIST(TA_COMMENT_COMBINED))) as TA_COMMENT_COMBINED
   , SUM(casa_rf_hit) as n_casa_rf_hit                                                           -- [PROD] Renamed to acct_casa_rf_hit (L41); total n_casa_rf_hit (incl. cust-level rules) computed in CTE scored (L145)
   , SUM(oos_rf_hit) as n_oos_rf_hit
   , SUM(oos_fd_rule_ind) as n_oos_fd_hit                                                        -- [PROD] Source column renamed: SUM(fl_oos_fd_dep) AS n_oos_fd_hit (L43)
   , SUM(oos_loan_rule_ind) as n_oos_loan_hit                                                    -- [PROD] Source & output renamed: SUM(fl_oos_suspc_ln_hp) AS n_oos_ln_hp_hit (L44)
   , SUM(oos_cc_rule_ind) as n_cc_hit                                                            -- [PROD] Source & output renamed: SUM(fl_oos_suspc_cc) AS n_oos_cc_hit (L45)
   , SUM(n_rf_hit) as n_rf_hit                                                                   -- [PROD] Dropped from acct_agg; recomputed in final SELECT (L152) as (s.n_casa_rf_hit + s.n_oos_rf_hit) AS n_rf_hit
   , SUM(whitelist_ind) as n_acct_whitelisted                                                    -- [PROD] Source column renamed: SUM(eff_whitelst_ind) AS n_acct_whitelisted (L46)
FROM
(
-- [PROD] Subquery sub_table retired here: per-account TA_COMMENT_COMBINED (renamed acct_ta_comt)
--        and effective whitelist flag (renamed eff_whitelst_ind) are computed upstream in
--        my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL (12_ent_acct_risk_prfl.sql), so CTE acct_agg
--        reads directly FROM my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL WHERE cal_dt = '${business_date_key}' (L60-61).
SELECT
    *
    , CASE
        WHEN (a.final_whitelist_comment IS NULL OR a.final_whitelist_comment = '')
            AND (a.normal_comment IS NULL OR a.normal_comment = '')
            AND (a.rf_comment IS NULL OR a.rf_comment = '')
            AND (oos_normal_comment IS NULL OR oos_normal_comment = '')
            AND (oos_rf_comment IS NULL OR oos_rf_comment='')
            THEN NULL
        ELSE
            CONCAT
            (
                acct_num
                , ':\n'
                , CASE WHEN (a.final_whitelist_comment IS NOT NULL AND TRIM(a.final_whitelist_comment) != '') THEN CONCAT('[CASA - WHITELIST]\n', a.final_whitelist_comment,'\n') ELSE '' END
                , CASE WHEN (a.rf_comment IS NOT NULL AND a.rf_comment != '') THEN CONCAT('[CASA - RED FLAG]\n', a.rf_comment,'\n') ELSE '' END
                , CASE WHEN (a.normal_comment IS NOT NULL AND a.normal_comment != '') THEN CONCAT('[CASA - NORMAL]\n', a.normal_comment,'\n') ELSE '' END
                , CASE WHEN (oos_normal_comment IS NOT NULL AND oos_normal_comment != '') THEN CONCAT('[Non CASA - NORMAL]\n', a.oos_normal_comment,'\n') ELSE '' END
                , CASE WHEN (oos_rf_comment IS NOT NULL AND oos_rf_comment != '') THEN CONCAT('[Non CASA - Require further review]\n', a.oos_rf_comment,'\n') ELSE '' END
            )
        END AS TA_COMMENT_COMBINED

FROM
(
        -- [PROD] Inner join between whitelist_acctlevel_comment and br_acctlevel_comment is retired;
        --        both datasets are unified in my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL (12_ent_acct_risk_prfl.sql).
        SELECT
            a.acct_num
            , a.product_casa_category
            , a.gcif
            , a.v_ucif_id
            , a.v_regd_party_name
            , a.incorp_dt_consolidated
            , a.v_legal_structure
            , a.v_industry_desc
            , a.consolidated_ast
            , a.consolidated_paidup_capital
            , CONCAT(a.review_period_start_dt, ' - ', a.review_period_end_dt) as review_period
            , a.final_whitelist_comment
            , b.normal_comment
            , b.rf_comment
            , b.casa_rf_hit
            , b.oos_normal_comment
            , b.oos_rf_comment
            , b.oos_fd_rule_ind
            , b.oos_loan_rule_ind
            , b.oos_cc_rule_ind
            , b.oos_rf_hit
            , b.n_rf_hit
            -- [PROD] Moved upstream to ENT_ACCT_RISK_PRFL as eff_whitelst_ind (TINYINT).
            , CASE
                 WHEN (final_whitelist_comment!='') AND casa_rf_hit < 1
                     THEN 1
                 ELSE 0
              END AS whitelist_ind
        FROM
        (
            SELECT
                gcif
                , v_ucif_id
                , review_period_start_dt
                , review_period_end_dt
                , v_regd_party_name
                , incorp_dt_consolidated
                , v_legal_structure
                , v_industry_desc
                , consolidated_ast
                , consolidated_paidup_capital
                , CONCAT(review_period_start_dt, ' - ', review_period_end_dt)                    -- [PROD] Unused unnamed expression in dev; removed
                , product_casa_category
                , acct_num
                , final_whitelist_comment
            -- [PROD] Retired Dataiku table; replaced by my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL WHERE cal_dt = '${business_date_key}'
            FROM dataiku_db.${projectKey}_whitelist_acctlevel_comment a
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'

        ) a

        LEFT JOIN

        (
            SELECT
                gcif
                , v_ucif_id
                , v_regd_party_name
                , incorp_dt_consolidated
                , v_legal_structure
                , v_industry_desc
                , consolidated_ast
                , CONCAT(review_period_start_dt, ' - ', review_period_end_dt)                    -- [PROD] Unused unnamed expression in dev; removed
                , acct_num
                , normal_comment
                , rf_comment
                , casa_rf_hit
                , oos_normal_comment
                , oos_rf_comment
                , oos_fd_rule_ind
                , oos_loan_rule_ind
                , oos_cc_rule_ind
                , oos_rf_hit
                , n_rf_hit
            -- [PROD] Retired Dataiku table; replaced by my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL WHERE cal_dt = '${business_date_key}'
            FROM dataiku_db.${projectKey}_br_acctlevel_comment b
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'


        ) b
        -- [PROD] Account-only join retired (avoids potential cross-customer collision on acct_num alone);
        --        unified per account in ENT_ACCT_RISK_PRFL.
        on a.acct_num = b.acct_num
    ) a
) sub_table
-- [PROD] GROUP BY expanded in CTE acct_agg (13_ent_cust_risk_prfl.sql L62-65) to:
--        cal_dt, gcif, ucif, wrkf_id, cust_id, rview_prd, cust_prod_hldng,
--        nm, incorp_dt, v_legal_structure, v_industry_desc,
--        annual_sales_turnover, paidup_capital
GROUP  BY
    gcif
    , v_ucif_id
    , v_regd_party_name
    , incorp_dt_consolidated
    , v_legal_structure
    , v_industry_desc
    , consolidated_ast
    , consolidated_paidup_capital
    , review_period
