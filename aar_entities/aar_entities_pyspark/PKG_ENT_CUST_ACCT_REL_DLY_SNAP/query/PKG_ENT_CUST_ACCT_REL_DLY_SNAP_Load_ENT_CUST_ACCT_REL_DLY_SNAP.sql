
INSERT OVERWRITE TABLE getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    (TO_DATE(acct.me_dt)) me_dt,
    CAST(cust_info.gcif AS STRING) gcif,
    CAST(cust_info.ucif AS BIGINT) ucif,
    CAST(cust_info.wrkf_id AS STRING) wrkf_id,
    CAST(cust_info.cust_id AS STRING) cust_id,
    CAST(cust_info.rview_prd AS STRING) rview_prd,
    CAST(cust_info.nm AS STRING) nm,
    CAST(cust_info.v_prty_clas AS STRING) v_prty_clas,
    (TO_DATE(cust_info.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(cust_info.txn_end_dt)) txn_end_dt,
    (TO_DATE(cust_info.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(cust_info.prior_12m_end_dt)) prior_12m_end_dt,
    CAST(acct.acct_id AS BIGINT) acct_id,
    CAST(acct.acct_num AS STRING) acct_num,
    CAST(acct.acct_type AS STRING) acct_type,
    CAST(acct.acct_sub_type AS STRING) acct_sub_type,
    CAST(acct.acct_sts AS STRING) acct_sts,
    CAST(acct.acct_clsd_ind AS STRING) acct_clsd_ind,
    (TO_DATE(acct.acct_clsd_dt)) acct_clsd_dt,
    (TO_DATE(acct.acct_opnd_dt)) acct_opnd_dt,
    CAST(
        CASE
            WHEN COALESCE(
                DATEDIFF(acct.acct_clsd_dt, acct.acct_opnd_dt),
                DATEDIFF(cust_info.txn_end_dt, acct.acct_opnd_dt)
            ) < 0
                THEN NULL
            ELSE COALESCE(
                DATEDIFF(acct.acct_clsd_dt, acct.acct_opnd_dt),
                DATEDIFF(cust_info.txn_end_dt, acct.acct_opnd_dt)
            )
        END AS INT
    ) acct_age_days,
    CAST(acct.prod_id AS STRING) prod_id,
    CAST(prod.prod_level4_desc AS STRING) prod_level4_desc,
    CAST(prod.prod_level5_desc AS STRING) prod_level5_desc,
    CAST(bal.bal_outst_globl_amt AS DECIMAL(20,2)) curr_bal_amt,
    CAST(adb.anl_adb AS DECIMAL(20,2)) anl_adb,
    CAST(
        CASE
            WHEN (prod.prod_level4_desc IN ('Savings', 'Current Account', 'OD')
                  AND COALESCE(acct.acct_sub_type, '') <> 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT')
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
    ) prod_hldng_type,
    CAST(
        CASE
            WHEN (COALESCE(prod.prod_level4_desc, '') <> 'Term Deposits'
                  AND (acct.acct_clsd_dt IS NULL OR acct.acct_clsd_dt > cust_info.txn_strt_dt))
              OR (prod.prod_level4_desc = 'Term Deposits'
                  AND COALESCE(bal.bal_outst_globl_amt, 0) > 0)
                THEN 1
            ELSE 0
        END AS TINYINT
    ) acct_incl_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_CUST_ACCT_REL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT *
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust_info

LEFT JOIN
(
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
        me_dt
    FROM
    (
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
    ) acct_ranked
    WHERE rn = 1
) acct
    ON cust_info.cust_id = CAST(acct.prmry_cust_id AS STRING)

LEFT JOIN
(
    SELECT
        prod_id,
        prod_level4_desc,
        prod_level5_desc
    FROM
    (
        SELECT
            prod_id,
            prod_level4_desc,
            prod_level5_desc,
            ROW_NUMBER() OVER (PARTITION BY prod_id ORDER BY me_dt DESC) AS rn
        FROM getObjectName("L","prod_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
        WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) prod_latest
    WHERE rn = 1
) prod
    ON acct.prod_id = prod.prod_id

LEFT JOIN
(
    SELECT
        acct_id,
        bal_outst_globl_amt
    FROM
    (
        SELECT
            acct_id,
            bal_outst_globl_amt,
            ROW_NUMBER() OVER (PARTITION BY acct_id ORDER BY me_dt DESC) AS rn
        FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE CAST(record_deleted_flag AS STRING) = '0'
          AND me_dt <= TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'))
    ) latest_bal
    WHERE rn = 1
) bal
    ON acct.acct_id = bal.acct_id

LEFT JOIN
(
    SELECT
        c.cust_id,
        c.txn_strt_dt,
        c.txn_end_dt,
        a.acct_id,
        AVG(b.avg_bal_out_globl_amt) AS anl_adb
    FROM (
        SELECT DISTINCT cust_id, txn_strt_dt, txn_end_dt
        FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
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
    GROUP BY c.cust_id, c.txn_strt_dt, c.txn_end_dt, a.acct_id
) adb
    ON cust_info.cust_id = adb.cust_id
   AND cust_info.txn_strt_dt = adb.txn_strt_dt
   AND cust_info.txn_end_dt = adb.txn_end_dt
   AND acct.acct_id = adb.acct_id
;
