
INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_cntpty_txn_sum_custlvl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(sub.gcif AS STRING) gcif,
    CAST(sub.ucif AS BIGINT) ucif,
    CAST(sub.wrkf_id AS STRING) wrkf_id,
    CAST(sub.cust_id AS STRING) cust_id,
    CAST(sub.rview_prd AS STRING) rview_prd,
    CAST(sub.cntpty AS STRING) cntpty,
    CAST(sub.yrly_cntpty_dr_amt AS DECIMAL(20,2)) yrly_cntpty_dr_amt,
    CAST(sub.yrly_cntpty_dr_cnt AS BIGINT) yrly_cntpty_dr_cnt,
    CAST(sub.yrly_cntpty_cr_amt AS DECIMAL(20,2)) yrly_cntpty_cr_amt,
    CAST(sub.yrly_cntpty_cr_cnt AS BIGINT) yrly_cntpty_cr_cnt,
    CAST(sub.n_cntpty_nm_match AS INT) n_cntpty_nm_match,
    CAST(sub.cntpty_cust_nm_match_ind AS TINYINT) cntpty_cust_nm_match_ind,
    CAST(sub.cntpty_ucif AS BIGINT) cntpty_ucif,
    CAST(sub.cntpty_gcif AS STRING) cntpty_gcif,
    CAST(sub.cntpty_v_industry_desc AS STRING) cntpty_v_industry_desc,
    CAST(sub.cntpty_v_final_al AS STRING) cntpty_v_final_al,
    CAST(sub.cntpty_mule_mlex_info_source AS STRING) cntpty_mule_mlex_info_source,
    CAST(sub.cntpty_mule_mlex_resolution AS STRING) cntpty_mule_mlex_resolution,
    CAST(
        CASE
            WHEN (sub.yrly_cntpty_dr_cnt > 150 OR sub.yrly_cntpty_cr_cnt > 150)
             AND TRIM(sub.cntpty_v_final_al) != 'NA'
                THEN 1
            WHEN sub.yrly_cntpty_cr_amt > 25000
             AND sub.cntpty_mule_mlex_info_source IN ('MULE', 'MLEX')
             AND sub.cntpty_mule_mlex_resolution = 'TH'
             AND TRIM(sub.cntpty_v_final_al) != 'NA'
                THEN 1
            ELSE 0
        END AS TINYINT
    ) fl_2_suspc_cntpty_custlevel,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLVL'  process_name ,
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
        cntpty,
        SUM(yrly_cntpty_dr_amt) AS yrly_cntpty_dr_amt,
        SUM(yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt,
        SUM(yrly_cntpty_cr_amt) AS yrly_cntpty_cr_amt,
        SUM(yrly_cntpty_cr_cnt) AS yrly_cntpty_cr_cnt,
        n_cntpty_nm_match,
        cntpty_cust_nm_match_ind,
        cntpty_ucif,
        cntpty_gcif,
        cntpty_v_industry_desc,
        cntpty_v_final_al,
        cntpty_mule_mlex_info_source,
        cntpty_mule_mlex_resolution
    FROM getObjectName("L","ent_yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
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
        cntpty,
        n_cntpty_nm_match,
        cntpty_cust_nm_match_ind,
        cntpty_ucif,
        cntpty_gcif,
        cntpty_v_industry_desc,
        cntpty_v_final_al,
        cntpty_mule_mlex_info_source,
        cntpty_mule_mlex_resolution
) sub
;
