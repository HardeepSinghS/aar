WITH loan_accts AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        acct_age_days,
        acct_id
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND TRIM(prod_lvl5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')
),

latest_bal AS (
    SELECT
        acct_id,
        bal_outst_globl_amt AS curr_bal_amt
    FROM (
        SELECT
            acct_id,
            bal_outst_globl_amt,
            ROW_NUMBER() OVER (
                PARTITION BY acct_id
                ORDER BY me_dt DESC
            ) AS rn
        FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE CAST(record_deleted_flag AS STRING) = '0'
          AND me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) t
    WHERE rn = 1
),

latest_lmt AS (
    SELECT
        acct_id,
        cr_lmt_utilised_globl_amt AS cr_lmt_amt
    FROM (
        SELECT
            acct_id,
            cr_lmt_utilised_globl_amt,
            ROW_NUMBER() OVER (
                PARTITION BY acct_id
                ORDER BY cal_dt DESC
            ) AS rn
        FROM getObjectName("L","cdd_mo_acct_lmt","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE CAST(record_deleted_flag AS STRING) = '0'
          AND cal_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) t
    WHERE rn = 1
),

loan_calc AS (
    SELECT
        a.cal_dt,
        a.gcif,
        a.ucif,
        a.wrkf_id,
        a.acct_num,
        a.acct_age_days,
        c.cr_lmt_amt,
        b.curr_bal_amt,
        c.cr_lmt_amt - b.curr_bal_amt AS var_amt,
        CASE
            WHEN COALESCE(c.cr_lmt_amt, 0) > 0
                THEN ((c.cr_lmt_amt - b.curr_bal_amt) / (CASE WHEN c.cr_lmt_amt = 0 THEN NULL ELSE c.cr_lmt_amt END)) * 100.0
            ELSE NULL
        END AS bal_cr_lmt_reduc_pct
    FROM loan_accts a
    LEFT JOIN latest_bal b
        ON a.acct_id = b.acct_id
    LEFT JOIN latest_lmt c
        ON a.acct_id = c.acct_id
)

INSERT OVERWRITE TABLE getObjectName("L","ent_mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                                  AS cal_dt,
    CAST(gcif AS STRING)                                  AS gcif,
    CAST(ucif AS BIGINT)                                  AS ucif,
    CAST(wrkf_id AS STRING)                               AS wrkf_id,
    CAST(acct_num AS STRING)                              AS acct_num,
    CAST(acct_age_days AS INT)                            AS acct_age_days,
    CAST(cr_lmt_amt AS DECIMAL(18,6))                     AS cr_lmt_amt,
    CAST(curr_bal_amt AS DECIMAL(18,6))                   AS curr_bal_amt,
    CAST(var_amt AS DECIMAL(18,6))                        AS var_amt,
    CAST(bal_cr_lmt_reduc_pct AS DECIMAL(18,6))           AS bal_cr_lmt_reduc_pct,
    CAST(
        CASE
            WHEN acct_age_days BETWEEN 0 AND 730
             AND COALESCE(bal_cr_lmt_reduc_pct, 0) > 50
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                     AS fl_oos_suspc_ln_hp,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_MO_SUSPC_LN_HP_ASES'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM loan_calc

