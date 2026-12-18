/*
Annotations:
file_name: "18_dataiku_aar_minimal_activity_ind_acct_level.sql"
file_type: "sql"
dataiku_zone: "White list 2 - Minimal Activity"
inputs:
  - "dataiku_db.cddc_aar_entities_monthly_total_txn_amt_acct_level"
outputs:
  - "dataiku_db.cddc_aar_entities_minimal_activity_ind_acct_level"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/02_ent_wl2_min_actv_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL2_MIN_ACTV_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_ACCT_MTRC WL3 Minimal Activity slice in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv:
  Col 25 MAX_MO_CR_AMT L1088 decimal(18,6), Col 26 MAX_MO_DR_AMT L1089 decimal(18,6);
  feeds CUST_RISK_PRFL Col 47 FL_WHITELST_3_MIN_ACTV L1323).
- Consolidated with 17_dataiku_aar_monthly_total_credit_debit_amt.sql into 02_ent_wl2_min_actv_acct.sql:
    1. Inner subquery a -> CTE acct_max_monthly (L34-46), reading inline CTE monthly_totals (L16-32)
       instead of materialized dataiku_db.${projectKey}_monthly_total_txn_amt_acct_level.
    2. Outer SELECT     -> Final SELECT (L48-65), with explicit column list, DECIMAL(18,6) casts,
       and TINYINT cast for fl_wl2_min_actv.
- New lineage/key columns added: cal_dt, wrkf_id (matching YR_REV_ACCT_MTRC L1064 & L1067).
*/

-- [PROD -> Final SELECT (02_ent_wl2_min_actv_acct.sql L48-65)]
-- [PROD] Replaced SELECT * with explicit columns: cal_dt, gcif, ucif, wrkf_id, acct_num,
--        CAST(max_mo_cr_amt AS DECIMAL(18,6)) AS max_mo_cr_amt,
--        CAST(max_mo_dr_amt AS DECIMAL(18,6)) AS max_mo_dr_amt,
--        fl_wl2_min_actv (TINYINT).
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (YR_REV_ACCT_MTRC Col 25-26, L1088-1089, decimal(18,6)).
SELECT
    *
    -- [PROD] Renamed to fl_wl2_min_actv and explicitly cast to TINYINT (L56-63);
    --        preserves parameterized threshold: max_mo_cr_amt < CAST('${minimal_activity_threshold}' AS INT)
    --                                       AND max_mo_dr_amt < CAST('${minimal_activity_threshold}' AS INT)
    , CASE
         WHEN (max_ttl_monthly_credit_amt < CAST('${minimal_activity_threshold}' as int) AND max_ttl_monthly_debit_amt < CAST('${minimal_activity_threshold}' as int))
             THEN 1
         ELSE 0
      END AS minimal_activity_ind
FROM
(
    -- [PROD -> CTE: acct_max_monthly (02_ent_wl2_min_actv_acct.sql L34-46)]
    SELECT
        gcif                                                                -- [PROD] Plus cal_dt, wrkf_id added to SELECT & GROUP BY (L36-45)
        , v_ucif_id                                                         -- [PROD] Renamed to ucif (BIGINT)


        , acct_number                                                       -- [PROD] Renamed to acct_num
        , MAX(monthly_credit_amt) as max_ttl_monthly_credit_amt             -- [PROD] MAX(mo_cr_amt) AS max_mo_cr_amt (cast to DECIMAL(18,6) in Final SELECT)
        , MAX(monthly_debit_amt) as max_ttl_monthly_debit_amt               -- [PROD] MAX(mo_dr_amt) AS max_mo_dr_amt (cast to DECIMAL(18,6) in Final SELECT)
    -- [PROD] Reads from inline CTE monthly_totals (built from 17_dataiku_aar_monthly_total_credit_debit_amt.sql)
    --        instead of materialized intermediate table; year/month/day filter removed (filtered by cal_dt in monthly_totals).
    FROM dataiku_db.${projectKey}_monthly_total_txn_amt_acct_level a
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    -- [PROD] GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num (L44-45)
    GROUP BY
        gcif
        , v_ucif_id


        , acct_number
) a
;
