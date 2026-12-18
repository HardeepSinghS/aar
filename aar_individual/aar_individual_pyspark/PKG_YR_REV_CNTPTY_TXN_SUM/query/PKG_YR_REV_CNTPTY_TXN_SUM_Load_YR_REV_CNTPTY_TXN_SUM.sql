
INSERT OVERWRITE TABLE getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE) cal_dt,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    CAST(cntpty AS STRING) cntpty,
    CAST(fx_incm_cat AS STRING) fx_incm_cat,
    CAST(SUM(cntpty_dr_amt) AS DECIMAL(18,6)) yrly_cntpty_dr_amt,
    CAST(SUM(cntpty_dr_cnt) AS BIGINT) yrly_cntpty_dr_cnt,
    CAST(SUM(cntpty_cr_amt) AS DECIMAL(18,6)) yrly_cntpty_cr_amt,
    CAST(SUM(cntpty_cr_cnt) AS BIGINT) yrly_cntpty_cr_cnt,
    CAST(SUM(cntpty_incm_cr_amt) AS DECIMAL(18,6)) yrly_cntpty_incm_cr_amt,
    CAST(SUM(cntpty_incm_cr_cnt) AS BIGINT) yrly_cntpty_incm_cr_cnt,
    CAST(SUM(cntpty_rcur_cr_amt) AS DECIMAL(18,6)) yrly_cntpty_rcur_cr_amt,
    CAST(SUM(cntpty_rcur_cr_cnt) AS BIGINT) yrly_cntpty_rcur_cr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_CNTPTY_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE	
    
FROM getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
GROUP BY
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    cust_id,
    rview_prd,
    acct_num,
    cntpty,
    fx_incm_cat
;