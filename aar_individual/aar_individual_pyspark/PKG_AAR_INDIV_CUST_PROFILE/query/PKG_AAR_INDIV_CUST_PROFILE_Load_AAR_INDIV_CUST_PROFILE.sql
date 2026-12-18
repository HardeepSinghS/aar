
INSERT OVERWRITE TABLE getObjectName("L","aar_indiv_cust_profile","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(nm AS STRING) nm,
    CAST(dob AS STRING) dob,
    CAST(incm_rng_desc AS STRING) incm_rng,
    CAST(occp AS STRING) occp,
    CAST(occp_sectr AS STRING) occp_sectr,
    CAST(emplr AS STRING) emplr,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'