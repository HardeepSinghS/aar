WITH casa_accts AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        acct_id,
        acct_num,
        txn_strt_dt,
        txn_end_dt
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
),

acct_months AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        acct_id,
        acct_num,
        ADD_MONTHS(
            TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
            m.pos
        ) AS me_dt
    FROM casa_accts
    LATERAL VIEW POSEXPLODE(
        SPLIT(
            SPACE(
                CAST(
                    MONTHS_BETWEEN(
                        TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                        TRUNC(CAST(txn_strt_dt AS DATE), 'MM')
                    ) AS INT
                )
            ),
            ''
        )
    ) m AS pos, dummy
)

INSERT OVERWRITE TABLE getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                    AS cal_dt,
    CAST(wrkf_id AS STRING)                 AS wrkf_id,
    CAST(gcif AS STRING)                    AS gcif,
    CAST(ucif AS BIGINT)                    AS ucif,
    CAST(rview_prd AS STRING)               AS rview_prd,
    CAST(acct_id AS BIGINT)                 AS acct_id,
    CAST(acct_num AS STRING)                AS acct_num,
    CAST(DATE_FORMAT(me_dt, 'yyyy-MM') AS STRING) AS rview_mo,
    CAST(DATE_FORMAT(me_dt, 'yyyy') AS STRING)    AS txn_yr,
    CAST(DATE_FORMAT(me_dt, 'MM') AS STRING)      AS txn_mo,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_ACCT_REV_REF'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM acct_months

