
INSERT OVERWRITE TABLE getObjectName("L","ent_mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(sub_table.gcif AS STRING) gcif,
    CAST(sub_table.ucif AS BIGINT) ucif,
    CAST(sub_table.wrkf_id AS STRING) wrkf_id,
    CAST(sub_table.cust_id AS STRING) cust_id,
    CAST(sub_table.rview_prd AS STRING) rview_prd,
    CAST(sub_table.acct_num AS STRING) acct_num,
    CAST(sub_table.acct_sub_type AS STRING) acct_sub_type,
    CAST(sub_table.acct_age_days AS INT) acct_age_days,
    CAST(sub_table.cr_lmt_amt AS DECIMAL(20,2)) cr_lmt_amt,
    CAST(sub_table.curr_bal_amt AS DECIMAL(20,2)) curr_bal_amt,
    CAST(sub_table.var_amt AS DECIMAL(20,2)) var_amt,
    CAST(sub_table.bal_cr_lmt_ratio_pct AS DECIMAL(18,6)) bal_cr_lmt_ratio_pct,
    CAST(
        CASE
            WHEN sub_table.curr_bal_amt IS NOT NULL
             AND sub_table.cr_lmt_amt IS NOT NULL
             AND sub_table.loan_age_days >= 0
             AND sub_table.loan_age_days < 730
             AND ROUND((sub_table.curr_bal_amt + 1) / NULLIF(sub_table.cr_lmt_amt + 1, 0), 2) <= 0.5
                THEN 1
            ELSE 0
        END AS TINYINT
    ) fl_oos_suspc_ln_hp,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_MO_SUSPC_LN_HP_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        a.cal_dt,
        a.gcif,
        a.ucif,
        a.wrkf_id,
        a.cust_id,
        a.rview_prd,
        a.acct_num,
        a.acct_sub_type,
        a.acct_age_days,
        DATEDIFF(b.bal_cal_dt, a.acct_opnd_dt) AS loan_age_days,
        c.cr_lmt_amt,
        b.curr_bal_amt,
        c.cr_lmt_amt - b.curr_bal_amt AS var_amt,
        CASE
            WHEN c.cr_lmt_amt IS NOT NULL
             AND b.curr_bal_amt IS NOT NULL
                THEN ROUND(((b.curr_bal_amt + 1) / NULLIF(c.cr_lmt_amt + 1, 0)) * 100, 2)
            ELSE NULL
        END AS bal_cr_lmt_ratio_pct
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
            acct_sub_type,
            acct_opnd_dt,
            acct_age_days,
            acct_id
        FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND TRIM(prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')
          AND acct_incl_ind = 1
    ) a
    LEFT JOIN
    (
        SELECT
            acct_id,
            me_dt AS bal_cal_dt,
            bal_outst_globl_amt AS curr_bal_amt
        FROM
        (
            SELECT
                acct_id,
                me_dt,
                bal_outst_globl_amt,
                ROW_NUMBER() OVER (PARTITION BY acct_id ORDER BY me_dt DESC) AS rn
            FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE CAST(record_deleted_flag AS STRING) = '0'
              AND me_dt <= TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'))
        ) latest_bal
        WHERE rn = 1
    ) b
        ON a.acct_id = b.acct_id
    LEFT JOIN
    (
        SELECT
            acct_id,
            cal_dt AS credit_lmt_cal_dt,
            cr_lmt_utilised_globl_amt AS cr_lmt_amt
        FROM
        (
            SELECT
                acct_id,
                cal_dt,
                cr_lmt_utilised_globl_amt,
                ROW_NUMBER() OVER (PARTITION BY acct_id ORDER BY cal_dt DESC) AS rn
            FROM getObjectName("L","cdd_mo_acct_lmt","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE CAST(record_deleted_flag AS STRING) = '0'
              AND cal_dt <= TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'))
        ) latest_lmt
        WHERE rn = 1
    ) c
        ON a.acct_id = c.acct_id
) sub_table
;
