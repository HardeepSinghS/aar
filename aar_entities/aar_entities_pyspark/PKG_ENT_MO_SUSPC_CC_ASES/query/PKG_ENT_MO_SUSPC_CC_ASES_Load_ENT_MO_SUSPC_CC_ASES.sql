WITH cust_acct AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        acct_sub_type
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

credit_stmt AS (
    SELECT
        col_cardno,
        DATE_FORMAT(col_tran_jdate, 'yyyyMM') AS txn_month,
        SUM(col_trn_amount / 100.0)           AS amt
    FROM getObjectName("L","si640012_d_cpdstmt","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE (
        (
            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
            AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
            AND month >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0')
            AND month <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0')
        )
        OR
        (
            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
            AND (
                (year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' AND month >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'))
                OR (year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}' AND month <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'))
            )
        )
    )
      AND col_tran_jdate BETWEEN CONCAT('{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', '-', LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'), '-', LPAD('{FCC_DM.VAR_TRAN_START_DT_DD_STD}', 2, '0')) AND CONCAT('{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '-', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'), '-', LPAD('{FCC_DM.VAR_TRAN_END_DT_DD_STD}', 2, '0'))
      AND col_trn_code IN ('19', '20', '21', '22', '23', '30', '35', '40', '65', '67')
    GROUP BY
        col_cardno,
        DATE_FORMAT(col_tran_jdate, 'yyyyMM')
),

credit_master AS (
    SELECT
        i_gcif,
        i_cardholder,
        i_type,
        i_crlimit AS cr_lmt
    FROM getObjectName("L","si640006_d_cpdcrd","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
      AND month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
      AND day = '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
      AND i_type IN (
          '001', '003', '004', '005', '006', '007', '008', '009', '011', '012',
          '013', '014', '015', '016', '017', '018', '019', '020', '022', '023',
          '024', '025', '026', '027', '028', '029', '031', '032', '033', '034',
          '035', '036', '037', '038', '039', '041', '043', '046', '047', '051',
          '081', '082', '083', '088', '089', '090', '091', '092', '093', '094',
          '096', '097', '099'
      )
),

charge_stmt AS (
    SELECT
        col_cardno,
        DATE_FORMAT(col_tran_jdate, 'yyyyMM') AS txn_month,
        SUM(col_trn_amount / 100.0)           AS amt
    FROM getObjectName("L","si640012_d_cpdstmt","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE (
        (
            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
            AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
            AND month >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0')
            AND month <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0')
        )
        OR
        (
            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
            AND (
                (year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' AND month >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'))
                OR (year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}' AND month <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'))
            )
        )
    )
      AND col_tran_jdate BETWEEN CONCAT('{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', '-', LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'), '-', LPAD('{FCC_DM.VAR_TRAN_START_DT_DD_STD}', 2, '0')) AND CONCAT('{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '-', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'), '-', LPAD('{FCC_DM.VAR_TRAN_END_DT_DD_STD}', 2, '0'))
      AND col_trn_code IN ('19', '20', '21', '22', '23', '67')
    GROUP BY
        col_cardno,
        DATE_FORMAT(col_tran_jdate, 'yyyyMM')
),

charge_master AS (
    SELECT
        i_gcif,
        i_cardholder,
        i_type,
        i_crlimit AS cr_lmt
    FROM getObjectName("L","si640006_d_cpdcrd","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
      AND month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
      AND day = '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
      AND i_type IN (
          '050', '052', '053', '055', '074', '101', '102', '201', '202', '203',
          '204', '205', '206', '301', '302', '401', '403', '404', '501', '502',
          '601', '602', '603', '604'
      )
),

cards AS (
    SELECT
        a.col_cardno,
        a.txn_month,
        a.amt,
        b.i_gcif,
        b.i_cardholder,
        b.i_type,
        b.cr_lmt
    FROM credit_stmt a
    INNER JOIN credit_master b
        ON a.col_cardno = CAST(b.i_cardholder AS BIGINT)

    UNION ALL

    SELECT
        a.col_cardno,
        a.txn_month,
        a.amt,
        b.i_gcif,
        b.i_cardholder,
        b.i_type,
        b.cr_lmt
    FROM charge_stmt a
    INNER JOIN charge_master b
        ON a.col_cardno = CAST(b.i_cardholder AS BIGINT)
)

INSERT OVERWRITE TABLE getObjectName("L","ent_mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cust_acct.cal_dt AS DATE)         AS cal_dt,
    CAST(cust_acct.gcif AS STRING)         AS gcif,
    CAST(cust_acct.ucif AS BIGINT)         AS ucif,
    CAST(cust_acct.wrkf_id AS STRING)      AS wrkf_id,
    CAST(cust_acct.acct_num AS STRING)     AS acct_num,
    CAST(cards.txn_month AS STRING)        AS rview_mo,
    CAST(cards.amt AS DECIMAL(18,6))       AS amt,
    CAST(cards.cr_lmt AS DECIMAL(18,6))    AS cr_lmt_amt,
    CAST(
        CASE
            WHEN cards.i_type IN (
                '001', '003', '004', '005', '006', '007', '008', '009', '011', '012',
                '013', '014', '015', '016', '017', '018', '019', '020', '022', '023',
                '024', '025', '026', '027', '028', '029', '031', '032', '033', '034',
                '035', '036', '037', '038', '039', '041', '043', '046', '047', '051',
                '081', '082', '083', '088', '089', '090', '091', '092', '093', '094',
                '096', '097', '099'
            ) THEN 1
            ELSE 0
        END AS TINYINT
    )                                      AS cc_ind,
    CAST(
        CASE
            WHEN cards.i_type IN (
                '050', '052', '053', '055', '074', '101', '102', '201', '202', '203',
                '204', '205', '206', '301', '302', '401', '403', '404', '501', '502',
                '601', '602', '603', '604'
            ) THEN 1
            ELSE 0
        END AS TINYINT
    )                                      AS charge_ind,
    CAST(
        CASE
            WHEN CAST(cards.cr_lmt AS DECIMAL(18,6)) >= 50000
             AND cards.amt >= 50000
             AND cards.i_type IN (
                 '001', '003', '004', '005', '006', '007', '008', '009', '011', '012',
                 '013', '014', '015', '016', '017', '018', '019', '020', '022', '023',
                 '024', '025', '026', '027', '028', '029', '031', '032', '033', '034',
                 '035', '036', '037', '038', '039', '041', '043', '046', '047', '051',
                 '081', '082', '083', '088', '089', '090', '091', '092', '093', '094',
                 '096', '097', '099'
             ) THEN 1
            ELSE 0
        END AS TINYINT
    )                                      AS fl_oos_suspc_cc_mo_ind,
    CAST(
        CASE
            WHEN cards.amt >= 50000
             AND cards.i_type IN (
                 '050', '052', '053', '055', '074', '101', '102', '201', '202', '203',
                 '204', '205', '206', '301', '302', '401', '403', '404', '501', '502',
                 '601', '602', '603', '604'
             ) THEN 1
            ELSE 0
        END AS TINYINT
    )                                      AS fl_oos_suspc_charge_mo_ind,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_MO_SUSPC_CC_ASES'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM cust_acct
INNER JOIN cards
    ON cust_acct.acct_num = cards.i_cardholder

