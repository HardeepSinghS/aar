/*
================================================================================
FILE_NAME:         14_ent_mo_suspc_cc_ases.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         2 (Monthly Credit & Charge Card Assessment)
SOURCE_RECIPES:    12_ENT_MO_SUSPC_CARD_ASES/01_compute_ENT_MO_SUSPC_CARD_ASES.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #14, 12 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_mo_suspc_cc_ases
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_num, rview_mo)
NOTES:
  - Standardized column name wrkf_id (Decision 2).
  - rview_mo typed as STRING and cr_lmt_amt typed as DECIMAL(18,6) (Decision 3).
  - Includes fl_oos_suspc_charge_mo_ind per V4.
================================================================================
*/

WITH cust_acct AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        acct_sub_type
    FROM my_eprd_tb_fcc_cdd.ent_cust_acct_rel_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

credit_stmt AS (
    SELECT
        col_cardno,
        DATE_FORMAT(col_tran_jdate, 'yyyyMM') AS txn_month,
        SUM(col_trn_amount / 100.0)           AS amt
    FROM my_eprd_tb_si.si640012_d_cpdstmt
    WHERE (
        (
            '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
            AND year = '${fcc_txn_start_year}'
            AND month >= LPAD('${fcc_txn_start_month}', 2, '0')
            AND month <= LPAD('${fcc_txn_end_month}', 2, '0')
        )
        OR
        (
            '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
            AND (
                (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
                OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
            )
        )
    )
      AND col_tran_jdate BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}'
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
    FROM my_eprd_tb_si.si640006_d_cpdcrd
    WHERE year = '${fcc_txn_end_year}'
      AND month = '${fcc_txn_end_month}'
      AND day = '${fcc_txn_end_day}'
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
    FROM my_eprd_tb_si.si640012_d_cpdstmt
    WHERE (
        (
            '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
            AND year = '${fcc_txn_start_year}'
            AND month >= LPAD('${fcc_txn_start_month}', 2, '0')
            AND month <= LPAD('${fcc_txn_end_month}', 2, '0')
        )
        OR
        (
            '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
            AND (
                (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
                OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
            )
        )
    )
      AND col_tran_jdate BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}'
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
    FROM my_eprd_tb_si.si640006_d_cpdcrd
    WHERE year = '${fcc_txn_end_year}'
      AND month = '${fcc_txn_end_month}'
      AND day = '${fcc_txn_end_day}'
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
    )                                      AS fl_oos_suspc_charge_mo_ind
FROM cust_acct
INNER JOIN cards
    ON cust_acct.acct_num = cards.i_cardholder
;
