WITH acct AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        rview_mo
    FROM getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

cust AS (
    SELECT
        ucif,
        idstry_type,
        legal_strc,
        org_size
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

txn AS (
    SELECT
        ucif,
        acct_num,
        rview_mo,
        SUM(CASE WHEN bank_init_man_ind = 1 THEN amt ELSE 0 END) AS bank_init_amt,
        SUM(CASE WHEN bank_init_man_ind = 0 THEN amt ELSE 0 END) AS non_bank_init_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END)       AS tot_mo_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END)       AS tot_mo_dr_amt,
        SUM(amt)                                                 AS tot_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)         AS tot_mo_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)         AS tot_mo_dr_cnt,
        COUNT(*)                                                 AS tot_txn_cnt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND abnml_cr_txn_cat_incl_ind = 1
                 AND inv_desc_ind = 0
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_excessive_dep_clean_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND frgn_txn_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS mo_frgn_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND passthrough_txn_cat_incl_ind = 1
                 AND intrnl_tfr_desc_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_passthrough_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND passthrough_txn_cat_incl_ind = 1
                 AND intrnl_tfr_desc_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_passthrough_dr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND inv_desc_ind = 0
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_single_cp_cr_amt,
        SUM(CASE WHEN cash_dep_ind = 1 THEN amt ELSE 0 END)      AS mo_cash_dep_amt,
        SUM(CASE WHEN cash_wdrw_ind = 1 THEN 1 ELSE 0 END)       AS mo_cash_wdrw_cnt
    FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND monetary_txn_ind = 1
      AND reversal_ind = 0
    GROUP BY
        ucif,
        acct_num,
        rview_mo
)

INSERT OVERWRITE TABLE getObjectName("L","ent_mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(acct.cal_dt AS DATE)                                           AS cal_dt,
    CAST(acct.gcif AS STRING)                                           AS gcif,
    CAST(acct.ucif AS BIGINT)                                           AS ucif,
    CAST(acct.wrkf_id AS STRING)                                        AS wrkf_id,
    CAST(acct.acct_num AS STRING)                                       AS acct_num,
    CAST(acct.rview_mo AS STRING)                                       AS rview_mo,
    CAST(cust.idstry_type AS STRING)                                    AS idstry_type,
    CAST(cust.legal_strc AS STRING)                                     AS legal_strc,
    CAST(cust.org_size AS STRING)                                       AS org_size,
    CAST(COALESCE(txn.bank_init_amt, 0) AS DECIMAL(18,6))               AS mo_bank_init_amt,
    CAST(COALESCE(txn.non_bank_init_amt, 0) AS DECIMAL(18,6))           AS mo_non_bank_init_amt,
    CAST(COALESCE(txn.tot_mo_cr_amt, 0) AS DECIMAL(18,6))               AS tot_mo_cr_amt,
    CAST(COALESCE(txn.tot_mo_dr_amt, 0) AS DECIMAL(18,6))               AS tot_mo_dr_amt,
    CAST(COALESCE(txn.tot_amt, 0) AS DECIMAL(18,6))                     AS tot_amt,
    CAST(COALESCE(txn.tot_mo_cr_cnt, 0) AS INT)                         AS tot_mo_cr_cnt,
    CAST(COALESCE(txn.tot_mo_dr_cnt, 0) AS INT)                         AS tot_mo_dr_cnt,
    CAST(COALESCE(txn.tot_txn_cnt, 0) AS INT)                           AS tot_txn_cnt,
    CAST(COALESCE(txn.mo_excessive_dep_clean_cr_amt, 0) AS DECIMAL(18,6)) AS fl_1_mo_clean_cr_amt,
    CAST(COALESCE(txn.mo_frgn_cr_amt, 0) AS DECIMAL(18,6))              AS fl_5_mo_frgn_cr_amt,
    CAST(COALESCE(txn.mo_passthrough_cr_amt, 0) AS DECIMAL(18,6))       AS fl_6_mo_passthrough_cr_amt,
    CAST(COALESCE(txn.mo_passthrough_dr_amt, 0) AS DECIMAL(18,6))       AS fl_6_mo_passthrough_dr_amt,
    CAST(COALESCE(txn.mo_single_cp_cr_amt, 0) AS DECIMAL(18,6))         AS fl_7_mo_sngl_cp_cr_amt,
    CAST(
        CASE
            WHEN cust.idstry_type = 'Services & Other Sectors N.E.C'
             AND cust.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND cust.org_size IN ('MC', 'MI')
                THEN 240000
            WHEN cust.idstry_type = 'Manufacturing.'
             AND cust.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND cust.org_size IN ('MC', 'MI')
                THEN 1230000
            ELSE NULL
        END AS DECIMAL(18,6)
    )                                                                   AS fl_9_mo_cash_dep_thrsh,
    CAST(COALESCE(txn.mo_cash_dep_amt, 0) AS DECIMAL(18,6))             AS mo_cash_dep_amt,
    CAST(COALESCE(txn.mo_cash_wdrw_cnt, 0) AS INT)                      AS mo_cash_wdrw_cnt,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_MO_REV_ACCT_MTRC'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM acct
LEFT JOIN cust
    ON acct.ucif = cust.ucif
LEFT JOIN txn
    ON acct.acct_num = txn.acct_num
   AND acct.rview_mo = txn.rview_mo

