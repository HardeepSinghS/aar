
INSERT OVERWRITE TABLE getObjectName("L","aar_acct_actv_mo_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(dep_amt AS DECIMAL(18,6)) dep_amt,
    CAST(dep_cnt AS BIGINT) dep_cnt,
    CAST(wdrw_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(wdrw_cnt AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(desc AS STRING) desc,
    CAST(tot_cnt AS BIGINT) tot_cnt,
    CAST(tot_amt AS DECIMAL(18,6)) tot_amt,
    CAST(cat AS STRING) cat,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","mo_acct_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

UNION ALL

SELECT 
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(dep_amt AS DECIMAL(18,6)) dep_amt,
    CAST(dep_cnt AS BIGINT) dep_cnt,
    CAST(wdrw_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(wdrw_cnt AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(desc AS STRING) desc,
    CAST(tot_cnt AS BIGINT) tot_cnt,
    CAST(tot_amt AS DECIMAL(18,6)) tot_amt,
    CAST(cat AS STRING) cat,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","mo_cntpty_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'