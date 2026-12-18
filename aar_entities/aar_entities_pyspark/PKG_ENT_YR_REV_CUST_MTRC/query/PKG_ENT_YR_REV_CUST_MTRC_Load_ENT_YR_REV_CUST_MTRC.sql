
INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_cust_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(yr_txn.gcif AS STRING) gcif,
    CAST(yr_txn.ucif AS BIGINT) ucif,
    CAST(yr_txn.wrkf_id AS STRING) wrkf_id,
    CAST(yr_txn.cust_id AS STRING) cust_id,
    CAST(yr_txn.rview_prd AS STRING) rview_prd,
    CAST(yr_txn.v_legal_structure AS STRING) v_legal_structure,
    CAST(COALESCE(cust.paidup_capital, 0) AS DECIMAL(20,2)) paidup_capital,
    CAST(DATEDIFF(cust.txn_end_dt, cust.incorp_dt) AS INT) txn_end_dt_incorp_dt_diff,
    CAST(cust.single_cp_ind AS TINYINT) single_cp_ind,
    CAST(yr_txn.tot_yrly_cr_amt AS DECIMAL(20,2)) tot_yrly_cr_amt,
    CAST(yr_txn.tot_yrly_dr_amt AS DECIMAL(20,2)) tot_yrly_dr_amt,
    CAST(yr_txn.tot_yrly_cr_cnt AS INT) tot_yrly_cr_cnt,
    CAST(yr_txn.tot_yrly_dr_cnt AS INT) tot_yrly_dr_cnt,
    CAST(yr_txn.fl_7_yrly_cr_amt_custlvl AS DECIMAL(20,2)) fl_7_yrly_cr_amt_custlvl,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_YR_REV_CUST_MTRC'  process_name ,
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
        v_legal_structure,
        SUM(tot_yrly_cr_amt) AS tot_yrly_cr_amt,
        SUM(tot_yrly_dr_amt) AS tot_yrly_dr_amt,
        SUM(tot_yrly_cr_cnt) AS tot_yrly_cr_cnt,
        SUM(tot_yrly_dr_cnt) AS tot_yrly_dr_cnt,
        SUM(fl_7_yrly_cr_amt) AS fl_7_yrly_cr_amt_custlvl
    FROM getObjectName("L","ent_yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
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
        v_legal_structure
) yr_txn
LEFT JOIN
(
    SELECT
        ucif,
        v_legal_structure,
        v_org_size,
        v_industry_desc,
        paidup_capital,
        incorp_dt,
        single_cp_ind,
        txn_end_dt
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust
    ON yr_txn.ucif = cust.ucif
;
