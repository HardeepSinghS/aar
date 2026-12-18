
INSERT OVERWRITE TABLE getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_id AS BIGINT) acct_id, -- for joining with mo_acct_bal & mo_acct_lmt
    CAST(acct_num AS STRING) acct_num,
    CAST(acct_type AS STRING) acct_type,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(DATE_FORMAT(me_dt, 'yyyy-MM') AS STRING) rview_mo,
    CAST(DATE_FORMAT(me_dt, 'yyyy') AS STRING) txn_yr, -- for joining with mo_acct_bal & mo_acct_lmt
    CAST(DATE_FORMAT(me_dt, 'MM') AS STRING) txn_mo, -- for joining with mo_acct_bal & mo_acct_lmt
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_ACCT_REV_REF'  process_name ,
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
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_id,
        acct_num,
        acct_type,
        prod_hldng_type,
        EXPLODE(
            SEQUENCE(
                TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
                TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                INTERVAL 1 MONTH
            )
        ) AS me_dt
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
) base
;
