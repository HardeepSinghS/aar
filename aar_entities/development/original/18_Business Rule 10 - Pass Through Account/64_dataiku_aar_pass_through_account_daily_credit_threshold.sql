/*
Annotations:
file_name: "64_dataiku_aar_pass_through_account_daily_credit_threshold.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_pass_through_account_daily_credit_threshold"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303 CUST_RISK_PRFL.FL_8_ABNML_CSH_WDRW [tinyint],
   L1308 CUST_RISK_PRFL.FL_13_IMMDT_WDRW [tinyint], and L1134-1135 / L1422-1423 list cols.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_pass_through_account_daily_credit_threshold
  is retired; this query is folded into CTE elig_accts (L28-62) in 10_ent_br10_pass_thru_dly.sql.
- Key changes:
  * Source table replaced with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP filtered by cal_dt = '${business_date_key}'.
  * Adds cal_dt and wrkf_id; drops unused review_period_start_dt, review_period_end_dt, v_regd_party_name, acct_sts.
  * NULL-safety bugfix: wraps v_industry_desc with COALESCE(v_industry_desc, '') in NOT RLIKE / NOT LIKE predicates
    so accounts with NULL industry descriptions are not silently excluded by SQL three-valued logic.
  * Drops unnecessary ORDER BY v_ucif_id inside the CTE.
*/

-- [PROD -> CTE: elig_accts (10_ent_br10_pass_thru_dly.sql L28-62)]
-- [PROD] Also projects cal_dt (L30) and wrkf_id (L33) from ENT_CUST_ACCT_REL_DLY_SNAP.
SELECT
    v_ucif_id                                                   -- [PROD] Renamed to ucif (L31; BIGINT, standardized upstream)
    , gcif                                                      -- [PROD] Retained as 9-char LPAD STRING (L32)
    , review_period_start_dt                                    -- [PROD] Dropped (review window pre-labeled via ENT_DV_TXN_DTL.prd_lbl = 'current_12_months')
    , review_period_end_dt                                      -- [PROD] Dropped (review window pre-labeled via ENT_DV_TXN_DTL.prd_lbl = 'current_12_months')
    , v_regd_party_name                                         -- [PROD] Dropped (unused in BR10)
    , v_legal_structure                                         -- [PROD] Retained (L35)
    , v_industry_desc                                           -- [PROD] Retained (L36)
    , industry_type_mapped                                      -- [PROD] Renamed to industry_type (L37)
    , v_org_size                                                -- [PROD] Retained (L38)
    , acct_num                                                  -- [PROD] Retained (L34)
    , acct_sts                                                  -- [PROD] Dropped (unused in BR10)
    , CASE
         WHEN v_org_size = 'MC'
             THEN 25000                                         -- [PROD] Cast/literal 25000.0 (L40)
         WHEN v_org_size = 'MI'
             THEN 50000                                         -- [PROD] Cast/literal 50000.0 (L41)
         ELSE null
      END AS daily_deposit_threshold                            -- [PROD] Renamed to dly_dep_threshold (L43)
-- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L44)
FROM dataiku_db.${projectKey}_cust_acct_info_review_entity a
WHERE year = '${pipeline_run_year}'                             -- [PROD] Replaced year/month/day with WHERE cal_dt = '${business_date_key}' (L45)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND v_org_size in ('MC', 'MI')                              -- [PROD] Retained (L47)
    AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP') -- [PROD] Retained (L48)
    -- [PROD] NULL-safety bugfix (L49): TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
    AND TRIM(UPPER(v_industry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
    AND
    (
        -- [PROD] NULL-safety bugfix (L51): TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%FOOD%'
        TRIM(UPPER(v_industry_desc)) NOT LIKE '%FOOD%'
        OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
        OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
    )
    AND
    (
        -- [PROD] NULL-safety bugfix (L56): TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%BEVERAGE%'
        TRIM(UPPER(v_industry_desc)) NOT LIKE '%BEVERAGE%'
        OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
        OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
        OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'
        OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'
    )
    AND product_casa_category = 'CASA'                          -- [PROD] Renamed to prod_hldng_type = 'CASA' (L46)
ORDER BY v_ucif_id;                                             -- [PROD] Removed ORDER BY inside CTE elig_accts
