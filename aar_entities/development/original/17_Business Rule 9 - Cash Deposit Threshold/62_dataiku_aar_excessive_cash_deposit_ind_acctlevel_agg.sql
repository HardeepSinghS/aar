/*
Annotations:
file_name: "62_dataiku_aar_excessive_cash_deposit_ind_acctlevel_agg.sql"
file_type: "sql"
dataiku_zone: "Business Rule 9 - Cash Deposit Threshold"
inputs:
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_agg"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/09_ent_br9_excs_cdm_csh_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL -> FL_BUSN_RULE_ACCT_7_YES, aggregated to
   CUST_RISK_PRFL.FL_7_ABNML_CSH_DEP per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1302).
- Standalone intermediate table dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_agg
  is retired; this account-level aggregation is merged with 63_dataiku_aar_excessive_cash_deposit_ind_acctlevel_writeup.sql
  into the Final SELECT of 09_ent_br9_excs_cdm_csh_dep.sql (L104-126):
    * FROM scored_months s LEFT JOIN sorted_hits h ON s.acct_num = h.acct_num (L119-121).
- Key changes:
    * Added columns in Final SELECT: s.cal_dt (L105), s.wrkf_id (L108), s.mo_csh_dep_threshold (L115),
      TRANSFORM(h.hit_structs, x -> x.mo) AS rf_txn_mo_list (L116),
      TRANSFORM(h.hit_structs, x -> x.amt) AS rf_txn_mo_amt_list (L117).
    * Flag aggregation changed from SUM(...) >= 1 to MAX(s.mo_rf_ind) = 1, cast to TINYINT,
      and renamed to fl_br9_excs_cdm_csh_dep (L118).
    * Column renames: v_ucif_id -> s.ucif, v_regd_party_name -> s.nm,
      industry_type_mapped -> s.industry_type.
*/

-- [PROD -> Final SELECT (09_ent_br9_excs_cdm_csh_dep.sql L104-126)]
-- [PROD] New/merged columns added to SELECT & GROUP BY: s.cal_dt (L105), s.wrkf_id (L108),
--        s.mo_csh_dep_threshold (L115), rf_txn_mo_list (L116), rf_txn_mo_amt_list (L117, from CTE sorted_hits).
SELECT
    v_ucif_id                                                   -- [PROD] Renamed to s.ucif (BIGINT, L106)
    , gcif                                                      -- [PROD] s.gcif (9-char LPAD STRING, L107)
    , v_regd_party_name                                         -- [PROD] Renamed to s.nm (L110)
    , v_legal_structure                                         -- [PROD] s.v_legal_structure (L111)
    , v_industry_desc                                           -- [PROD] s.v_industry_desc (L112)
    , industry_type_mapped                                      -- [PROD] Renamed to s.industry_type (L113)
    , v_org_size                                                -- [PROD] s.v_org_size (L114)
    , acct_num                                                  -- [PROD] s.acct_num (L109)
    , CASE                                                      -- [PROD] Simplified & cast to TINYINT: CAST(CASE WHEN MAX(s.mo_rf_ind) = 1 THEN 1 ELSE 0 END AS TINYINT) AS fl_br9_excs_cdm_csh_dep (L118)
         WHEN SUM(excessive_cdm_cash_deposit_acctlevel_red_flag) >=1
             THEN 1
         ELSE 0
      END AS excessive_cdm_cash_deposit_acctlevel_red_flag      -- [PROD] Renamed to fl_br9_excs_cdm_csh_dep (mirrors ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_7_YES / CUST_RISK_PRFL.FL_7_ABNML_CSH_DEP, AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1302)
FROM dataiku_db.${projectKey}_excessive_cash_deposit_ind_acctlevel a -- [PROD] Replaced by CTE scored_months s LEFT JOIN CTE sorted_hits h ON s.acct_num = h.acct_num (L119-121)
WHERE year = '${pipeline_run_year}'                             -- [PROD] Partition filter removed here; applied upstream via cal_dt = '${business_date_key}' (L40, L66)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
GROUP BY                                                        -- [PROD] Updated GROUP BY with s.cal_dt, s.wrkf_id, s.mo_csh_dep_threshold, h.hit_structs, and renamed keys (L122-125)
    v_ucif_id
    , gcif
    , v_regd_party_name
    , v_legal_structure
    , v_industry_desc
    , industry_type_mapped
    , v_org_size
    , acct_num
;
