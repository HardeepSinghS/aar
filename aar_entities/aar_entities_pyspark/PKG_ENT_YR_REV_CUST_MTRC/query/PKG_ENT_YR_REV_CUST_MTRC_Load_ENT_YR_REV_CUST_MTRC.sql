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
    FROM getObjectName("L","ent_yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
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
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
)

INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_cust_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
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
    CAST(yr_txn.fl_7_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_7_yrly_clean_cr_amt,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_YR_REV_CUST_MTRC'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM yr_txn
LEFT JOIN cust
    ON yr_txn.ucif = cust.ucif

