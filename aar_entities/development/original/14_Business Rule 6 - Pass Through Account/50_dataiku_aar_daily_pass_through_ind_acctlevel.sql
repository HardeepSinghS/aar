/*
Annotations:
file_name: "50_dataiku_aar_daily_pass_through_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 6 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_daily_pass_through_txn_casa_filtered"
outputs:
  - "dataiku_db.cddc_aar_entities_daily_pass_through_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/06_ent_br6_pass_thru_indstry.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_BUSN_RULE_ACCT_13_YES
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv: CUST_RISK_PRFL Col 35 L1308, ACCT_RISK_PRFL Col 107 L1511,
  YR_REV_ACCT_MTRC Col 70-72 L1133-1135.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_daily_pass_through_ind_acctlevel is retired;
  this query is consolidated with files 47, 48, 49, 51 into 2 CTEs in 06_ent_br6_pass_thru_indstry.sql:
    * WHERE filtering & top-10 ranking -> CTE daily_hits    (L93-108)
    * Account-level array aggregation  -> CTE daily_summary (L110-121)
- Key refactors & bugfixes:
    * Bugfix (missing threshold guard): Dev WHERE (L29-30) checked only `debit_credit_ratio > 0.95` and
      `ttl_credit_amt > daily_credit_rf_threshold` (omitting `daily_credit_rf_threshold > 1` from file 47).
      Prod enforces all 4 predicates in CTE daily_hits (L104-107): `a.dly_cr_threshold > 1`,
      `d.dly_cr_amt > a.dly_cr_threshold`, `d.dly_dr_amt > 0`, `(d.dly_dr_amt / d.dly_cr_amt) > 0.95`.
    * Bugfix (COLLECT_SET -> top-10 COLLECT_LIST + n_days_hit): Dev used unbounded `COLLECT_SET` on raw
      values (which deduplicated repeated amounts/ratios and broke cross-array alignment) and omitted
      `n_days_hit`. Prod adds `COUNT(*) AS n_days_hit` (L113) and collects formatted top-10 days via
      `COLLECT_LIST(CASE WHEN rnk <= 10 THEN ... END)` (L114-117), unifying files 49 and 50.
    * Explicit TINYINT cast: `CAST(1 AS TINYINT) AS fl_dly_pass_thru` (L118; COALESCEd to 0 in final SELECT L149).
    * Static account attributes (gcif, ucif, v_legal_structure, v_industry_desc, industry_type, dly_cr_threshold)
      are removed from GROUP BY and joined once from CTE elig_accts in final SELECT (L133-143, L183-185).
*/

-- [PROD -> Consolidated into CTEs daily_hits (L93-108) and daily_summary (L110-121) in 06_ent_br6_pass_thru_indstry.sql]
SELECT
    acct_number                                     -- [PROD] acct_num (sole GROUP BY key in CTE daily_summary, L112, L120)
    , gcif                                          -- [PROD] Dropped from GROUP BY; carried from CTE elig_accts (L136)
    , v_ucif_id                                     -- [PROD] Dropped from GROUP BY; carried as a.ucif from CTE elig_accts (L137)
    , v_legal_structure                             -- [PROD] Dropped from GROUP BY; carried from CTE elig_accts (L139)
    , v_industry_desc                               -- [PROD] Dropped from GROUP BY; carried from CTE elig_accts (L140)
    , industry_type_mapped                          -- [PROD] Dropped from GROUP BY; carried as a.industry_type from CTE elig_accts (L141)
    , daily_credit_rf_threshold                     -- [PROD] Dropped from GROUP BY; carried as a.dly_cr_threshold from CTE elig_accts (L142)
    -- [PROD] Added COUNT(*) AS n_days_hit (L113) and replaced unbounded COLLECT_SET with top-10 formatted
    --        COLLECT_LIST (rnk <= 10 by dly_cr_amt DESC) to preserve 1:1 row alignment across the 4 arrays:
    , COLLECT_SET(date_format(txn_date, 'yyyy-MM-dd')) as txn_date_set  -- [PROD] COLLECT_LIST(CASE WHEN rnk <= 10 THEN txn_dt_str END) AS top10_txn_dt_list (L114)
    , COLLECT_SET(ttl_credit_amt) as daily_credit_amt_set               -- [PROD] COLLECT_LIST(CASE WHEN rnk <= 10 THEN FORMAT_NUMBER(dly_cr_amt, 2) END) AS top10_cr_amt_list (L115)
    , COLLECT_SET(ttl_debit_amt) as daily_debit_amt_set                 -- [PROD] COLLECT_LIST(CASE WHEN rnk <= 10 THEN FORMAT_NUMBER(dly_dr_amt, 2) END) AS top10_dr_amt_list (L116)
    , COLLECT_SET(debit_credit_ratio) as daily_debit_credit_ratio_set   -- [PROD] COLLECT_LIST(CASE WHEN rnk <= 10 THEN FORMAT_NUMBER(dly_dr_cr_ratio, 2) END) AS top10_ratio_list (L117)
    , 1 as daily_pass_through_acctlevel_red_flag    -- [PROD] CAST(1 AS TINYINT) AS fl_dly_pass_thru (L118; COALESCEd to TINYINT 0 in final SELECT L149)
-- [PROD] Intermediate table retired; CTE daily_summary reads from CTE daily_hits (L119)
FROM dataiku_db.${projectKey}_daily_pass_through_txn_casa_filtered a
-- [PROD] Replaced year/month/day partition filters with cal_dt = '${business_date_key}' in upstream CTEs elig_accts & qualified_txns
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
    -- [PROD] Moved to CTE daily_hits WHERE (L104-107) with explicit guards restored:
    --        a.dly_cr_threshold > 1 AND d.dly_cr_amt > a.dly_cr_threshold AND d.dly_dr_amt > 0 AND (d.dly_dr_amt / d.dly_cr_amt) > 0.95
    AND debit_credit_ratio > 0.95
    AND ttl_credit_amt > daily_credit_rf_threshold
GROUP BY
    acct_number                                     -- [PROD] GROUP BY acct_num only (L120)
    , gcif
    , v_ucif_id
    , v_legal_structure
    , v_industry_desc

    , industry_type_mapped
    , daily_credit_rf_threshold
;
