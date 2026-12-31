WITH cust_acct AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_id,
        acct_num,
        CAST(acct_num AS BIGINT) AS acct_num_bigint,
        acct_sub_type,
        acct_age_days
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
),

sens_kw_latest AS (
    SELECT
        MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
    FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE")
),

sens_kw AS (
    SELECT
        (CASE WHEN CONCAT_WS(
                '|',
                COLLECT_LIST(
                    CASE
                        WHEN kw.category = 'Illegal Gambling'
                         AND TRIM(COALESCE(kw.sensitive_keywords, '')) <> ''
                            THEN kw.sensitive_keywords
                    END
                )
            ) = '' THEN NULL ELSE CONCAT_WS(
                '|',
                COLLECT_LIST(
                    CASE
                        WHEN kw.category = 'Illegal Gambling'
                         AND TRIM(COALESCE(kw.sensitive_keywords, '')) <> ''
                            THEN kw.sensitive_keywords
                    END
                )
            ) END) AS sens_illegal_gmbl_man_ind,
        (CASE WHEN CONCAT_WS(
                '|',
                COLLECT_LIST(
                    CASE
                        WHEN kw.category = 'Legal Gambling Counterparty'
                         AND TRIM(COALESCE(kw.sensitive_keywords, '')) <> ''
                            THEN kw.sensitive_keywords
                    END
                )
            ) = '' THEN NULL ELSE CONCAT_WS(
                '|',
                COLLECT_LIST(
                    CASE
                        WHEN kw.category = 'Legal Gambling Counterparty'
                         AND TRIM(COALESCE(kw.sensitive_keywords, '')) <> ''
                            THEN kw.sensitive_keywords
                    END
                )
            ) END) AS sens_legal_gmbl_man_cntpty_ind
    FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE") kw
    INNER JOIN sens_kw_latest latest
        ON kw.year = SUBSTR(latest.max_partition, 1, 4)
       AND LPAD(kw.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
       AND LPAD(kw.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
    WHERE kw.v_party_class = 'O'
),

bank_origin_latest AS (
    SELECT
        MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
    FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE")
),

bank_origin_ca AS (
    SELECT
        b.tran_cd,
        b.tran_desc
    FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") b
    INNER JOIN bank_origin_latest latest
        ON b.year = SUBSTR(latest.max_partition, 1, 4)
       AND LPAD(b.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
       AND LPAD(b.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
    WHERE b.prod_chnl = 'CA'
),

bank_origin_sa AS (
    SELECT
        b.tran_cd,
        b.tran_desc
    FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") b
    INNER JOIN bank_origin_latest latest
        ON b.year = SUBSTR(latest.max_partition, 1, 4)
       AND LPAD(b.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
       AND LPAD(b.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
    WHERE b.prod_chnl = 'SA'
),

tran_ref AS (
    SELECT DISTINCT
        src_chnl_cd,
        tran_cd,
        prod_type,
        tran_desc
    FROM getObjectName("L","tran_ref_core","BDC_Hive.my_eprd_tb_utl","D","HIVE")
),

medtl_raw AS (
    SELECT
        tran_src_cd_id,
        acct_number,
        process_date,
        process_time,
        amount,
        counterparty_name,
        trans_type_code,
        oth_pymt_dtls,
        recipient_ref,
        serial_number,
        trans_source_code,
        external_trans_code,
        product,
        reversal_code
    FROM getObjectName("L","si100001_cbs_medtl","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE trans_type_code <> 5
      AND (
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
),

medtl_enriched AS (
    SELECT
        cust_acct.cal_dt,
        cust_acct.gcif,
        cust_acct.ucif,
        cust_acct.wrkf_id,
        cust_acct.acct_num,
        medtl.tran_src_cd_id,
        medtl.process_date,
        medtl.process_time,
        medtl.amount,
        TRIM(REGEXP_REPLACE(REGEXP_REPLACE(UPPER(COALESCE(medtl.counterparty_name, '')), '\\*', ''), '\\s+', ' ')) AS cntpty,
        medtl.trans_type_code,
        medtl.serial_number,
        medtl.reversal_code,
        CASE
            WHEN medtl.trans_type_code IN (1, 2) THEN 'D'
            WHEN medtl.trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind,
        tran_ref.tran_desc AS txn_cat,
        UPPER(CONCAT_WS(' ', medtl.oth_pymt_dtls, medtl.recipient_ref, medtl.serial_number)) AS txn_desc,
        sens_kw.sens_illegal_gmbl_man_ind,
        sens_kw.sens_legal_gmbl_man_cntpty_ind,
        bank_origin_cd.tran_cd,
        bank_origin_cd.tran_desc
    FROM cust_acct
    INNER JOIN medtl_raw medtl
        ON cust_acct.acct_num_bigint = medtl.acct_number
    LEFT JOIN tran_ref
        ON medtl.trans_source_code = tran_ref.src_chnl_cd
       AND medtl.external_trans_code = tran_ref.tran_cd
       AND medtl.product = tran_ref.prod_type
    CROSS JOIN sens_kw
    LEFT JOIN bank_origin_ca bank_origin_cd
        ON medtl.external_trans_code = bank_origin_cd.tran_cd
),

dv_ca AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        DATE_FORMAT(process_date, 'yyyy-MM') AS rview_mo,
        tran_src_cd_id                       AS txn_id,
        CAST(process_date AS DATE)           AS txn_dt,
        CAST(
            FROM_UNIXTIME(
                UNIX_TIMESTAMP(
                    CONCAT_WS(' ', CAST(process_date AS STRING), LPAD(CAST(process_time AS STRING), 6, '0')),
                    'yyyy-MM-dd HHmmss'
                ),
                'yyyy-MM-dd HH:mm:ss'
            ) AS TIMESTAMP
        )                                    AS txn_dttm,
        'CURRENT'                            AS chnl,
        acct_num,
        cntpty,
        dr_cr_ind,
        txn_cat,
        txn_desc,
        amount                               AS amt,
        CASE
            WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
              OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
                THEN 1
            ELSE 0
        END                                  AS statutory_pay_ind,
        CASE
            WHEN txn_desc RLIKE 'QR CASH REWARDS' THEN 1
            ELSE 0
        END                                  AS qr_cash_ind,
        CASE
            WHEN txn_desc RLIKE 'AMANAH SAHAM'
              OR cntpty RLIKE 'AMANAH SAHAM'
                THEN 1
            ELSE 0
        END                                  AS amanah_saham_ind,
        CASE
            WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
                THEN 1
            ELSE 0
        END                                  AS frgn_txn_ind,
        CASE
            WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b') THEN 1
            ELSE 0
        END                                  AS sens_gmbl_man_ind,
        CASE
            WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
            WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
            WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
            WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
            WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
            WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
            WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
            WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
            WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
            WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
            WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
            WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
            WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
            WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
            WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
            WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
            WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
            WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
            WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        END                                  AS sens_gmbl_man_kywd,
        CASE
            WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b') THEN 1
            ELSE 0
        END                                  AS sens_legal_gmbl_cntpty_man_ind,
        CASE WHEN amount < 100 THEN 1 ELSE 0 END AS small_txn_ind,
        CASE WHEN tran_cd IS NOT NULL THEN 1 ELSE 0 END AS bank_init_man_ind,
        tran_desc                            AS bank_init_man_desc,
        reversal_code                        AS reversal_cd,
        CASE WHEN reversal_code = 0 THEN 0 ELSE 1 END AS reversal_ind,
        CASE WHEN trans_type_code IN ('1', '3') THEN 1 ELSE 0 END AS monetary_txn_ind,
        CASE
            WHEN txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b' THEN 1
            ELSE 0
        END                                  AS intrnl_tfr_desc_ind,
        CASE
            WHEN txn_cat IN (
                'WITHDRAWAL/FASTCASH', 'ATM WITHDRAWAL', 'CARDLESS WITHDRAWAL', 'CASH WITHDRAWAL',
                'MISC CASH WITHDRAWAL', 'TRANSFER FR A/C', 'INWARD CLEARING CHQ DEBIT',
                'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C',
                'CLEARING CHQ DEP', 'HOUSE CHEQUE DEPOSIT', 'CMS - CR PYMT MARS',
                'TRANSFER FROM A/C', 'IBK FUND TFR FR A/C', 'FUND TRANSFER TO A/C',
                'IBK FUND TFR TO A/C', 'HOUSE CHQ DEPOSIT'
            ) THEN 1
            ELSE 0
        END                                  AS passthrough_txn_cat_incl_ind,
        CASE
            WHEN txn_cat IN (
                'ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
                'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT',
                'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS'
            ) THEN 1
            ELSE 0
        END                                  AS new_acct_cr_txn_cat_incl_ind,
        CASE
            WHEN dr_cr_ind = 'D'
             AND (
                 TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
                 OR TRIM(UPPER(txn_cat)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             ) THEN 1
            ELSE 0
        END                                  AS util_dr_ind,
        CASE
            WHEN TRIM(UPPER(txn_cat)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
                THEN 1
            ELSE 0
        END                                  AS br10_dr_txn_cat_incl_ind,
        CASE
            WHEN TRIM(UPPER(txn_cat)) IN (
                'CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL',
                'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL'
            ) THEN 1
            ELSE 0
        END                                  AS cash_wdrw_ind,
        CASE
            WHEN txn_cat = 'CDM CASH DEPOSIT' THEN 1
            ELSE 0
        END                                  AS cash_dep_ind,
        CASE
            WHEN txn_cat IN (
                'CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
                'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP',
                'HOUSE CHQ DEP', 'CMS - CR PYMT MARS'
            ) THEN 1
            ELSE 0
        END                                  AS abnml_cr_txn_cat_incl_ind,
        CASE
            WHEN txn_desc RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
                THEN 1
            ELSE 0
        END                                  AS inv_desc_ind,
        serial_number                        AS remt_join_key
    FROM medtl_enriched
),

svg_raw AS (
    SELECT
        tran_src_cd_id,
        jacct,
        jdate,
        jtime,
        jtamt,
        jsdrname,
        jcid,
        jtcdesc,
        jcode,
        jdesc,
        jpymtdtl,
        jcustref
    FROM getObjectName("L","si106006_svg_safjrn","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE jcid <> 'I'
      AND (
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
),

svg_enriched AS (
    SELECT
        cust_acct.cal_dt,
        cust_acct.gcif,
        cust_acct.ucif,
        cust_acct.wrkf_id,
        cust_acct.acct_num,
        svg.tran_src_cd_id,
        svg.jdate,
        svg.jtime,
        svg.jtamt AS amt,
        TRIM(REGEXP_REPLACE(REGEXP_REPLACE(UPPER(COALESCE(svg.jsdrname, '')), '\\*', ''), '\\s+', ' ')) AS cntpty,
        svg.jdesc,
        UPPER(CONCAT_WS(' ', TRIM(svg.jdesc), TRIM(svg.jpymtdtl), TRIM(svg.jcustref))) AS txn_desc,
        svg.jtcdesc AS txn_cat,
        svg.jcid    AS dr_cr_ind,
        sens_kw.sens_illegal_gmbl_man_ind,
        sens_kw.sens_legal_gmbl_man_cntpty_ind,
        bank_origin_cd.tran_cd,
        bank_origin_cd.tran_desc
    FROM cust_acct
    INNER JOIN svg_raw svg
        ON cust_acct.acct_num = svg.jacct
    CROSS JOIN sens_kw
    LEFT JOIN bank_origin_sa bank_origin_cd
        ON svg.jcode = bank_origin_cd.tran_cd
),

dv_sa AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        DATE_FORMAT(jdate, 'yyyy-MM')        AS rview_mo,
        tran_src_cd_id                       AS txn_id,
        CAST(DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate, 'ddMMyy')) AS DATE), 'yyyy-MM-dd') AS DATE) AS txn_dt,
        CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(jdate, ' ', jtime), 'ddMMyy HHmmss')) AS TIMESTAMP) AS txn_dttm,
        'SAVING'                             AS chnl,
        acct_num,
        cntpty,
        dr_cr_ind,
        txn_cat,
        txn_desc,
        amt,
        CASE
            WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
              OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
                THEN 1
            ELSE 0
        END                                  AS statutory_pay_ind,
        CASE
            WHEN txn_desc RLIKE 'QR CASH REWARDS' THEN 1
            ELSE 0
        END                                  AS qr_cash_ind,
        CASE
            WHEN txn_desc RLIKE 'AMANAH SAHAM'
              OR cntpty RLIKE 'AMANAH SAHAM'
                THEN 1
            ELSE 0
        END                                  AS amanah_saham_ind,
        CASE
            WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
                THEN 1
            ELSE 0
        END                                  AS frgn_txn_ind,
        CASE
            WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b') THEN 1
            ELSE 0
        END                                  AS sens_gmbl_man_ind,
        CASE
            WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
            WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
            WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
            WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
            WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
            WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
            WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
            WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
            WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
            WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
            WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
            WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
            WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
            WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
            WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
            WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
            WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
            WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
            WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        END                                  AS sens_gmbl_man_kywd,
        CASE
            WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b') THEN 1
            ELSE 0
        END                                  AS sens_legal_gmbl_cntpty_man_ind,
        CASE WHEN amt < 100 THEN 1 ELSE 0 END AS small_txn_ind,
        CASE WHEN tran_cd IS NOT NULL THEN 1 ELSE 0 END AS bank_init_man_ind,
        tran_desc                            AS bank_init_man_desc,
        CAST(NULL AS TINYINT)                AS reversal_cd,
        0                                    AS reversal_ind,
        1                                    AS monetary_txn_ind,
        CASE
            WHEN txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b' THEN 1
            ELSE 0
        END                                  AS intrnl_tfr_desc_ind,
        CASE
            WHEN txn_cat IN (
                'WITHDRAWAL/FASTCASH', 'ATM WITHDRAWAL', 'CARDLESS WITHDRAWAL', 'CASH WITHDRAWAL',
                'MISC CASH WITHDRAWAL', 'TRANSFER FR A/C', 'INWARD CLEARING CHQ DEBIT',
                'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C',
                'CLEARING CHQ DEP', 'HOUSE CHEQUE DEPOSIT', 'CMS - CR PYMT MARS',
                'TRANSFER FROM A/C', 'IBK FUND TFR FR A/C', 'FUND TRANSFER TO A/C',
                'IBK FUND TFR TO A/C', 'HOUSE CHQ DEPOSIT'
            ) THEN 1
            ELSE 0
        END                                  AS passthrough_txn_cat_incl_ind,
        CASE
            WHEN txn_cat IN (
                'ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
                'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT',
                'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS'
            ) THEN 1
            ELSE 0
        END                                  AS new_acct_cr_txn_cat_incl_ind,
        CASE
            WHEN dr_cr_ind = 'D'
             AND (
                 txn_desc RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
                 OR txn_cat RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             ) THEN 1
            ELSE 0
        END                                  AS util_dr_ind,
        CASE
            WHEN txn_cat RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
                THEN 1
            ELSE 0
        END                                  AS br10_dr_txn_cat_incl_ind,
        CASE
            WHEN txn_cat IN (
                'CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL',
                'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL'
            ) THEN 1
            ELSE 0
        END                                  AS cash_wdrw_ind,
        CASE
            WHEN txn_cat = 'CDM CASH DEPOSIT' THEN 1
            ELSE 0
        END                                  AS cash_dep_ind,
        CASE
            WHEN txn_cat IN (
                'CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
                'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP',
                'HOUSE CHQ DEP', 'CMS - CR PYMT MARS'
            ) THEN 1
            ELSE 0
        END                                  AS abnml_cr_txn_cat_incl_ind,
        CASE
            WHEN txn_desc RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
                THEN 1
            ELSE 0
        END                                  AS inv_desc_ind,
        jdesc                                AS remt_join_key
    FROM svg_enriched
),

combined_txn AS (
    SELECT * FROM dv_ca
    UNION ALL
    SELECT * FROM dv_sa
)

INSERT OVERWRITE TABLE getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                            AS cal_dt,
    CAST(gcif AS STRING)                            AS gcif,
    CAST(ucif AS BIGINT)                            AS ucif,
    CAST(wrkf_id AS STRING)                         AS wrkf_id,
    CAST(rview_mo AS STRING)                        AS rview_mo,
    CAST(txn_id AS BIGINT)                          AS txn_id,
    CAST(txn_dt AS DATE)                            AS txn_dt,
    CAST(txn_dttm AS TIMESTAMP)                     AS txn_dttm,
    CAST(chnl AS STRING)                            AS chnl,
    CAST(acct_num AS STRING)                        AS acct_num,
    CAST(cntpty AS STRING)                          AS cntpty,
    CAST(dr_cr_ind AS STRING)                       AS dr_cr_ind,
    CAST(txn_cat AS STRING)                         AS txn_cat,
    CAST(txn_desc AS STRING)                        AS txn_desc,
    CAST(amt AS DECIMAL(18,6))                      AS amt,
    CAST(statutory_pay_ind AS TINYINT)              AS statutory_pay_ind,
    CAST(qr_cash_ind AS TINYINT)                    AS qr_cash_ind,
    CAST(amanah_saham_ind AS TINYINT)               AS amanah_saham_ind,
    CAST(frgn_txn_ind AS TINYINT)                   AS frgn_txn_ind,
    CAST(sens_gmbl_man_ind AS TINYINT)              AS sens_gmbl_man_ind,
    CAST(sens_gmbl_man_kywd AS STRING)              AS sens_gmbl_man_kywd,
    CAST(sens_legal_gmbl_cntpty_man_ind AS TINYINT) AS sens_legal_gmbl_cntpty_man_ind,
    CAST(small_txn_ind AS TINYINT)                  AS small_txn_ind,
    CAST(bank_init_man_ind AS TINYINT)              AS bank_init_man_ind,
    CAST(bank_init_man_desc AS STRING)              AS bank_init_man_desc,
    CAST(reversal_cd AS TINYINT)                    AS reversal_cd,
    CAST(reversal_ind AS TINYINT)                   AS reversal_ind,
    CAST(monetary_txn_ind AS TINYINT)               AS monetary_txn_ind,
    CAST(intrnl_tfr_desc_ind AS TINYINT)            AS intrnl_tfr_desc_ind,
    CAST(passthrough_txn_cat_incl_ind AS TINYINT)   AS passthrough_txn_cat_incl_ind,
    CAST(new_acct_cr_txn_cat_incl_ind AS TINYINT)   AS new_acct_cr_txn_cat_incl_ind,
    CAST(util_dr_ind AS TINYINT)                    AS util_dr_ind,
    CAST(br10_dr_txn_cat_incl_ind AS TINYINT)       AS br10_dr_txn_cat_incl_ind,
    CAST(cash_wdrw_ind AS TINYINT)                  AS cash_wdrw_ind,
    CAST(cash_dep_ind AS TINYINT)                   AS cash_dep_ind,
    CAST(abnml_cr_txn_cat_incl_ind AS TINYINT)      AS abnml_cr_txn_cat_incl_ind,
    CAST(inv_desc_ind AS TINYINT)                   AS inv_desc_ind,
    CAST(remt_join_key AS STRING)                   AS remt_join_key,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_DV_TXN_DTL'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM combined_txn

