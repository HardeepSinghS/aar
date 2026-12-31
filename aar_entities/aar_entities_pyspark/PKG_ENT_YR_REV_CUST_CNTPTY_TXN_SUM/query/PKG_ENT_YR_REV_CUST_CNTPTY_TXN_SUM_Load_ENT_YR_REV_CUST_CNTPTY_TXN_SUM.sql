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
    FROM getObjectName("L","ent_yr_rev_acct_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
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

INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_cust_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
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
    )                                              AS fl_2_suspc_cntpty,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_YR_REV_CUST_CNTPTY_TXN_SUM'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM cust_cntpty_agg

