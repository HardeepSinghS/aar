SELECT
 cust_acct.cal_dt
  , cust_acct.gcif
  , cust_acct.ucif
  , cust_acct.wrkf_id
  , cust_acct.acct_num
  , cards.txn_month as rview_mo
  , cards.amt
  , cards.cr_lmt AS CR_LMT_AMT
  , CASE 
      WHEN i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099') 
        THEN 1
      ELSE 0 
    END AS cc_ind
  , CASE 
      WHEN  i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604') 
        THEN 1 
      ELSE 0 
    END AS charge_ind
  
  , CASE 
      WHEN cards.cr_lmt >= 50000 AND cards.amt >=50000 AND i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099') 
        THEN 1 
      ELSE 0 
    END AS FL_OOS_SUSPC_CC_MO_IND
  , CASE
      WHEN amt >=50000 AND i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604') 
        THEN 1
      ELSE 0 
    END AS FL_OOS_SUSPC_CHARGE_MO_IND


FROM 
(
  SELECT
      cal_dt,
      wrkf_id,
      gcif,
      ucif,
      acct_num, 
    acct_sub_type
  FROM dataiku_db.aar_entities_CUST_ACCT_REL_DLY_SNAP 
  WHERE year='${pipeline_run_year}'
    AND month='${pipeline_run_month}'
    AND day='${pipeline_run_day}'
) cust_acct
INNER JOIN 
(
    SELECT 
      col_cardno
      , txn_month
      , amt 
      , I_GCIF 
      , I_CARDHOLDER 
      , i_type 
      , cr_lmt
      -- , 1 as is_credit_card
    FROM 
    (
        SELECT 
            COL_CARDNO
            , date_format(COL_TRAN_JDATE, 'yyyyMM') AS txn_month
            , SUM(COL_TRN_AMOUNT/100) as amt 
        fROM `my_eprd_tb_si`.`si640012_d_cpdstmt` 
        WHERE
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
        AND (COL_TRAN_JDATE BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}')
        AND COL_TRN_CODE IN ('19','20','21','22','23','30','35','40','65','67') 
        GROUP BY 
            COL_CARDNO
            , date_format(COL_TRAN_JDATE, 'yyyyMM')
    ) a
    INNER JOIN 
    (
        SELECT 
            I_GCIF
            , I_CARDHOLDER
            , i_type
            , I_CRLIMIT as cr_lmt
        FROM `my_eprd_tb_si`.`si640006_d_cpdcrd` 
        WHERE year = '${fcc_txn_end_year}'
        AND month = '${fcc_txn_end_month}'
        AND day = '${fcc_txn_end_day}'
        AND i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099') 
    ) b 
    ON a.COL_CARDNO = CAST(b.I_CARDHOLDER AS BIGINT)
    
    UNION ALL 
    
    SELECT 
     col_cardno
      , txn_month
      , amt 
      , I_GCIF 
      , I_CARDHOLDER 
      , i_type 
      , cr_lmt
      -- , 1 as is_charge_card
      
    FROM 
    (
      SELECT 
        COL_CARDNO
        , date_format(COL_TRAN_JDATE, 'yyyyMM') AS txn_month
        , SUM(COL_TRN_AMOUNT/100) as amt 
      FROM `my_eprd_tb_si`.`si640012_d_cpdstmt` 
      WHERE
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
        AND (COL_TRAN_JDATE BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}')
        AND COL_TRN_CODE IN ('19','20','21','22','23','67') 
      GROUP BY 
        COL_CARDNO
        , date_format(COL_TRAN_JDATE, 'yyyyMM')
    ) a
    INNER JOIN 
    (
      SELECT 
          I_GCIF
          , I_CARDHOLDER
          , i_type
          , I_CRLIMIT as cr_lmt
      FROM `my_eprd_tb_si`.`si640006_d_cpdcrd` 
      WHERE year = '${fcc_txn_end_year}'
        AND month = '${fcc_txn_end_month}'
        AND day = '${fcc_txn_end_day}'
      AND i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604') 
    ) b 
    ON a.COL_CARDNO = CAST(b.I_CARDHOLDER AS BIGINT)

) cards
ON cust_acct.acct_num = cards.I_CARDHOLDER

;
