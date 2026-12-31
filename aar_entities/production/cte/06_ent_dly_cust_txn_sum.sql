/*
================================================================================
FILE_NAME:         06_ent_dly_cust_txn_sum.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         4 (Daily Customer Transaction Summary)
SOURCE_RECIPES:    14_TXN_Zone/03_compute_ENT_DLY_CUST_TXN_SUM.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #6, 12 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_dly_cust_txn_sum
PRIMARY_KEY:       (cal_dt, txn_dt, gcif, ucif, wrkf_id)
NOTES:
  - Aggregates ent_dly_acct_txn_sum at customer-day level without duplicating sums
    when exploding sens_gmbl_kywd_list (separate numeric & keyword CTEs).
  - Outputs sens_gmbl_kywd_list as comma-delimited STRING per V4 Decision 3.
================================================================================
*/

WITH dly_acct AS (
    SELECT
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id,
        dly_cr_amt,
        dly_cr_cnt,
        dly_dr_amt,
        dly_dr_cnt,
        dly_small_gmbl_cr_cnt,
        sens_gmbl_kywd_list
    FROM my_eprd_tb_fcc_cdd.ent_dly_acct_txn_sum
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

cust_totals AS (
    SELECT
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id,
        SUM(dly_cr_amt)            AS dly_cr_amt,
        SUM(dly_cr_cnt)            AS dly_cr_cnt,
        SUM(dly_dr_amt)            AS dly_dr_amt,
        SUM(dly_dr_cnt)            AS dly_dr_cnt,
        SUM(dly_small_gmbl_cr_cnt) AS dly_small_gmbl_cr_cnt
    FROM dly_acct
    GROUP BY
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id
),

cust_keywords AS (
    SELECT
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id,
        NULLIF(
            CONCAT_WS(
                ', ',
                SORT_ARRAY(
                    COLLECT_SET(
                        CASE WHEN TRIM(kw.kywd) <> '' THEN TRIM(kw.kywd) ELSE NULL END
                    )
                )
            ),
            ''
        ) AS sens_gmbl_kywd_list
    FROM dly_acct
    LATERAL VIEW OUTER EXPLODE(SPLIT(COALESCE(sens_gmbl_kywd_list, ''), ',\\s*')) kw AS kywd
    GROUP BY
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id
)

SELECT
    CAST(t.cal_dt AS DATE)                                             AS cal_dt,
    CAST(t.txn_dt AS DATE)                                             AS txn_dt,
    CAST(t.gcif AS STRING)                                             AS gcif,
    CAST(t.ucif AS BIGINT)                                             AS ucif,
    CAST(t.wrkf_id AS STRING)                                          AS wrkf_id,
    CAST(t.dly_cr_amt AS DECIMAL(18,6))                                AS dly_cr_amt,
    CAST(t.dly_cr_cnt AS INT)                                          AS dly_cr_cnt,
    CAST(t.dly_dr_amt AS DECIMAL(18,6))                                AS dly_dr_amt,
    CAST(t.dly_dr_cnt AS INT)                                          AS dly_dr_cnt,
    CAST(t.dly_small_gmbl_cr_cnt AS INT)                               AS dly_small_gmbl_cr_cnt,
    CAST(k.sens_gmbl_kywd_list AS STRING)                              AS sens_gmbl_kywd_list,
    CAST(CASE WHEN t.dly_small_gmbl_cr_cnt > 10 THEN 1 ELSE 0 END AS TINYINT) AS dly_g10_gmbl_cr_ind
FROM cust_totals t
LEFT JOIN cust_keywords k
    ON t.cal_dt = k.cal_dt
   AND t.txn_dt = k.txn_dt
   AND t.gcif = k.gcif
   AND t.ucif = k.ucif
   AND t.wrkf_id = k.wrkf_id
;
