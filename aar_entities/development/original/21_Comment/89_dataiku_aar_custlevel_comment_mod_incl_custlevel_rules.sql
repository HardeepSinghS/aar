/*
Annotations:
file_name: "89_dataiku_aar_custlevel_comment_mod_incl_custlevel_rules.sql"
file_type: "sql"
dataiku_zone: "Comment"
inputs:
  - "dataiku_db.cddc_aar_entities_custlevel_comment_mod"
  - "dataiku_db.cddc_aar_entities_counterparty_custlevel_writeup"
  - "dataiku_db.cddc_aar_entities_single_cp_excessive_txn_ind_custlevel"
  - "dataiku_db.cddc_aar_entities_outdated_cust_info_ind_custlevel"
  - "dataiku_db.cddc_aar_entities_cust_product_holding_info_review_entity"
  - "dataiku_db.cddc_aar_entities_suspicious_txn_desc_ind_custlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_custlevel_comment_mod_incl_custlevel_rules"
  - "SELECT"
  - "a.gcif"
  - ", a.v_ucif_id"
  - ", product_holding.customer_product_holding"
  - ", a.v_regd_party_name"
  - ", a.review_period"
  - ", a.n_accts"
  - ", n_casa_accts"
  - ", a.incorp_dt_consolidated"
  - ", a.v_legal_structure"
  - ", v_industry_desc"
  - ", a.consolidated_ast"
  - "-- , a.ta_comment_combined"
  - ", b.suspicious_counterparty_custlevel_red_flag as rule2_custlevel_ind"
  - ", rule2_custlevel_rf_comment"
  - ", c.suspicious_desc_txn_custlevel_red_flag as rule3_custlevel_ind"
  - ", rule3_custlevel_rf_comment"
  - ", d.id_expiry_date_custlevel_red_flag as rule4_custlevel_ind"
  - ", rule4_custlevel_rf_comment"
  - ", excessive_txn_single_cp_custlevel_red_flag as rule7_custlevel_ind"
  - ", rule7_custlevel_rf_comment"
  - ", CONCAT"
  - "("
  - "CASE WHEN rule2_custlevel_rf_comment is not null then CONCAT(rule2_custlevel_rf_comment, '\\n') ELSE '' END"
  - ", CASE WHEN rule3_custlevel_rf_comment is not null then CONCAT(rule3_custlevel_rf_comment, '\\n') ELSE '' END"
  - ", CASE WHEN rule4_custlevel_rf_comment is not null then CONCAT(rule4_custlevel_rf_comment, '\\n') ELSE '' END"
  - ", CASE WHEN rule7_custlevel_rf_comment is not null then CONCAT(rule7_custlevel_rf_comment, '\\n') ELSE '' END"
  - ") as custlevel_comment"
  - ", CONCAT"
  - "("
  - "CASE WHEN ta_comment_combined is not null THEN ta_comment_combined ELSE null END"
  - ", CASE WHEN (rule2_custlevel_rf_comment is not null OR rule3_custlevel_rf_comment is not null OR rule4_custlevel_rf_comment IS NOT NULL OR rule7_custlevel_rf_comment IS NOT NULL) THEN '[CUSTOMER LEVEL RED FLAG]\\n' ELSE '' END"
  - ", CASE WHEN rule2_custlevel_rf_comment is not null then CONCAT(rule2_custlevel_rf_comment, '\\n') ELSE '' END"
  - ", CASE WHEN rule3_custlevel_rf_comment is not null then CONCAT(rule3_custlevel_rf_comment, '\\n') ELSE '' END"
  - ", CASE WHEN rule4_custlevel_rf_comment is not null then CONCAT(rule4_custlevel_rf_comment, '\\n') ELSE '' END"
  - ", CASE WHEN rule7_custlevel_rf_comment is not null then CONCAT(rule7_custlevel_rf_comment, '\\n') ELSE '' END"
  - ") as ta_comment_combined"
  - ", n_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0)  + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) as n_rf_hit"
  - ", n_acct_whitelisted"
  - ", CASE"
  - "-- No cASA & No oos accounts"
  - "WHEN customer_product_holding not like '%CASA%' AND (customer_product_holding not like '%term%' AND customer_product_holding NOT LIKE '%HP%' AND customer_product_holding NOT LIKE '%credit%')"
  - "THEN CONCAT(customer_product_holding, ': no CASA accounts - no OOS accounts')"
  - "-- OOS only"
  - "WHEN customer_product_holding not like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_oos_fd_hit =0"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit >=1)"
  - "THEN CONCAT(customer_product_holding, ': no CASA accounts - OOS require further review')"
  - "WHEN customer_product_holding not like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_oos_fd_hit >=1"
  - "AND (n_oos_loan_hit =0 AND n_cc_hit =0)"
  - "THEN CONCAT(customer_product_holding, ': no CASA accounts - Further review required for FD')"
  - "WHEN customer_product_holding not like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_oos_fd_hit >=1"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit>=1)"
  - "THEN CONCAT(customer_product_holding, ': no CASA accounts - OOS require further review - FD require further review')"
  - "WHEN customer_product_holding not like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_oos_rf_hit = 0"
  - "THEN CONCAT(customer_product_holding, ': no CASA accounts - non-suspicious OOS')"
  - "-- CASA only"
  - "WHEN"
  - "(customer_product_holding = 'CASA' OR customer_product_holding = 'CASA and other products')"
  - "AND n_acct_whitelisted = n_casa_accts"
  - "THEN CONCAT(customer_product_holding, ': CASA profile whitelisted')"
  - "WHEN (customer_product_holding = 'CASA' OR customer_product_holding = 'CASA and other products')"
  - "AND (n_casa_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) >=1)"
  - "THEN CONCAT(customer_product_holding , ': Suspicious CASA profile')"
  - "WHEN (customer_product_holding = 'CASA' OR customer_product_holding = 'CASA and other products')"
  - "AND (COALESCE(n_casa_rf_hit + suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) = 0)"
  - "THEN CONCAT(customer_product_holding , ': Non-suspicious CASA profile')"
  - "-- CASA + OOS holding / other holding"
  - "-- CASA whitelist"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_acct_whitelisted = n_casa_accts"
  - "AND n_oos_fd_hit =0"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit >=1)"
  - "THEN CONCAT(customer_product_holding, ': CASA profile whitelised - OOS require further review ')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_acct_whitelisted = n_casa_accts"
  - "AND n_oos_fd_hit >=1"
  - "AND (n_oos_loan_hit =0 AND n_cc_hit =0)"
  - "THEN CONCAT(customer_product_holding, ': CASA profile whitelised - FD require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_acct_whitelisted = n_casa_accts"
  - "AND n_oos_fd_hit >=1"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit>=1)"
  - "THEN CONCAT(customer_product_holding, ': CASA profile whitelised - OOS require further review - FD require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND n_acct_whitelisted = n_casa_accts"
  - "AND n_oos_rf_hit = 0"
  - "THEN CONCAT(customer_product_holding, ': CASA profile whitelised - non-suspicious OOS')"
  - "-- CASA suspicious"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND (n_casa_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) >=1)"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit >=1)"
  - "AND n_oos_fd_hit = 0"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit >=1)"
  - "THEN CONCAT(customer_product_holding, ': Suspicious CASA profile - OOS require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND (n_casa_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) >=1)"
  - "AND n_oos_fd_hit >= 1"
  - "AND (n_oos_loan_hit =0 AND n_cc_hit =0)"
  - "THEN CONCAT(customer_product_holding, ': Suspicious CASA profile - FD require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND (n_casa_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) >=1)"
  - "AND n_oos_fd_hit >= 1"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit>=1)"
  - "THEN CONCAT(customer_product_holding, ': Suspicious CASA profile - OOS require further review - FD require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND (n_casa_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) >=1)"
  - "AND  n_oos_rf_hit = 0"
  - "THEN CONCAT(customer_product_holding, ': Suspicious CASA profile - non-suspicious OOS')"
  - "-- CASA non suspicious"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND COALESCE(n_casa_rf_hit + suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) = 0"
  - "AND n_oos_fd_hit = 0"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit >=1)"
  - "THEN CONCAT(customer_product_holding, ': Non-suspicious CASA profile - OOS require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND COALESCE(n_casa_rf_hit + suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) = 0"
  - "AND n_oos_fd_hit >= 1"
  - "AND (n_oos_loan_hit =0 AND n_cc_hit =0)"
  - "THEN CONCAT(customer_product_holding, ': Non-suspicious CASA profile - FD require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND COALESCE(n_casa_rf_hit + suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) = 0"
  - "AND n_oos_fd_hit >= 1"
  - "AND (n_oos_loan_hit >=1 OR n_cc_hit>=1)"
  - "THEN CONCAT(customer_product_holding, ': Non-suspicious CASA profile - OOS require further review - FD require further review')"
  - "WHEN"
  - "customer_product_holding like '%CASA%'"
  - "AND (customer_product_holding like '%term%' OR customer_product_holding LIKE '%HP%' OR customer_product_holding LIKE '%credit%')"
  - "AND COALESCE(n_casa_rf_hit + suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0) + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) = 0"
  - "AND  n_oos_rf_hit = 0"
  - "THEN CONCAT(customer_product_holding, ': Non-suspicious CASA profile - non-suspicious OOS')"
  - "ELSE null"
  - "END AS conclusion"
  - "FROM"
  - "("
  - "SELECT *"
  - "FROM dataiku_db.${projectKey}_custlevel_comment_mod"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") a"
  - "LEFT JOIN"
  - "("
  - "SELECT *"
  - "FROM dataiku_db.${projectKey}_cust_product_holding_info_review_entity a"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") product_holding"
  - "ON CAST(a.gcif as int) = CAST(product_holding.gcif as int)"
  - "-- CUSTLEVEL rules"
  - "LEFT JOIN"
  - "("
  - "SELECT *"
  - ", CASE"
  - "WHEN `suspicious_counterparty_custlevel_red_flag` = 1"
  - "THEN CONCAT("
  - "'[Suspicious Counterparty] Top 10 counterparty based on total credit amount, [',"
  - "concat_ws(',', counterparty_name_cleaned_list),"
  - "'] recorded [', concat_ws(', ', ttl_debit_count_list),"
  - "'] debit transactions amounting [RM', concat_ws(', RM', ttl_debit_amount_list),"
  - "'] and [', concat_ws(', ', ttl_credit_count_list),"
  - "'] credit transactions amounting [RM', concat_ws(', RM', ttl_credit_amount_list),"
  - "']. v_final_al label: [ '"
  - ", concat_ws(', ', counterparty_v_final_al_list), '], v_info_source_label: ['"
  - ", concat_ws(', ', counterparty_v_info_source_list), '], v_resolution_label: [ '"
  - ", concat_ws(', ', counterparty_v_resolution_list)"
  - ", '] — ABNORMAL.')"
  - "ELSE null"
  - "END AS rule2_custlevel_rf_comment"
  - "FROM dataiku_db.${projectKey}_counterparty_custlevel_writeup"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") b"
  - "ON CAST(a.gcif as int) = CAST(b.gcif as int)"
  - "LEFT JOIN"
  - "("
  - "SELECT"
  - "*"
  - ", CASE"
  - "WHEN suspicious_desc_txn_custlevel_red_flag = 1"
  - "THEN CONCAT"
  - "("
  - "'[Gambling / Illegal Deposit Taking Indicator] Small deposits below RM100 totalled '"
  - ", n_suspicious_desc_deposits"
  - ", ' transactions with odd narrations ['"
  - ", concat_ws(', ', suspicious_odd_narration)"
  - ", '] — ABNORMAL.'"
  - ")"
  - "ELSE null"
  - "END AS rule3_custlevel_rf_comment"
  - "FROM dataiku_db.${projectKey}_suspicious_txn_desc_ind_custlevel"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") c"
  - "ON CAST(a.gcif as int) = CAST(c.gcif as int)"
  - "LEFT JOIN"
  - "("
  - "SELECT"
  - "*"
  - ", CASE"
  - "WHEN id_expiry_date_custlevel_red_flag = 1 OR status_custlevel_red_flag"
  - "THEN CONCAT"
  - "("
  - "'[Outdated Customer Information] The customer status is '"
  - ", status"
  - ", '. If applicable, expiry date is '"
  - ", id_expiry_dt"
  - ", '. — ABNORMAL. '"
  - ")"
  - "ELSE null"
  - "END AS rule4_custlevel_rf_comment"
  - "FROM dataiku_db.${projectKey}_outdated_cust_info_ind_custlevel"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") d"
  - "ON CAST(a.gcif as int) = CAST(d.gcif as int)"
  - "LEFT JOIN"
  - "("
  - "SELECT"
  - "*"
  - ", CASE"
  - "WHEN excessive_txn_single_cp_custlevel_red_flag = 1"
  - "THEN CONCAT"
  - "("
  - "'[Minimal Paid-Up Capital with Single CP] The paid-up capital is RM'"
  - ", FORMAT_NUMBER(COALESCE(consolidated_paidup_capital, 0), 2)"
  - ", ', which is below RM 100. The company is controlled by a single connected party and was newly incorporated within one year from the review period. Total clean deposits amount to RM'"
  - ", FORMAT_NUMBER(COALESCE(ttl_credit_amt, 0), 2)"
  - ", ' and total withdrawals amount to RM'"
  - ", FORMAT_NUMBER(COALESCE(ttl_debit_amt, 0), 2)"
  - ", ', with either one exceeding RM100,000 — ABNORMAL.'"
  - ")"
  - "ELSE NULL"
  - "END AS rule7_custlevel_rf_comment"
  - "FROM dataiku_db.${projectKey}_single_cp_excessive_txn_ind_custlevel"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") e"
  - "ON CAST(a.gcif as int) = CAST(e.gcif as int)"
  - ";"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/13_ent_cust_risk_prfl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
  (Mirrors my_eprd_tb_fcc_cdd.CUST_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1269-1336).
- Standalone intermediate table dataiku_db.cddc_aar_entities_custlevel_comment_mod_incl_custlevel_rules
  is retired; this file is consolidated with files 87 and 88 into 13_ent_cust_risk_prfl.sql:
    * Subquery a (custlevel_comment_mod)   -> Replaced by CTE acct_agg (L22-66, from ENT_ACCT_RISK_PRFL)
                                              + CTE cust_anl_dep (L69-79, from ENT_DV_TXN_DTL, replacing file 87).
    * Subquery product_holding             -> Retired; cust_prod_hldng AS prod_hldng_type is already
                                              carried on ENT_ACCT_RISK_PRFL and grouped in CTE acct_agg (L30).
    * Subqueries b, c, d, e (BR2/3/4/7)    -> Direct LEFT JOINs in CTE cust_rules_joined (L81-139) to
                                              ENT_BR2_SUSPC_CNTPTY (grnlt='CUSTOMER'),
                                              ENT_BR3_ONLN_GMBL (grnlt='CUSTOMER'),
                                              ENT_BR4_OUTDT_CUST_INFO, and
                                              ENT_BR7_MIN_PAIDUP_SINGLE_CP (grnlt='CUSTOMER'),
                                              joined on BIGINT ucif (replacing CAST(gcif AS INT)) and
                                              filtered by cal_dt = '${business_date_key}'.
    * Customer-level hit counts & comment  -> CTE scored (L141-148).
    * Outer SELECT (n_rf_hit, ta_comt_cmbn,-> Final SELECT (L150-190), plus new cust_whitelst_ind (TINYINT)
      conclusion)                             mirroring CUST_RISK_PRFL Col 17 CUST_WHITELST_IND (L1290).
- Key bugfixes in prod:
    1. BR4 indicator & counts (L87-88, L144-145): Dev only counted id_expiry_date_custlevel_red_flag
       and omitted status_custlevel_red_flag from rule4_custlevel_ind / n_casa_custlevel_rf_hit /
       n_casa_rf_hit / n_rf_hit; prod uses unified fl_br4_outdt_cust_info (includes BOTH status & expiry).
    2. BR4 comment NULL-safety (L112-115): Prod wraps status and expiry_dt in COALESCE(..., 'NA') so
       CONCAT does not return NULL when either field is NULL.
    3. ta_comment_combined NULL-safety (L156-160): Dev CONCAT(CASE WHEN ta_comment_combined IS NOT NULL
       THEN ta_comment_combined ELSE NULL END, ...) wiped out customer-level red flags whenever
       acct-level comment was NULL; prod uses COALESCE(s.acct_ta_comt_cmbn, '') and prepends '\n'.
    4. Conclusion fallback (L188): Added ELSE CONCAT(s.prod_hldng_type, ': Not applicable').
*/

-- [PROD -> CTE: scored (13_ent_cust_risk_prfl.sql L141-148) + Final SELECT (L150-190)]
-- [PROD] Also passes through cal_dt, wrkf_id, cust_id, tot_anl_dep_amt (from CTE cust_anl_dep),
--        account-level rule rollups (fl_br1..fl_br10), and new cust_whitelst_ind (TINYINT, L153-155;
--        mirrors AAR_INDIVIDUAL_FULL_2.0-reviewed.csv CUST_RISK_PRFL Col 17 CUST_WHITELST_IND, L1290).
SELECT
    gcif
    , v_ucif_id                                                                   -- [PROD] Renamed to ucif (BIGINT; CUST_RISK_PRFL Col 3 UCIF, L1272)
    , customer_product_holding                                                    -- [PROD] Renamed to prod_hldng_type (from ENT_ACCT_RISK_PRFL.cust_prod_hldng, L30)
    , v_regd_party_name                                                           -- [PROD] Renamed to nm (CUST_RISK_PRFL Col 8 NM, L1281)
    , review_period                                                               -- [PROD] Renamed to rview_prd (CUST_RISK_PRFL Col 6 RVIEW_PRD, L1275)
    , n_accts
    , n_casa_accts
    , n_non_casa_accts
    , n_other_products_accts                                                      -- [PROD] Renamed to n_other_prod_accts (L40)
    , incorp_dt_consolidated                                                      -- [PROD] Renamed to incorp_dt (L32)
    , v_legal_structure
    , v_industry_desc
    , consolidated_ast                                                            -- [PROD] Renamed to annual_sales_turnover (L35)
    , consolidated_paidup_capital                                                 -- [PROD] Renamed to paidup_capital (L36)
    , rule2_custlevel_ind                                                         -- [PROD] Renamed to fl_br2_cust_suspc_cntpty (TINYINT, COALESCEd to 0, L85)
    , rule2_custlevel_rf_comment                                                  -- [PROD] Renamed to br2_cust_comt (L103)
    , rule3_custlevel_ind                                                         -- [PROD] Renamed to fl_br3_cust_onln_gmbl (TINYINT, COALESCEd to 0, L86)
    , rule3_custlevel_rf_comment                                                  -- [PROD] Renamed to br3_cust_comt (L110)
    , rule4_custlevel_ind                                                         -- [PROD] Renamed to fl_br4_outdt_cust_info (TINYINT, COALESCEd to 0; bugfix: includes BOTH status & expiry, L87-88)
    , rule4_custlevel_rf_comment                                                  -- [PROD] Renamed to br4_cust_comt (L116)
    , rule7_custlevel_ind                                                         -- [PROD] Renamed to fl_br7_cust_min_paidup (TINYINT, COALESCEd to 0, L89)
    , rule7_custlevel_rf_comment                                                  -- [PROD] Renamed to br7_cust_comt (L127)
    -- [PROD -> CTE scored (L146)]: Simplified & renamed to cust_rf_comt via
    --        CONCAT_WS('\n', br2_cust_comt, br3_cust_comt, br4_cust_comt, br7_cust_comt)
    ,  CONCAT
    (
        CASE WHEN rule2_custlevel_rf_comment is not null then CONCAT(rule2_custlevel_rf_comment, '\n') ELSE '' END
        , CASE WHEN rule3_custlevel_rf_comment is not null then CONCAT(rule3_custlevel_rf_comment, '\n') ELSE '' END
        , CASE WHEN rule4_custlevel_rf_comment is not null then CONCAT(rule4_custlevel_rf_comment, '\n') ELSE '' END
        , CASE WHEN rule7_custlevel_rf_comment is not null then CONCAT(rule7_custlevel_rf_comment, '\n') ELSE '' END
    ) as custlevel_comment
    -- [PROD -> Final SELECT (L156-160)]: Renamed to ta_comt_cmbn (mirrors AAR_CUST_REVIEW_SUMMARY Col 4 TA_COMT_CMBN, L1632).
    --        Bugfix: Dev ELSE null inside CONCAT() nullified the entire comment when ta_comment_combined was NULL;
    --        prod uses CASE WHEN NULLIF(TRIM(s.cust_rf_comt), '') IS NOT NULL
    --        THEN CONCAT(COALESCE(s.acct_ta_comt_cmbn, ''), '\n[CASA - CUSTOMER LEVEL RED FLAG]\n', s.cust_rf_comt)
    --        ELSE s.acct_ta_comt_cmbn END.
    , CONCAT
    (
        CASE WHEN ta_comment_combined is not null THEN ta_comment_combined ELSE null END
        , CASE WHEN (rule2_custlevel_rf_comment is not null OR rule3_custlevel_rf_comment is not null OR rule4_custlevel_rf_comment IS NOT NULL OR rule7_custlevel_rf_comment IS NOT NULL) THEN '[CASA - CUSTOMER LEVEL RED FLAG]\n' ELSE '' END
        , CASE WHEN rule2_custlevel_rf_comment is not null then CONCAT(rule2_custlevel_rf_comment, '\n') ELSE '' END
        , CASE WHEN rule3_custlevel_rf_comment is not null then CONCAT(rule3_custlevel_rf_comment, '\n') ELSE '' END
        , CASE WHEN rule4_custlevel_rf_comment is not null then CONCAT(rule4_custlevel_rf_comment, '\n') ELSE '' END
        , CASE WHEN rule7_custlevel_rf_comment is not null then CONCAT(rule7_custlevel_rf_comment, '\n') ELSE '' END
    ) as ta_comment_combined

    , n_casa_custlevel_rf_hit                                                     -- [PROD] Renamed to n_casa_cust_rf_hit (CTE scored L144)
    , n_casa_rf_hit                                                               -- [PROD] Computed in CTE scored (L145)
    , n_oos_rf_hit
    , n_oos_fd_hit
    , n_oos_loan_hit                                                              -- [PROD] Renamed to n_oos_ln_hp_hit (L44)
    , n_cc_hit                                                                    -- [PROD] Renamed to n_oos_cc_hit (L45)
    , n_rf_hit                                                                    -- [PROD] Recomputed in Final SELECT (L152) as (s.n_casa_rf_hit + s.n_oos_rf_hit) AS n_rf_hit
    , n_acct_whitelisted
    -- [PROD -> Final SELECT (L161-189)]: Renamed to cncld (mirrors AAR_CUST_REVIEW_SUMMARY Col 6 CNCLD, L1634).
    --        Uses s.prod_hldng_type (replacing customer_product_holding), s.n_other_prod_accts (replacing n_other_products_accts),
    --        and adds explicit fallback ELSE CONCAT(s.prod_hldng_type, ': Not applicable') (L188).
    , CASE

        WHEN n_Casa_accts >= 1

        AND n_acct_whitelisted = n_casa_accts
        AND n_non_casa_accts = 0
        AND n_casa_rf_hit = 0
            THEN CONCAT(customer_product_holding, ': CASA profile whitelisted')

        WHEN n_Casa_accts >= 1
        AND  n_non_casa_accts = 0
        AND n_casa_rf_hit = 0
            THEN CONCAT(customer_product_holding , ': CASA Non-Suspicious')

        WHEN n_Casa_accts >= 1
        AND  n_non_casa_accts = 0
        AND n_casa_rf_hit >=1
            THEN CONCAT(customer_product_holding , ': CASA Suspicious')

        WHEN n_Casa_accts = 0
        AND n_non_casa_accts >= 1
        AND n_oos_rf_hit >=1
             THEN CONCAT(customer_product_holding, ': Non CASA Require Further Review')

        WHEN n_Casa_accts = 0
        AND n_non_casa_accts >=1
        AND n_oos_rf_hit = 0
             THEN CONCAT(customer_product_holding, ': Non CASA No Anomalies Detected')

         WHEN n_Casa_accts >= 1
         AND n_non_casa_accts >= 1
         AND n_acct_whitelisted = n_casa_accts
         AND n_casa_rf_hit = 0
         AND n_oos_rf_hit = 0
             THEN CONCAT(customer_product_holding, ': CASA profile whitelisted ; Non CASA No Anomalies Detected')

         WHEN n_Casa_accts >= 1
         AND n_non_casa_accts >= 1
         AND n_acct_whitelisted = n_casa_accts
         AND n_casa_rf_hit = 0
         AND n_oos_rf_hit >= 1
             THEN CONCAT(customer_product_holding, ': CASA profile whitelisted ; Non CASA Require Further Review')

        WHEN n_Casa_accts >= 1
        AND n_casa_rf_hit = 0
        AND n_non_casa_accts >= 1
        AND n_oos_rf_hit = 0
            THEN CONCAT(customer_product_holding, ': CASA Non-Suspicious ; Non CASA No Anomalies Detected')

        WHEN n_Casa_accts >= 1
        AND n_casa_rf_hit = 0
        AND n_non_casa_accts >=1
        AND n_oos_rf_hit >=1
            THEN CONCAT(customer_product_holding, ': CASA Non-Suspicious ; Non CASA Require Further Review')

        WHEN n_Casa_accts >= 1
        AND n_casa_rf_hit >=1
        AND n_non_casa_accts >=1
        AND n_oos_rf_hit = 0
             THEN CONCAT(customer_product_holding, ': CASA Suspicious ; Non CASA No Anomalies Detected')

        WHEN n_Casa_accts >= 1
        AND n_casa_rf_hit >=1
        AND n_non_casa_accts >=1
        AND n_oos_rf_hit >= 1
             THEN CONCAT(customer_product_holding, ': CASA Suspicious ; Non CASA Require Further Review')

         WHEN n_accts>=1
         AND n_other_products_accts = n_accts
         THEN CONCAT(customer_product_holding, ': Product with no balances')

         WHEN n_accts = 0
         THEN customer_product_holding
     -- [PROD] Added ELSE CONCAT(s.prod_hldng_type, ': Not applicable') (L188; dev returned NULL here).
     END AS conclusion
FROM
(
    -- [PROD -> CTE: cust_rules_joined (13_ent_cust_risk_prfl.sql L81-139) + CTE: scored (L141-148)]
    SELECT
        a.gcif
        , a.v_ucif_id
        , a.v_regd_party_name
        , review_period
        , product_holding.customer_product_holding
        , a.n_accts
        , a.n_casa_accts
        , a.n_non_casa_accts
        , a.n_other_products_accts
        , a.incorp_dt_consolidated
        , a.v_legal_structure
        , a.v_industry_desc
        , a.consolidated_ast
        , a.consolidated_paidup_capital
        , a.ta_comment_combined
        , b.suspicious_counterparty_custlevel_red_flag as rule2_custlevel_ind     -- [PROD] COALESCE(br2c.fl_br2_suspc_cntpty, CAST(0 AS TINYINT)) AS fl_br2_cust_suspc_cntpty (L85)
        , rule2_custlevel_rf_comment
        , c.suspicious_desc_txn_custlevel_red_flag as rule3_custlevel_ind         -- [PROD] COALESCE(br3c.fl_br3_onln_gmbl, CAST(0 AS TINYINT)) AS fl_br3_cust_onln_gmbl (L86)
        , rule3_custlevel_rf_comment
        -- [PROD] Bugfix (L87-88): Dev only projected id_expiry_date_custlevel_red_flag and omitted status_custlevel_red_flag;
        --        prod uses unified COALESCE(br4c.fl_br4_outdt_cust_info, CAST(0 AS TINYINT)) AS fl_br4_outdt_cust_info.
        , d.id_expiry_date_custlevel_red_flag as rule4_custlevel_ind
        , rule4_custlevel_rf_comment
        , excessive_txn_single_cp_custlevel_red_flag as rule7_custlevel_ind       -- [PROD] COALESCE(br7c.fl_br7_min_paidup_single_cp, CAST(0 AS TINYINT)) AS fl_br7_cust_min_paidup (L89)
        , rule7_custlevel_rf_comment

        -- [PROD -> CTE scored (L144-145)]: Replaced id_expiry_date_custlevel_red_flag with unified fl_br4_outdt_cust_info
        --        (fixing BR4 status omission) and summed pre-COALESCEd flags directly.
        , COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0)  + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) as n_casa_custlevel_rf_hit
        , COALESCE(a.n_casa_rf_hit,0) + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0)  + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) as n_casa_rf_hit
        , a.n_oos_rf_hit
        , a.n_oos_fd_hit
        , a.n_oos_loan_hit
        , a.n_cc_hit
        -- [PROD -> Final SELECT (L152)]: Simplified to (s.n_casa_rf_hit + s.n_oos_rf_hit) AS n_rf_hit.
        , a.n_rf_hit + COALESCE(suspicious_counterparty_custlevel_red_flag,0) + COALESCE(suspicious_desc_txn_custlevel_red_flag,0) + COALESCE(id_expiry_date_custlevel_red_flag, 0)  + COALESCE(excessive_txn_single_cp_custlevel_red_flag, 0) as n_rf_hit
        , a.n_acct_whitelisted

    FROM
    (
        -- [PROD] Replaced dataiku_db.${projectKey}_custlevel_comment_mod with CTE acct_agg (L22-66, from ENT_ACCT_RISK_PRFL)
        --        and LEFT JOINed CTE cust_anl_dep dep ON a.ucif = dep.ucif (L129-130, replacing file 87).
        SELECT *
        FROM dataiku_db.${projectKey}_custlevel_comment_mod
         WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) a
    LEFT JOIN
    (
        -- [PROD] Subquery product_holding retired: cust_prod_hldng AS prod_hldng_type is carried on ENT_ACCT_RISK_PRFL
        --        and already present in CTE acct_agg (L30), removing this LEFT JOIN and CAST(gcif AS INT).
        SELECT *
        FROM dataiku_db.${projectKey}_cust_product_holding_info_review_entity a
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) product_holding
    ON CAST(a.gcif as int) = CAST(product_holding.gcif as int)

    LEFT JOIN
    (
        -- [PROD -> Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY br2c (13_ent_cust_risk_prfl.sql L131-132)]
        -- [PROD] Comment built in CTE cust_rules_joined (L91-103) as br2_cust_comt:
        --        * Trigger column: br2c.fl_br2_suspc_cntpty = 1
        --        * List columns renamed: top10_cntpty_nm_list (sep ',' -> ', '), top10_dr_cnt_list, top10_dr_amt_list,
        --          top10_cr_cnt_list, top10_cr_amt_list, top10_v_final_al_list, top10_v_info_src_list, top10_v_rsltn_list
        --        * Label/spacing cleanup: 'v_final_al label: [', 'v_info_source label: [', 'v_resolution label: ['
        SELECT *
        , CASE
            WHEN `suspicious_counterparty_custlevel_red_flag` = 1
                THEN CONCAT(
                    '[Suspicious Counterparty] Top 10 counterparty based on total credit amount, [',
                    concat_ws(',', counterparty_name_cleaned_list),
                    '] recorded [', concat_ws(', ', ttl_debit_count_list),
                    '] debit transactions amounting [RM', concat_ws(', RM', ttl_debit_amount_list),
                    '] and [', concat_ws(', ', ttl_credit_count_list),
                    '] credit transactions amounting [RM', concat_ws(', RM', ttl_credit_amount_list),
                    ']. v_final_al label: [ '
                    , concat_ws(', ', counterparty_v_final_al_list), '], v_info_source_label: ['
                    , concat_ws(', ', counterparty_v_info_source_list), '], v_resolution_label: [ '
                    , concat_ws(', ', counterparty_v_resolution_list)
                    , '] — ABNORMAL.')
                ELSE null
          END AS rule2_custlevel_rf_comment
        -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY filtered by grnlt = 'CUSTOMER' AND cal_dt = '${business_date_key}'
        FROM dataiku_db.${projectKey}_counterparty_custlevel_writeup
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) b
    -- [PROD] Replaced CAST(gcif AS INT) join with BIGINT UCIF join: ON a.ucif = br2c.ucif (L132)
    ON CAST(a.gcif as int) = CAST(b.gcif as int)

    LEFT JOIN
    (
        -- [PROD -> Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL br3c (13_ent_cust_risk_prfl.sql L133-134)]
        -- [PROD] Comment built in CTE cust_rules_joined (L104-110) as br3_cust_comt:
        --        * Trigger column: br3c.fl_br3_onln_gmbl = 1
        --        * Source columns renamed: n_suspicious_desc_deposits -> br3c.n_suspc_desc_dep,
        --          suspicious_odd_narration -> br3c.suspc_odd_narration
        SELECT
        *
        , CASE
            WHEN suspicious_desc_txn_custlevel_red_flag = 1
                THEN CONCAT
                (
                '[Gambling / Illegal Deposit Taking Indicator] Small deposits below RM100 totalled '
                , n_suspicious_desc_deposits
                , ' transactions with odd narrations ['
                , concat_ws(', ', suspicious_odd_narration)
                , '] — ABNORMAL.'
                )
            ELSE null
          END AS rule3_custlevel_rf_comment
        -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL filtered by grnlt = 'CUSTOMER' AND cal_dt = '${business_date_key}'
        FROM dataiku_db.${projectKey}_suspicious_txn_desc_ind_custlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) c
    -- [PROD] Replaced CAST(gcif AS INT) join with BIGINT UCIF join: ON a.ucif = br3c.ucif (L134)
    ON CAST(a.gcif as int) = CAST(c.gcif as int)

    LEFT JOIN
    (
        -- [PROD -> Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR4_OUTDT_CUST_INFO br4c (13_ent_cust_risk_prfl.sql L135-136)]
        -- [PROD] Comment built in CTE cust_rules_joined (L111-116) as br4_cust_comt:
        --        * Unified trigger column: br4c.fl_br4_outdt_cust_info = 1 (covers both status & expiry)
        --        * NULL-concat bugfix: COALESCE(br4c.status, 'NA') and COALESCE(CAST(br4c.expiry_dt AS STRING), 'NA')
        --          (prevents CONCAT returning NULL when status or expiry_dt is NULL); trailing space after 'ABNORMAL.' removed.
        SELECT
        *
        , CASE
            WHEN id_expiry_date_custlevel_red_flag = 1 OR status_custlevel_red_flag = 1
                THEN CONCAT
                (
                '[Outdated Customer Information] The customer status is '
                , status
                , '. If applicable, expiry date is '
                , id_expiry_dt
                , '. — ABNORMAL. '
                )
            ELSE null
          END AS rule4_custlevel_rf_comment
        -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_BR4_OUTDT_CUST_INFO filtered by cal_dt = '${business_date_key}'
        FROM dataiku_db.${projectKey}_outdated_cust_info_ind_custlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) d
    -- [PROD] Replaced CAST(gcif AS INT) join with BIGINT UCIF join: ON a.ucif = br4c.ucif (L136)
    ON CAST(a.gcif as int) = CAST(d.gcif as int)
    LEFT JOIN
    (
        -- [PROD -> Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP br7c (13_ent_cust_risk_prfl.sql L137-138)]
        -- [PROD] Comment built in CTE cust_rules_joined (L117-127) as br7_cust_comt:
        --        * Trigger column: br7c.fl_br7_min_paidup_single_cp = 1
        --        * Source columns renamed: consolidated_paidup_capital -> br7c.paidup_capital,
        --          ttl_credit_amt -> br7c.tot_cr_amt, ttl_debit_amt -> br7c.tot_dr_amt
        SELECT
            *
            , CASE
                 WHEN excessive_txn_single_cp_custlevel_red_flag = 1
                     THEN CONCAT
                (
                  '[Minimal Paid-Up Capital with Single CP] The paid-up capital is RM'
                  , FORMAT_NUMBER(COALESCE(consolidated_paidup_capital, 0), 2)
                  , ', which is below RM 100. The company is controlled by a single connected party and was newly incorporated within one year from the review period. Total clean deposits amount to RM'
                  , FORMAT_NUMBER(COALESCE(ttl_credit_amt, 0), 2)
                  , ' and total withdrawals amount to RM'
                  , FORMAT_NUMBER(COALESCE(ttl_debit_amt, 0), 2)
                  , ', with either one exceeding RM100,000 — ABNORMAL.'
                 )
                ELSE NULL
             END AS rule7_custlevel_rf_comment
        -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP filtered by grnlt = 'CUSTOMER' AND cal_dt = '${business_date_key}'
        FROM dataiku_db.${projectKey}_single_cp_excessive_txn_ind_custlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'

    ) e
    -- [PROD] Replaced CAST(gcif AS INT) join with BIGINT UCIF join: ON a.ucif = br7c.ucif (L138)
    ON CAST(a.gcif as int) = CAST(e.gcif as int)
) a
;
