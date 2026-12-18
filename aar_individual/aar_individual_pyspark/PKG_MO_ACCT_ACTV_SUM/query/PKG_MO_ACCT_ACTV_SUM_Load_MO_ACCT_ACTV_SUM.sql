
INSERT OVERWRITE TABLE getObjectName("L","mo_acct_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(tot_mo_cr_amt AS DECIMAL(18,6)) dep_amt,
    CAST(tot_mo_cr_cnt AS BIGINT) dep_cnt,
    CAST(tot_mo_dr_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(tot_mo_dr_cnt AS BIGINT) wdrw_cnt,
    CAST(NULL AS STRING) cntpty,
    CAST(NULL AS STRING) `desc`,
    CAST(NULL AS DECIMAL(18,6)) tot_amt,
    CAST(NULL AS BIGINT) tot_cnt,
    'acct_summ' AS `cat`,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_PRFL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
;
