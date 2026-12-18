
INSERT OVERWRITE TABLE getObjectName("L","acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day)
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(mo_sal AS DECIMAL(18,6)) mo_sal,
    CAST(anl_sal AS DECIMAL(18,6)) anl_sal,    
    CAST(acct_id AS BIGINT) acct_id, --for joining with mo_acct_bal & mo_acct_lmt
    CAST(acct_num AS STRING) acct_num,
    CAST(acct_type AS STRING) acct_type,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(stdnt_ind AS TINYINT) stdnt_ind,
    CAST(housemaker_ind AS TINYINT) housemaker_ind,
    CAST(unemployed_ind AS TINYINT) unemployed_ind,
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(DATE_FORMAT (me_dt, 'yyyy-MM') AS STRING) rview_mo,
    CAST(DATE_FORMAT(me_dt, 'yyyy') AS STRING) txn_yr, --for joining with mo_acct_bal & mo_acct_lmt
    CAST(DATE_FORMAT(me_dt, 'MM') AS STRING) txn_mo, --for joining with mo_acct_bal & mo_acct_lmt
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ACCT_REV_REF'  process_name ,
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
            mo_sal,
            anl_sal,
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
            ) AS me_dt,
            stdnt_ind,
            housemaker_ind,
            unemployed_ind,
            stdnt_ovr_26_age_ind,
            busn_occp_ind,
            whitelst_salr_ind,
            mo_sal_blw_20k_ind,
            chief_exec_ind,
            prft_mrgn,
            incm_recency_ind            
        FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
        AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
        AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) base;