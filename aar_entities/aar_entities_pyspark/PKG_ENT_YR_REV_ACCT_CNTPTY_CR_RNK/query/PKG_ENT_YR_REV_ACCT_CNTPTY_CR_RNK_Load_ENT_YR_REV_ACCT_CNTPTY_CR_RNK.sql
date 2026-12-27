
INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_acct_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH ranked AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num,
        SORT_ARRAY(
            COLLECT_LIST(
                NAMED_STRUCT(
                    'rnk', rnk,
                    'cntpty', cntpty,
                    'dr_amt', CAST(ROUND(yrly_cntpty_dr_amt, 0) AS BIGINT),
                    'dr_cnt', CAST(ROUND(yrly_cntpty_dr_cnt, 0) AS BIGINT),
                    'cr_amt', CAST(ROUND(yrly_cntpty_cr_amt, 0) AS BIGINT),
                    'cr_cnt', CAST(ROUND(yrly_cntpty_cr_cnt, 0) AS BIGINT),
                    'final_al', cntpty_v_final_al,
                    'info_src', cntpty_mule_mlex_info_source,
                    'res', cntpty_mule_mlex_resolution
                )
            )
        ) AS top10_arr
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
            cntpty,
            yrly_cntpty_dr_amt,
            yrly_cntpty_dr_cnt,
            yrly_cntpty_cr_amt,
            yrly_cntpty_cr_cnt,
            cntpty_v_final_al,
            cntpty_mule_mlex_info_source,
            cntpty_mule_mlex_resolution,
            ROW_NUMBER() OVER (PARTITION BY ucif, acct_num ORDER BY yrly_cntpty_cr_amt DESC, cntpty ASC) AS rnk
        FROM getObjectName("L","ent_yr_rev_acct_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND fl_2_suspc_cntpty_acctlevel = 1
    ) sub
    WHERE rnk <= 10
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num
)
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    TRANSFORM(top10_arr, x -> x.cntpty) AS cntpty_list,
    TRANSFORM(top10_arr, x -> x.dr_amt) AS cntpty_dr_amt_list,
    TRANSFORM(top10_arr, x -> x.dr_cnt) AS cntpty_dr_cnt_list,
    TRANSFORM(top10_arr, x -> x.cr_amt) AS cntpty_cr_amt_list,
    TRANSFORM(top10_arr, x -> x.cr_cnt) AS cntpty_cr_cnt_list,
    TRANSFORM(top10_arr, x -> x.final_al) AS cntpty_v_final_al_list,
    TRANSFORM(top10_arr, x -> x.info_src) AS cntpty_mule_mlex_info_source_list,
    TRANSFORM(top10_arr, x -> x.res) AS cntpty_mule_mlex_resolution_list,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_YR_REV_ACCT_CNTPTY_CR_RNK'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM ranked
;
