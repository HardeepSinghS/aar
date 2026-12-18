
INSERT OVERWRITE TABLE getObjectName("L","ent_mo_acct_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(acct_ref.wrkf_id AS STRING) wrkf_id,
    CAST(acct_ref.gcif AS STRING) gcif,
    CAST(acct_ref.ucif AS BIGINT) ucif,
    CAST(acct_ref.acct_num AS STRING) acct_num,
    CAST(acct_ref.rview_mo AS STRING) rview_mo,
    CAST(txn.cntpty AS STRING) cntpty,
    CAST(txn.txn_desc AS STRING) txn_desc,
    CAST(txn.txn_cat AS STRING) txn_cat,
    CAST(COALESCE(txn.dep_amt, 0) AS DECIMAL(18,6)) dep_amt,
    CAST(COALESCE(txn.dep_cnt, 0) AS BIGINT) dep_cnt,
    CAST(COALESCE(txn.wdrw_amt, 0) AS DECIMAL(18,6)) wdrw_amt,
    CAST(COALESCE(txn.wdrw_cnt, 0) AS BIGINT) wdrw_cnt,
    CAST(COALESCE(txn.tot_amt, 0) AS DECIMAL(18,6)) tot_amt,
    CAST(COALESCE(txn.tot_cnt, 0) AS BIGINT) tot_cnt,
    CAST('acct_summ' AS STRING) cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_MO_ACCT_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT *
    FROM getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) acct_ref
LEFT JOIN
(
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        cntpty,
        txn_desc,
        txn_cat,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dep_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS dep_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS wdrw_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS wdrw_cnt,
        SUM(amt) AS tot_amt,
        COUNT(*) AS tot_cnt
    FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND monetary_txn_ind = 1
      AND reversal_ind = 0
    GROUP BY
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        cntpty,
        txn_desc,
        txn_cat
) txn
    ON acct_ref.acct_num = txn.acct_num
   AND acct_ref.rview_mo = txn.rview_mo
;
