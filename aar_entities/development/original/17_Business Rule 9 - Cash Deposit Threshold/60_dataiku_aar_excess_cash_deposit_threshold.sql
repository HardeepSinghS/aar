/*
Annotations:
file_name: "60_dataiku_aar_excess_cash_deposit_threshold.sql"
file_type: "sql"
dataiku_zone: "Business Rule 9 - Cash Deposit Threshold"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_excess_cash_deposit_threshold"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/09_ent_br9_excs_cdm_csh_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL -> FL_BUSN_RULE_ACCT_7_YES, aggregated to
   CUST_RISK_PRFL.FL_7_ABNML_CSH_DEP per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1302).
- Standalone intermediate table dataiku_db.cddc_aar_entities_excess_cash_deposit_threshold is retired;
  this query is flattened and folded into CTE `elig_accts` (09_ent_br9_excs_cdm_csh_dep.sql L19-57),
  which consolidates files 60, 61, 62, and 63 into a single SQL script.
- Key changes:
    * Flattened redundant inner subquery `a` into a direct SELECT from
      my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP filtered by cal_dt = '${business_date_key}'.
    * Added cal_dt (L21) and wrkf_id (L24) to CTE output.
    * Column renames: v_ucif_id -> ucif, review_period_start_dt -> txn_strt_dt,
      review_period_end_dt -> txn_end_dt, v_regd_party_name -> nm,
      industry_type_mapped -> industry_type, monthly_cash_dep_threshold -> mo_csh_dep_threshold
      (literals widened to 240000.0 / 1230000.0).
    * NULL-safety bugfix: Wrapped v_industry_desc in COALESCE(v_industry_desc, '') on all three
      negative pattern checks (NOT RLIKE, NOT LIKE '%FOOD%', NOT LIKE '%BEVERAGE%') so rows
      with NULL v_industry_desc are not silently dropped by SQL three-valued logic.
*/

-- [PROD -> CTE: elig_accts (09_ent_br9_excs_cdm_csh_dep.sql L19-57)]
-- [PROD] New columns added to SELECT: cal_dt (L21), wrkf_id (L24).
SELECT
    a.v_ucif_id                                                 -- [PROD] Renamed to ucif (BIGINT, L22)
    , a.gcif                                                    -- [PROD] Preserved (9-char LPAD STRING, L23)
    , a.review_period_start_dt                                  -- [PROD] Renamed to txn_strt_dt (DATE, L32)
    , a.review_period_end_dt                                    -- [PROD] Renamed to txn_end_dt (DATE, L33)
    , a.v_regd_party_name                                       -- [PROD] Renamed to nm (L25)
    , a.v_legal_structure                                       -- [PROD] Preserved (L26)
    , a.v_industry_desc                                         -- [PROD] Preserved (L27)
    , a.industry_type_mapped                                    -- [PROD] Renamed to industry_type (L28)
    , a.v_org_size                                              -- [PROD] Preserved (L29)
    , a.acct_num                                                -- [PROD] Preserved (L30)
    , a.acct_sts                                                -- [PROD] Preserved (L31)
    , CASE                                                      -- [PROD] Renamed to mo_csh_dep_threshold (L34-38); uses industry_type and decimal literals 240000.0 / 1230000.0
         WHEN industry_type_mapped = 'Services & Other Sectors N.E.C'
             THEN 240000                                        -- [PROD] 240000.0 (L35)
         WHEN industry_type_mapped = 'Manufacturing.'           -- [PROD] Trailing period in 'Manufacturing.' intentionally preserved to match reference table (L36)
             THEN 1230000                                       -- [PROD] 1230000.0 (L36)
         ELSE null
      END AS monthly_cash_dep_threshold                         -- [PROD] Renamed to mo_csh_dep_threshold (L38)
FROM
(
    -- [PROD] Flattened redundant wrapper subquery; CTE elig_accts selects directly from ENT_CUST_ACCT_REL_DLY_SNAP (L39-40).
    SELECT
        v_ucif_id
        , gcif
        , review_period_start_dt
        , review_period_end_dt
        , v_regd_party_name
        , v_legal_structure
        , v_industry_desc
        , industry_type_mapped
        , v_org_size
        , acct_num
        , acct_sts
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity a -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L39)
    WHERE year = '${pipeline_run_year}'                         -- [PROD] Replaced year/month/day pipeline_run partitions with cal_dt = '${business_date_key}' (L40)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
WHERE v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR')     -- [PROD] Preserved (L42)
AND v_org_size in ('MC', 'MI')                                  -- [PROD] Preserved (L43)
AND TRIM(UPPER(v_industry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)' -- [PROD] NULL-safety bugfix: TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT RLIKE ... (L44)
AND
(
    TRIM(UPPER(v_industry_desc)) NOT LIKE '%FOOD%'              -- [PROD] NULL-safety bugfix: TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%FOOD%' (L46)
    OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'        -- [PROD] Preserved (L47)
    OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'          -- [PROD] Preserved (L48)
)
AND
(
    TRIM(UPPER(v_industry_desc)) NOT LIKE '%BEVERAGE%'          -- [PROD] NULL-safety bugfix: TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%BEVERAGE%' (L51)
    OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'        -- [PROD] Preserved (L52)
    OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'          -- [PROD] Preserved (L53)
    OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'            -- [PROD] Preserved (L54)
    OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'            -- [PROD] Preserved (L55)
)
AND acct_num is not null                                        -- [PROD] Preserved (L41)
;
