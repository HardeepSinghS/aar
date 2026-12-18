/*
Annotations:
file_name: "59_dataiku_aar_new_incorp_act_deposit_casa.sql"
file_type: "sql"
dataiku_zone: "Business Rule 8 - New Account Excess Deposit"
inputs:
  - "dataiku_db.cddc_aar_entities_new_incorp_acct_deposits"
  - "dataiku_db.cddc_aar_entities_new_incorp_acct_deposits_sa"
outputs:
  - "dataiku_db.cddc_aar_entities_new_corp_excessive_deposit_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/08_ent_br8_new_acct_excs_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone UNION ALL merge step is RETIRED; replaced by the single-pass Final SELECT of
  08_ent_br8_new_acct_excs_dep.sql (L39-67).
- Why retired:
    * Because my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL already unifies CA (si100001_cbs_medtl) and
      SA (si106006_svg_safjrn) transactions with a standardized STRING acct_num upstream, prod
      aggregates both CA and SA deposits in a single INNER JOIN against CTE new_incorp_accts
      (L19-37), eliminating separate CA/SA pipelines and this UNION ALL reconciliation step.
- Output schema changes (dataiku_db.cddc_aar_entities_new_corp_excessive_deposit_ind_acctlevel
  -> my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP):
    * Added columns: cal_dt (L40), wrkf_id (L44), v_legal_structure (L45), v_org_size (L46)
      (note: v_legal_structure and v_org_size existed in dev files 57/58 but were dropped here; prod keeps them).
    * Renamed/typed columns:
      acct_number -> acct_num (STRING, L41), v_ucif_id -> ucif (BIGINT, L42),
      acct_opnd_dt kept as DATE instead of formatted STRING (L47),
      check_period_end_dt -> chk_prd_end_dt (DATE, L48),
      ttl_deposit_amt -> CAST(... AS DECIMAL(20,2)) AS tot_dep_amt (L49),
      new_acct_annual_deposit_acctlevel_red_flag -> CAST(... AS TINYINT) AS fl_br8_new_acct_excs_dep (L50).
*/

-- [PROD -> Retired UNION ALL; replaced by single-pass Final SELECT (08_ent_br8_new_acct_excs_dep.sql L39-67)]
-- [PROD] New/retained columns in ENT_BR8_NEW_ACCT_EXCS_DEP: a.cal_dt (L40), a.wrkf_id (L44), a.v_legal_structure (L45), a.v_org_size (L46).
SELECT
    CAST(acct_number as string) as acct_number                  -- [PROD] Unified STRING a.acct_num (no per-branch cast needed, L41)
    , v_ucif_id                                                 -- [PROD] Renamed to a.ucif (BIGINT, L42)
    , gcif                                                      -- [PROD] a.gcif (9-char LPAD STRING, L43)
    , date_format(acct_opnd_dt, 'yyyy-MM-dd') AS acct_opnd_dt   -- [PROD] Kept as native DATE a.acct_opnd_dt (no string formatting, L47)
    , check_period_end_dt                                       -- [PROD] Renamed to a.chk_prd_end_dt (DATE, L48)
    , ttl_deposit_amt                                           -- [PROD] Cast & renamed: CAST(SUM(t.txn_amt) AS DECIMAL(20,2)) AS tot_dep_amt (L49)
    , new_acct_annual_deposit_acctlevel_red_flag                -- [PROD] Cast & renamed: CAST(... AS TINYINT) AS fl_br8_new_acct_excs_dep (L50)
FROM dataiku_db.${projectKey}_new_incorp_acct_deposits a        -- [PROD] Retired CA branch; computed directly from new_incorp_accts INNER JOIN ENT_DV_TXN_DTL (L51-63)
WHERE year = '${pipeline_run_year}'                             -- [PROD] Replaced by cal_dt = '${business_date_key}' on upstream prod tables (L31, L54)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
UNION ALL                                                       -- [PROD] Eliminated (CA + SA unified upstream in my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL)
SELECT
    acct_number                                                 -- [PROD] Unified a.acct_num (L41)
    , v_ucif_id                                                 -- [PROD] a.ucif (L42)
    , gcif                                                      -- [PROD] a.gcif (L43)
    , date_format(acct_opnd_dt, 'yyyy-MM-dd') AS acct_opnd_dt   -- [PROD] Native DATE a.acct_opnd_dt (L47)
    , check_period_end_dt                                       -- [PROD] a.chk_prd_end_dt (L48)
    , ttl_deposit_amt                                           -- [PROD] tot_dep_amt DECIMAL(20,2) (L49)
    , new_acct_annual_deposit_acctlevel_red_flag                -- [PROD] fl_br8_new_acct_excs_dep TINYINT (L50)
FROM dataiku_db.${projectKey}_new_incorp_acct_deposits_sa b     -- [PROD] Retired SA branch; computed directly from new_incorp_accts INNER JOIN ENT_DV_TXN_DTL (L51-63)
WHERE year = '${pipeline_run_year}'                             -- [PROD] Replaced by cal_dt = '${business_date_key}' on upstream prod tables (L31, L54)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
;
