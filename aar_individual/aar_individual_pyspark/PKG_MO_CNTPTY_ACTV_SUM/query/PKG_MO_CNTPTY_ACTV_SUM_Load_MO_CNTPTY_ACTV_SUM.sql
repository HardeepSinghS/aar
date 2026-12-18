
INSERT OVERWRITE TABLE getObjectName("L","mo_cntpty_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day)
------------- CNTPTY ---------------
-- cntpty debit
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(NULL AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'debit' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
AND dr_cr_ind = 'D'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,   
    acct_num,
    cntpty,
    txn_cat

UNION ALL
-- cntpty credit
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(NULL AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'credit' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE dr_cr_ind = 'C'
AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,   
    acct_num,
    cntpty,
    txn_cat

UNION ALL
------------- TXN_DESC ---------------
-- TXN DESC DEBIT
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(NULL AS STRING) cntpty,
    CAST(txn_cat AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'withdrawal' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
AND dr_cr_ind = 'D'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,
    acct_num,
    txn_cat

UNION ALL
-- TXN DESC CREDIT
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(NULL AS STRING) cntpty,
    CAST(txn_cat AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'deposit' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE dr_cr_ind = 'C'
AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,
    acct_num,
    txn_cat