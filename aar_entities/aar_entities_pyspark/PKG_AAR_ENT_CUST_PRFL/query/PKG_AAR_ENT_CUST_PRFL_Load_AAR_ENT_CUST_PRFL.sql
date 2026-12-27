
INSERT OVERWRITE TABLE getObjectName("L","aar_ent_cust_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(ucif AS STRING) ucif,
    CAST(gcif AS STRING) gcif,
    CAST(nm AS STRING) nm,
    CAST(incorp_dt AS STRING) incorp_dt,
    CAST(v_legal_structure AS STRING) v_legal_structure,
    CAST(v_industry_desc AS STRING) v_industry_desc,
    CAST(annual_sales_turnover AS DECIMAL(18,6)) annual_sales_turnover,
    CAST(paidup_capital AS DECIMAL(18,6)) paidup_capital,
    CAST(nature_of_business AS STRING) nature_of_business,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(tot_yrly_cr_amt AS DECIMAL(18,6)) tot_yrly_cr_amt,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","ent_cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
;
