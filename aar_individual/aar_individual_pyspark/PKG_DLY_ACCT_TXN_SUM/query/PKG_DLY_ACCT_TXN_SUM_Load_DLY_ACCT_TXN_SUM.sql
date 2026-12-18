
INSERT OVERWRITE TABLE getObjectName("L","dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(base.rview_prd AS STRING) rview_prd,
    CAST(base.rview_mo AS STRING) rview_mo,
    (TO_DATE(base.txn_dt)) txn_dt,
    CAST(base.chnl AS STRING) chnl,
    CAST(base.gcif AS STRING) gcif,
    CAST(base.ucif AS BIGINT) ucif,
    CAST(base.cust_id AS STRING) cust_id,
    CAST(base.wrkf_id AS STRING) wrkf_id,
    CAST(base.acct_id AS BIGINT) acct_id,
    CAST(base.acct_num AS STRING) acct_num,
    CAST(base.dly_cr_amt AS DECIMAL(18,6)) dly_cr_amt,
    CAST(base.dly_cr_cnt AS BIGINT) dly_cr_cnt,
    CAST(base.dly_dr_amt AS DECIMAL(18,6)) dly_dr_amt,
    CAST(base.dly_dr_cnt AS BIGINT) dly_dr_cnt,
    CAST(base.dly_cash_dep_amt AS DECIMAL(18,6)) dly_cash_dep_amt,
    CAST(base.dly_cash_dep_cnt AS BIGINT) dly_cash_dep_cnt,
    CAST(
		CASE
			WHEN base.dly_cash_dep_amt > 30000
			THEN 1
			ELSE 0
		END AS TINYINT
	) cash_dep_per_day_gt_30000_ind, 
    CAST(base.dly_cash_wdrw_amt AS DECIMAL(18,6)) dly_cash_wdrw_amt,
    CAST(base.dly_cash_wdrw_cnt AS BIGINT) dly_cash_wdrw_cnt,
    CAST(base.dly_small_txn_cr_cnt AS BIGINT) dly_small_txn_cr_cnt,
    CAST(
		CASE
			WHEN base.dly_small_txn_cr_cnt > 10
			THEN 1
			ELSE 0
		END AS TINYINT
	) day_gt_10_dep_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_DLY_ACCT_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        cal_dt,
        rview_prd,
        rview_mo,
        txn_dt,
        chnl,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        acct_id,
        acct_num,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_cr_amt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN 1
                ELSE 0
            END
        ) AS dly_cr_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_dr_amt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN 1
                ELSE 0
            END
        ) AS dly_dr_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND cash_dep_ind = 1
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_cash_dep_amt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND cash_dep_ind = 1
                THEN 1
                ELSE 0
            END
        ) AS dly_cash_dep_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND cash_wdrw_ind = 1 
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_cash_wdrw_amt,
		
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND cash_wdrw_ind = 1
                THEN 1
                ELSE 0
            END
        ) AS dly_cash_wdrw_cnt,
		
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND small_txn_ind = 1 
                THEN 1
                ELSE 0
            END
        ) AS dly_small_txn_cr_cnt

    FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}' 
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

    GROUP BY
        cal_dt,
        rview_prd,
        rview_mo,
        txn_dt,
        chnl,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        acct_id,
        acct_num
) base;