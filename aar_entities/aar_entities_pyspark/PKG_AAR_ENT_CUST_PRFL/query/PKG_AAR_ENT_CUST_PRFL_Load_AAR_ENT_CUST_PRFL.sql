WITH cust AS (
    SELECT
        wrkf_id,
        ucif,
        gcif,
        nm,
        inc_dt,
        legal_strc,
        idstry_desc,
        ast,
        paidup_cap,
        nob,
        rview_prd
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

cust_yr_mtrc AS (
    SELECT
        ucif,
        gcif,
        tot_yrly_cr_amt
    FROM getObjectName("L","ent_yr_rev_cust_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
)

INSERT OVERWRITE TABLE getObjectName("L","aar_ent_cust_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cust.wrkf_id AS STRING)                AS wrkf_id,
    CAST(cust.ucif AS STRING)                   AS ucif,
    CAST(cust.gcif AS STRING)                   AS gcif,
    CAST(cust.nm AS STRING)                     AS nm,
    CAST(cust.inc_dt AS STRING)                 AS inc_dt,
    CAST(cust.legal_strc AS STRING)             AS legal_strc,
    CAST(cust.idstry_desc AS STRING)            AS idstry_desc,
    CAST(cust.ast AS DECIMAL(18,6))             AS ast,
    CAST(cust.paidup_cap AS DECIMAL(18,6))      AS paidup_cap,
    CAST(cust.nob AS STRING)                    AS nob,
    CAST(cust.rview_prd AS STRING)              AS rview_prd,
    CAST(m.tot_yrly_cr_amt AS DECIMAL(18,6))    AS tot_yrly_cr_amt,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM cust
LEFT JOIN cust_yr_mtrc m
    ON cust.gcif = m.gcif

