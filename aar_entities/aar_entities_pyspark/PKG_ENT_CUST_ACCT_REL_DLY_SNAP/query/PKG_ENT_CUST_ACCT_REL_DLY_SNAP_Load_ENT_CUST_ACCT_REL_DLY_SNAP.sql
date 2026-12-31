WITH cust_info AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        rview_prd,
        txn_strt_dt,
        txn_end_dt
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

acct_latest AS (
    SELECT
        acct_id,
        acct_num,
        acct_type,
        acct_sts,
        acct_clsd_ind,
        acct_opnd_dt,
        acct_clsd_dt,
        acct_sub_type,
        CAST(prmry_cust_id AS STRING) AS prmry_cust_id,
        prod_id,
        me_dt
    FROM (
        SELECT
            acct_id,
            acct_num,
            acct_type,
            acct_sts,
            acct_clsd_ind,
            acct_opnd_dt,
            acct_clsd_dt,
            acct_sub_type,
            prmry_cust_id,
            prod_id,
            me_dt,
            ROW_NUMBER() OVER (
                PARTITION BY prmry_cust_id, acct_id
                ORDER BY
                    CASE WHEN acct_clsd_dt IS NOT NULL THEN 1 ELSE 2 END,
                    acct_clsd_dt DESC,
                    me_dt DESC
            ) AS rn
        FROM getObjectName("L","acct_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
        WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) t
    WHERE rn = 1
),

prod_latest AS (
    SELECT
        prod_id,
        prod_level4_desc,
        prod_level5_desc
    FROM (
        SELECT
            prod_id,
            prod_level4_desc,
            prod_level5_desc,
            ROW_NUMBER() OVER (
                PARTITION BY prod_id
                ORDER BY me_dt DESC
            ) AS rn
        FROM getObjectName("L","prod_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
        WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) t
    WHERE rn = 1
),

bal_latest AS (
    SELECT
        acct_id,
        bal_outst_globl_amt
    FROM (
        SELECT
            acct_id,
            bal_outst_globl_amt,
            ROW_NUMBER() OVER (
                PARTITION BY acct_id
                ORDER BY me_dt DESC
            ) AS rn
        FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE CAST(record_deleted_flag AS STRING) = '0'
          AND me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) t
    WHERE rn = 1
),

adb_12m AS (
    SELECT
        c.cust_id,
        c.txn_strt_dt,
        c.txn_end_dt,
        a.acct_id,
        AVG(b.avg_bal_out_globl_amt) AS anl_adb
    FROM (
        SELECT DISTINCT cust_id, txn_strt_dt, txn_end_dt
        FROM cust_info
    ) c
    INNER JOIN (
        SELECT DISTINCT CAST(prmry_cust_id AS STRING) AS prmry_cust_id, acct_id
        FROM getObjectName("L","acct_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
        WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) a
        ON c.cust_id = a.prmry_cust_id
    INNER JOIN getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") b
        ON a.acct_id = b.acct_id
       AND CAST(b.record_deleted_flag AS STRING) = '0'
       AND b.me_dt BETWEEN c.txn_strt_dt AND c.txn_end_dt
    GROUP BY
        c.cust_id,
        c.txn_strt_dt,
        c.txn_end_dt,
        a.acct_id
)

INSERT OVERWRITE TABLE getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cust_info.cal_dt AS DATE)                                  AS cal_dt,
    CAST(acct.me_dt AS DATE)                                        AS me_dt,
    CAST(cust_info.gcif AS STRING)                                  AS gcif,
    CAST(cust_info.ucif AS BIGINT)                                  AS ucif,
    CAST(cust_info.wrkf_id AS STRING)                               AS wrkf_id,
    CAST(cust_info.rview_prd AS STRING)                             AS rview_prd,
    CAST(cust_info.txn_strt_dt AS DATE)                             AS txn_strt_dt,
    CAST(cust_info.txn_end_dt AS DATE)                              AS txn_end_dt,
    CAST(acct.acct_id AS BIGINT)                                    AS acct_id,
    CAST(acct.acct_num AS STRING)                                   AS acct_num,
    CAST(acct.acct_type AS STRING)                                  AS acct_type,
    CAST(acct.acct_sub_type AS STRING)                              AS acct_sub_type,
    CAST(acct.acct_sts AS STRING)                                   AS acct_sts,
    CAST(acct.acct_clsd_ind AS TINYINT)                             AS acct_clsd_ind,
    CAST(acct.acct_clsd_dt AS DATE)                                 AS acct_clsd_dt,
    CAST(acct.acct_opnd_dt AS DATE)                                 AS acct_opnd_dt,
    CAST(DATEDIFF(cust_info.txn_end_dt, acct.acct_opnd_dt) AS INT)  AS acct_age_days,
    CAST(acct.prod_id AS STRING)                                    AS prod_id,
    CAST(prod.prod_level4_desc AS STRING)                           AS prod_lvl4_desc,
    CAST(prod.prod_level5_desc AS STRING)                           AS prod_lvl5_desc,
    CAST(bal.bal_outst_globl_amt AS DECIMAL(18,6))                  AS curr_bal_amt,
    CAST(adb.anl_adb AS DECIMAL(18,6))                              AS anl_adb,
    CAST(
        CASE
            WHEN prod.prod_level4_desc IN ('Savings', 'Current Account', 'OD')
             AND acct.acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT'
                THEN 'CASA'
            WHEN prod.prod_level4_desc = 'Term Deposits'
             AND (bal.bal_outst_globl_amt = 0 OR bal.bal_outst_globl_amt IS NULL)
                THEN 'Term Deposits without balance'
            WHEN TRIM(prod.prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards')
              OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal.bal_outst_globl_amt, 0) > 0)
                THEN 'Non CASA'
            WHEN acct.acct_num IS NULL
                THEN 'No product holding'
            ELSE 'Other products'
        END AS STRING
    )                                                               AS prod_hldng_type,
    CAST(
        CASE
            WHEN (prod.prod_level4_desc != 'Term Deposits' AND (acct.acct_clsd_dt IS NULL OR acct.acct_clsd_dt > cust_info.txn_strt_dt))
              OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal.bal_outst_globl_amt, 0) > 0)
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                               AS acct_incl_ind,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_CUST_ACCT_REL_DLY_SNAP'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM cust_info
LEFT JOIN acct_latest acct
    ON cust_info.cust_id = acct.prmry_cust_id
LEFT JOIN prod_latest prod
    ON acct.prod_id = prod.prod_id
LEFT JOIN bal_latest bal
    ON acct.acct_id = bal.acct_id
LEFT JOIN adb_12m adb
    ON cust_info.cust_id = adb.cust_id
   AND cust_info.txn_strt_dt = adb.txn_strt_dt
   AND cust_info.txn_end_dt = adb.txn_end_dt
   AND acct.acct_id = adb.acct_id

