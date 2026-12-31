SELECT
    cust_acct.cal_dt
    , cust_acct.rview_prd
    , DATE_FORMAT(medtl.process_date, 'yyyy-MM') AS RVIEW_MO
    , medtl.txn_id
    , medtl.process_date as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT_WS(' ',CAST(medtl.process_date AS STRING),LPAD(CAST(medtl.process_time AS STRING),6,'0')),'yyyy-MM-dd HHmmss'),'yyyy-MM-dd HH:mm:ss') AS TIMESTAMP) AS txn_dttm
    , 'CURRENT' as chnl 

    , cust_acct.gcif
    , cust_acct.ucif
    , cust_acct.cust_id
    , cust_acct.wrkf_id

    , cust_acct.acct_id
    , cust_acct.acct_num
    , cust_acct.acct_age_days
    , cust_acct.acct_sub_type
    , medtl.cntpty
    , medtl.dr_cr_ind

    , tran_ref.txn_cat
    , medtl.txn_desc
    , medtl.amt 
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
        WHEN bank_origin_cd.tran_cd IS NOT NULL 
            THEN 1 
        ELSE 0 
     END AS BANK_INIT_MAN_IND
    , bank_origin_cd.tran_desc as BANK_INIT_MAN_DESC
    , reversal_code as reversal_cd
    , CASE WHEN reversal_code=0 THEN 0 ELSE 1 END AS REVERSAL_IND
    , trans_type_code -- no need to include in final table
    , CASE WHEN trans_type_code in ('1', '3') THEN 1 ELSE 0 END AS MONETARY_TXN_IND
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
            THEN 1 
          ELSE 0 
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
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE 
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b' 
          THEN 1 
        ELSE 0 
    END AS INVESTMENT_DESC_IND 
    , remt_join_key

FROM 
(
    SELECT
        cal_dt
        , rview_prd
        , gcif
        , ucif
        , cust_id
        , nm
        , wrkf_id
        , acct_id
        , acct_num
        , CAST(acct_num AS BIGINT) AS acct_num_bigint
        , acct_sub_type
        , txn_strt_dt
        , txn_end_dt
        , acct_age_days	  

    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`

    WHERE  year =  '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      AND ACCT_INCL_IND = 1
      -- AND prod_level4_desc = 'Current Account'
) cust_acct
  
INNER JOIN 
(
    SELECT
        tran_src_cd_id as txn_id 
        , customer_number -- ? 
        , acct_number
        , process_date
        , process_time
        , amount as amt 
        , counterparty_name 
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
        , TRIM(REGEXP_REPLACE(UPPER(COALESCE(counterparty_name,'')),'\\s+',' ')) AS counterparty_clean
        , trans_type_code -- For monetary_txn_ind 
        , desc_1
        , UPPER(CONCAT_WS(' ',oth_pymt_dtls,recipient_ref,serial_number)) AS txn_desc
        , serial_number as remt_join_key
        , trans_source_code
        , external_trans_code 
        , product
        , reversal_code
        , CASE
            WHEN trans_type_code IN (1, 2) THEN 'D'
            WHEN trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind

    FROM my_eprd_tb_si.si100001_cbs_medtl
  
    WHERE trans_type_code <> 5
    
    AND acct_number in 
        (
            SELECT DISTINCT acct_num 
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap` 
            WHERE  year =  '${pipeline_run_year}' 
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
    --(
            -- 1. Full years in between (e.g. all of 2025)
            -- (
            --     year > '${fcc_txn_start_date}'
            --     AND year < '${fcc_txn_end_year}'
            -- )
            -- OR
            -- -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
            -- (
            --     '${fcc_txn_start_date}' < '${fcc_txn_end_year}'
            --     AND
            --     (
            --         (year = '${fcc_txn_start_date}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
            --         OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
            --     )
            --     
            -- )
        -- (
        --     year = '${fcc_txn_start_year}'
        --     AND month >=LPAD('${fcc_txn_start_month}', 2, '0')
        -- ) 
        -- OR 
        -- (
        --     year = '${fcc_txn_end_year}'
        --     AND month <=LPAD('${fcc_txn_end_month}', 2, '0')
        -- )
       
   -- ) 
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
        , tran_desc as txn_cat
    FROM my_eprd_tb_utl.tran_ref_core

) tran_ref
ON medtl.trans_source_code = tran_ref.src_chnl_cd
AND medtl.external_trans_code = tran_ref.tran_cd
AND medtl.product = tran_ref.prod_type




CROSS JOIN 
(
   SELECT 
        CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Illegal Gambling' THEN sensitive_keywords ELSE NULL END )) as sens_illegal_gmbl_man_ind
        , CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Legal Gambling Counterparty' THEN sensitive_keywords ELSE NULL END)) as sens_legal_gmbl_man_cntpty_ind
        , concat_Ws('-', year, month, day) as kw_partition
    -- FROM dataiku_db.AAR_ENTITIES_Sensitive_Keywords_hive kw
    FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw` kw
    INNER JOIN 
    (
      SELECT 
          MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw`
       -- FROM dataiku_db.AAR_ENTITIES_Sensitive_Keywords_hive kw
    ) latest_partition 
    ON concat_Ws('-', kw.year, kw.month, kw.day) = concat_Ws('-', year, month, day)
    
    WHERE  v_party_class = 'O'
    GROUP BY v_party_class , concat_Ws('-', year, month, day)
) sens_kw

LEFT JOIN 
(
    SELECT tran_cd, tran_desc
    FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
    INNER JOIN 
    (
      SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` 
    ) latest_partition 
    ON concat_Ws('-', bank_origin_cd.year, bank_origin_cd.month, bank_origin_cd.day) = concat_Ws('-', year, month, day)
    WHERE prod_chnl = 'CA'
) bank_origin_cd
  ON medtl.external_trans_code = bank_origin_cd.tran_cd;
