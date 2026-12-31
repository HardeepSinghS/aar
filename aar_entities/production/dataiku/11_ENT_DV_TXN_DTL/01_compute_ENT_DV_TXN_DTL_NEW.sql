SELECT
    cal_dt
    , DATE_FORMAT(process_date, 'yyyy-MM') AS RVIEW_MO
    , tran_src_cd_id as txn_id
    , process_date as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT_WS(' ',CAST(process_date AS STRING),LPAD(CAST(process_time AS STRING),6,'0')),'yyyy-MM-dd HHmmss'),'yyyy-MM-dd HH:mm:ss') AS TIMESTAMP) AS txn_dttm
    , 'CURRENT' as chnl 
    , gcif
    , ucif
    , wrkf_id
    , acct_num
    , cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amount as amt 
    , CASE 
         WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b' 
         OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b' 
            THEN 1 
         ELSE 0 
     END AS STATUTORY_PAY_IND 
    , CASE
          WHEN txn_desc RLIKE 'QR CASH REWARDS' 
              THEN 1 
          ELSE 0 
     END AS QR_CASH_IND
    , CASE 
          WHEN txn_desc RLIKE 'AMANAH SAHAM'  
          OR cntpty RLIKE 'AMANAH SAHAM'
              THEN 1 
          ELSE 0 
     END AS AMANAH_SAHAM_IND
    , CASE 
          WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              THEN 1 
          ELSE 0 
     END AS FRGN_TXN_IND
    , CASE 
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1 
          ELSE 0 
     END AS SENS_GMBL_MAN_IND
    , CASE 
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
     END AS SENS_GMBL_KYWD
    , CASE 
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1 
         ELSE 0 
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN amount < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE 
        WHEN tran_cd IS NOT NULL 
            THEN 1 
        ELSE 0 
     END AS BANK_INIT_MAN_IND
    , tran_desc as BANK_INIT_MAN_DESC
    , reversal_code as reversal_cd
    , CASE WHEN reversal_code=0 THEN 0 ELSE 1 END AS REVERSAL_IND
    , CASE WHEN trans_type_code in ('1', '3') THEN 1 ELSE 0 END AS MONETARY_TXN_IND
    , CASE 
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b' 
             THEN 1 
         ELSE 0 
      END AS INTRNL_TFR_DESC_IND
    , CASE 
          WHEN TXN_CAT IN 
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
            THEN 1 
          ELSE 0 
     END AS PASSTHROUGH_TXN_CAT_INCL_IND 
    , CASE 
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS') 
            THEN 1 
        ELSE 0 
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND 
    , CASE 
        WHEN dr_cr_ind = 'D' 
        AND 
        (
            TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b' 
            OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
        ) 
           THEN 1
         ELSE 0 
     END AS UTIL_DR_IND 
    , CASE 
         WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b' 
           THEN 1
         ELSE 0 
     END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE 
          WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL') 
            THEN 1 
          ELSE 0
     END AS CASH_WDRW_IND   
    , CASE 
          WHEN TXN_CAT = 'CDM CASH DEPOSIT'
              THEN 1 
          ELSE 0 
     END AS CASH_DEP_IND 
    , CASE 
          WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1 
          ELSE 0 
     END AS abnml_cr_txn_cat_incl_ind
    , CASE 
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b' 
          THEN 1 
        ELSE 0 
    END AS inv_desc_ind 
    , serial_number AS remt_join_key
FROM 
(
    SELECT 
        CAL_DT
        , cust_acct.GCIF 
        , cust_acct.UCIF
        , cust_acct.WRKF_ID
        , cust_acct.ACCT_NUM
        , tran_src_cd_id
        , PROCESS_DATE 
        , process_time
        , 'SAVING' AS CHNL
        , amount 
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
        , trans_type_code
        , oth_pymt_dtls
        , recipient_ref
        , serial_number
        , reversal_code
        , CASE
                WHEN trans_type_code IN (1, 2) THEN 'D'
                WHEN trans_type_code IN (3, 4) THEN 'C'
                ELSE NULL
            END AS dr_cr_ind
        , tran_ref.tran_desc as txn_cat 
        , UPPER(CONCAT_WS(' ',oth_pymt_dtls,recipient_ref,serial_number)) AS txn_desc
        , sens_illegal_gmbl_man_ind
        , sens_legal_gmbl_man_cntpty_ind
        , bank_origin_cd.tran_cd
        , bank_origin_cd.tran_desc
    FROM 
    (
        SELECT
            cal_dt
            -- , rview_prd
            , gcif
            , ucif
            --, cust_id
            , wrkf_id
            , acct_id
            , acct_num
            , CAST(acct_num AS BIGINT) AS acct_num_bigint
            , acct_sub_type
            --, txn_strt_dt
            --, txn_end_dt
            , acct_age_days	  

        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`

        WHERE  year =  '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND prod_hldng_type = 'CASA'
          AND ACCT_INCL_IND = 1
    ) cust_acct

    INNER JOIN 
    (

        SELECT
            tran_src_cd_id
            , acct_number
            , process_date
            , process_time
            , amount 
            , counterparty_name 
            -- remove later 
            -- , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
            -- , TRIM(REGEXP_REPLACE(UPPER(COALESCE(counterparty_name,'')),'\\s+',' ')) AS counterparty_clean
            , trans_type_code -- For monetary_txn_ind 
            , oth_pymt_dtls
            , recipient_ref
            , serial_number
            , trans_source_code
            , external_trans_code 
            , product
            , reversal_code

        FROM my_eprd_tb_si.si100001_cbs_medtl
        WHERE trans_type_code <> 5
        AND
        (
            (
                '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
                AND year = '${fcc_txn_start_year}'
                AND month >= LPAD('${fcc_txn_start_month}', 2, '0')
                AND month <= LPAD('${fcc_txn_end_month}', 2 , '0')
            )
            OR
            (
                '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0') )
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0') )
                )
            )
        )
        AND acct_number IN
        (
            SELECT DISTINCT acct_num
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
                AND ACCT_INCL_IND = 1 
        )
    ) medtl 
    ON cust_acct.acct_num_bigint = medtl.acct_number
     --medtl acct_number is bigint so we need to cast the smaller dataset 
     --which is cust_acct to the same datatype then only it can join
     --or else leading zero account would be excluded

    LEFT JOIN 
    (
        SELECT DISTINCT
            src_chnl_cd
            , tran_cd
            , prod_type
            , tran_desc 
        FROM my_eprd_tb_utl.tran_ref_core

    ) tran_ref
    ON medtl.trans_source_code = tran_ref.src_chnl_cd
    AND medtl.external_trans_code = tran_ref.tran_cd
    AND medtl.product = tran_ref.prod_type


    CROSS JOIN 
    (
       SELECT
            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_illegal_gmbl_man_ind,

            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Legal Gambling Counterparty'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_legal_gmbl_man_cntpty_ind

        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

        INNER JOIN 
        (
            SELECT
                MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
        ) latest

        ON kw.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(kw.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(kw.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)

        WHERE kw.v_party_class = 'O'
    ) sens_kw


    LEFT JOIN 
    (
        SELECT tran_cd, tran_desc
        FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
        INNER JOIN 
        (
          SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0'))) as max_partition
          FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` 
        ) latest  
        ON bank_origin_cd.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(bank_origin_cd.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(bank_origin_cd.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
        WHERE prod_chnl = 'CA'
    ) bank_origin_cd
      ON medtl.external_trans_code = bank_origin_cd.tran_cd
) medtl_enriched 
  
  
UNION ALL 

SELECT
    cal_dt
    , DATE_FORMAT(jdate, 'yyyy-MM') AS RVIEW_MO
    , tran_src_cd_id AS txn_id
    , CAST(DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as date) as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(jdate,' ',jtime),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , gcif
    , ucif
    , wrkf_id
    , acct_num
    , cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amt 
    , CASE 
        WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b' 
        OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b' 
            THEN 1 
        ELSE 0 
    END AS STATUTORY_PAY_IND 
    , CASE
        WHEN txn_desc RLIKE 'QR CASH REWARDS' 
            THEN 1 
        ELSE 0 
    END AS QR_CASH_IND
    , CASE 
        WHEN txn_desc RLIKE 'AMANAH SAHAM'  
        OR cntpty RLIKE 'AMANAH SAHAM'
            THEN 1 
        ELSE 0 
    END AS AMANAH_SAHAM_IND
    , CASE 
        WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1 
        ELSE 0 
     END AS FRGN_TXN_IND

     , CASE 
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1 
          ELSE 0 
       END AS SENS_GMBL_MAN_IND
    , CASE 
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
     END AS SENS_GMBL_KYWD
    , CASE 
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1 
         ELSE 0 
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE 
        WHEN tran_cd IS NOT NULL 
            THEN 1 
        ELSE 0 
     END AS BANK_INIT_MAN_IND
     , tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE 
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b' 
             THEN 1 
         ELSE 0 
      END AS INTERNAL_TRANSFERS_DESC_IND  

    , CASE 
        WHEN TXN_CAT IN 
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
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS') 
            THEN 1 
        ELSE 0 
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND 
    , CASE 
         WHEN dr_cr_ind = 'D' --review 
         AND 
         (
             txn_desc RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b' 
             OR TXN_CAT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         ) 
             THEN 1
         ELSE 0 
      END AS UTIL_DR_IND 
    , CASE 
         WHEN TXN_CAT RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b' 
             THEN 1
         ELSE 0 
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE 
        WHEN TXN_CAT IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL') 
            THEN 1 
        ELSE 0
     END AS CASH_WDRW_IND  
    , CASE 
        WHEN TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1 
        ELSE 0 
     END AS CASH_DEP_IND 
    , CASE 
        WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1 
        ELSE 0 
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE 
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b' 
            THEN 1 
        ELSE 0 
     END AS INVESTMENT_DESC_IND 
    , jdesc as remt_join_key 
FROM
(
    SELECT 
        cust_acct.CAL_DT 
        , cust_acct.GCIF 
        , cust_acct.UCIF 
        , cust_acct.WRKF_ID
        , cust_acct.ACCT_NUM 
        , tran_src_cd_id
        , jdate
        , jtime 
        , jtamt as amt 
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(jsdrname, '')), '*', ''), '\\s+', ' ')) AS cntpty 
        , jdesc
        , jpymtdtl
        , jcustref
        , jtcdesc
        , UPPER(CONCAT_WS(' ', TRIM(jdesc) , TRIM(jpymtdtl) , TRIM(jcustref))) as txn_desc
        , jtcdesc as txn_cat
        , jcid AS dr_cr_ind
        , sens_illegal_gmbl_man_ind
        , sens_legal_gmbl_man_cntpty_ind
        , bank_origin_cd.tran_cd
        , bank_origin_cd.tran_desc
    FROM 
    (
        SELECT
            cal_dt
            , gcif
            , ucif
            , wrkf_id
            , acct_id
            , acct_num
            , acct_sub_type
            , acct_age_days
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND `prod_hldng_type` = 'CASA'
        AND ACCT_INCL_IND = 1 
    ) cust_acct
    INNER JOIN
    (
        SELECT
            tran_src_cd_id
            , jacct
            , jdate
            -- , DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
            , jtime 
            , jtamt 
            , jsdrname
            , jcid 
            , jtcdesc
            , jcode
            , jdesc
            , jpymtdtl
            , jcustref
            -- , UPPER(CONCAT_WS(' ', TRIM(jdesc) , TRIM(jpymtdtl) , TRIM(jcustref))) as txn_desc
        FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
        WHERE jcid <> 'I'
        AND jacct IN
        (
            SELECT DISTINCT acct_num
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
                AND ACCT_INCL_IND = 1 
        )
        AND
        (
            (
                '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
                AND year = '${fcc_txn_start_year}'
                AND month >= '${fcc_txn_start_month}'
                AND month <= '${fcc_txn_end_month}'
            )
            OR
            (
                '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
                )
            )
        )
    
    ) svg
        ON cust_acct.acct_num = svg.jacct
    CROSS JOIN 
    (
       SELECT
            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_illegal_gmbl_man_ind,
    
            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Legal Gambling Counterparty'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_legal_gmbl_man_cntpty_ind
    
        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw
    
        INNER JOIN (
            SELECT
                MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
        ) latest
    
        ON kw.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(kw.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(kw.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
    
        WHERE kw.v_party_class = 'O'
    ) sens_kw
    LEFT JOIN 
    (
        SELECT tran_cd, tran_desc
        FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
        INNER JOIN 
        (
          SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0'))) as max_partition
          FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` 
        ) latest  
        ON bank_origin_cd.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(bank_origin_cd.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(bank_origin_cd.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
        WHERE prod_chnl = 'SA'
    ) bank_origin_cd
    ON svg.jcode = bank_origin_cd.tran_cd
) svg_enriched ;
