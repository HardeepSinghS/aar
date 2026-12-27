
INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_acct_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(txn_cntpty_level2.gcif AS STRING) gcif,
    CAST(txn_cntpty_level2.ucif AS BIGINT) ucif,
    CAST(txn_cntpty_level2.wrkf_id AS STRING) wrkf_id,
    CAST(txn_cntpty_level2.cust_id AS STRING) cust_id,
    CAST(txn_cntpty_level2.rview_prd AS STRING) rview_prd,
    CAST(txn_cntpty_level2.acct_num AS STRING) acct_num,
    CAST(txn_cntpty_level2.cntpty AS STRING) cntpty,
    CAST(txn_cntpty_level2.yrly_cntpty_dr_amt AS DECIMAL(20,2)) yrly_cntpty_dr_amt,
    CAST(txn_cntpty_level2.yrly_cntpty_dr_cnt AS BIGINT) yrly_cntpty_dr_cnt,
    CAST(txn_cntpty_level2.yrly_cntpty_cr_amt AS DECIMAL(20,2)) yrly_cntpty_cr_amt,
    CAST(txn_cntpty_level2.yrly_cntpty_cr_cnt AS BIGINT) yrly_cntpty_cr_cnt,
    CAST(txn_cntpty_level2.n_cntpty_nm_match AS INT) n_cntpty_nm_match,
    CAST(
        CASE
            WHEN txn_cntpty_level2.n_cntpty_nm_match = 1 THEN 1
            ELSE 0
        END AS TINYINT
    ) cntpty_cust_nm_match_ind,
    CAST(cross_ref.v_ucif_id AS BIGINT) cntpty_ucif,
    CAST(txn_cntpty_level2.cntpty_gcif AS STRING) cntpty_gcif,
    CAST(industry.v_industry_desc AS STRING) cntpty_v_industry_desc,
    CAST(COALESCE(NULLIF(TRIM(party_local.v_final_al), ''), 'NA') AS STRING) cntpty_v_final_al,
    CAST(COALESCE(watchlist.v_info_source, 'NA') AS STRING) cntpty_mule_mlex_info_source,
    CAST(COALESCE(watchlist.v_resolution, 'NA') AS STRING) cntpty_mule_mlex_resolution,
    CAST(
        CASE
            WHEN (txn_cntpty_level2.yrly_cntpty_dr_cnt > 150 OR txn_cntpty_level2.yrly_cntpty_cr_cnt > 150)
             AND COALESCE(TRIM(party_local.v_final_al), '') != ''
                THEN 1
            WHEN txn_cntpty_level2.yrly_cntpty_cr_amt > 25000
             AND watchlist.v_info_source IN ('MULE', 'MLEX')
             AND watchlist.v_resolution = 'TH'
             AND COALESCE(TRIM(party_local.v_final_al), '') != ''
                THEN 1
            ELSE 0
        END AS TINYINT
    ) fl_2_suspc_cntpty_acctlevel,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_YR_REV_ACCT_CNTPTY_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        txn_cntpty_level1.*,
        CASE
            WHEN txn_cntpty_level1.n_cntpty_nm_match = 1
                THEN txn_cntpty_level1.match_gcif_list[0]
            ELSE NULL
        END AS cntpty_gcif
    FROM
    (
        SELECT
            txn.cal_dt,
            txn.gcif,
            txn.ucif,
            txn.wrkf_id,
            txn.cust_id,
            txn.rview_prd,
            txn.acct_num,
            txn.cntpty,
            txn.yrly_cntpty_dr_amt,
            txn.yrly_cntpty_dr_cnt,
            txn.yrly_cntpty_cr_amt,
            txn.yrly_cntpty_cr_cnt,
            SIZE(COLLECT_SET(cust.gcif)) AS n_cntpty_nm_match,
            COLLECT_SET(cust.gcif) AS match_gcif_list
        FROM
        (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                rview_prd,
                acct_num,
                TRIM(UPPER(REGEXP_REPLACE(cntpty, '[^a-zA-Z0-9 ]', ''))) AS cntpty,
                SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS yrly_cntpty_dr_amt,
                SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS yrly_cntpty_dr_cnt,
                SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS yrly_cntpty_cr_amt,
                SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS yrly_cntpty_cr_cnt
            FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
              AND reversal_ind = 0
              AND monetary_txn_ind = 1
              AND cntpty IS NOT NULL
              AND LENGTH(TRIM(UPPER(REGEXP_REPLACE(cntpty, '[^a-zA-Z0-9 ]', '')))) > 1
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                rview_prd,
                acct_num,
                TRIM(UPPER(REGEXP_REPLACE(cntpty, '[^a-zA-Z0-9 ]', '')))
        ) txn
        LEFT JOIN
        (
            SELECT
                TRIM(UPPER(REGEXP_REPLACE(cust_nm, '[^a-zA-Z0-9 ]', ''))) AS cust_nm,
                LPAD(CAST(gcif AS STRING), 9, '0') AS gcif
            FROM
            (
                SELECT
                    cust_nm,
                    gcif,
                    ROW_NUMBER() OVER (
                        PARTITION BY LPAD(CAST(gcif AS STRING), 9, '0')
                        ORDER BY me_dt DESC
                    ) AS rn
                FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
                WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
            ) latest_cust
            WHERE rn = 1
              AND cust_nm IS NOT NULL
              AND LENGTH(TRIM(UPPER(REGEXP_REPLACE(cust_nm, '[^a-zA-Z0-9 ]', '')))) > 1
        ) cust
            ON txn.cntpty = cust.cust_nm
        GROUP BY
            txn.cal_dt,
            txn.gcif,
            txn.ucif,
            txn.wrkf_id,
            txn.cust_id,
            txn.rview_prd,
            txn.acct_num,
            txn.cntpty,
            txn.yrly_cntpty_dr_amt,
            txn.yrly_cntpty_dr_cnt,
            txn.yrly_cntpty_cr_amt,
            txn.yrly_cntpty_cr_cnt
    ) txn_cntpty_level1
) txn_cntpty_level2
LEFT JOIN
(
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id_pad,
        v_ucif_id,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS gcif
    FROM getObjectName("L","si553001_trt_cross_reference","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cross_ref
    ON LPAD(CAST(txn_cntpty_level2.cntpty_gcif AS STRING), 9, '0') = cross_ref.gcif
   AND txn_cntpty_level2.n_cntpty_nm_match = 1
LEFT JOIN
(
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id_pad,
        v_industry_code,
        v_final_al
    FROM getObjectName("L","si553016_trt_party_local","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) party_local
    ON cross_ref.v_ucif_id_pad = party_local.v_ucif_id_pad
LEFT JOIN
(
    SELECT
        v_industry_desc,
        v_industry_code
    FROM getObjectName("L","si553048_trt_industry","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) industry
    ON party_local.v_industry_code = industry.v_industry_code
LEFT JOIN
(
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id_pad,
        MAX(v_info_source) AS v_info_source,
        MAX(v_resolution) AS v_resolution
    FROM getObjectName("L","si553022_trt_party_watchlist_match","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND v_info_source IN ('MULE', 'MLEX')
      AND v_resolution = 'TH'
    GROUP BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
) watchlist
    ON cross_ref.v_ucif_id_pad = watchlist.v_ucif_id_pad
;
