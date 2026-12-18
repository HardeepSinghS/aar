/*
Annotations:
file_name: "56_dataiku_aar_new_incorp_accounts.sql"
file_type: "sql"
dataiku_zone: "Business Rule 8 - New Account Excess Deposit"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_new_incorp_accounts"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/08_ent_br8_new_acct_excs_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_new_incorp_accounts is retired;
  this query is folded directly into CTE `new_incorp_accts` (08_ent_br8_new_acct_excs_dep.sql L19-37),
  which also consolidates files 57, 58, and 59 into a single SQL script.
- Key changes:
    * Source table replaced with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
      filtered by cal_dt = '${business_date_key}' (replacing pipeline_run year/month/day partitions).
    * Added cal_dt and wrkf_id to CTE output for downstream partitioning and case lineage.
    * Dropped 11 unused account/product/review-period metadata columns not needed by BR8.
    * Column renames to match ENT_CUST_ACCT_REL_DLY_SNAP schema:
      v_ucif_id -> ucif, review_period_start_dt -> txn_strt_dt,
      incorp_dt_consolidated -> incorp_dt, product_casa_category -> prod_hldng_type,
      check_period_end_dt -> chk_prd_end_dt.
*/

-- [PROD -> CTE: new_incorp_accts (08_ent_br8_new_acct_excs_dep.sql L19-37)]
-- [PROD] New columns added to SELECT: cal_dt (L21), wrkf_id (L24).
SELECT
    v_ucif_id                                                   -- [PROD] Renamed to ucif (BIGINT in ENT_CUST_ACCT_REL_DLY_SNAP, L22)
    , gcif                                                      -- [PROD] Preserved (9-char LPAD STRING, L23)
    , v_legal_structure                                         -- [PROD] Preserved (L26)
    , v_org_size                                                -- [PROD] Preserved (L27)
    , review_period_start_dt                                    -- [PROD] Dropped from SELECT; referenced in WHERE as txn_strt_dt (L33-34)
    , review_period_end_dt                                      -- [PROD] Dropped (unused in BR8)
    , incorp_dt_consolidated                                    -- [PROD] Dropped from SELECT; referenced in WHERE as incorp_dt (L33)
    , acct_id                                                   -- [PROD] Dropped (unused in BR8)
    , acct_num                                                  -- [PROD] Preserved (L25)
    , acct_sts                                                  -- [PROD] Dropped (unused in BR8)
    , acct_opnd_dt                                              -- [PROD] Preserved (DATE, L28)
    , acct_clsd_ind                                             -- [PROD] Dropped (unused in BR8)
    , acct_clsd_dt                                              -- [PROD] Dropped (unused in BR8)
    , prod_id                                                   -- [PROD] Dropped (unused in BR8)
    , prod_cd                                                   -- [PROD] Dropped (unused in BR8)
    , acct_type                                                 -- [PROD] Dropped (unused in BR8)
    , acct_sub_type                                             -- [PROD] Dropped (unused in BR8)
    , prod_desc                                                 -- [PROD] Dropped (unused in BR8)
    , product_casa_category                                     -- [PROD] Dropped from SELECT; filtered in WHERE as prod_hldng_type = 'CASA' (L32)
    , date_add(acct_opnd_dt, 30) as check_period_end_dt         -- [PROD] Renamed to DATE_ADD(acct_opnd_dt, 30) AS chk_prd_end_dt (L29)
FROM dataiku_db.${projectKey}_cust_acct_info_review_entity a    -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L30)
WHERE year = '${pipeline_run_year}'                             -- [PROD] Replaced year/month/day pipeline_run partitions with cal_dt = '${business_date_key}' (L31)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND incorp_dt_consolidated >= review_period_start_dt        -- [PROD] Renamed columns: AND incorp_dt >= txn_strt_dt (L33)
    AND acct_opnd_dt >= review_period_start_dt                  -- [PROD] Renamed column: AND acct_opnd_dt >= txn_strt_dt (L34)
    AND v_org_size in ('MC', 'MI')                              -- [PROD] Preserved (L35)
    AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR') -- [PROD] Preserved (L36)
    AND product_casa_category = 'CASA'                          -- [PROD] Renamed column: AND prod_hldng_type = 'CASA' (L32)
;
