/*
Annotations:
file_name: "30_dataiku_aar_consistent_txn_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_foreign_consistent_countries_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_foreign_consistent_countries_dist_ind_acctlevel"
  - "estr_list_custlevel (This is a manual file)"
  - "dataiku_db.cddc_aar_entities_domestic_12m_consistent_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_domestic_monthly_consistent_ind_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_consistent_txn_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Consolidates all 10 consistency dev files (20-27, 29-30) into a single SQL script:
    1. Subquery a (4-way FULL OUTER JOIN) -> CTE combined_cnsty (L244-259), joining inline CTEs
       dom_no_outlier (file 27), dom_12m_cnsty (file 23), fgn_dist_cnsty (files 25/26/29), fgn_ctry_cnsty (files 20/24).
    2. Subquery b (ESTR manual list)      -> CTE estr_ref (L261-270), reading my_eprd_tb_si.si943015_estr_list_custlevel.
    3. New join added in prod             -> LEFT JOIN acct_meta a ON c.acct_num = a.acct_num (L308-309) to add
       cal_dt, ucif, wrkf_id (matching CNTPTY_CNSTY_ASES L928-931 in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
    4. Outer SELECT                       -> Final SELECT (L272-312).
- Critical bugfixes in prod:
    * CRITICAL BUGFIX #1 (SQL 3-valued NULL logic bug on != 0 in consistency_ind): Dev L30 evaluated
      foreign_country_*_ind != 0 and domestic_*_ind != 0 without COALESCE; in SQL, NULL != 0 is UNKNOWN (false!),
      silently disqualifying EVERY domestic-only or foreign-only account! Prod wraps all four checks in
      COALESCE(..., 1) <> 0 (L292-293, L298-299) so NULL (no activity in that leg) does not fail consistency.
    * CRITICAL BUGFIX #2 (Hardcoded ESTR partition date): Dev L84-86 hardcoded year='2026', month='05', day='13';
      prod parameterizes via WHERE concat_ws('-', year, month, day) = '${estr_table_day_key}' (L269).
    * Key standardization: Replaced CAST(a.gcif AS INT) = CAST(b.gcif AS INT) with 9-char LPAD STRING key
      LPAD(CAST(gcif AS STRING), 9, '0') AS gcif in estr_ref (L263) and direct string join c.gcif = e.gcif (L311),
      per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2, L5, L16).
*/

-- [PROD -> Final SELECT (03_ent_wl3_cnsty_acct.sql L272-312)]
-- [PROD] New columns added via LEFT JOIN acct_meta a ON c.acct_num = a.acct_num (L308-309):
--        a.cal_dt, a.ucif, a.wrkf_id (matching CNTPTY_CNSTY_ASES L928-931 in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
SELECT
    acct_number                                                             -- [PROD] c.acct_num
    , a.gcif                                                                -- [PROD] c.gcif (9-char LPAD STRING)
    , domestic_no_monthly_outlier_ind                                       -- [PROD] Renamed to c.dom_no_mo_outlier_ind
    , domestic_consistency_ind                                              -- [PROD] Renamed to c.dom_12m_cnsty_ind
    , foreign_country_dist_consistent_ind                                   -- [PROD] Renamed to c.fgn_ctry_dist_cnsty_ind
    , foreign_country_consistent_ind                                        -- [PROD] Renamed to c.fgn_ctry_cnsty_ind
    , review_dates_list                                                     -- [PROD] e.review_dates_list
    , last_review_date                                                      -- [PROD] e.last_review_date
    , estr_tagging_list                                                     -- [PROD] e.estr_tagging_list
    , estr_raised_ind                                                       -- [PROD] e.estr_raised_ind
    -- [PROD] CRITICAL BUGFIX + rename + TINYINT cast (L286-306):
    --        Dev's raw `!= 0` returned UNKNOWN (false) when the other leg was NULL (e.g., domestic-only accounts
    --        with no foreign remittances, or foreign-only accounts). Prod wraps all 4 checks in COALESCE(..., 1) <> 0:
    --          ((c.dom_no_mo_outlier_ind = 1 AND c.dom_12m_cnsty_ind = 1
    --            AND COALESCE(c.fgn_ctry_dist_cnsty_ind, 1) <> 0 AND COALESCE(c.fgn_ctry_cnsty_ind, 1) <> 0)
    --           OR (c.fgn_ctry_dist_cnsty_ind = 1 AND c.fgn_ctry_cnsty_ind = 1
    --            AND COALESCE(c.dom_no_mo_outlier_ind, 1) <> 0 AND COALESCE(c.dom_12m_cnsty_ind, 1) <> 0))
    --          AND e.last_review_date IS NOT NULL AND e.estr_raised_ind = 0
    --        Cast to TINYINT and renamed to fl_wl3_cnsty.
    , CASE
        WHEN

        (((domestic_no_monthly_outlier_ind = 1 AND domestic_consistency_ind =1) AND (foreign_country_dist_consistent_ind != 0 AND foreign_country_consistent_ind != 0)) OR ((foreign_country_dist_consistent_ind = 1 AND foreign_country_consistent_ind =1) AND (domestic_no_monthly_outlier_ind != 0 AND domestic_consistency_ind !=0)))
        AND (last_review_date IS NOT NULL AND estr_raised_ind = 0 )
            THEN 1
        ELSE 0
     END AS consistency_ind
FROM
(
    -- [PROD -> CTE: combined_cnsty (03_ent_wl3_cnsty_acct.sql L244-259)]
    SELECT
        COALESCE(a.acct_number, b.acct_number, c.acct_number, d.acct_number) as acct_number -- [PROD] COALESCE(d1.acct_num, d2.acct_num, f1.acct_num, f2.acct_num) AS acct_num
        , COALESCE(a.gcif, b.gcif, c.gcif, d.gcif) as gcif                  -- [PROD] COALESCE(d1.gcif, d2.gcif, f1.gcif, f2.gcif) AS gcif
        , domestic_no_monthly_outlier_ind                                   -- [PROD] d1.dom_no_mo_outlier_ind
        , domestic_consistency_ind                                          -- [PROD] d2.dom_12m_cnsty_ind
        , foreign_country_dist_consistent_ind                               -- [PROD] f1.fgn_ctry_dist_cnsty_ind
        , foreign_country_consistent_ind                                    -- [PROD] f2.fgn_ctry_cnsty_ind
    FROM
    (
        -- [PROD] Replaced materialized table + year/month/day filter with inline CTE dom_no_outlier d1 (L107-124)
        SELECT *
        FROM dataiku_db.${projectKey}_domestic_monthly_consistent_ind_acctlevel
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a
    FULL OUTER JOIN
    (
        -- [PROD] Replaced materialized table + year/month/day filter with inline CTE dom_12m_cnsty d2 (L138-154)
        SELECT *
        FROM dataiku_db.${projectKey}_domestic_12m_consistent_ind_acctlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) b
    ON a.acct_number = b.acct_number                                        -- [PROD] ON d1.acct_num = d2.acct_num
    FULL OUTER JOIN
    (
        -- [PROD] Replaced materialized table + year/month/day filter with inline CTE fgn_dist_cnsty f1 (L234-241)
        SELECT *
        FROM dataiku_db.${projectKey}_foreign_consistent_countries_dist_ind_acctlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) c
    ON COALESCE(a.acct_number, b.acct_number) = c.acct_number               -- [PROD] ON COALESCE(d1.acct_num, d2.acct_num) = f1.acct_num
    FULL OUTER JOIN
    (
        -- [PROD] Replaced materialized table + year/month/day filter with inline CTE fgn_ctry_cnsty f2 (L182-194)
        SELECT *
        fROM dataiku_db.${projectKey}_foreign_consistent_countries_ind_acctlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) d
    ON COALESCE(a.acct_number, b.acct_number, c.acct_number) = d.acct_number -- [PROD] ON COALESCE(d1.acct_num, d2.acct_num, f1.acct_num) = f2.acct_num
) a
LEFT JOIN
(
    -- [PROD -> CTE: estr_ref (03_ent_wl3_cnsty_acct.sql L261-270)]
    -- [PROD] Explicit column projection + standardized 9-char LPAD STRING GCIF:
    --        LPAD(CAST(gcif AS STRING), 9, '0') AS gcif
    --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2, L5, L16: 9-char LPAD GCIF).
    SELECT *
    -- [PROD] Mapped manual dev file to my_eprd_tb_si.si943015_estr_list_custlevel (L268)
    FROM dataiku_db.${projectKey}_estr_list_custlevel b
    -- [PROD] Bugfix: Replaced hardcoded date ('2026'/'05'/'13') with parameterized partition filter:
    --        WHERE concat_ws('-', year, month, day) = '${estr_table_day_key}' (L269)
    WHERE year = '2026'
    AND month = '05'
    AND day = '13'
) b
-- [PROD] Replaced INT cast join with direct string join on 9-char LPAD GCIF keys: ON c.gcif = e.gcif (L311)
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2, L5, L16).
ON CAST(a.gcif as int) = CAST(b.gcif as int)
;
