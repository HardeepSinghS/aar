/*
Annotations:
file_name: "51_dataiku_aar_pass_through_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 6 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_daily_pass_through_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_annual_pass_through_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_annual_adb_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_pass_through_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/06_ent_br6_pass_thru_indstry.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_BUSN_RULE_ACCT_13_YES
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv: CUST_RISK_PRFL Col 35 L1308, ACCT_RISK_PRFL Col 107 L1511,
  YR_REV_ACCT_MTRC Col 70-72 L1133-1135.)
- Consolidates this final assembly query (along with files 47, 48, 49, 50) into 06_ent_br6_pass_thru_indstry.sql:
    * Subquery a (inner a: daily_pass_through_ind_acctlevel)  -> CTE daily_summary  (L110-121)
    * Subquery a (inner b: annual_pass_through_ind_acctlevel) -> CTE annual_summary (L123-130)
    * Subquery b (annual_adb_acctlevel, file 46)              -> Pre-computed on ENT_CUST_ACCT_REL_DLY_SNAP
                                                                 (anl_adb, n_months_adb_data; folded into
                                                                 base_data/02) and read in CTE elig_accts (L21-48)
    * Outer SELECT + FULL OUTER JOIN assembly                 -> Final SELECT       (L132-190)
- Key refactors & bugfixes:
    * Eliminates awkward FULL OUTER JOIN + GROUP BY over 17 columns (including 4 ARRAY columns, which is
      unsupported/error-prone in Hive/Spark SQL!) and replaces it with `elig_accts a LEFT JOIN daily_summary ds
      ON a.acct_num = ds.acct_num LEFT JOIN annual_summary an ON a.acct_num = an.acct_num WHERE ds.acct_num IS
      NOT NULL OR an.acct_num IS NOT NULL` (L183-189).
    * Unifies files 49 and 51: adds n_days_hit (COALESCEd to 0) and replaces unbounded COLLECT_SET arrays from
      file 50 with top-10 formatted COLLECT_LIST arrays (top10_txn_dt_list, top10_cr_amt_list, top10_dr_amt_list,
      top10_ratio_list).
    * Adds standard keys cal_dt and wrkf_id; casts anl_cr_amt/anl_dr_amt to DECIMAL(20,2) and all 4 indicator
      flags (fl_dly_pass_thru, fl_anl_pass_thru, low_anl_adb_ind, fl_br6_pass_thru) to TINYINT.
    * Intermediate column daily_or_annual_passthrough_acctlevel_red_flag is dropped (inlined directly into
      fl_br6_pass_thru CASE expression, L168-182).
*/

-- [PROD -> Final SELECT (06_ent_br6_pass_thru_indstry.sql L132-190)]
-- [PROD] Adds a.cal_dt (L133), a.wrkf_id (L138), and COALESCE(ds.n_days_hit, 0) AS n_days_hit (L144).
SELECT
    a.*
    , b.acct_id                                     -- [PROD] a.acct_id (from CTE elig_accts, L135)
    , b.n_months_data                               -- [PROD] Renamed to a.n_months_adb_data (from CTE elig_accts, L166)
    , b.avg_annual_adb                              -- [PROD] Renamed to a.anl_adb (from CTE elig_accts, L165)
    , b.low_annual_adb_acctlevel_ind                -- [PROD] Renamed to low_anl_adb_ind = CAST(CASE WHEN a.anl_adb <= 100 THEN 1 ELSE 0 END AS TINYINT) (L167)
    -- [PROD] Renamed to fl_br6_pass_thru, explicitly cast to TINYINT (L168-182); inlines the
    --        daily-OR-annual condition directly with `AND a.anl_adb <= 100`.
    , CASE
         WHEN daily_or_annual_passthrough_acctlevel_red_flag = 1 AND low_annual_adb_acctlevel_ind = 1
             THEN 1
         ELSE 0
     END AS passthrough_acctlevel_red_flag
FROM
(
    -- [PROD] Replaced FULL OUTER JOIN + GROUP BY (over ARRAY columns!) with
    --        elig_accts a LEFT JOIN daily_summary ds LEFT JOIN annual_summary an (L183-189)
    --        filtered by WHERE ds.acct_num IS NOT NULL OR an.acct_num IS NOT NULL.
    SELECT
         COALESCE(a.acct_number, b.acct_number) as acct_number              -- [PROD] a.acct_num (L134; from CTE elig_accts)
         , COALESCE(a.gcif, b.gcif) as gcif                                 -- [PROD] a.gcif (L136; 9-char LPAD STRING)
         , COALESCE(a.v_ucif_id, b.v_ucif_id) as v_ucif_id                  -- [PROD] a.ucif (L137; BIGINT)
         , COALESCE(a.v_legal_structure, b.v_legal_structure) as v_legal_structure -- [PROD] a.v_legal_structure (L139)
         , COALESCE(a.v_industry_desc, b.v_industry_desc) as v_industry_desc -- [PROD] a.v_industry_desc (L140)
         , COALESCE(a.industry_type_mapped, b.industry_type_mapped) as industry_type_mapped -- [PROD] a.industry_type (L141)
         , a.daily_credit_rf_threshold                                      -- [PROD] a.dly_cr_threshold (L142)
         , a.txn_date_set                                                   -- [PROD] ds.top10_txn_dt_list (L145; top-10 COLLECT_LIST)
         , a.daily_credit_amt_set                                           -- [PROD] ds.top10_cr_amt_list (L146; top-10 formatted COLLECT_LIST)
         , a.daily_debit_amt_set                                            -- [PROD] ds.top10_dr_amt_list (L147; top-10 formatted COLLECT_LIST)
         , a.daily_debit_credit_ratio_set                                   -- [PROD] ds.top10_ratio_list  (L148; top-10 formatted COLLECT_LIST)
         , a.daily_pass_through_acctlevel_red_flag                          -- [PROD] COALESCE(ds.fl_dly_pass_thru, CAST(0 AS TINYINT)) AS fl_dly_pass_thru (L149)
         , b.annual_credit_rf_threshold                                     -- [PROD] a.anl_cr_threshold (L143)
         , b.annual_ttl_credit_amt                                          -- [PROD] CAST(an.anl_cr_amt AS DECIMAL(20,2)) AS anl_cr_amt (L150)
         , b.annual_ttl_debit_amt                                           -- [PROD] CAST(an.anl_dr_amt AS DECIMAL(20,2)) AS anl_dr_amt (L151)
         , b.annual_debit_credit_ratio                                      -- [PROD] anl_dr_cr_ratio (L152-155)
         , b.annual_pass_through_acctlevel_red_flag                         -- [PROD] fl_anl_pass_thru (TINYINT, L156-164)
         -- [PROD] Dropped intermediate column; daily-OR-annual logic inlined directly into fl_br6_pass_thru (L168-182).
         , CASE
              WHEN SUM(COALESCE(daily_pass_through_acctlevel_red_flag,0)) >= 1 OR SUM(COALESCE(annual_pass_through_acctlevel_red_flag,0)) >= 1
                 THEN 1
              ELSE 0
            END AS daily_or_annual_passthrough_acctlevel_red_flag
    FROM
    (
        -- [PROD -> CTE: daily_summary (06_ent_br6_pass_thru_indstry.sql L110-121)]
        SELECT
            acct_number
            , gcif
            , v_ucif_id
            , v_legal_structure
            , v_industry_desc
            , industry_type_mapped
            , daily_credit_rf_threshold
            , txn_date_set
            , daily_credit_amt_set
            , daily_debit_amt_set
            , daily_debit_credit_ratio_set
            , daily_pass_through_acctlevel_red_flag
        FROM dataiku_db.${projectKey}_daily_pass_through_ind_acctlevel a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a
    -- [PROD] Replaced FULL OUTER JOIN + GROUP BY with elig_accts LEFT JOIN daily_summary LEFT JOIN annual_summary (L183-189)
    FULL OUTER JOIN
    (
        -- [PROD -> CTE: annual_summary (06_ent_br6_pass_thru_indstry.sql L123-130)]
        SELECT
            acct_number
            , gcif
            , v_ucif_id
            , v_legal_structure
            , v_industry_desc
            , industry_type_mapped
            , annual_credit_rf_threshold
            , ttl_credit_amt as annual_ttl_credit_amt
            , ttl_debit_amt as annual_ttl_debit_amt
            , debit_credit_ratio as annual_debit_credit_ratio
            , annual_pass_through_acctlevel_red_flag
        FROM dataiku_db.${projectKey}_annual_pass_through_ind_acctlevel
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) b
    ON a.acct_number = b.acct_number
    -- [PROD] Eliminated redundant GROUP BY (including 4 ARRAY columns) by driving from 1-row-per-account CTE elig_accts
    GROUP BY
           COALESCE(a.acct_number, b.acct_number)
         , COALESCE(a.gcif, b.gcif)
         , COALESCE(a.v_ucif_id, b.v_ucif_id)
         , COALESCE(a.v_legal_structure, b.v_legal_structure)
         , COALESCE(a.v_industry_desc, b.v_industry_desc)
         , COALESCE(a.industry_type_mapped, b.industry_type_mapped)
         , a.daily_credit_rf_threshold
         , a.txn_date_set
         , a.daily_credit_amt_set
         , a.daily_debit_amt_set
         , a.daily_debit_credit_ratio_set
         , a.daily_pass_through_acctlevel_red_flag
         , b.annual_credit_rf_threshold
         , b.annual_ttl_credit_amt
         , b.annual_ttl_debit_amt
         , b.annual_debit_credit_ratio
         , b.annual_pass_through_acctlevel_red_flag
) a
-- [PROD] Eliminated separate annual_adb_acctlevel join: file 46 was folded into 02_ent_cust_acct_rel_dly_snap.sql,
--        so acct_id, anl_adb, and n_months_adb_data come directly from ENT_CUST_ACCT_REL_DLY_SNAP in CTE elig_accts (L27, L32-33).
LEFT JOIN
(
    SELECT
        acct_num
        , acct_id
        , n_months_data
        , avg_annual_adb
        , CASE
              WHEN avg_annual_adb <= 100
                 THEN 1
              ELSE 0
         END AS low_annual_adb_acctlevel_ind
    FROM dataiku_db.${projectKey}_annual_adb_acctlevel
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) b
ON a.acct_number = b.acct_num
;
