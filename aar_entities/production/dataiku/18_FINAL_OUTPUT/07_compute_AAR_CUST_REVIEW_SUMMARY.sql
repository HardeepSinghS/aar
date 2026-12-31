SELECT 
  wrkf_id
  , ucif 
  , cust_info 
  , TA_COMT_CMBN
  , GOS_RSN_CMBN
  , CNCLD
  , FL_WRITEUP
  , CASE 
      WHEN CNCLD = 'CASA: CASA profile whitelisted'
        THEN 'Whitelisted'
      WHEN CNCLD IN 
      (
        'CASA: CASA Suspicious'
        , 'Non CASA: Non CASA Require Further Review'
        , 'CASA and Non CASA: CASA profile whitelisted ; Non CASA Require Further Review'
        , 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA Require Further Review'
        , 'CASA and Non CASA: CASA Suspicious ; Non CASA No Anomalies Detected'
        , 'CASA and Non CASA: CASA Suspicious ; Non CASA Require Further Review'
      ) 
      OR UPPER(CNCLD) LIKE '%OTHER PRODUCTS%'
        THEN 'Suspicious'
      WHEN CNCLD IN 
      (
        'CASA: CASA Non-Suspicious'
        , 'Non CASA: Non CASA No Anomalies Detected'
        , 'CASA and Non CASA: CASA profile whitelisted ; Non CASA No Anomalies Detected'
        , 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA No Anomalies Detected'
        , 'No product holding'
      ) 
        THEN 'Non-Suspicious'
    END AS FNL_STS
    , V_INST_CD
FROM        
(
  SELECT 
     cust.wrkf_id
    , cust.ucif 
    , cust.cust_info 
    , cust.prod_hldng
    , CONCAT 
      (
        '**Current scope covers ONLY (1) CASA: Savings/Current accounts (2) FD accounts (3) Loans: Floor Stocking/Hire Purchase/Mortgage (4) Credit/Charge cards**\n'
        , '\n'
        , CASE 
            WHEN section_text is not null 
            AND TRIM(section_text)!=''
              THEN concat(section_text, '\n\n')
            ELSE ''
          END 
        , CASE 
            WHEN ACCT_CUSTLVL_AGG_COMMENT IS NOT NULL 
            AND TRIM(ACCT_CUSTLVL_AGG_COMMENT) !=''
              THEN ACCT_CUSTLVL_AGG_COMMENT
            ELSE ''
          END
      ) AS TA_COMT_CMBN
    , NULL AS GOS_RSN_CMBN
    , CASE 
        -- 1. CASA only: whitelist 
        WHEN n_casa_accts >=1
        AND n_non_casa_accts = 0 
        AND final_casa_whitelist_ind = 1 
          THEN CONCAT(prod_hldng, ': CASA profile whitelisted')
        -- 2. CASA only : no sus 
        WHEN n_casa_accts >=1
        AND n_non_casa_accts = 0 
        AND final_casa_whitelist_ind = 0
        AND n_casa_rf = 0
          THEN CONCAT(prod_hldng , ': CASA Non-Suspicious')
        -- 3. CASA only: suspicious 
        WHEN n_casa_accts >=1
        AND final_casa_whitelist_ind = 0
        AND n_non_casa_accts = 0 
        AND n_casa_rf >=1
          THEN CONCAT(prod_hldng , ': CASA Suspicious')
        -- 4. Non CASA only : Non Suspicious 
        WHEN n_casa_accts =0
        AND n_non_casa_accts >=1
        AND n_non_casa_rf = 0 
          THEN CONCAT(prod_hldng , ': Non CASA No Anomalies Detected')
        -- 5. Non CASA only : Suspicious 
        WHEN n_casa_accts =0
        AND n_non_casa_accts >=1
        AND n_non_casa_rf >= 1
          THEN CONCAT(prod_hldng , ': Non CASA Require Further Review')
        -- 6.CASA Whitelist + non CASA non suspicious 
        WHEN n_casa_accts >=1
        AND n_non_casa_accts >=1
        AND  final_casa_whitelist_ind = 1 
        AND n_non_casa_rf = 0
          THEN CONCAT(prod_hldng , ': CASA profile whitelisted ; Non CASA No Anomalies Detected')
        -- 7. CASA Whitelist + non CASA suspicious 
        WHEN n_casa_accts >=1
        AND n_non_casa_accts >=1
        AND  final_casa_whitelist_ind = 1 
        AND n_non_casa_rf >= 1
          THEN CONCAT(prod_hldng , ': CASA profile whitelisted ; Non CASA Require Further Review')
        -- 8. CASA Non suspicious + Non CASA non suspicious
        WHEN n_casa_accts >=1
        AND n_non_casa_accts >=1
        AND final_casa_whitelist_ind = 0
        AND n_casa_rf = 0
        AND n_non_casa_rf = 0
          THEN CONCAT(prod_hldng , ': CASA Non-Suspicious ; Non CASA No Anomalies Detected')
        -- 9. CASA Non suspicious + Non CASA suspicious 
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf = 0
          AND n_non_casa_rf >= 1 
            THEN CONCAT(prod_hldng, ': CASA Non-Suspicious ; Non CASA Require Further Review')
        -- 10. CASA Suspicious + Non CASA non suspicious 
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf >= 1
          AND n_non_casa_rf = 0 
            THEN CONCAT(prod_hldng, ': CASA Suspicious ; Non CASA No Anomalies Detected')
        -- 11. CASA Suspicious + Non CASA suspicious 
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf >= 1
          AND n_non_casa_rf >= 1 
            THEN CONCAT(prod_hldng, ': CASA Suspicious ; Non CASA Require Further Review')
        -- 12. Other product holding only 
        WHEN n_casa_accts = 0
        AND n_non_casa_accts = 0
        AND n_accts >=1 
          THEN CONCAT(prod_hldng, ': Product with no balances')
        -- 13. No account holding 
        WHEN n_accts =0 
          THEN prod_hldng
      END AS CNCLD
  
     -- , CONCAT 
      -- (
      --   CASE 
      --     WHEN section_text is not null 
      --     AND TRIM(section_text)!=''
      --       THEN section_text
      --     ELSE NULL 
      --   END 
        --  , CASE 
         --    WHEN ACCT_CUSTLVL_AGG_FL_WRITEUP is not null 
         --    AND TRIM(ACCT_CUSTLVL_AGG_FL_WRITEUP)!=''
         --      THEN ACCT_CUSTLVL_AGG_FL_WRITEUP
         --    ELSE NULL 
         --  END 
         -- ) AS FL_WRITEUP

    , NULL as fl_writeup
    , NULL AS V_INST_CD
  
  FROM 
  (
    SELECT 
      wrkf_id
      , ucif 
      , gcif
      , prod_hldng
      , CONCAT
      (
          'Subject is an entity customer with total annual deposit of RM'
          , FORMAT_NUMBER(COALESCE(tot_yrly_cr_amt, 0),2)
          , ' incorporated on '
          , COALESCE(INC_DT, 'NA')
          , ' with legal structure declared as '
          , COALESCE(LEGAL_STRC, 'NA')
          , '. The industrial sector classification is '
          , COALESCE(IDSTRY_DESC, 'NA')
          , ' with declared Annual Sales Turnover of RM'
          , COALESCE(FORMAT_NUMBER(AST, 2), 'NA')
          , '. Review period ended '
          , TXN_END_DT
          , ' and covers 12 months. '
      ) as cust_info
      , n_accts
      , n_casa_accts
      , n_non_casa_accts
      , n_other_accts
      , n_casa_whitelist_accts
      , n_casa_rf
      , n_non_casa_rf
      , final_casa_whitelist_ind
    FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
  ) cust 
  LEFT JOIN 
  (
    SELECT 
      gcif 
      , ucif 
      , wrkf_id
      , CONCAT_WS 
        (
          '\n\n'
          , COLLECT_LIST(acct_comment_block)
        ) as ACCT_CUSTLVL_AGG_COMMENT
      , CONCAT_WS
        (
          '\n\n'
          , COLLECT_LIST(flag_writeup) 
        )AS ACCT_CUSTLVL_AGG_FL_WRITEUP
    FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_COMMENT 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    GROUP BY 
      gcif 
      , ucif 
      , wrkf_id
  ) ACCT_CUSTLVL_AGG_COMMENT 
  ON cust.gcif = ACCT_CUSTLVL_AGG_COMMENT.gcif 
  
  LEFT JOIN 
  (
    SELECT 
      gcif 
      , ucif 
      , wrkf_id 
      , section_text
    FROM dataiku_db.AAR_ENTITIES_CUST_TAGLEVEL_COMMENT 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) CUST_COMMENT
  ON cust.gcif = CUST_COMMENT.gcif 
) final_table
;
