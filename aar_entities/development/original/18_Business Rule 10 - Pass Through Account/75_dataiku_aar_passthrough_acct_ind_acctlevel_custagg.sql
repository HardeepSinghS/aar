/*
Annotations:
file_name: "75_dataiku_aar_passthrough_acct_ind_acctlevel_custagg.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_passthrough_acct_flag_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_passthrough_acct_ind_acctlevel_custagg"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303 CUST_RISK_PRFL.FL_8_ABNML_CSH_WDRW [tinyint]
   and L1308 CUST_RISK_PRFL.FL_13_IMMDT_WDRW [tinyint].)
- STATUS: RETIRED AS DEAD / SUPERSEDED CUSTOMER-LEVEL ROLLUP
  (explicitly marked `75_dataiku_aar_passthrough_acct_ind_acctlevel_custagg.sql (dead)` in
   10_ent_br10_pass_thru_dly.sql header L17).
- Rationale:
  * 10_ent_br10_pass_thru_dly.sql intentionally outputs at ACCOUNT granularity (L20: GRANULARITY: ACCOUNT),
    producing account-level TINYINT flags fl_dly_spike (L163), fl_excs_phys_csh_wdrw (L164), and
    fl_br10_pass_thru_dly (L165-170).
  * Customer-level risk roll-up across all BRs is centralized downstream in 13_ent_cust_risk_prfl.sql
    (rather than maintaining standalone per-BR customer-agg tables).
  * Also retires the `passthough` spelling typo and nullable SUM(ttl_physical_cash_txn_cnt/amt) outputs.
*/

-- [PROD -> Retired dead customer-level agg; account-level flags live in 10_ent_br10_pass_thru_dly.sql (L161-170)
--          and customer-level roll-up is handled centrally in 13_ent_cust_risk_prfl.sql]
SELECT
    v_ucif_id                                                   -- [PROD] ucif (BIGINT) in ENT_BR10_PASS_THRU_DLY
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold                                   -- [PROD] dly_dep_threshold
    , SUM(ttl_physical_cash_txn_cnt) as ttl_physical_cash_txn_cnt -- [PROD] Account-level COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) (L161)
    , SUM(ttl_physical_cash_txn_amt) as ttl_physical_cash_txn_amt -- [PROD] Account-level CAST(COALESCE(pc.tot_phys_csh_wdrw_amt, 0) AS DECIMAL(20,2)) (L162)
    -- [PROD] Account-level TINYINT flag fl_dly_spike (L163; typo `passthough` retired); rolled up downstream
    , CASE
         WHEN SUM(passthough_acct_acctlevel_red_flag) >= 1
             THEN 1
         ELSE 0
      END AS passthough_acct_acctlevel_custagg_red_flag
    -- [PROD] Account-level TINYINT flag fl_excs_phys_csh_wdrw (L164; mirrors CUST_RISK_PRFL.FL_8_ABNML_CSH_WDRW, AAR_INDIVIDUAL L1303)
    , CASE
         WHEN SUM(excess_physical_cash_withdrawal_acctlevel_red_flag) >=1
             THEN 1
         ELSE 0
      END AS excess_physical_cash_withdrawal_acctlevel_custagg_red_flag
    -- [PROD] Account-level TINYINT flag fl_br10_pass_thru_dly (L165-170; mirrors CUST_RISK_PRFL.FL_13_IMMDT_WDRW, AAR_INDIVIDUAL L1308)
     , CASE
          WHEN SUM(final_passthrough_acctlevel_red_flag) >= 1
              THEN 1
          ELSE 0
       END AS final_passthrough_acctlevel_custagg_red_flag
-- [PROD] Intermediate table retired; replaced by my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY
FROM dataiku_db.${projectKey}_passthrough_acct_flag_acctlevel
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
GROUP BY
    v_ucif_id
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
