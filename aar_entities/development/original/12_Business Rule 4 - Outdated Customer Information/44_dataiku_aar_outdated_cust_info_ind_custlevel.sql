/*
Annotations:
file_name: "44_dataiku_aar_outdated_cust_info_ind_custlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 4 - Outdated Customer Information"
inputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_outdated_cust_info_ind_custlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/04_ent_br4_outdt_cust_info.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR4_OUTDT_CUST_INFO (CUSTOMER granularity).
  (Mirrors my_eprd_tb_fcc_cdd.CUST_RISK_PRFL FL_19_OUTDT_CUST_INFO in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv:
  CUST_RISK_PRFL Col 41 L1314 [tinyint], YR_REV_ACCT_MTRC Col 84 L1147 [tinyint],
  ACCT_RISK_PRFL Col 119 L1523 FL_BUSN_RULE_ACCT_19_YES.)
- Direct 1:1 replacement into 1 CTE + final SELECT in 04_ent_br4_outdt_cust_info.sql:
    * Base table scan + DATEDIFF -> CTE elig_entities (L15-29)
    * Red-flag CASE derivations  -> Final SELECT      (L31-61)
- Key refactors & additions:
    * Source table replaced: dataiku_db.${projectKey}_mdm_cust_info_review_entity (year/month/day)
      -> my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP filtered on cal_dt = '${business_date_key}' (L26-27).
    * Adds standard keys cal_dt (L17, L32) and wrkf_id (L20, L35) per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv
      (CUST_PRFL_DLY_SNAP Col 1 L10, Col 10 L27).
    * Avoids redundant DATEDIFF computation: computes DATEDIFF(update_dt, expiry_dt) AS updt_exp_dt_diff
      once in CTE elig_entities (L25) and reuses it in final SELECT (L40, L49, L56).
    * Explicitly casts both flags to TINYINT (fl_br4_status L41-46, fl_br4_id_expiry L47-52) and adds a
      combined rule-level flag fl_br4_outdt_cust_info (TINYINT, L53-59: status OR updt_exp_dt_diff > 365).
    * Note: status literal 'STRICKING OFF' is preserved verbatim from dev in prod (L43, L55).
*/

-- [PROD -> Split into CTE elig_entities (L15-29) and Final SELECT (L31-61) in 04_ent_br4_outdt_cust_info.sql]
-- [PROD] Adds cal_dt (L17, L32), wrkf_id (L20, L35), and combined TINYINT flag fl_br4_outdt_cust_info (L53-59).
SELECT
    gcif                                            -- [PROD] gcif (9-char LPAD STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2 & Col 3 L16)
    , v_ucif_id                                     -- [PROD] Renamed to ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 L17)
    , v_legal_structure
    , status                                        -- [PROD] Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L23 SI943006 & L89 SI943010 STATUS)
    , business_last_updated_dt                      -- [PROD] Renamed to update_dt (L23, L38; C6_FCC_AAR Spec L34 SI943006 & L95 SI943010 UPDATE_DATE)
    , id_expiry_dt                                  -- [PROD] Renamed to expiry_dt (L24, L39; C6_FCC_AAR Spec L87 SI943010 EXPIRY_DATE)
    , datediff(business_last_updated_dt, id_expiry_dt) as update_date_expiry_dt_difference -- [PROD] Computed once in CTE elig_entities as DATEDIFF(update_dt, expiry_dt) AS updt_exp_dt_diff (L25, L40)
    -- [PROD] Renamed to fl_br4_status and wrapped in CAST(... AS TINYINT) (L41-46);
    --        note: 'STRICKING OFF' literal preserved verbatim from dev.
    , CASE
         WHEN UPPER(TRIM(status)) in ('DISSOLVED',  'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED')
             THEN 1
         ELSE 0
      END AS status_custlevel_red_flag
    -- [PROD] Renamed to fl_br4_id_expiry, wrapped in CAST(... AS TINYINT) (L47-52), reusing updt_exp_dt_diff > 365;
    --        prod also adds combined flag fl_br4_outdt_cust_info (TINYINT, L53-59) for status OR updt_exp_dt_diff > 365.
    , CASE
         WHEN datediff(business_last_updated_dt, id_expiry_dt)  > 365
              THEN 1
         ELSE 0
      END AS id_expiry_date_custlevel_red_flag
-- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP in CTE elig_entities (L26)
FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity a
-- [PROD] Replaced year/month/day partition filters with cal_dt = '${business_date_key}' (L27)
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
;
