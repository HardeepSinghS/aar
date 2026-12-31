/*
================================================================================
FILE_NAME:         09_ent_yr_rev_cust_mtrc.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         5 (Yearly Review Customer Metrics)
SOURCE_RECIPES:    14_TXN_Zone/05_compute_ENT_YR_REV_CUST_MTRC.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #9, 13 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_yr_rev_cust_mtrc
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id)
NOTES:
  - Uses V4 column name fl_7_yrly_clean_cr_amt (Decision 2).
================================================================================
*/

WITH yr_txn AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        legal_strc,
        SUM(tot_yrly_cr_amt)        AS tot_yrly_cr_amt,
        SUM(tot_yrly_dr_amt)        AS tot_yrly_dr_amt,
        SUM(tot_yrly_cr_cnt)        AS tot_yrly_cr_cnt,
        SUM(tot_yrly_dr_cnt)        AS tot_yrly_dr_cnt,
        SUM(fl_7_yrly_clean_cr_amt) AS fl_7_yrly_clean_cr_amt
    FROM my_eprd_tb_fcc_cdd.ent_yr_rev_acct_mtrc
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        legal_strc
),

cust AS (
    SELECT
        ucif,
        org_size,
        legal_strc,
        paidup_cap,
        inc_dt,
        sngl_cp_ind,
        txn_end_dt
    FROM my_eprd_tb_fcc_cdd.ent_cust_prfl_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
)

SELECT
    CAST(yr_txn.cal_dt AS DATE)                             AS cal_dt,
    CAST(yr_txn.gcif AS STRING)                             AS gcif,
    CAST(yr_txn.ucif AS BIGINT)                             AS ucif,
    CAST(yr_txn.wrkf_id AS STRING)                          AS wrkf_id,
    CAST(yr_txn.legal_strc AS STRING)                       AS legal_strc,
    CAST(cust.paidup_cap AS DECIMAL(18,6))                  AS paidup_cap,
    CAST(DATEDIFF(cust.txn_end_dt, cust.inc_dt) AS INT)     AS txn_end_dt_inc_dt_diff,
    CAST(cust.sngl_cp_ind AS TINYINT)                       AS sngl_cp_ind,
    CAST(yr_txn.tot_yrly_cr_amt AS DECIMAL(18,6))           AS tot_yrly_cr_amt,
    CAST(yr_txn.tot_yrly_dr_amt AS DECIMAL(18,6))           AS tot_yrly_dr_amt,
    CAST(yr_txn.tot_yrly_cr_cnt AS INT)                     AS tot_yrly_cr_cnt,
    CAST(yr_txn.tot_yrly_dr_cnt AS INT)                     AS tot_yrly_dr_cnt,
    CAST(yr_txn.fl_7_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_7_yrly_clean_cr_amt
FROM yr_txn
LEFT JOIN cust
    ON yr_txn.ucif = cust.ucif
;
