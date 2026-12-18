
INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(a.gcif AS STRING) gcif,
    CAST(a.ucif AS BIGINT) ucif,
    CAST(a.wrkf_id AS STRING) wrkf_id,
    CAST(a.cust_id AS STRING) cust_id,
    CAST(a.rview_prd AS STRING) rview_prd,
    CAST(a.acct_num AS STRING) acct_num,
    CAST(a.industry_type AS STRING) industry_type,
    CAST(a.v_legal_structure AS STRING) v_legal_structure,
    CAST(a.v_org_size AS STRING) v_org_size,
    CAST(a.tot_yrly_cr_amt AS DECIMAL(20,2)) tot_yrly_cr_amt,
    CAST(a.tot_yrly_dr_amt AS DECIMAL(20,2)) tot_yrly_dr_amt,
    CAST(a.tot_yrly_cr_cnt AS INT) tot_yrly_cr_cnt,
    CAST(a.tot_yrly_dr_cnt AS INT) tot_yrly_dr_cnt,
    CAST(a.max_mo_cr_amt AS DECIMAL(20,2)) max_mo_cr_amt,
    CAST(a.max_mo_dr_amt AS DECIMAL(20,2)) max_mo_dr_amt,
    CAST(a.yrly_bank_init_amt AS DECIMAL(20,2)) yrly_bank_init_amt,
    CAST(a.yrly_non_bank_init_amt AS DECIMAL(20,2)) yrly_non_bank_init_amt,
    CAST(a.fl_1_yrly_clean_cr_amt AS DECIMAL(20,2)) fl_1_yrly_clean_cr_amt,
    CAST(a.fl_5_yrly_frgn_cr_amt AS DECIMAL(20,2)) fl_5_yrly_frgn_cr_amt,
    CAST(
        CASE
            WHEN a.industry_type = 'Services & Other Sectors N.E.C'
             AND a.v_legal_structure IN ('PROF', 'SOLE', 'PTNR')
                THEN 2880000
            WHEN a.industry_type = 'Manufacturing.'
             AND a.v_legal_structure IN ('PROF', 'SOLE', 'PTNR')
                THEN 14760000
            ELSE NULL
        END AS DECIMAL(20,2)
    ) fl_6_yrly_cr_threshold,
    CAST(a.fl_6_yrly_cr_amt AS DECIMAL(20,2)) fl_6_yrly_cr_amt,
    CAST(a.fl_6_yrly_dr_amt AS DECIMAL(20,2)) fl_6_yrly_dr_amt,
    CAST(
        CASE
            WHEN COALESCE(a.fl_6_yrly_cr_amt, 0) > 0
             AND COALESCE(a.fl_6_yrly_dr_amt, 0) > 0
                THEN ROUND(a.fl_6_yrly_dr_amt / a.fl_6_yrly_cr_amt, 2)
            ELSE NULL
        END AS DECIMAL(20,2)
    ) fl_6_yrly_cr_dr_ratio,
    CAST(a.fl_7_yrly_cr_amt AS DECIMAL(20,2)) fl_7_yrly_cr_amt,
    CAST(a.fl_10_yrly_cash_wdrw_cnt AS INT) fl_10_yrly_cash_wdrw_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_YR_REV_ACCT_MTRC'  process_name ,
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
        acct_num,
        industry_type,
        v_legal_structure,
        v_org_size,
        SUM(tot_mo_cr_amt) AS tot_yrly_cr_amt,
        SUM(tot_mo_dr_amt) AS tot_yrly_dr_amt,
        SUM(tot_mo_cr_cnt) AS tot_yrly_cr_cnt,
        SUM(tot_mo_dr_cnt) AS tot_yrly_dr_cnt,
        MAX(tot_mo_cr_amt) AS max_mo_cr_amt,
        MAX(tot_mo_dr_amt) AS max_mo_dr_amt,
        SUM(mo_bank_init_amt) AS yrly_bank_init_amt,
        SUM(mo_non_bank_init_amt) AS yrly_non_bank_init_amt,
        SUM(fl_1_mo_clean_cr_amt) AS fl_1_yrly_clean_cr_amt,
        SUM(fl_5_frgn_cr_amt) AS fl_5_yrly_frgn_cr_amt,
        SUM(fl_6_mo_passthrough_cr_amt) AS fl_6_yrly_cr_amt,
        SUM(fl_6_mo_passthrough_dr_amt) AS fl_6_yrly_dr_amt,
        SUM(fl_7_mo_single_cp_cr_amt) AS fl_7_yrly_cr_amt,
        SUM(fl_10_mo_cash_wdrw_cnt) AS fl_10_yrly_cash_wdrw_cnt
    FROM getObjectName("L","ent_mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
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
        acct_num,
        industry_type,
        v_legal_structure,
        v_org_size
) a
;
