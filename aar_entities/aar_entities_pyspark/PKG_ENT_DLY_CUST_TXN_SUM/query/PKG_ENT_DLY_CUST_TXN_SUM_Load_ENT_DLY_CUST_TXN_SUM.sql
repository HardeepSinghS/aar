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
    FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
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
        (CASE WHEN CONCAT_WS(
                ', ',
                SORT_ARRAY(
                    COLLECT_SET(
                        CASE WHEN TRIM(kw.kywd) <> '' THEN TRIM(kw.kywd) ELSE NULL END
                    )
                )
            ) = '' THEN NULL ELSE CONCAT_WS(
                ', ',
                SORT_ARRAY(
                    COLLECT_SET(
                        CASE WHEN TRIM(kw.kywd) <> '' THEN TRIM(kw.kywd) ELSE NULL END
                    )
                )
            ) END) AS sens_gmbl_kywd_list
    FROM dly_acct
    LATERAL VIEW OUTER EXPLODE(SPLIT(COALESCE(sens_gmbl_kywd_list, ''), ',\\s*')) kw AS kywd
    GROUP BY
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id
)

INSERT OVERWRITE TABLE getObjectName("L","ent_dly_cust_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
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
    CAST(CASE WHEN t.dly_small_gmbl_cr_cnt > 10 THEN 1 ELSE 0 END AS TINYINT) AS dly_g10_gmbl_cr_ind,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_DLY_CUST_TXN_SUM'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM cust_totals t
LEFT JOIN cust_keywords k
    ON t.cal_dt = k.cal_dt
   AND t.txn_dt = k.txn_dt
   AND t.gcif = k.gcif
   AND t.ucif = k.ucif
   AND t.wrkf_id = k.wrkf_id

