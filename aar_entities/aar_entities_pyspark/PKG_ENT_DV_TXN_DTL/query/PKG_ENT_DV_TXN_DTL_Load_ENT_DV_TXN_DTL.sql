
INSERT OVERWRITE TABLE getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH cust_acct AS (
    SELECT
        cal_dt,
        rview_prd,
        gcif,
        ucif,
        cust_id,
        nm,
        wrkf_id,
        acct_id,
        acct_num,
        CAST(acct_num AS BIGINT) AS acct_num_bigint,
        acct_sub_type,
        txn_strt_dt,
        txn_end_dt,
        acct_age_days
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
),

sens_kw AS (
    SELECT
        NULLIF(CONCAT_WS('|', COLLECT_SET(CASE WHEN kw.category = 'Illegal Gambling' THEN TRIM(UPPER(kw.sensitive_keywords)) ELSE NULL END)), '') AS sens_illegal_gmbl_man_ind,
        NULLIF(CONCAT_WS('|', COLLECT_SET(CASE WHEN kw.category = 'Legal Gambling Counterparty' THEN TRIM(UPPER(kw.sensitive_keywords)) ELSE NULL END)), '') AS sens_legal_gmbl_man_cntpty_ind
    FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE") kw
    INNER JOIN (
        SELECT year, month, day
        FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE")
        ORDER BY year DESC, month DESC, day DESC
        LIMIT 1
    ) latest_partition
        ON kw.year = latest_partition.year
       AND kw.month = latest_partition.month
       AND kw.day = latest_partition.day
    WHERE UPPER(TRIM(kw.v_party_class)) = 'O'
),

bank_origin_latest AS (
    SELECT year, month, day
    FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE")
    ORDER BY year DESC, month DESC, day DESC
    LIMIT 1
),

bank_origin_ca AS (
    SELECT
        b.tran_cd,
        MAX(b.tran_desc) AS tran_desc
    FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") b
    INNER JOIN bank_origin_latest lp
        ON b.year = lp.year
       AND b.month = lp.month
       AND b.day = lp.day
    WHERE b.prod_chnl = 'CA'
    GROUP BY b.tran_cd
),

bank_origin_sa AS (
    SELECT
        b.tran_cd,
        MAX(b.tran_desc) AS tran_desc
    FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") b
    INNER JOIN bank_origin_latest lp
        ON b.year = lp.year
       AND b.month = lp.month
       AND b.day = lp.day
    WHERE b.prod_chnl = 'SA'
    GROUP BY b.tran_cd
),

dv_ca AS (
    SELECT
        cust_acct.cal_dt,
        cust_acct.rview_prd,
        DATE_FORMAT(medtl.process_date, 'yyyy-MM') AS rview_mo,
        medtl.txn_id,
        CAST(medtl.process_date AS DATE) AS txn_dt,
        CAST(
            FROM_UNIXTIME(
                UNIX_TIMESTAMP(
                    CONCAT_WS(' ', CAST(medtl.process_date AS STRING), LPAD(CAST(medtl.process_time AS STRING), 6, '0')),
                    'yyyy-MM-dd HHmmss'
                ),
                'yyyy-MM-dd HH:mm:ss'
            ) AS TIMESTAMP
        ) AS txn_dttm,
        'CURRENT' AS chnl,
        cust_acct.gcif,
        cust_acct.ucif,
        cust_acct.cust_id,
        cust_acct.wrkf_id,
        cust_acct.acct_id,
        cust_acct.acct_num,
        cust_acct.acct_age_days,
        cust_acct.acct_sub_type,
        medtl.cntpty,
        medtl.dr_cr_ind,
        tran_ref.txn_cat,
        medtl.txn_desc,
        medtl.amt,
        CASE
            WHEN medtl.txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
              OR UPPER(COALESCE(tran_ref.txn_cat, '')) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
              OR medtl.cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
                THEN 1
            ELSE 0
        END AS statutory_pay_ind,
        CASE
            WHEN medtl.txn_desc RLIKE '\\bQR CASH REWARDS\\b'
              OR UPPER(COALESCE(tran_ref.txn_cat, '')) RLIKE '\\bQR CASH REWARDS\\b'
              OR medtl.cntpty RLIKE '\\bQR CASH REWARDS\\b'
                THEN 1
            ELSE 0
        END AS qr_cash_ind,
        CASE
            WHEN medtl.txn_desc RLIKE '\\bAMANAH SAHAM\\b'
              OR UPPER(COALESCE(tran_ref.txn_cat, '')) RLIKE '\\bAMANAH SAHAM\\b'
              OR medtl.cntpty RLIKE '\\bAMANAH SAHAM\\b'
                THEN 1
            ELSE 0
        END AS amanah_saham_ind,
        CASE
            WHEN medtl.txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR tran_ref.txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR medtl.cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
                THEN 1
            ELSE 0
        END AS frgn_txn_ind,
        CASE
            WHEN sens_kw.sens_illegal_gmbl_man_ind IS NOT NULL
             AND medtl.txn_desc RLIKE CONCAT('\\b(', sens_kw.sens_illegal_gmbl_man_ind, ')\\b')
                THEN 1
            ELSE 0
        END AS sens_gmbl_man_ind,
        CASE
            WHEN medtl.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
            WHEN medtl.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
            WHEN medtl.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
            WHEN medtl.txn_desc RLIKE '\\b888\\b' THEN '888'
            WHEN medtl.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
            WHEN medtl.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
            WHEN medtl.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
            WHEN medtl.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
            WHEN medtl.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
            WHEN medtl.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
            WHEN medtl.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
            WHEN medtl.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
            WHEN medtl.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
            WHEN medtl.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
            WHEN medtl.txn_desc RLIKE '\\b123\\b' THEN '123'
            WHEN medtl.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
            WHEN medtl.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
            WHEN medtl.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
            WHEN medtl.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        END AS sens_gmbl_kywd,
        CASE
            WHEN sens_kw.sens_legal_gmbl_man_cntpty_ind IS NOT NULL
             AND medtl.cntpty RLIKE CONCAT('\\b(', sens_kw.sens_legal_gmbl_man_cntpty_ind, ')\\b')
                THEN 1
            ELSE 0
        END AS sens_legal_gmbl_man_cntpty_ind,
        CASE WHEN medtl.amt < 100 THEN 1 ELSE 0 END AS small_txn_ind,
        CASE WHEN bank_origin_cd.tran_cd IS NOT NULL THEN 1 ELSE 0 END AS bank_init_man_ind,
        bank_origin_cd.tran_desc AS bank_init_man_desc,
        CAST(medtl.reversal_code AS INT) AS reversal_cd,
        CASE WHEN medtl.reversal_code = 0 THEN 0 ELSE 1 END AS reversal_ind,
        CASE WHEN CAST(medtl.trans_type_code AS STRING) IN ('1', '3') THEN 1 ELSE 0 END AS monetary_txn_ind,
        CASE
            WHEN medtl.txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                THEN 1
            ELSE 0
        END AS internal_transfers_desc_ind,
        CASE
            WHEN TRIM(UPPER(tran_ref.txn_cat)) IN (
                'WITHDRAWAL/FASTCASH',
                'ATM WITHDRAWAL',
                'CARDLESS WITHDRAWAL',
                'CASH WITHDRAWAL',
                'MISC CASH WITHDRAWAL',
                'TRANSFER FR A/C',
                'INWARD CLEARING CHQ DEBIT',
                'CDM CASH DEPOSIT',
                'TRANSFER TO A/C',
                'INTER-BANK PAYMENT INTO A/C',
                'CLEARING CHQ DEP',
                'HOUSE CHEQUE DEPOSIT',
                'CMS - CR PYMT MARS'
            )
                THEN 1
            ELSE 0
        END AS passthrough_txn_cat_incl_ind,
        CASE
            WHEN TRIM(UPPER(tran_ref.txn_cat)) IN (
                'ACTIVATE ACCOUNT',
                'CDM CASH DEPOSIT',
                'TRANSFER TO A/C',
                'IBK FUND TRANSFER TO A/C',
                'HOUSE CHEQUE DEPOSIT',
                'CLEARING CHEQUE DEPOSIT',
                'CLEARING CHQ DEP',
                'HOUSE CHQ DEP',
                'CMS CR-PYMT MARS'
            )
                THEN 1
            ELSE 0
        END AS new_acct_cr_txn_cat_incl_ind,
        CASE
            WHEN medtl.dr_cr_ind = 'D'
             AND (
                 TRIM(UPPER(medtl.txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
                 OR TRIM(UPPER(COALESCE(tran_ref.txn_cat, ''))) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
                 OR TRIM(UPPER(medtl.cntpty)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             )
                THEN 1
            ELSE 0
        END AS util_dr_ind,
        CASE
            WHEN TRIM(UPPER(tran_ref.txn_cat)) RLIKE '(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)'
                THEN 1
            ELSE 0
        END AS br10_dr_txn_cat_incl_ind,
        CASE
            WHEN TRIM(UPPER(tran_ref.txn_cat)) IN (
                'CASH WITHDRAWAL',
                'MISC CASH WITHDRAWAL',
                'ATM WITHDRAWAL',
                'WITHDRAWAL/FASTCASH',
                'CARDLESS WITHDRAWAL'
            )
                THEN 1
            ELSE 0
        END AS cash_wdrw_ind,
        CASE
            WHEN tran_ref.txn_cat = 'CDM CASH DEPOSIT'
                THEN 1
            ELSE 0
        END AS cash_dep_ind,
        CASE
            WHEN tran_ref.txn_cat IN (
                'CASH DEPOSIT',
                'CDM CASH DEPOSIT',
                'TRANSFER TO A/C',
                'INTER-BANK PAYMENT INTO A/C',
                'CLEARING CHQ DEP',
                'HOUSE CHQ DEP',
                'CMS - CR PYMT MARS'
            )
                THEN 1
            ELSE 0
        END AS excessive_cr_txn_cat_incl_ind,
        CASE
            WHEN medtl.txn_desc RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
                THEN 1
            ELSE 0
        END AS investment_desc_ind,
        medtl.remt_join_key
    FROM cust_acct
    INNER JOIN (
        SELECT
            tran_src_cd_id AS txn_id,
            customer_number,
            acct_number,
            process_date,
            process_time,
            amount AS amt,
            counterparty_name,
            TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')), '*', ''), '\\s+', ' ')) AS cntpty,
            trans_type_code,
            desc_1,
            UPPER(CONCAT_WS(' ', oth_pymt_dtls, recipient_ref, serial_number)) AS txn_desc,
            serial_number AS remt_join_key,
            trans_source_code,
            external_trans_code,
            product,
            reversal_code,
            CASE
                WHEN trans_type_code IN (1, 2) THEN 'D'
                WHEN trans_type_code IN (3, 4) THEN 'C'
                ELSE NULL
            END AS dr_cr_ind
        FROM getObjectName("L","si100001_cbs_medtl","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE trans_type_code <> 5
          AND (
              (
                  '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                  AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                  AND LPAD(month, 2, '0') >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0')
                  AND LPAD(month, 2, '0') <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0')
              )
              OR (
                  '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                  AND (
                      (year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' AND LPAD(month, 2, '0') >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'))
                      OR (year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}' AND LPAD(month, 2, '0') <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'))
                      OR (year > '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' AND year < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}')
                  )
              )
          )
    ) medtl
        ON cust_acct.acct_num_bigint = medtl.acct_number
       AND CAST(medtl.process_date AS DATE) BETWEEN cust_acct.txn_strt_dt AND cust_acct.txn_end_dt
    LEFT JOIN (
        SELECT DISTINCT
            src_chnl_cd,
            tran_cd,
            prod_type,
            tran_desc AS txn_cat
        FROM getObjectName("L","tran_ref_core","BDC_Hive.my_eprd_tb_utl","D","HIVE")
    ) tran_ref
        ON medtl.trans_source_code = tran_ref.src_chnl_cd
       AND medtl.external_trans_code = tran_ref.tran_cd
       AND medtl.product = tran_ref.prod_type
    CROSS JOIN sens_kw
    LEFT JOIN bank_origin_ca bank_origin_cd
        ON medtl.external_trans_code = bank_origin_cd.tran_cd
),

dv_sa AS (
    SELECT
        cust_acct.cal_dt,
        cust_acct.rview_prd,
        DATE_FORMAT(svg.txn_dt, 'yyyy-MM') AS rview_mo,
        svg.txn_id,
        svg.txn_dt,
        CAST(
            FROM_UNIXTIME(
                UNIX_TIMESTAMP(
                    CONCAT_WS(' ', svg.jdate, LPAD(CAST(svg.txn_time AS STRING), 6, '0')),
                    'ddMMyy HHmmss'
                )
            ) AS TIMESTAMP
        ) AS txn_dttm,
        'SAVING' AS chnl,
        cust_acct.gcif,
        cust_acct.ucif,
        cust_acct.cust_id,
        cust_acct.wrkf_id,
        cust_acct.acct_id,
        cust_acct.acct_num,
        cust_acct.acct_age_days,
        cust_acct.acct_sub_type,
        svg.cntpty,
        svg.dr_cr_ind,
        svg.txn_cat,
        svg.txn_desc,
        svg.amt,
        CASE
            WHEN svg.txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
              OR UPPER(COALESCE(svg.txn_cat, '')) RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
              OR svg.cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
                THEN 1
            ELSE 0
        END AS statutory_pay_ind,
        CASE
            WHEN svg.txn_desc RLIKE '\\bQR CASH REWARDS\\b'
              OR UPPER(COALESCE(svg.txn_cat, '')) RLIKE '\\bQR CASH REWARDS\\b'
              OR svg.cntpty RLIKE '\\bQR CASH REWARDS\\b'
                THEN 1
            ELSE 0
        END AS qr_cash_ind,
        CASE
            WHEN svg.txn_desc RLIKE '\\bAMANAH SAHAM\\b'
              OR UPPER(COALESCE(svg.txn_cat, '')) RLIKE '\\bAMANAH SAHAM\\b'
              OR svg.cntpty RLIKE '\\bAMANAH SAHAM\\b'
                THEN 1
            ELSE 0
        END AS amanah_saham_ind,
        CASE
            WHEN svg.txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR svg.txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR svg.cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
                THEN 1
            ELSE 0
        END AS frgn_txn_ind,
        CASE
            WHEN sens_kw.sens_illegal_gmbl_man_ind IS NOT NULL
             AND svg.txn_desc RLIKE CONCAT('\\b(', sens_kw.sens_illegal_gmbl_man_ind, ')\\b')
                THEN 1
            ELSE 0
        END AS sens_gmbl_man_ind,
        CASE
            WHEN svg.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
            WHEN svg.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
            WHEN svg.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
            WHEN svg.txn_desc RLIKE '\\b888\\b' THEN '888'
            WHEN svg.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
            WHEN svg.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
            WHEN svg.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
            WHEN svg.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
            WHEN svg.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
            WHEN svg.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
            WHEN svg.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
            WHEN svg.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
            WHEN svg.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
            WHEN svg.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
            WHEN svg.txn_desc RLIKE '\\b123\\b' THEN '123'
            WHEN svg.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
            WHEN svg.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
            WHEN svg.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
            WHEN svg.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        END AS sens_gmbl_kywd,
        CASE
            WHEN sens_kw.sens_legal_gmbl_man_cntpty_ind IS NOT NULL
             AND svg.cntpty RLIKE CONCAT('\\b(', sens_kw.sens_legal_gmbl_man_cntpty_ind, ')\\b')
                THEN 1
            ELSE 0
        END AS sens_legal_gmbl_man_cntpty_ind,
        CASE WHEN svg.amt < 100 THEN 1 ELSE 0 END AS small_txn_ind,
        CASE WHEN bank_origin_cd.tran_cd IS NOT NULL THEN 1 ELSE 0 END AS bank_init_man_ind,
        bank_origin_cd.tran_desc AS bank_init_man_desc,
        CAST(NULL AS INT) AS reversal_cd,
        0 AS reversal_ind,
        1 AS monetary_txn_ind,
        CASE
            WHEN svg.txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                THEN 1
            ELSE 0
        END AS internal_transfers_desc_ind,
        CASE
            WHEN TRIM(UPPER(svg.txn_cat)) IN (
                'CASH WITHDRAWAL',
                'TRANSFER FROM A/C',
                'IBK FUND TFR FR A/C',
                'FUND TRANSFER TO A/C',
                'TRANSFER TO A/C',
                'IBK FUND TFR TO A/C',
                'CLEARING CHQ DEP',
                'HOUSE CHQ DEPOSIT'
            )
                THEN 1
            ELSE 0
        END AS passthrough_txn_cat_incl_ind,
        CASE
            WHEN TRIM(UPPER(svg.txn_cat)) IN (
                'ACTIVATE ACCOUNT',
                'CDM CASH DEPOSIT',
                'TRANSFER TO A/C',
                'IBK FUND TRANSFER TO A/C',
                'HOUSE CHEQUE DEPOSIT',
                'CLEARING CHEQUE DEPOSIT',
                'CLEARING CHQ DEP',
                'HOUSE CHQ DEP',
                'CMS CR-PYMT MARS'
            )
                THEN 1
            ELSE 0
        END AS new_acct_cr_txn_cat_incl_ind,
        CASE
            WHEN svg.dr_cr_ind = 'D'
             AND (
                 TRIM(UPPER(svg.txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
                 OR TRIM(UPPER(COALESCE(svg.txn_cat, ''))) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
                 OR TRIM(UPPER(svg.cntpty)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             )
                THEN 1
            ELSE 0
        END AS util_dr_ind,
        CASE
            WHEN TRIM(UPPER(svg.txn_cat)) RLIKE '(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)'
                THEN 1
            ELSE 0
        END AS br10_dr_txn_cat_incl_ind,
        CASE
            WHEN TRIM(UPPER(svg.txn_cat)) IN (
                'CASH WITHDRAWAL',
                'MISC CASH WITHDRAWAL',
                'ATM WITHDRAWAL',
                'WITHDRAWAL/FASTCASH',
                'CARDLESS WITHDRAWAL'
            )
                THEN 1
            ELSE 0
        END AS cash_wdrw_ind,
        CASE
            WHEN svg.txn_cat = 'CDM CASH DEPOSIT'
                THEN 1
            ELSE 0
        END AS cash_dep_ind,
        CASE
            WHEN svg.txn_cat IN (
                'CASH DEPOSIT',
                'CDM CASH DEPOSIT',
                'TRANSFER TO A/C',
                'INTER-BANK PAYMENT INTO A/C',
                'CLEARING CHQ DEP',
                'HOUSE CHQ DEP',
                'CMS - CR PYMT MARS'
            )
                THEN 1
            ELSE 0
        END AS excessive_cr_txn_cat_incl_ind,
        CASE
            WHEN svg.txn_desc RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
                THEN 1
            ELSE 0
        END AS investment_desc_ind,
        svg.remt_join_key
    FROM cust_acct
    INNER JOIN (
        SELECT
            tran_src_cd_id AS txn_id,
            jacct AS acct_num,
            jdate,
            CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate, 'ddMMyy')) AS DATE) AS txn_dt,
            jtime AS txn_time,
            jtamt AS amt,
            TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(jsdrname, '')), '*', ''), '\\s+', ' ')) AS cntpty,
            jcid AS dr_cr_ind,
            jtcdesc AS txn_cat,
            jcode AS txn_cd,
            UPPER(CONCAT_WS(' ', TRIM(jdesc), TRIM(jpymtdtl), TRIM(jcustref))) AS txn_desc,
            jdesc AS remt_join_key
        FROM getObjectName("L","si106006_svg_safjrn","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE jcid <> 'I'
          AND (
              (
                  '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                  AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                  AND LPAD(month, 2, '0') >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0')
                  AND LPAD(month, 2, '0') <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0')
              )
              OR (
                  '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                  AND (
                      (year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' AND LPAD(month, 2, '0') >= LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'))
                      OR (year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}' AND LPAD(month, 2, '0') <= LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'))
                      OR (year > '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' AND year < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}')
                  )
              )
          )
    ) svg
        ON cust_acct.acct_num = svg.acct_num
       AND svg.txn_dt BETWEEN cust_acct.txn_strt_dt AND cust_acct.txn_end_dt
    CROSS JOIN sens_kw
    LEFT JOIN bank_origin_sa bank_origin_cd
        ON svg.txn_cd = bank_origin_cd.tran_cd
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(rview_prd AS STRING) rview_prd,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(txn_id AS BIGINT) txn_id,
    (TO_DATE(txn_dt)) txn_dt,
    CAST(txn_dttm AS TIMESTAMP) txn_dttm,
    CAST(chnl AS STRING) chnl,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(cust_id AS STRING) cust_id,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(acct_id AS BIGINT) acct_id,
    CAST(acct_num AS STRING) acct_num,
    CAST(acct_age_days AS INT) acct_age_days,
    CAST(acct_sub_type AS STRING) acct_sub_type,
    CAST(cntpty AS STRING) cntpty,
    CAST(dr_cr_ind AS STRING) dr_cr_ind,
    CAST(txn_cat AS STRING) txn_cat,
    CAST(txn_desc AS STRING) txn_desc,
    CAST(amt AS DECIMAL(20,2)) amt,
    CAST(statutory_pay_ind AS TINYINT) statutory_pay_ind,
    CAST(qr_cash_ind AS TINYINT) qr_cash_ind,
    CAST(amanah_saham_ind AS TINYINT) amanah_saham_ind,
    CAST(frgn_txn_ind AS TINYINT) frgn_txn_ind,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_gmbl_kywd AS STRING) sens_gmbl_kywd,
    CAST(sens_legal_gmbl_man_cntpty_ind AS TINYINT) sens_legal_gmbl_man_cntpty_ind,
    CAST(small_txn_ind AS TINYINT) small_txn_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(bank_init_man_desc AS STRING) bank_init_man_desc,
    CAST(reversal_cd AS INT) reversal_cd,
    CAST(reversal_ind AS TINYINT) reversal_ind,
    CAST(monetary_txn_ind AS TINYINT) monetary_txn_ind,
    CAST(internal_transfers_desc_ind AS TINYINT) internal_transfers_desc_ind,
    CAST(passthrough_txn_cat_incl_ind AS TINYINT) passthrough_txn_cat_incl_ind,
    CAST(new_acct_cr_txn_cat_incl_ind AS TINYINT) new_acct_cr_txn_cat_incl_ind,
    CAST(util_dr_ind AS TINYINT) util_dr_ind,
    CAST(br10_dr_txn_cat_incl_ind AS TINYINT) br10_dr_txn_cat_incl_ind,
    CAST(cash_wdrw_ind AS TINYINT) cash_wdrw_ind,
    CAST(cash_dep_ind AS TINYINT) cash_dep_ind,
    CAST(excessive_cr_txn_cat_incl_ind AS TINYINT) excessive_cr_txn_cat_incl_ind,
    CAST(investment_desc_ind AS TINYINT) investment_desc_ind,
    CAST(remt_join_key AS STRING) remt_join_key,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_DV_TXN_DTL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT * FROM dv_ca
    UNION ALL
    SELECT * FROM dv_sa
) combined
;
