SELECT 
    CAL_DT
    , GCIF 
    , UCIF 
    , WRKF_ID
    , RVIEW_PRD
    , ACCT_NUM
    , PROD_LVL4_DESC
    , PROD_LVL5_DESC
    , PROD_HLDNG_TYPE
    , txn_strt_dt
    , txn_end_dt
    , CURR_BAL_AMT
    , TOT_YRLY_CR_AMT
    , MAX_MO_CR_AMT
    , MAX_MO_DR_AMT
    , ACCT_TXN_CNT
    , AST 
    , NM
    , LEGAL_STRC
    , IDSTRY_DESC
    , ORG_SIZE 
    , PAIDUP_CAP 
    , INC_DT
    , ACCT_OPND_DT
    , ACCT_AGE_DAYS
    , FL_1_CLEAN_CR_AMT
    , FL_1_CLEAN_CR_AST_RATIO
    , FL_2_SUSPC_CNTPTY_LIST
    , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
    , FL_2_SUSPC_CNTPTY_TAG_LIST AS FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
    , FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST AS FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
    , FL_3_SML_GMBL_CR_CNT 
    , FL_3_GMBL_KW_LIST
    , FL_5_FGN_CR_AMT
    , FL_5_FRGN_CR_THRESHOLD AS FL_5_FRGN_CR_THRSH
    , br6_dly_clean_cr_thrsh
    , fl_6_yrly_cr_thrsh
    , FL_6_YRLY_CLEAN_CR_AMT
    , FL_6_YRLY_CLEAN_DR_AMT
    , FL_6_YRLY_DR_CR_RATIO
    , FL_6_YRLY_PASSTHROUGH_IND
    , FL_6_ANL_ADB
    , FL_6_N_DAYS_HIT 
    , FL_6_T10_HIT_DAYS_LIST
    , FL_6_T10_HIT_CLEAN_CR_LIST 
    , FL_6_T10_HIT_CLEAN_DR_LIST 
    , FL_6_T10_HIT_DR_CR_RATIO_LIST
    , FL_7_YRLY_CLEAN_CR_AMT
    , FL_7_YRLY_DR_AMT 
    , FL_7_DAYS_INCORPORATED
    , FL_7_SNGL_CP_IND
    , FL_8_NEW_INCORP_IND AS FL_8_NEW_INC_IND
    , FL_8_NEW_ACCT_IND
    , FL_8_NEW_ACCT_30D_END_DT
    , FL_8_30D_CLEAN_CR_AMT
    , FL_9_HIT_CASH_DEP_AMT_LIST 
    , FL_9_HIT_MONTHS_LIST 
    , fl_9_mo_cash_dep_thrsh 
    , FL_10_N_DAYS_HIT 
    , FL_10_T10_HIT_DAYS_LIST
    , FL_10_T10_HIT_CLEAN_CR_LIST 
    , FL_10_T10_HIT_CLEAN_DR_LIST 
    , FL_10_T10_HIT_DR_CR_RATIO_LIST
    , FL_10_CASH_WDRW_CNT
    , FL_OOS_LN_BAL_CR_LMT_RATIO_PERC AS FL_OOS_LN_BAL_CR_LMT_REDUC_PCT
    , FL_OOS_LN_CR_LMT
    , FL_BUSN_RULE_ACCT_1_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_1_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_1_YES = 0 
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_1_NO

    , FL_BUSN_RULE_ACCT_2_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_2_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_2_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_2_NO
    , FL_BUSN_RULE_ACCT_3_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_3_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_3_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_3_NO
    , FL_BUSN_RULE_ACCT_5_PROFIT_YES
    , FL_BUSN_RULE_ACCT_5_NONPROFIT_YES
    , CASE 
         WHEN (FL_BUSN_RULE_ACCT_5_PROFIT_YES = 1 OR FL_BUSN_RULE_ACCT_5_NONPROFIT_YES = 1)
             THEN 0 
         WHEN (FL_BUSN_RULE_ACCT_5_PROFIT_YES = 0 AND FL_BUSN_RULE_ACCT_5_NONPROFIT_YES = 0)
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_5_NO
         
    , FL_BUSN_RULE_ACCT_6_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_6_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_6_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_6_NO
    , FL_BUSN_RULE_ACCT_7_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_7_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_7_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_7_NO
    , FL_BUSN_RULE_ACCT_8_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_8_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_8_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_8_NO
    , FL_BUSN_RULE_ACCT_9_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_9_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_9_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_9_NO
    , FL_BUSN_RULE_ACCT_10_YES
    , CASE 
         WHEN FL_BUSN_RULE_ACCT_10_YES = 1 
             THEN 0 
         WHEN FL_BUSN_RULE_ACCT_10_YES = 0
             THEN 1 
         ELSE NULL 
      END AS FL_BUSN_RULE_ACCT_10_NO
    , FL_OOS_SUSPC_FD_YES
    , FL_OOS_SUSPC_LN_HP_YES
    , FL_OOS_SUSPC_LN_HP_NO
    , FL_OOS_SUSPC_CR_CH_CRD_YES AS FL_OOS_SUSPC_CC_YES
    , FL_OOS_SUSPC_CR_CH_CRD_NO AS FL_OOS_SUSPC_CC_NO
    , FL_WHITELST_1_NO_TXN_ACCT
    , FL_WHITELST_2_MIN_TXN_ACCT
    , FL_WHITELST_3_BANK_INIT_TXN_ACCT

    -- FINAL ACCT LEVEL CASA WHITELIST IND
    , CASE 
         WHEN PROD_HLDNG_TYPE = 'CASA'
         AND 
         (
             FL_WHITELST_1_NO_TXN_ACCT = 1 
             OR FL_WHITELST_2_MIN_TXN_ACCT = 1 
             OR FL_WHITELST_3_BANK_INIT_TXN_ACCT = 1 
         )
         AND 
         (
             FL_BUSN_RULE_ACCT_1_YES = 0 
             AND FL_BUSN_RULE_ACCT_2_YES = 0
             AND FL_BUSN_RULE_ACCT_3_YES = 0
             AND FL_BUSN_RULE_ACCT_5_PROFIT_YES = 0
             AND FL_BUSN_RULE_ACCT_5_NONPROFIT_YES = 0
             AND FL_BUSN_RULE_ACCT_6_YES = 0
             AND FL_BUSN_RULE_ACCT_7_YES = 0
             AND FL_BUSN_RULE_ACCT_8_YES = 0
             AND FL_BUSN_RULE_ACCT_9_YES = 0
             AND FL_BUSN_RULE_ACCT_10_YES = 0
         )
             THEN 1 
         WHEN PROD_HLDNG_TYPE = 'CASA' 
             THEN 0 
         ELSE NULL
      END AS FL_FINAL_WHITELIST_ACCT
FROM 
(
    SELECT 
      lvl1.cal_dt
      , lvl1.GCIF
      , lvl1.UCIF
      , lvl1.WRKF_ID
      , lvl1.RVIEW_PRD
      , lvl1.ACCT_NUM
      , PROD_LVL4_DESC
      , PROD_LVL5_DESC
      , PROD_HLDNG_TYPE
      , txn_strt_dt
      , txn_end_dt
      , CURR_BAL_AMT
      , TOT_YRLY_CR_AMT
      , MAX_MO_CR_AMT
      , MAX_MO_DR_AMT
      , acct_txn_cnt
      , AST
      , NM
      , IDSTRY_DESC
      , LEGAL_STRC
      , ORG_SIZE
      , PAIDUP_CAP
      , INC_DT
      , ACCT_OPND_DT
      , ACCT_AGE_DAYS
      , FL_1_CLEAN_CR_AMT
      , FL_1_CLEAN_CR_AST_RATIO
      , FL_2_SUSPC_CNTPTY_LIST
      , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
      , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
      , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
      , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
      , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
      , FL_2_SUSPC_CNTPTY_TAG_LIST
      , FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
      , FL_3_SML_GMBL_CR_CNT  
      , FL_3_GMBL_KW_LIST


      , FL_5_FGN_CR_AMT
      , FL_5_FRGN_CR_threshold
      , br6_dly_clean_cr_thrsh
      , fl_6_yrly_cr_thrsh
      , FL_6_YRLY_CLEAN_CR_AMT
      , FL_6_YRLY_CLEAN_DR_AMT
      , FL_6_YRLY_DR_CR_RATIO
      , FL_6_YRLY_PASSTHROUGH_IND
      , FL_6_ANL_ADB
      , FL_6_N_DAYS_HIT 
      , FL_6_T10_HIT_DAYS_LIST
      , FL_6_T10_HIT_CLEAN_CR_LIST 
      , FL_6_T10_HIT_CLEAN_DR_LIST 
      , FL_6_T10_HIT_DR_CR_RATIO_LIST
      , FL_7_YRLY_CLEAN_CR_AMT
      , FL_7_YRLY_DR_AMT 
      , FL_7_DAYS_INCORPORATED
      , FL_7_SNGL_CP_IND
      , FL_8_NEW_INCORP_IND
      , FL_8_NEW_ACCT_IND
      , FL_8_NEW_ACCT_30D_END_DT
      , FL_8_30D_CLEAN_CR_AMT
      , FL_9_HIT_CASH_DEP_AMT_LIST 
      , FL_9_HIT_MONTHS_LIST 
      , fl_9_mo_cash_dep_thrsh
      , FL_10_N_DAYS_HIT 
      , FL_10_T10_HIT_DAYS_LIST
      , FL_10_T10_HIT_CLEAN_CR_LIST 
      , FL_10_T10_HIT_CLEAN_DR_LIST 
      , FL_10_T10_HIT_DR_CR_RATIO_LIST
      , FL_10_CASH_WDRW_CNT
      , FL_OOS_LN_BAL_CR_LMT_RATIO_PERC
      , FL_OOS_LN_CR_LMT
      ,  CASE 
          WHEN AST > 0 
          AND FL_1_CLEAN_CR_AMT > 0 
          AND (FL_1_CLEAN_CR_AMT / AST) > 2 
          AND LEGAL_STRC IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
          AND PROD_HLDNG_TYPE = 'CASA'
            THEN 1 
          WHEN PROD_HLDNG_TYPE = 'CASA'
          AND 
          (
              FL_1_CLEAN_CR_AMT = 0 
              OR AST = 0
              OR (FL_1_CLEAN_CR_AMT / AST) <= 2 
              OR LEGAL_STRC NOT IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
          )
              THEN 0 
          ELSE NULL 
        END AS FL_BUSN_RULE_ACCT_1_YES

       , CASE 
            WHEN FL_2_SUSPC_CNTPTY_LIST is not null 
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND FL_2_SUSPC_CNTPTY_LIST is null 
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_2_YES

       , CASE 
           WHEN FL_3_dly_g10_gmbl_cr_ind_sum >=1 
           AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR')
           AND PROD_HLDNG_TYPE = 'CASA'
             THEN 1 
           WHEN PROD_HLDNG_TYPE = 'CASA'
           AND 
           (
               LEGAL_STRC NOT in ('PVLT', 'SOLE', 'PTNR')
               OR COALESCE(FL_3_dly_g10_gmbl_cr_ind_sum, 0) = 0 
           )
               THEN 0 
           ELSE NULL
         END AS FL_BUSN_RULE_ACCT_3_YES

       , CASE
            WHEN FL_5_FGN_CR_AMT > FL_5_FRGN_CR_THRESHOLD
			AND AST > 0 
            AND LEGAL_STRC in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
    
            WHEN PROD_HLDNG_TYPE = 'CASA'
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_5_PROFIT_YES

       , CASE 
            WHEN FL_5_FGN_CR_AMT > FL_5_FRGN_CR_THRESHOLD
            AND LEGAL_STRC in ('TRUS', 'CLUB', 'COOP')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
                THEN 0 

            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_5_NONPROFIT_YES

       , CASE 
            WHEN (FL_6_YRLY_PASSTHROUGH_IND = 1 OR FL_6_N_DAYS_HIT >=1) 
            AND COALESCE(FL_6_ANL_ADB, 0) <=100 
            AND LEGAL_STRC in ('PROF', 'SOLE', 'PTNR')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND 
            (
                LEGAL_STRC NOT in ('PROF', 'SOLE', 'PTNR')
                OR COALESCE(FL_6_ANL_ADB, 0) >100 
                OR (COALESCE(FL_6_YRLY_PASSTHROUGH_IND, 0) = 0 AND COALESCE(FL_6_N_DAYS_HIT, 0) =0 ) 
            )
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_6_YES

       , CASE 
            WHEN LEGAL_STRC = 'PVLT'
            AND COALESCE(PAIDUP_CAP, 0) <=100
            AND DATEDIFF(txn_end_dt, INC_DT)<= 365
            AND FL_7_SNGL_CP_IND = 1 
            AND ( FL_7_YRLY_CLEAN_CR_AMT >= 100000 OR FL_7_YRLY_DR_AMT >= 100000 ) 
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND 
            (
                LEGAL_STRC != 'PVLT'
                OR COALESCE(PAIDUP_CAP, 0) > 100
                OR DATEDIFF(txn_end_dt, INC_DT)> 365
                OR COALESCE(FL_7_SNGL_CP_IND, 0) != 1 
                OR (FL_7_YRLY_CLEAN_CR_AMT < 100000 AND FL_7_YRLY_DR_AMT < 100000) 
            )
                THEN 0      
            ELSe NULL 
         END AS FL_BUSN_RULE_ACCT_7_YES 

       , CASE 
            WHEN LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
            AND ORG_SIZE in ('MC', 'MI')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND FL_8_NEW_INCORP_IND = 1 
            AND FL_8_NEW_ACCT_IND = 1 
            AND FL_8_30D_CLEAN_CR_AMT > 25000 
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND 
            (
                LEGAL_STRC NOT in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
                OR  ORG_SIZE NOT in ('MC', 'MI')
                OR COALESCE(FL_8_NEW_INCORP_IND, 0) = 0
                OR COALESCE(FL_8_NEW_ACCT_IND, 0)  = 0 
                OR FL_8_30D_CLEAN_CR_AMT <= 25000 
            )
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_8_YES 

       , CASE
            WHEN LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND ORG_SIZE in ('MC', 'MI')
            AND TRIM(UPPER(IDSTRY_DESC)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)' 
            AND 
            (
               TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%FOOD%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
            ) 
            AND 
            (
               TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%BEVERAGE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%PACKING%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%GROWING%'
            )
            AND FL_9_HIT_MONTHS_LIST IS NOT NULL
                THEN 1 

            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND NOT 
            (
                    LEGAL_STRC IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
                AND ORG_SIZE IN ('MC', 'MI')
                AND TRIM(UPPER(IDSTRY_DESC)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
                AND (
                        TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%FOOD%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
                    )
                AND (
                        TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%BEVERAGE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%PACKING%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%GROWING%'
                    )
                AND FL_9_HIT_MONTHS_LIST IS NOT NULL
            )
                THEN 0 
            ELSE NULL       
         END AS FL_BUSN_RULE_ACCT_9_YES
       , CASE 
            WHEN ORG_SIZE in ('MC', 'MI')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND  LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
            AND TRIM(UPPER(IDSTRY_DESC)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)' 
            AND 
            (
                TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%FOOD%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
            ) 
            AND 
            (
                TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%BEVERAGE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%PACKING%'
            OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%GROWING%'
            )
            AND (FL_10_N_DAYS_HIT >=1 OR FL_10_CASH_WDRW_CNT >=300)
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
                THEN 0
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_10_YES

       , CASE 
            WHEN PROD_LVL4_DESC = 'Term Deposits' AND COALESCE(CURR_BAL_AMT, 0) > 0 
                THEN 1 
            ELSE NULL 
         END AS FL_OOS_SUSPC_FD_YES
       , FL_OOS_SUSPC_LN_HP_YES 
       , FL_OOS_SUSPC_LN_HP_NO
       , FL_OOS_SUSPC_CR_CH_CRD_YES
       , FL_OOS_SUSPC_CR_CH_CRD_NO
       , CASE 
            WHEN (COALESCE(max_mo_cr_amt, 0) = 0 AND COALESCE(max_mo_dr_amt, 0) =0)
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND (COALESCE(max_mo_cr_amt, 0) > 0 AND COALESCE(max_mo_dr_amt, 0) >0)
                THEN 0 
            ELSE NULL  
         END AS FL_WHITELST_1_NO_TXN_ACCT
       , CASE 
            WHEN (COALESCE(max_mo_cr_amt, 0) < 1000 AND COALESCE(max_mo_dr_amt, 0) < 1000)
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND (COALESCE(max_mo_cr_amt, 0) >= 1000 AND COALESCE(max_mo_dr_amt, 0) >= 1000)
                THEN 0 
            ELSE NULL 
         END AS FL_WHITELST_2_MIN_TXN_ACCT
       , CASE  
            WHEN yrly_bank_init_amt > 0 AND COALESCE(yrly_non_bank_init_amt, 0) = 0
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND COALESCE(yrly_non_bank_init_amt, 0) > 0
                THEN 0 
            ELSE NULL 
         END AS FL_WHITELST_3_BANK_INIT_TXN_ACCT

    FROM 
    (
        SELECT 
            acct.cal_dt 
            , acct.gcif 
            , acct.ucif 
            , acct.WRKF_ID
            , acct.RVIEW_PRD
            , acct.ACCT_NUM
            , acct.PROD_LVL4_DESC
            , acct.PROD_LVL5_DESC
            , acct.PROD_HLDNG_TYPE
            , acct.txn_strt_dt
            , acct.txn_end_dt
            , ROUND(acct.CURR_BAL_AMT, 2) as CURR_BAL_AMT
            , ROUND(tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt
            , yrly_non_bank_init_amt
            , ROUND(MAX_MO_CR_AMT , 2) AS MAX_MO_CR_AMT
            , ROUND(MAX_MO_DR_AMT, 2) AS MAX_MO_DR_AMT
            , COALESCE(tot_yrly_cr_cnt, 0) + COALESCE(tot_yrly_dr_cnt, 0) AS acct_txn_cnt
            , ROUND(CAST(AST AS DOUBLE), 2) AS AST
            , NM
            , LEGAL_STRC
            , IDSTRY_DESC
            , ORG_SIZE
            , ROUND(CAST(PAIDUP_CAP AS DOUBLE) , 2) AS PAIDUP_CAP
            , cust.INC_DT
            , acct.ACCT_OPND_DT
            , ACCT_AGE_DAYS
            , yrly_bank_init_amt
            , fl_1_yrly_clean_cr_amt AS FL_1_CLEAN_CR_AMT
            , CASE 
               WHEN fl_1_yrly_clean_cr_amt > 0 
               AND AST > 0 
                THEN fl_1_yrly_clean_cr_amt / AST
              ELSE 0 
             END AS FL_1_CLEAN_CR_AST_RATIO
            , cntpty_list AS FL_2_SUSPC_CNTPTY_LIST
            , cntpty_dr_cnt_list AS FL_2_SUSPC_CNTPTY_DR_CNT_LIST
            , cntpty_cr_cnt_list AS FL_2_SUSPC_CNTPTY_CR_CNT_LIST
            , cntpty_dr_amt_list AS FL_2_SUSPC_CNTPTY_DR_AMT_LIST
            , cntpty_cr_amt_list AS FL_2_SUSPC_CNTPTY_CR_AMT_LIST
            , cntpty_final_al_list AS FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
            , cntpty_mule_mlex_info_source_list AS FL_2_SUSPC_CNTPTY_TAG_LIST
            , cntpty_mule_mlex_resolution_list AS FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
            , dly_g10_gmbl_cr_ind_sum AS FL_3_dly_g10_gmbl_cr_ind_sum
            , FL_3_SML_GMBL_CR_CNT 
            , FL_3_GMBL_KW_LIST 
            , fl_5_yrly_frgn_cr_amt AS FL_5_FGN_CR_AMT
            , CASE 
                WHEN LEGAL_STRC IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') 
                  THEN 0.5*AST
                WHEN LEGAL_STRC IN ('TRUS', 'CLUB', 'COOP')
                  THEN 25000
                ELSE 0 
              END AS FL_5_FRGN_CR_THRESHOLD
            , br6_dly_clean_cr_thrsh AS br6_dly_clean_cr_thrsh
            , fl_6_yrly_cr_thrsh AS fl_6_yrly_cr_thrsh
            , fl_6_yrly_cr_amt AS FL_6_YRLY_CLEAN_CR_AMT
            , fl_6_yrly_dr_amt AS FL_6_YRLY_CLEAN_DR_AMT
            , fl_6_yrly_cr_dr_ratio AS FL_6_YRLY_DR_CR_RATIO
            , CASE 
                WHEN fl_6_yrly_cr_thrsh > 0 
                AND fl_6_yrly_cr_amt > fl_6_yrly_cr_thrsh
                AND fl_6_yrly_cr_dr_ratio > 0.95
                  THEN 1
                ELSE 0 
              END AS FL_6_YRLY_PASSTHROUGH_IND
            , acct.anl_adb as FL_6_ANL_ADB 
            , dly_txn.FL_6_N_DAYS_HIT
            , br6_rnk.FL_6_T10_HIT_DAYS_LIST
            , br6_rnk.FL_6_T10_HIT_CLEAN_CR_LIST 
            , br6_rnk.FL_6_T10_HIT_CLEAN_DR_LIST 
            , br6_rnk.FL_6_T10_HIT_DR_CR_RATIO_LIST
            , yr_txn.fl_7_yrly_cr_amt AS FL_7_YRLY_CLEAN_CR_AMT
            , yr_txn.TOT_YRLY_DR_AMT AS FL_7_YRLY_DR_AMT 
            , DATEDIFF('${fcc_txn_end_date}', INC_DT) AS FL_7_DAYS_INCORPORATED
            , cust.SNGL_CP_IND AS FL_7_SNGL_CP_IND
            , br9_list.FL_9_HIT_CASH_DEP_AMT_LIST 
            , br9_list.FL_9_HIT_MONTHS_LIST 
            , br9_list.fl_9_mo_cash_dep_thrsh as fl_9_mo_cash_dep_thrsh
            , FL_10_N_DAYS_HIT 
            , FL_10_T10_HIT_DAYS_LIST
            , FL_10_T10_HIT_CLEAN_CR_LIST 
            , FL_10_T10_HIT_CLEAN_DR_LIST 
            , FL_10_T10_HIT_DR_CR_RATIO_LIST
            , yr_txn.fl_10_yrly_cash_wdrw_cnt AS FL_10_CASH_WDRW_CNT
            , BAL_CR_LMT_RATIO_PCT AS FL_OOS_LN_BAL_CR_LMT_RATIO_PERC
            , loan.cr_lmt_amt AS FL_OOS_LN_CR_LMT
            , FL_OOS_SUSPC_LN_HP_YES
            , FL_OOS_SUSPC_LN_HP_NO
            , CASE 
                WHEN cards.gcif is not null AND PROD_LVL5_DESC in  ('Credit Cards' ,  'Charge Cards')
                    THEN 1
                WHEN cards.gcif is null AND PROD_LVL5_DESC in ('Credit Cards' ,  'Charge Cards')
                    THEN 0 
            END AS FL_OOS_SUSPC_CR_CH_CRD_YES
           ,  CASE 
                WHEN cards.gcif is not null AND PROD_LVL5_DESC in  ('Credit Cards' ,  'Charge Cards')
                    THEN 0
                 WHEN cards.gcif is null AND PROD_LVL5_DESC in  ('Credit Cards' ,  'Charge Cards')
                     THEN 1 
            END AS FL_OOS_SUSPC_CR_CH_CRD_NO

        FROM 
        (
            SELECT 
                cal_dt 
                , gcif 
                , ucif 
                , WRKF_ID
                , RVIEW_PRD
                , ACCT_NUM
                , PROD_LVL4_DESC
                , PROD_LVL5_DESC
                , PROD_HLDNG_TYPE
                , `TXN_STRT_DT`
                , `TXN_END_DT`
                , CURR_BAL_AMT
                , ACCT_OPND_DT
                , ACCT_AGE_DAYS
                , anl_adb
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND ACCT_INCL_IND = 1 
        ) acct 
        LEFT JOIN 
        (
            SELECT 
                acct_num
                , tot_yrly_cr_cnt
                , tot_yrly_dr_cnt
                , TOT_YRLY_CR_AMT
                , TOT_YRLY_DR_AMT
                , max_mo_cr_amt
                , max_mo_dr_amt
                , fl_1_yrly_clean_cr_amt
                , fl_5_yrly_frgn_cr_amt
                , fl_7_yrly_cr_amt
                , fl_10_yrly_cash_wdrw_cnt
                , fl_6_yrly_cr_thrsh
                , fl_6_yrly_cr_amt
                , fl_6_yrly_dr_amt
                , fl_6_yrly_cr_dr_ratio
                , yrly_non_bank_init_amt
                , yrly_bank_init_amt
            FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_ACCT_MTRC 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) yr_txn 
        ON acct.acct_num = yr_txn.acct_num
        LEFT JOIN 
        (
            SELECT 
                ucif 
                , NM
                , AST
                , LEGAL_STRC
                , ORG_SIZE
                , IDSTRY_DESC
                , PAIDUP_CAP
                , INC_DT
                , SNGL_CP_IND
            FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) cust 
        ON acct.ucif = cust.ucif 
        LEFT JOIN 
        (
            SELECT 
                acct_num  
                , cntpty_list
                , cntpty_dr_cnt_list
                , cntpty_dr_amt_list
                , cntpty_cr_cnt_list
                , cntpty_cr_amt_list
                , cntpty_final_al_list
                , cntpty_mule_mlex_info_source_list
                , cntpty_mule_mlex_resolution_list
            FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_ACCT_CNTPTY_CR_RNK
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) cntpty_rnk
        ON acct.acct_num = cntpty_rnk.acct_num 
        LEFT JOIN 
        (
            SELECT 
                acct_num 
                , SUM(dly_g10_gmbl_cr_ind) as dly_g10_gmbl_cr_ind_sum
                , br6_dly_clean_cr_thrsh
                , SUM(CASE WHEN br6_dly_passthrough_ind = 1 THEN 1 ELSE 0 END) AS FL_6_N_DAYS_HIT 
                , SUM(CASE WHEN br10_passthrough_ind = 1 THEN 1 ELSE 0 END) AS FL_10_N_DAYS_HIT 
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            GROUP BY 
                acct_num
                ,br6_dly_clean_cr_thrsh
        ) dly_txn 
        ON acct.acct_num = dly_txn.acct_num
        
        LEFT JOIN 
        (
            SELECT 
                acct_num 
                , SUM(dly_small_gmbl_cr_cnt) AS FL_3_SML_GMBL_CR_CNT 
                , COLLECT_SET(sens_gmbl_kywd_list) AS FL_3_GMBL_KW_LIST
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND `dly_g10_gmbl_cr_ind` = 1 
            GROUP BY 
                acct_num
        ) br3 
        ON acct.acct_num = br3.acct_num
        

        LEFT JOIN 
        (
            SELECT 
                acct_num
                , COLLECT_LIST(txn_dt) AS FL_6_T10_HIT_DAYS_LIST
                , COLLECT_LIST(FORMAT_NUMBER(br6_dly_clean_cr_amt, 2) ) AS FL_6_T10_HIT_CLEAN_CR_LIST 
                , COLLECT_LIST(FORMAT_NUMBER(br6_dly_clean_dr_amt, 2) ) AS FL_6_T10_HIT_CLEAN_DR_LIST 
                , COLLECT_LIST(br6_dly_clean_dr_cr_ratio) AS FL_6_T10_HIT_DR_CR_RATIO_LIST
            FROM 
            (
                SELECT 
                    acct_num
                    , txn_dt
                    , br6_dly_passthrough_ind
                    , br6_dly_clean_cr_amt
                    , br6_dly_clean_dr_amt
                    , ROUND(br6_dly_clean_dr_cr_ratio, 2) AS br6_dly_clean_dr_cr_ratio
                    , ROW_NUMBER() OVER(PARTITION BY ACCT_NUM ORDER BY br6_dly_clean_cr_amt DESC) AS rnk
                FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM 
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                AND br6_dly_passthrough_ind = 1 
            ) passthrough_rnk
            WHERE rnk<=10
            GROUP BY acct_num
        ) br6_rnk 
        ON acct.acct_num = br6_rnk.acct_num
        
        LEFT JOIN 
        (
            SELECT 
                acct_num 
                , fl_9_mo_cash_dep_thrsh
                , COLLECT_LIST(FORMAT_NUMBER(mo_cash_dep_amt, 2) ) AS FL_9_HIT_CASH_DEP_AMT_LIST 
                , COLLECT_LIST(rview_mo) AS FL_9_HIT_MONTHS_LIST 
            FROM dataiku_db.AAR_ENTITIES_ENT_MO_REV_ACCT_MTRC 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND mo_cash_dep_amt > fl_9_mo_cash_dep_thrsh
            GROUP BY 
                acct_num
                , fl_9_mo_cash_dep_thrsh
        ) br9_list
        ON acct.acct_num = br9_list.acct_num 

        LEFT JOIN 
        (
            SELECT 
                acct_num
                , COLLECT_LIST(txn_dt) AS FL_10_T10_HIT_DAYS_LIST
                , COLLECT_LIST(FORMAT_NUMBER(br10_dly_clean_cr_amt, 2) ) AS FL_10_T10_HIT_CLEAN_CR_LIST  
                , COLLECT_LIST(FORMAT_NUMBER(br10_dly_clean_dr_amt, 2) ) AS FL_10_T10_HIT_CLEAN_DR_LIST  
                , COLLECT_LIST(br10_dly_clean_dr_cr_ratio) AS FL_10_T10_HIT_DR_CR_RATIO_LIST
            FROM 
            (
                SELECT 
                    acct_num
                    , txn_dt
                    , br10_passthrough_ind
                    , br10_dly_clean_cr_amt
                    , br10_dly_clean_dr_amt
                    , ROUND(br10_dly_clean_dr_cr_ratio,2) AS br10_dly_clean_dr_cr_ratio
                    , ROW_NUMBER() OVER(PARTITION BY ACCT_NUM ORDER BY br10_dly_clean_cr_amt DESC) AS rnk
                FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM 
                WHERE year = '${pipeline_run_year}'
                    AND month = '${pipeline_run_month}'
                    AND day = '${pipeline_run_day}'
                    AND br10_passthrough_ind = 1 
            ) passthrough_rnk
            WHERE rnk<=10
            GROUP BY acct_num
        ) br10_rnk 
        ON acct.acct_num = br10_rnk.acct_num
        

        LEFT JOIN 
        (
            SELECT 
                acct_num
                , cr_lmt_amt
                , curr_bal_amt
                , `bal_cr_lmt_reduc_pct` as BAL_CR_LMT_RATIO_PCT
                , FL_OOS_SUSPC_LN_HP as FL_OOS_SUSPC_LN_HP_YES
                , CASE 
                   WHEN FL_OOS_SUSPC_LN_HP = 0 
                       THEN 1 
                   WHEN FL_OOS_SUSPC_LN_HP = 1
                       THEN 0 
                ELSE NULL 
                END AS FL_OOS_SUSPC_LN_HP_NO
            FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_LN_HP_ASES 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) loan
        ON acct.acct_num = loan.acct_num
        LEFT JOIN  
        (
            SELECT 
                distinct ucif
                , gcif 
            FROM 
            (
                SELECT 
                    ucif
                    , gcif
                    , CASE WHEN count(distinct rview_mo) >= 4 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD
                FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_CC_ASES
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                AND fl_oos_suspc_cc_mo_ind = 1 
                GROUP BY 
                    ucif 
                    , gcif 

                UNION ALL 

                SELECT 
                    ucif
                    , gcif
                    , CASE WHEN count(distinct rview_mo) >= 4 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD
                FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_CC_ASES
                WHERE year = '${pipeline_run_year}'
                    AND month = '${pipeline_run_month}'
                    AND day = '${pipeline_run_day}'
                    AND fl_oos_suspc_charge_mo_ind = 1 
                GROUP BY 
                    ucif 
                    , gcif 
            ) cards_union
            WHERE FL_OOS_SUSPC_CR_CH_CRD = 1 
        ) cards 
        ON acct.gcif = cards.gcif
    ) lvl1


    LEFT JOIN
    (
        SELECT 
            br8_lvl1.acct_num 
            , FL_8_NEW_INCORP_IND
            , FL_8_NEW_ACCT_IND
            , FL_8_NEW_ACCT_30D_END_DT
            , SUM(br8_dly_clean_cr_amt) AS FL_8_30D_CLEAN_CR_AMT
        FROM 
        (
            SELECT 
                acct_num 
                , INC_DT
                , acct_opnd_dt
                , CASE 
                  WHEN cust.INC_DT>= cust.txn_strt_dt
                    THEN 1 
                  ELSE 0 
                END AS FL_8_NEW_INCORP_IND
                , CASE 
                  WHEN acct.acct_opnd_dt >=cust.txn_strt_dt
                    THEN 1 
                  ELSE 0 
                END AS FL_8_NEW_ACCT_IND
                , CASE 
                  WHEN cust.INC_DT>= cust.txn_strt_dt 
                  AND acct.acct_opnd_dt >=cust.txn_strt_dt
                    THEN DATE_ADD(acct.acct_opnd_dt, 30)
                  ELSE NULL -- NOT APPLICABLE
                END AS FL_8_NEW_ACCT_30D_END_DT
            FROM 
            (
                SELECT 
                    acct_num
                    , ucif
                    , acct_opnd_dt
                FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            ) acct 
            LEFT JOIN 
            (
                SELECT 
                    ucif 
                    , txn_strt_dt
                    , AST 
                    , LEGAL_STRC
                    , ORG_SIZE
                    ,  PAIDUP_CAP
                    , INC_DT
                    , SNGL_CP_IND
                FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            ) cust 
            ON acct.ucif = cust.ucif 
        ) br8_lvl1
        LEFT JOIN
        (
            SELECT 
                acct_num 
                , txn_dt 
                , br8_dly_clean_cr_amt
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) 30d_txn_sum 
        ON br8_lvl1.acct_num = 30d_txn_sum.acct_num
        AND 30d_txn_sum.txn_dt <= br8_lvl1.FL_8_NEW_ACCT_30D_END_DT 
        AND br8_lvl1.FL_8_NEW_ACCT_IND = 1 
        AND br8_lvl1.FL_8_NEW_INCORP_IND = 1 
        GROUP BY 
            br8_lvl1.acct_num 
            , FL_8_NEW_INCORP_IND
            , FL_8_NEW_ACCT_IND
            , FL_8_NEW_ACCT_30D_END_DT
    ) br8_sum
    ON lvl1.acct_num = br8_sum.acct_num
) final_table 
;
