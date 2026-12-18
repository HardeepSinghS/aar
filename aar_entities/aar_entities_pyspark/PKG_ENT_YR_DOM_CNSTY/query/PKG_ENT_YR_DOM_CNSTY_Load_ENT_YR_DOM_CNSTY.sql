
INSERT OVERWRITE TABLE getObjectName("L","ent_yr_dom_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(b.wrkf_id AS STRING) wrkf_id,
    CAST(b.gcif AS STRING) gcif,
    CAST(b.ucif AS BIGINT) ucif,
    CAST(b.acct_num AS STRING) acct_num,
    CAST(b.rview_prd AS STRING) rview_prd,
    (TO_DATE(b.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(b.txn_end_dt)) txn_end_dt,
    (TO_DATE(b.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(b.prior_12m_end_dt)) prior_12m_end_dt,
    (TO_DATE(b.acct_opnd_dt)) acct_opnd_dt,
    CAST(b.acct_age_days AS INT) acct_age_days,
    CAST(b.prior_12m_dr_amt AS DECIMAL(20,2)) prior_12m_dr_amt,
    CAST(b.current_12m_dr_amt AS DECIMAL(20,2)) current_12m_dr_amt,
    CAST(b.prior_12m_cr_amt AS DECIMAL(20,2)) prior_12m_cr_amt,
    CAST(b.current_12m_cr_amt AS DECIMAL(20,2)) current_12m_cr_amt,
    CAST(b.prior_12m_dr_avg AS DECIMAL(20,2)) prior_12m_dr_avg,
    CAST(b.current_12m_dr_avg AS DECIMAL(20,2)) current_12m_dr_avg,
    CAST(b.prior_12m_cr_avg AS DECIMAL(20,2)) prior_12m_cr_avg,
    CAST(b.current_12m_cr_avg AS DECIMAL(20,2)) current_12m_cr_avg,
    CAST(b.avg_dr_amt_var AS DECIMAL(20,2)) avg_dr_amt_var,
    CAST(b.avg_cr_amt_var AS DECIMAL(20,2)) avg_cr_amt_var,
    CAST(b.avg_dr_var_perc AS DECIMAL(20,2)) avg_dr_var_perc,
    CAST(b.avg_cr_var_perc AS DECIMAL(20,2)) avg_cr_var_perc,
    CAST(
        CASE
            WHEN b.prior_12m_dr_avg = 0 AND b.current_12m_dr_avg = 0 THEN 1
            WHEN b.raw_dr_var_perc < 10.0 THEN 1
            ELSE 0
        END AS TINYINT
    ) whitelist_domestic_dr_cnsty_ind,
    CAST(
        CASE
            WHEN b.prior_12m_cr_avg = 0 AND b.current_12m_cr_avg = 0 THEN 1
            WHEN b.raw_cr_var_perc < 10.0 THEN 1
            ELSE 0
        END AS TINYINT
    ) whitelist_domestic_cr_cnsty_ind,
    CAST(
        CASE
            WHEN (
                (b.prior_12m_dr_avg = 0 AND b.current_12m_dr_avg = 0)
                OR b.raw_dr_var_perc < 10.0
            )
             AND (
                (b.prior_12m_cr_avg = 0 AND b.current_12m_cr_avg = 0)
                OR b.raw_cr_var_perc < 10.0
            )
                THEN 1
            ELSE 0
        END AS TINYINT
    ) whitelist_yrly_domestic_cnsty_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_YR_DOM_CNSTY'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        a.*,
        ROUND(a.current_12m_dr_avg - a.prior_12m_dr_avg, 2) AS avg_dr_amt_var,
        ROUND(a.current_12m_cr_avg - a.prior_12m_cr_avg, 2) AS avg_cr_amt_var,
        ((a.current_12m_dr_avg - a.prior_12m_dr_avg) / NULLIF(a.prior_12m_dr_avg, 0.0)) * 100.0 AS raw_dr_var_perc,
        ((a.current_12m_cr_avg - a.prior_12m_cr_avg) / NULLIF(a.prior_12m_cr_avg, 0.0)) * 100.0 AS raw_cr_var_perc,
        ROUND(((a.current_12m_dr_avg - a.prior_12m_dr_avg) / NULLIF(a.prior_12m_dr_avg, 0.0)) * 100.0, 2) AS avg_dr_var_perc,
        ROUND(((a.current_12m_cr_avg - a.prior_12m_cr_avg) / NULLIF(a.prior_12m_cr_avg, 0.0)) * 100.0, 2) AS avg_cr_var_perc
    FROM (
        SELECT
            cal_dt,
            wrkf_id,
            gcif,
            ucif,
            acct_num,
            rview_prd,
            txn_strt_dt,
            txn_end_dt,
            prior_12m_strt_dt,
            prior_12m_end_dt,
            acct_opnd_dt,
            acct_age_days,
            ROUND(SUM(CASE WHEN period_label = 'p12m' THEN mo_dr_amt ELSE 0 END), 2) AS prior_12m_dr_amt,
            ROUND(SUM(CASE WHEN period_label = 'c12m' THEN mo_dr_amt ELSE 0 END), 2) AS current_12m_dr_amt,
            ROUND(SUM(CASE WHEN period_label = 'p12m' THEN mo_cr_amt ELSE 0 END), 2) AS prior_12m_cr_amt,
            ROUND(SUM(CASE WHEN period_label = 'c12m' THEN mo_cr_amt ELSE 0 END), 2) AS current_12m_cr_amt,
            ROUND(SUM(CASE WHEN period_label = 'p12m' THEN mo_dr_amt ELSE 0 END) / 12.0, 2) AS prior_12m_dr_avg,
            ROUND(SUM(CASE WHEN period_label = 'c12m' THEN mo_dr_amt ELSE 0 END) / 12.0, 2) AS current_12m_dr_avg,
            ROUND(SUM(CASE WHEN period_label = 'p12m' THEN mo_cr_amt ELSE 0 END) / 12.0, 2) AS prior_12m_cr_avg,
            ROUND(SUM(CASE WHEN period_label = 'c12m' THEN mo_cr_amt ELSE 0 END) / 12.0, 2) AS current_12m_cr_avg
        FROM getObjectName("L","ent_mo_dom_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        GROUP BY
            cal_dt,
            wrkf_id,
            gcif,
            ucif,
            acct_num,
            rview_prd,
            txn_strt_dt,
            txn_end_dt,
            prior_12m_strt_dt,
            prior_12m_end_dt,
            acct_opnd_dt,
            acct_age_days
    ) a
) b
;
