/*
Annotations:
file_name: "49_dataiku_aar_passthrough_acctlevel_industry_writeup.sql"
file_type: "sql"
dataiku_zone: "Business Rule 6 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_annual_pass_through_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_annual_adb_acctlevel"
  - "dataiku_db.cddc_aar_entities_daily_pass_through_txn_casa_filtered"
outputs:
  - "dataiku_db.cddc_aar_entities_passthrough_acctlevel_industry_writeup"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/06_ent_br6_pass_thru_indstry.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_BUSN_RULE_ACCT_13_YES
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv: CUST_RISK_PRFL Col 35 L1308, ACCT_RISK_PRFL Col 107 L1511,
  YR_REV_ACCT_MTRC Col 70-72 L1133-1135.)
- Standalone writeup table dataiku_db.cddc_aar_entities_passthrough_acctlevel_industry_writeup is retired;
  this file is consolidated with files 47, 48, 50, 51 into 06_ent_br6_pass_thru_indstry.sql:
    * Inner subquery a (ROW_NUMBER ranking)   -> CTE daily_hits     (L93-108)
    * Outer subquery a (count + top-10 lists) -> CTE daily_summary  (L110-121)
    * Subquery b (annual pass-through)        -> CTE annual_summary (L123-130) + final SELECT (L150-164)
    * Subquery c (annual ADB)                 -> Pre-computed on ENT_CUST_ACCT_REL_DLY_SNAP (anl_adb,
                                                 n_months_adb_data; file 46 folded into base_data/02)
                                                 and read directly in CTE elig_accts (L32-33)
    * Outer SELECT (final flag + output)      -> Final SELECT       (L132-190)
- Key refactors & bugfixes:
    * Bugfix (n_days_hit capped at 10): Dev applied `WHERE rnk <= 10` (L61) BEFORE `COUNT(*)` (L38),
      silently capping n_days_hit at 10! Prod counts ALL hit days in CTE daily_summary (`COUNT(*)`, L113)
      and restricts only the 4 arrays via `CASE WHEN rnk <= 10` inside `COLLECT_LIST` (L114-117).
    * Bugfix (COLLECT_SET -> COLLECT_LIST): Dev used `COLLECT_SET` on formatted amounts/ratios/dates,
      which deduplicated repeated values across days and broke index alignment between the 4 arrays.
      Prod switches to `COLLECT_LIST` (L114-117) to preserve 1:1 row cardinality across the 4 arrays.
    * Bugfix (annual-only accounts dropped & flag logic): Dev drove the query from daily-hit accounts (a)
      via LEFT JOIN to annual (b), omitting accounts that triggered ONLY the annual pass-through rule,
      and checked only `avg_annual_adb <= 100` for passthrough_acctlevel_red_flag (L17-21). Prod drives
      from elig_accts LEFT JOIN daily_summary LEFT JOIN annual_summary (WHERE ds.acct_num IS NOT NULL OR
      an.acct_num IS NOT NULL, L183-189) and checks `(daily OR annual) AND anl_adb <= 100` (L168-182).
    * Adds cal_dt, acct_id, wrkf_id, v_legal_structure, v_industry_desc, industry_type, fl_dly_pass_thru,
      n_months_adb_data, low_anl_adb_ind to unified output schema.
*/

-- [PROD -> Final SELECT (06_ent_br6_pass_thru_indstry.sql L132-190)]
SELECT
    sub_table.*
    , c.avg_annual_adb                              -- [PROD] Renamed to a.anl_adb (L165; sourced from ENT_CUST_ACCT_REL_DLY_SNAP via CTE elig_accts)
    -- [PROD] Split into two explicit TINYINT flags in final SELECT:
    --        * low_anl_adb_ind = CAST(CASE WHEN a.anl_adb <= 100 THEN 1 ELSE 0 END AS TINYINT) (L167)
    --        * fl_br6_pass_thru = CAST(CASE WHEN (COALESCE(ds.fl_dly_pass_thru, 0) = 1 OR annual_rule)
    --          AND a.anl_adb <= 100 THEN 1 ELSE 0 END AS TINYINT) (L168-182)
    --        (Bugfix: dev only checked avg_annual_adb <= 100 and missed annual-only pass-through accounts.)
    , CASE
         WHEN avg_annual_adb <=100
             THEN 1
         ELSE 0
      END AS passthrough_acctlevel_red_flag
FROM
(
    SELECT
        a.*
        , b.annual_credit_rf_threshold              -- [PROD] a.anl_cr_threshold (L143; from CTE elig_accts)
        , b.ttl_credit_amt as annual_credit_amt     -- [PROD] CAST(an.anl_cr_amt AS DECIMAL(20,2)) AS anl_cr_amt (L150)
        , b.ttl_debit_amt as annual_debit_amt       -- [PROD] CAST(an.anl_dr_amt AS DECIMAL(20,2)) AS anl_dr_amt (L151)
        , b.debit_credit_ratio as annual_debit_credit_ratio -- [PROD] Renamed to anl_dr_cr_ratio (L152-155)
        , b.annual_pass_through_acctlevel_red_flag  -- [PROD] Renamed to fl_anl_pass_thru (TINYINT, L156-164)
    FROM
    (
        -- [PROD -> CTE: daily_summary (06_ent_br6_pass_thru_indstry.sql L110-121)]
        SELECT
            acct_number                             -- [PROD] acct_num (only grouping key in CTE daily_summary, L120)
            , gcif                                  -- [PROD] Carried from CTE elig_accts in final SELECT (L136)
            , v_ucif_id                             -- [PROD] Carried as a.ucif from CTE elig_accts (L137)
            , daily_credit_rf_threshold             -- [PROD] Carried as a.dly_cr_threshold from CTE elig_accts (L142)
            -- [PROD] Bugfix: COUNT(*) now runs over ALL hit days before top-10 filtering (L113),
            --        with COALESCE(ds.n_days_hit, 0) in final SELECT (L144). Dev capped n_days_hit at 10 via WHERE rnk <= 10!
            , count(*) as n_days_hit
            -- [PROD] Bugfix: COLLECT_SET -> COLLECT_LIST(CASE WHEN rnk <= 10 THEN ... END) (L114-117),
            --        preserving 1:1 row alignment across the 4 parallel arrays (renamed top10_*_list):
            , COLLECT_SET(txn_date) as txn_date_set                 -- [PROD] top10_txn_dt_list (L114)
            , COLLECT_SET(ttl_credit_amt) as ttl_credit_amt_set     -- [PROD] top10_cr_amt_list (L115)
            , COLLECT_SET(ttl_debit_amt) as ttl_debit_amt_Set       -- [PROD] top10_dr_amt_list (L116; also fixes casing '_Set')
            , COLLECT_SET(debit_credit_ratio) as debit_credit_ratio_set -- [PROD] top10_ratio_list (L117)
        FROM
        (
            -- [PROD -> CTE: daily_hits (06_ent_br6_pass_thru_indstry.sql L93-108)]
            -- [PROD] Reads from CTE daily_agg INNER JOIN elig_accts instead of intermediate table.
            SELECT
               acct_number                          -- [PROD] d.acct_num
                , gcif                              -- [PROD] Dropped here; carried via CTE elig_accts
                , v_ucif_id                         -- [PROD] Dropped here; carried via CTE elig_accts
                , date_format(txn_date, 'yyyy-MM-dd') as txn_date -- [PROD] DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str (L96)
                , daily_credit_rf_threshold         -- [PROD] Carried via CTE elig_accts
                -- [PROD] FORMAT_NUMBER(..., 2) moved into CTE daily_summary COLLECT_LIST expressions (L115-117)
                --        so numeric dly_cr_amt/dly_dr_amt/dly_dr_cr_ratio remain numeric in CTE daily_hits.
                , format_number(ttl_credit_amt,2) as ttl_credit_amt
                , format_number(ttl_debit_amt,2) as ttl_debit_amt
                , format_number(debit_credit_ratio,2) as debit_credit_ratio
                -- [PROD] ROW_NUMBER() OVER (PARTITION BY d.acct_num ORDER BY d.dly_cr_amt DESC) AS rnk (L100)
                , ROW_NUMBER() OVER(PARTITION BY acct_number ORDER BY ttl_credit_amt DESC) as rnk
            FROM dataiku_db.${projectKey}_daily_pass_through_txn_casa_filtered a
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            -- [PROD] Replaced by explicit daily hit criteria in CTE daily_hits WHERE (L104-107):
            --        a.dly_cr_threshold > 1 AND d.dly_cr_amt > a.dly_cr_threshold AND d.dly_dr_amt > 0 AND (d.dly_dr_amt / d.dly_cr_amt) > 0.95
            AND daily_passthrough_acctlevel_red_flag = 1
        ) a
        -- [PROD] Removed WHERE rnk <= 10 before GROUP BY (was capping n_days_hit at 10);
        --        moved rnk <= 10 inside CASE WHEN inside COLLECT_LIST in CTE daily_summary (L114-117).
        WHERE rnk <=10
        GROUP BY
            acct_number                             -- [PROD] GROUP BY acct_num only (L120)
            , gcif
            , v_ucif_id
            , daily_credit_rf_threshold
    ) a
    -- [PROD] Replaced with elig_accts a LEFT JOIN daily_summary ds LEFT JOIN annual_summary an (L183-189)
    --        so accounts qualifying ONLY on the annual rule are also retained.
    LEFT JOIN
    (
        -- [PROD -> CTE: annual_summary (06_ent_br6_pass_thru_indstry.sql L123-130)]
        SELECT *
        FROM dataiku_db.${projectKey}_annual_pass_through_ind_acctlevel b
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'

    ) b
    ON a.acct_number = b.acct_number
) sub_table
-- [PROD] Eliminated separate annual_adb_acctlevel join: file 46 was folded into 02_ent_cust_acct_rel_dly_snap.sql,
--        so anl_adb and n_months_adb_data are read directly from ENT_CUST_ACCT_REL_DLY_SNAP in CTE elig_accts (L32-33).
LEFT JOIN
(
    SELECT *
    FROM dataiku_db.${projectKey}_annual_adb_acctlevel c
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'

) c
ON sub_table.acct_number = c.ACCT_NUM;
