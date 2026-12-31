WITH dv_txn AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        txn_id,
        dr_cr_ind,
        cntpty,
        txn_cat,
        amt
    FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

acct_ref AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo
    FROM getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

cntpty_debit AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(cntpty AS STRING)           AS cntpty,
        CAST(NULL AS STRING)             AS `desc`,
        CAST('debit' AS STRING)          AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'D'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        cntpty
),

cntpty_credit AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(cntpty AS STRING)           AS cntpty,
        CAST(NULL AS STRING)             AS `desc`,
        CAST('credit' AS STRING)         AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'C'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        cntpty
),

txn_desc_withdrawal AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(NULL AS STRING)             AS cntpty,
        CAST(txn_cat AS STRING)          AS `desc`,
        CAST('withdrawal' AS STRING)     AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'D'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        txn_cat
),

txn_desc_deposit AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(NULL AS STRING)             AS cntpty,
        CAST(txn_cat AS STRING)          AS `desc`,
        CAST('deposit' AS STRING)        AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'C'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        txn_cat
),

mo_txn_agg AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dep_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)   AS dep_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS wdrw_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)   AS wdrw_cnt,
        cntpty,
        SUM(amt)                                           AS tot_amt,
        COUNT(*)                                           AS tot_cnt,
        txn_cat
    FROM dv_txn
    GROUP BY
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        cntpty,
        txn_cat
),

acct_summ AS (
    SELECT
        CAST(acct_ref.cal_dt AS DATE)                     AS cal_dt,
        CAST(acct_ref.wrkf_id AS STRING)                  AS wrkf_id,
        CAST(acct_ref.gcif AS STRING)                     AS gcif,
        CAST(acct_ref.ucif AS BIGINT)                     AS ucif,
        CAST(acct_ref.acct_num AS STRING)                 AS acct_num,
        CAST(acct_ref.rview_mo AS STRING)                 AS rview_mo,
        CAST(txn.cntpty AS STRING)                        AS cntpty,
        CAST(txn.txn_cat AS STRING)                       AS `desc`,
        CAST('acct_summ' AS STRING)                       AS cat,
        CAST(COALESCE(txn.dep_amt, 0) AS DECIMAL(18,6))   AS dep_amt,
        CAST(COALESCE(txn.dep_cnt, 0) AS BIGINT)          AS dep_cnt,
        CAST(COALESCE(txn.wdrw_amt, 0) AS DECIMAL(18,6))  AS wdrw_amt,
        CAST(COALESCE(txn.wdrw_cnt, 0) AS BIGINT)         AS wdrw_cnt,
        CAST(COALESCE(txn.tot_amt, 0) AS DECIMAL(18,6))   AS tot_amt,
        CAST(COALESCE(txn.tot_cnt, 0) AS BIGINT)          AS tot_cnt
    FROM acct_ref
    LEFT JOIN mo_txn_agg txn
        ON acct_ref.acct_num = txn.acct_num
       AND acct_ref.rview_mo = txn.rview_mo
),

combined_actv AS (
SELECT * FROM cntpty_debit
UNION ALL
SELECT * FROM cntpty_credit
UNION ALL
SELECT * FROM txn_desc_withdrawal
UNION ALL
SELECT * FROM txn_desc_deposit
UNION ALL
SELECT * FROM acct_summ
)

INSERT OVERWRITE TABLE getObjectName("L","aar_acct_actv_mo_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)            AS cal_dt,
    CAST(wrkf_id AS STRING)         AS wrkf_id,
    CAST(gcif AS STRING)            AS gcif,
    CAST(ucif AS BIGINT)            AS ucif,
    CAST(acct_num AS STRING)        AS acct_num,
    CAST(rview_mo AS STRING)        AS rview_mo,
    CAST(cntpty AS STRING)          AS cntpty,
    CAST(`desc` AS STRING)          AS `desc`,
    CAST(cat AS STRING)             AS cat,
    CAST(dep_amt AS DECIMAL(18,6))  AS dep_amt,
    CAST(dep_cnt AS BIGINT)         AS dep_cnt,
    CAST(wdrw_amt AS DECIMAL(18,6)) AS wdrw_amt,
    CAST(wdrw_cnt AS BIGINT)        AS wdrw_cnt,
    CAST(tot_amt AS DECIMAL(18,6))  AS tot_amt,
    CAST(tot_cnt AS BIGINT)         AS tot_cnt,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_AAR_ACCT_ACTV_MO_SNAP'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM combined_actv
