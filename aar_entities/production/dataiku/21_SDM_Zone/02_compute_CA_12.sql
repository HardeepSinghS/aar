SELECT
    base.cal_dt,
    --base.rview_prd,
    DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
    base.txn_id,
    base.process_date AS txn_dt,

    CAST(
        FROM_UNIXTIME(
            UNIX_TIMESTAMP(
                CONCAT_WS(
                    ' ',
                    CAST(base.process_date AS STRING),
                    LPAD(CAST(base.process_time AS STRING), 6, '0')
                ),
                'yyyy-MM-dd HHmmss'
            ),
            'yyyy-MM-dd HH:mm:ss'
        ) AS TIMESTAMP
    ) AS txn_dttm,

    'CURRENT' AS chnl,

    base.gcif,
    base.ucif,
    --base.cust_id,
    base.wrkf_id,
    base.acct_id,
    base.acct_num,
    base.acct_age_days,
    base.acct_sub_type,
    base.cntpty,
    base.dr_cr_ind,
    base.txn_cat,
    base.txn_desc,
    base.amt,

    -- Statutory payments
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
          OR base.cntpty RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        THEN 1 ELSE 0
    END AS STATUTORY_PAY_IND,

    -- QR cash rewards
    CASE
        WHEN base.txn_desc RLIKE 'QR CASH REWARDS'
        THEN 1 ELSE 0
    END AS QR_CASH_IND,

    -- Amanah Saham
    CASE
        WHEN base.txn_desc RLIKE 'AMANAH SAHAM'
          OR base.cntpty RLIKE 'AMANAH SAHAM'
        THEN 1 ELSE 0
    END AS AMANAH_SAHAM_IND,

    -- Foreign transactions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.txn_cat RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.cntpty RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        THEN 1 ELSE 0
    END AS FRGN_TXN_IND,

    -- Illegal gambling
    CASE
        WHEN base.sens_illegal_gmbl_man_ind IS NOT NULL
         AND base.txn_desc RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_illegal_gmbl_man_ind,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS SENS_GMBL_MAN_IND,

    -- Gambling keywords
    CASE
        WHEN base.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN base.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN base.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN base.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN base.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN base.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN base.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN base.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN base.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN base.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN base.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN base.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN base.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN base.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN base.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN base.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN base.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN base.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN base.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        ELSE NULL
    END AS SENS_GMBL_KYWD,

    -- Legal gambling counterparties
    CASE
        WHEN base.sens_legal_gmbl_man_cntpty_pattern IS NOT NULL
         AND base.cntpty RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_legal_gmbl_man_cntpty_pattern,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS sens_legal_gmbl_man_cntpty_ind,

    CASE
        WHEN base.amt < 100 THEN 1
        ELSE 0
    END AS SMALL_TXN_IND,

    -- Bank-originated transactions
    CASE
        WHEN base.bank_origin_tran_cd IS NOT NULL
        THEN 1 ELSE 0
    END AS BANK_INIT_MAN_IND,

    base.bank_origin_tran_desc AS BANK_INIT_MAN_DESC,

    base.reversal_code AS reversal_cd,

    CASE
        WHEN base.reversal_code = 0 THEN 0
        ELSE 1
    END AS REVERSAL_IND,

    base.trans_type_code,

    CASE
        WHEN base.trans_type_code IN (1, 3)
        THEN 1 ELSE 0
    END AS MONETARY_TXN_IND,

    -- Internal transfers
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
        THEN 1 ELSE 0
    END AS INTERNAL_TRANSFERS_DESC_IND,

    -- Pass-through transaction categories
    CASE
        WHEN base.txn_cat IN (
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
            'CMS - CR PYMT MARS',
            'TRANSFER FROM A/C',
            'IBK FUND TFR FR A/C',
            'FUND TRANSFER TO A/C',
            'IBK FUND TFR TO A/C',
            'HOUSE CHQ DEPOSIT'
        )
        THEN 1 ELSE 0
    END AS PASSTHROUGH_TXN_CAT_INCL_IND,

    -- New account credit categories
    CASE
        WHEN base.txn_cat IN (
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
        THEN 1 ELSE 0
    END AS NEW_ACCT_CR_TXN_CAT_INCL_IND,

    -- Utility debit
    CASE
        WHEN base.dr_cr_ind = 'D'
         AND (
             TRIM(UPPER(base.txn_desc)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'

             OR TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
        THEN 1 ELSE 0
    END AS UTIL_DR_IND,

    -- BR10 debit categories
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
        THEN 1 ELSE 0
    END AS BR10_DR_TXN_CAT_INCL_IND,

    -- Cash withdrawal
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) IN (
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'ATM WITHDRAWAL',
            'WITHDRAWAL/FASTCASH',
            'CARDLESS WITHDRAWAL'
        )
        THEN 1 ELSE 0
    END AS CASH_WDRW_IND,

    -- Cash deposit
    CASE
        WHEN base.txn_cat = 'CDM CASH DEPOSIT'
        THEN 1 ELSE 0
    END AS CASH_DEP_IND,

    -- BR1 credit categories
    CASE
        WHEN base.txn_cat IN (
            'CASH DEPOSIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS - CR PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS BR1_CR_TXN_CAT_INCL_IND,

    -- Investment descriptions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        THEN 1 ELSE 0
    END AS INVESTMENT_DESC_IND,

    base.remt_join_key

FROM
(
    SELECT
        enriched.cal_dt,
        --enriched.rview_prd,
        enriched.gcif,
        enriched.ucif,
        --enriched.cust_id,
        enriched.wrkf_id,
        enriched.acct_id,
        enriched.acct_num,
        enriched.acct_age_days,
        enriched.acct_sub_type,

        enriched.txn_id,
        enriched.process_date,
        enriched.process_time,
        enriched.amt,

        TRIM(
            REGEXP_REPLACE(
                REPLACE(
                    UPPER(COALESCE(enriched.counterparty_name, '')),
                    '*',
                    ''
                ),
                '\\s+',
                ' '
            )
        ) AS cntpty,

        CASE
            WHEN enriched.trans_type_code IN (1, 2) THEN 'D'
            WHEN enriched.trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind,

        enriched.txn_cat,

        UPPER(
            CONCAT_WS(
                ' ',
                enriched.oth_pymt_dtls,
                enriched.recipient_ref,
                enriched.serial_number
            )
        ) AS txn_desc,

        enriched.trans_type_code,
        enriched.reversal_code,
        enriched.serial_number AS remt_join_key,

        enriched.bank_origin_tran_cd,
        enriched.bank_origin_tran_desc,

        enriched.sens_illegal_gmbl_man_ind,
        enriched.sens_legal_gmbl_man_cntpty_pattern

    FROM
    (
        SELECT
            cust_acct.cal_dt,
            --cust_acct.rview_prd,
            cust_acct.gcif,
            cust_acct.ucif,
            --cust_acct.cust_id,
            cust_acct.wrkf_id,
            cust_acct.acct_id,
            cust_acct.acct_num,
            cust_acct.acct_age_days,
            cust_acct.acct_sub_type,

            medtl.tran_src_cd_id AS txn_id,
            medtl.process_date,
            medtl.process_time,
            medtl.amount AS amt,
            medtl.counterparty_name,
            medtl.trans_type_code,
            medtl.oth_pymt_dtls,
            medtl.recipient_ref,
            medtl.serial_number,
            medtl.reversal_code,

            tran_ref.txn_cat,

            bank_origin_cd.tran_cd AS bank_origin_tran_cd,
            bank_origin_cd.tran_desc AS bank_origin_tran_desc,

            sens_kw.sens_illegal_gmbl_man_ind,
            sens_kw.sens_legal_gmbl_man_cntpty_pattern

        FROM
        (
            -- ==========================================
            -- 1. ELIGIBLE CURRENT ACCOUNTS
            -- ==========================================
            SELECT
                cal_dt,
                --rview_prd,
                gcif,
                ucif,
                --cust_id,
                wrkf_id,
                acct_id,
                acct_num,
                CAST(acct_num AS BIGINT) AS acct_num_bigint,
                acct_age_days,
                acct_sub_type

            FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
              AND ACCT_INCL_IND = 1
              AND prod_level4_desc = 'Current Account'

              -- Testing only:
              -- AND acct_num IN (...)

        ) cust_acct

        INNER JOIN
        (
            -- ==========================================
            -- 2. TRANSACTION SOURCE
            -- ROLLING 12 MONTHS
            -- ==========================================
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

            FROM my_eprd_tb_si.si100001_cbs_medtl

            WHERE trans_type_code <> 5

              AND
              (
                  -- Previous year: start month to December
                  (
                      year = CAST(
                          CAST('${fcc_txn_end_year}' AS INT) - 1
                          AS STRING
                      )

                      AND month >= LPAD(
                          CAST(
                              PMOD(
                                  CAST('${fcc_txn_end_month}' AS INT),
                                  12
                              ) + 1
                              AS STRING
                          ),
                          2,
                          '0'
                      )

                      AND CAST('${fcc_txn_end_month}' AS INT) <> 12
                  )

                  OR

                  -- Ending year: January to end month
                  (
                      year = '${fcc_txn_end_year}'

                      AND month <= LPAD(
                          '${fcc_txn_end_month}',
                          2,
                          '0'
                      )

                      AND CAST('${fcc_txn_end_month}' AS INT) <> 12
                  )

                  OR

                  -- December ending: January to December
                  (
                      year = '${fcc_txn_end_year}'

                      AND CAST('${fcc_txn_end_month}' AS INT) = 12
                  )
              )

        ) medtl

            ON cust_acct.acct_num_bigint = medtl.acct_number

        -- ==========================================
        -- 3. TRANSACTION CATEGORY REFERENCE
        -- LATEST MAPPING PER JOIN KEY
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                src_chnl_cd,
                tran_cd,
                prod_type,
                tran_desc AS txn_cat

            FROM
            (
                SELECT
                    src_chnl_cd,
                    tran_cd,
                    prod_type,
                    tran_desc,

                    ROW_NUMBER() OVER
                    (
                        PARTITION BY
                            src_chnl_cd,
                            tran_cd,
                            prod_type

                        ORDER BY
                            start_ts DESC,
                            ctl_id DESC
                    ) AS rn

                FROM my_eprd_tb_utl.tran_ref_core

                -- Assumes 0 identifies non-deleted records.
                WHERE record_deleted_flag = 0

            ) ref_ranked

            WHERE rn = 1

        ) tran_ref

            ON medtl.trans_source_code = tran_ref.src_chnl_cd
           AND medtl.external_trans_code = tran_ref.tran_cd
           AND medtl.product = tran_ref.prod_type

        -- ==========================================
        -- 4. BANK-ORIGIN TRANSACTION REFERENCE
        -- LATEST PARTITION
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                bank_origin_cd.tran_cd,
                bank_origin_cd.tran_desc

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
                 bank_origin_cd

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
            ) latest

                ON bank_origin_cd.year =
                   SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(bank_origin_cd.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(bank_origin_cd.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE bank_origin_cd.prod_chnl = 'CA'

        ) bank_origin_cd

            ON medtl.external_trans_code = bank_origin_cd.tran_cd

        -- ==========================================
        -- 5. SENSITIVE KEYWORD REFERENCE
        -- SINGLE-ROW AGGREGATION
        -- ==========================================
        CROSS JOIN
        (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Illegal Gambling'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_illegal_gmbl_man_ind,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Legal Gambling Counterparty'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_legal_gmbl_man_cntpty_pattern

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
            ) latest

                ON kw.year = SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(kw.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(kw.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE kw.v_party_class = 'O'

        ) sens_kw

    ) enriched

) base;
