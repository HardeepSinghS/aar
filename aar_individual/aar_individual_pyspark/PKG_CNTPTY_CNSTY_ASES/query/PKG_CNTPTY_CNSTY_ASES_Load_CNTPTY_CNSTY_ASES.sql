
INSERT OVERWRITE TABLE getObjectName("L","cntpty_cnsty_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd ,
    CAST(acct_num AS STRING) acct_num,
    CAST(cntpty AS STRING) cntpty,
    CAST(fx_incm_cat AS STRING) fx_incm_cat,
    CAST(cntpty_rcur_cr_amt AS DECIMAL(18,6)) cntpty_rcur_cr_amt,
    CAST(cntpty_mo_cnt AS BIGINT) cntpty_mo_cnt,
    CAST(acct_mo_cnt AS BIGINT) acct_mo_cnt,
    CAST(
		CASE
			WHEN cntpty_mo_cnt = acct_mo_cnt
			THEN 1
			ELSE 0
		END AS TINYINT
	) cnstt_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CNTPTY_CNSTY_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        cp.cal_dt,
        cp.gcif,
        cp.ucif,
        cp.wrkf_id,
        cp.cust_id,
        cp.rview_prd,
        cp.acct_num,
        cp.cntpty,
        cp.fx_incm_cat,
        cntpty_rcur_cr_amt,

        COUNT(DISTINCT cp.rview_mo) AS cntpty_mo_cnt,
        am.acct_mo_cnt

    FROM getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") cp

    LEFT JOIN (
        SELECT
            gcif,
            acct_num,
            COUNT(DISTINCT rview_mo) AS acct_mo_cnt
        FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        GROUP BY
            gcif,
            acct_num
    ) am
    
        ON cp.gcif = am.gcif
       AND cp.acct_num = am.acct_num
    
    WHERE cp.cntpty_rcur_cr_amt > 0
	AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

    GROUP BY
        cp.cal_dt,
        cp.gcif,
        cp.ucif,
        cp.wrkf_id,
        cp.cust_id,
        cp.rview_prd,
        cp.acct_num,
        cp.cntpty,
        cp.fx_incm_cat,
        cp.cntpty_rcur_cr_amt,
        am.acct_mo_cnt

) base