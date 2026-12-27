
INSERT OVERWRITE TABLE getObjectName("L","ent_dly_cust_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(cust.rview_prd AS STRING) rview_prd,
    CAST(dv_txn.rview_mo AS STRING) rview_mo,
    (TO_DATE(dv_txn.txn_dt)) txn_dt,
    CAST(cust.gcif AS STRING) gcif,
    CAST(cust.ucif AS BIGINT) ucif,
    CAST(cust.cust_id AS STRING) cust_id,
    CAST(cust.wrkf_id AS STRING) wrkf_id,
    CAST(dv_txn.dly_cr_amt AS DECIMAL(20,2)) dly_cr_amt,
    CAST(dv_txn.dly_cr_cnt AS BIGINT) dly_cr_cnt,
    CAST(dv_txn.dly_dr_amt AS DECIMAL(20,2)) dly_dr_amt,
    CAST(dv_txn.dly_dr_cnt AS BIGINT) dly_dr_cnt,
    CAST(dv_txn.dly_small_gmbl_cr_cnt_custlvl AS BIGINT) dly_small_gmbl_cr_cnt_custlvl,
    CAST(dv_txn.sens_gmbl_kywd_list AS ARRAY<STRING>) sens_gmbl_kywd_list,
    CAST(
        CASE
            WHEN dv_txn.dly_small_gmbl_cr_cnt_custlvl >= 10 THEN 1
            ELSE 0
        END AS TINYINT
    ) dly_g10_gmbl_cr_ind_custlvl,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_DLY_CUST_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        cal_dt,
        rview_prd,
        gcif,
        ucif,
        cust_id,
        wrkf_id
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust
INNER JOIN
(
    SELECT
        txn_dt,
        rview_mo,
        ucif,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dly_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS dly_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS dly_dr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS dly_dr_cnt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND small_txn_ind = 1
                 AND sens_gmbl_man_ind = 1
                 AND sens_legal_gmbl_man_cntpty_ind = 0
                 AND TRIM(UPPER(txn_cat)) IN ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C', 'CASH DEPOSIT', 'CDM CASH DEPOSIT')
                    THEN 1
                ELSE 0
            END
        ) AS dly_small_gmbl_cr_cnt_custlvl,
        COLLECT_SET(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND small_txn_ind = 1
                 AND sens_gmbl_man_ind = 1
                 AND sens_legal_gmbl_man_cntpty_ind = 0
                 AND TRIM(UPPER(txn_cat)) IN ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C', 'CASH DEPOSIT', 'CDM CASH DEPOSIT')
                    THEN sens_gmbl_kywd
                ELSE NULL
            END
        ) AS sens_gmbl_kywd_list
    FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND reversal_ind = 0
      AND monetary_txn_ind = 1
    GROUP BY
        txn_dt,
        rview_mo,
        ucif
) dv_txn
    ON cust.ucif = dv_txn.ucif
;
