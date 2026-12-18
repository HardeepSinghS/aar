
INSERT OVERWRITE TABLE getObjectName("L","ent_mo_dom_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH domestic_txn_c12m AS (
    SELECT *
    FROM getObjectName("L","ent_mo_dom_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND period_label = 'c12m'
),

mo_threshold AS (
    SELECT
        acct_num,
        cr_q1 AS mo_domestic_cr_amt_q1,
        cr_q3 AS mo_domestic_cr_amt_q3,
        cr_q3 - cr_q1 AS mo_domestic_cr_amt_iqr,
        dr_q1 AS mo_domestic_dr_amt_q1,
        dr_q3 AS mo_domestic_dr_amt_q3,
        dr_q3 - dr_q1 AS mo_domestic_dr_amt_iqr,
        GREATEST(1000.0, cr_q3 + 1.5 * (cr_q3 - cr_q1)) AS domestic_mo_cr_amt_threshold,
        GREATEST(1000.0, dr_q3 + 1.5 * (dr_q3 - dr_q1)) AS domestic_mo_dr_amt_threshold
    FROM (
        SELECT
            acct_num,
            PERCENTILE_APPROX(mo_cr_amt, 0.25) AS cr_q1,
            PERCENTILE_APPROX(mo_cr_amt, 0.75) AS cr_q3,
            PERCENTILE_APPROX(mo_dr_amt, 0.25) AS dr_q1,
            PERCENTILE_APPROX(mo_dr_amt, 0.75) AS dr_q3
        FROM (
            SELECT
                ref.acct_num,
                ref.rview_mo,
                COALESCE(d.mo_cr_amt, 0.0) AS mo_cr_amt,
                COALESCE(d.mo_dr_amt, 0.0) AS mo_dr_amt
            FROM (
                SELECT acct_num, rview_mo
                FROM getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) ref
            LEFT JOIN domestic_txn_c12m d
                ON ref.acct_num = d.acct_num
               AND ref.rview_mo = d.rview_mo
        ) mo_txn
        GROUP BY acct_num
    ) pct
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(domestic_txn.wrkf_id AS STRING) wrkf_id,
    CAST(domestic_txn.gcif AS STRING) gcif,
    CAST(domestic_txn.ucif AS BIGINT) ucif,
    CAST(domestic_txn.acct_num AS STRING) acct_num,
    CAST(domestic_txn.rview_prd AS STRING) rview_prd,
    (TO_DATE(domestic_txn.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(domestic_txn.txn_end_dt)) txn_end_dt,
    (TO_DATE(domestic_txn.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(domestic_txn.prior_12m_end_dt)) prior_12m_end_dt,
    (TO_DATE(domestic_txn.acct_opnd_dt)) acct_opnd_dt,
    CAST(domestic_txn.acct_age_days AS INT) acct_age_days,
    CAST(domestic_txn.rview_mo AS STRING) rview_mo,
    CAST(domestic_txn.mo_cr_amt AS DECIMAL(20,2)) mo_cr_amt,
    CAST(domestic_txn.mo_dr_amt AS DECIMAL(20,2)) mo_dr_amt,
    CAST(mo_threshold.mo_domestic_cr_amt_q1 AS DECIMAL(20,2)) mo_domestic_cr_amt_q1,
    CAST(mo_threshold.mo_domestic_cr_amt_q3 AS DECIMAL(20,2)) mo_domestic_cr_amt_q3,
    CAST(mo_threshold.mo_domestic_cr_amt_iqr AS DECIMAL(20,2)) mo_domestic_cr_amt_iqr,
    CAST(mo_threshold.mo_domestic_dr_amt_q1 AS DECIMAL(20,2)) mo_domestic_dr_amt_q1,
    CAST(mo_threshold.mo_domestic_dr_amt_q3 AS DECIMAL(20,2)) mo_domestic_dr_amt_q3,
    CAST(mo_threshold.mo_domestic_dr_amt_iqr AS DECIMAL(20,2)) mo_domestic_dr_amt_iqr,
    CAST(mo_threshold.domestic_mo_cr_amt_threshold AS DECIMAL(20,2)) domestic_mo_cr_amt_threshold,
    CAST(mo_threshold.domestic_mo_dr_amt_threshold AS DECIMAL(20,2)) domestic_mo_dr_amt_threshold,
    CAST(
        CASE
            WHEN domestic_txn.mo_cr_amt > mo_threshold.domestic_mo_cr_amt_threshold
              OR domestic_txn.mo_dr_amt > mo_threshold.domestic_mo_dr_amt_threshold
                THEN 0
            ELSE 1
        END AS TINYINT
    ) whitelist_domestic_no_outlier_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_MO_DOM_CNSTY'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM domestic_txn_c12m domestic_txn
LEFT JOIN mo_threshold
    ON domestic_txn.acct_num = mo_threshold.acct_num
;
