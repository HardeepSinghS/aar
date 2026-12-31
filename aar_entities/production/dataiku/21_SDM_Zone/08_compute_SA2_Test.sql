SELECT
    core.cal_dt
    --, core.rview_prd
    , DATE_FORMAT(core.txn_dt, 'yyyy-MM') AS RVIEW_MO
    , core.txn_id
    , core.txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(core.txn_dt,' ',txn_time),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , core.gcif
    , core.ucif
    , core.cust_id
    , core.wrkf_id
    , core.acct_id
    , core.acct_num
    , core.acct_age_days
    , core.acct_sub_type
    , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(core.cntpty, '')), '*', ''), '\\s+', ' ')) AS cntpty
    , core.dr_cr_ind
    , core.txn_cat
    , core.txn_desc
    , core.txn_cd -- delete later
    , core.amt

    , CASE 
        WHEN core.txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b' 
        OR core.cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b' 
            THEN 1 
        ELSE 0 
    END AS STATUTORY_PAY_IND 
    , CASE
        WHEN core.txn_desc RLIKE 'QR CASH REWARDS' 
            THEN 1 
        ELSE 0 
    END AS QR_CASH_IND
    , CASE 
        WHEN core.txn_desc RLIKE 'AMANAH SAHAM'  
        OR core.cntpty RLIKE 'AMANAH SAHAM'
            THEN 1 
        ELSE 0 
    END AS AMANAH_SAHAM_IND
    , CASE 
        WHEN core.txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR core.txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR core.cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1 
        ELSE 0 
     END AS FRGN_TXN_IND

     , CASE 
          WHEN core.txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1 
          ELSE 0 
       END AS SENS_GMBL_MAN_IND
    , CASE 
        WHEN core.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN core.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN core.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN core.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN core.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN core.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN core.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN core.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN core.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN core.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN core.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN core.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN core.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN core.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN core.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN core.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN core.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN core.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN core.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE 
         WHEN core.cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1 
         ELSE 0 
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN core.amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE 
        WHEN core.tran_cd IS NOT NULL 
            THEN 1 
        ELSE 0 
     END AS BANK_INIT_MAN_IND
     , core.tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE 
         WHEN core.txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b' 
             THEN 1 
         ELSE 0 
      END AS INTERNAL_TRANSFERS_DESC_IND  

    , CASE 
        WHEN core.TXN_CAT IN 
            (    --CA
                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'
                -- SA
                , 'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT' 
            ) 
            THEN 1 ELSE 0 
     END AS PASSTHROUGH_TXN_CAT_INCL_IND 
    , CASE 
        WHEN core.txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS') 
            THEN 1 
        ELSE 0 
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND 
    , CASE 
         WHEN core.dr_cr_ind = 'D' --review 
         AND 
         (
             TRIM(UPPER(core.txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b' 
             OR TRIM(UPPER(core.TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         ) 
             THEN 1
         ELSE 0 
      END AS UTIL_DR_IND 
    , CASE 
         WHEN TRIM(UPPER(core.TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b' 
             THEN 1
         ELSE 0 
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE 
        WHEN TRIM(UPPER(core.txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL') 
            THEN 1 
        ELSE 0
     END AS CASH_WDRW_IND  
    , CASE 
        WHEN core.TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1 
        ELSE 0 
     END AS CASH_DEP_IND 
    , CASE 
        WHEN core.TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1 
        ELSE 0 
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE 
        WHEN core.TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b' 
            THEN 1 
        ELSE 0 
     END AS INVESTMENT_DESC_IND 
    , core.remt_join_key 
FROM
(SELECT 
    cust_acct.cal_dt
    --,cust_acct.rview_prd
    ,cust_acct.gcif
    ,cust_acct.ucif
    ,cust_acct.cust_id
    --,cust_acct.nm
    ,cust_acct.wrkf_id
    ,cust_acct.acct_id
    ,cust_acct.acct_num
    ,cust_acct.acct_sub_type
    --,cust_acct.txn_strt_dt
    --,cust_acct.txn_end_dt
    ,cust_acct.acct_age_days
    ,svg.tran_src_cd_id as txn_id
    ,DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(svg.jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
    ,svg.jtime as txn_time
    ,svg.jtamt as amt
    ,svg.jsdrname as cntpty
    ,svg.jcid as DR_CR_IND
    ,svg.jtcdesc as txn_cat
    ,svg.jcode as txn_cd
    ,UPPER(CONCAT_WS(' ', TRIM(svg.jdesc) , TRIM(svg.jpymtdtl) , TRIM(svg.jcustref))) as txn_desc
    ,svg.jcid
    ,svg.jdesc as remt_join_key
    ,sens_kw.sens_illegal_gmbl_man_ind
    ,sens_kw.sens_legal_gmbl_man_cntpty_ind
    ,bank_origin_cd.tran_cd
    ,bank_origin_cd.tran_desc
FROM 
    (
        SELECT
            cal_dt
            --,rview_prd
            ,gcif
            ,ucif
            ,wrkf_id as cust_id
            --,nm
            ,wrkf_id
            ,acct_id
            ,acct_num
            ,acct_sub_type
            --,txn_strt_dt
            --,txn_end_dt
            ,acct_age_days
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND `prod_hldng_type` = 'CASA'
        AND ACCT_INCL_IND = 1 
        --AND prod_level4_desc = 'Savings'
    ) cust_acct

    INNER JOIN
        (
            SELECT
                tran_src_cd_id
                ,jacct
                ,jdate
                ,jtime
                ,jtamt
                ,jsdrname
                ,jcid
                ,jtcdesc
                ,jcode
                ,jpymtdtl
                ,jcustref
                ,jdesc
            FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
            WHERE jcid <> 'I'
            AND 
            (
                -- 1. Full years in between (e.g. all of 2025)
                (
                    year > '${p12m_fcc_txn_start_year}'
                    AND year < '${fcc_txn_end_year}'
                )
                OR
                -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
                (
                    '${p12m_fcc_txn_start_year}' < '${fcc_txn_end_year}'
                    AND
                    (
                        (
                            year = '${p12m_fcc_txn_start_year}'
                            AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0')
                        )
                        OR
                        (
                            year = '${fcc_txn_end_year}'
                            AND month <= LPAD('${fcc_txn_end_month}', 2, '0')
                        )
                    )
                ) 
            )
        ) svg
        ON cust_acct.acct_num = svg.jacct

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
            END AS sens_legal_gmbl_man_cntpty_ind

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
        WHERE bank_origin_cd.prod_chnl = 'SA'

    ) bank_origin_cd
    ON svg.jcode = bank_origin_cd.tran_cd
)core;
