/*
================================================================================
FILE_NAME:         11_ent_yr_rev_cust_cntpty_txn_sum.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         4 (Yearly Customer-Counterparty Transaction Summary)
SOURCE_RECIPES:    15_CNTPTY_TXN/03_compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #11, 18 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_yr_rev_cust_cntpty_txn_sum
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, cntpty)
NOTES:
  - Uses V4 column name cntpty_nm_match_ind (Decision 2).
  - Replaces broken nested-SUM without inner GROUP BY in Dataiku with clean CTE.
================================================================================
*/

WITH cust_cntpty_agg AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cntpty,
        SUM(yrly_cntpty_dr_amt) AS yrly_cntpty_dr_amt,
        SUM(yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt,
        SUM(yrly_cntpty_cr_amt) AS yrly_cntpty_cr_amt,
        SUM(yrly_cntpty_cr_cnt) AS yrly_cntpty_cr_cnt,
        n_cntpty_nm_match,
        cntpty_nm_match_ind,
        cntpty_ucif,
        cntpty_gcif,
        cntpty_idstry_desc,
        cntpty_final_al,
        cntpty_mule_mlex_info_source,
        cntpty_mule_mlex_resolution
    FROM my_eprd_tb_fcc_cdd.ent_yr_rev_acct_cntpty_txn_sum
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cntpty,
        n_cntpty_nm_match,
        cntpty_nm_match_ind,
        cntpty_ucif,
        cntpty_gcif,
        cntpty_idstry_desc,
        cntpty_final_al,
        cntpty_mule_mlex_info_source,
        cntpty_mule_mlex_resolution
)

SELECT
    CAST(cal_dt AS DATE)                           AS cal_dt,
    CAST(gcif AS STRING)                           AS gcif,
    CAST(ucif AS BIGINT)                           AS ucif,
    CAST(wrkf_id AS STRING)                        AS wrkf_id,
    CAST(cntpty AS STRING)                         AS cntpty,
    CAST(yrly_cntpty_dr_amt AS DECIMAL(18,6))      AS yrly_cntpty_dr_amt,
    CAST(yrly_cntpty_dr_cnt AS INT)                AS yrly_cntpty_dr_cnt,
    CAST(yrly_cntpty_cr_amt AS DECIMAL(18,6))      AS yrly_cntpty_cr_amt,
    CAST(yrly_cntpty_cr_cnt AS INT)                AS yrly_cntpty_cr_cnt,
    CAST(n_cntpty_nm_match AS INT)                 AS n_cntpty_nm_match,
    CAST(cntpty_nm_match_ind AS TINYINT)           AS cntpty_nm_match_ind,
    CAST(cntpty_ucif AS STRING)                    AS cntpty_ucif,
    CAST(cntpty_gcif AS STRING)                    AS cntpty_gcif,
    CAST(cntpty_idstry_desc AS STRING)             AS cntpty_idstry_desc,
    CAST(cntpty_final_al AS STRING)                AS cntpty_final_al,
    CAST(cntpty_mule_mlex_info_source AS STRING)   AS cntpty_mule_mlex_info_source,
    CAST(cntpty_mule_mlex_resolution AS STRING)    AS cntpty_mule_mlex_resolution,
    CAST(
        CASE
            WHEN (yrly_cntpty_dr_cnt > 150 OR yrly_cntpty_cr_cnt > 150)
             AND TRIM(cntpty_final_al) != 'NA'
                THEN 1
            WHEN yrly_cntpty_cr_amt > 25000
             AND cntpty_mule_mlex_info_source IN ('MULE', 'MLEX')
             AND cntpty_mule_mlex_resolution = 'TH'
             AND TRIM(cntpty_final_al) != 'NA'
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                              AS fl_2_suspc_cntpty
FROM cust_cntpty_agg
;
