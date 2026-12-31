SELECT 
  *
  , COALESCE(FL_1_ABNML_DEP, 0) 
      + COALESCE(FL_2_SUSPC_CNTPTY, 0) 
      + COALESCE(FL_2_SUSPC_CNTPTY_CUSTLVL, 0) 
      + COALESCE(FL_3_ILGL_GMBL, 0)
      + COALESCE(FL_4_OUTDATED_INFO, 0)
      + COALESCE(FL_5_ABNML_FRGN_DEP, 0)
      + COALESCE(FL_6_PASSTHROUGH_LOW_ADB, 0)
      + COALESCE(FL_7_SNGL_CP_ABNML_DEP_WDRW, 0)
      + COALESCE(FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL, 0)
      + COALESCE(FL_8_NEW_INC_ABNML_DEP, 0)
      + COALESCE(FL_9_ABNML_CASH_DEP, 0)
      + COALESCE(FL_10_PASSTHROUGH_CASH_WDRW, 0)
  AS n_casa_rf
  , COALESCE(FL_OOS_FD, 0)
      + COALESCE(FL_OOS_SUSPC_LN_HP, 0)
      + COALESCE(FL_OOS_SUSPC_CC, 0)
  AS n_non_casa_rf
  , CASE 
      WHEN n_casa_accts = n_casa_whitelist_accts
      AND FL_2_SUSPC_CNTPTY_CUSTLVL = 0
      AND FL_3_ILGL_GMBL_CUSTLVL = 0
      AND FL_4_OUTDATED_INFO = 0 
      AND FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL = 0
        THEN 1 
      ELSE 0 
    END AS FINAL_CASA_WHITELIST_IND 
FROM  
(
SELECT 
    cust_prfl.cal_dt
    , cust_prfl.GCIF
    , cust_prfl.UCIF
    , cust_prfl.WRKF_ID
    , cust_prfl.CUST_ID
    , cust_prfl.RVIEW_PRD
    , cust_prfl.txn_strt_dt
    , cust_prfl.txn_end_dt
    , cust_prfl.INC_DT
    , ROUND(cust_prfl.AST, 2) AS AST
    , CASE
        WHEN SIZE(PROD_HLDNG_TYPE) = 0
             OR CONCAT_WS(' and ', SORT_ARRAY(PROD_HLDNG_TYPE)) = ''
        THEN 'No product holding'
        ELSE CONCAT_WS(' and ', SORT_ARRAY(PROD_HLDNG_TYPE))
     END AS PROD_HLDNG
    , cust_prfl.NM
    , cust_prfl.`LEGAL_STRC`
    , cust_prfl.`IDSTRY_DESC`
    , COALESCE(n_accts, 0) AS n_accts
    , COALESCE(n_casa_accts, 0) AS n_casa_accts
    , COALESCE(n_non_casa_accts, 0) AS n_non_casa_accts
    , COALESCE(n_other_accts, 0) AS n_other_accts
    , COALESCE(n_casa_whitelist_accts, 0) AS n_casa_whitelist_accts
    , ROUND(tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt
        
    , COALESCE(FL_1_ABNML_DEP, 0) AS FL_1_ABNML_DEP
    , COALESCE(FL_2_SUSPC_CNTPTY, 0) AS FL_2_SUSPC_CNTPTY
    , CASE WHEN sus_cntpty_custlvl.FL_2_SUSPC_CNTPTY_LIST is not null THEN 1 ELSE 0 END AS FL_2_SUSPC_CNTPTY_CUSTLVL
    , FL_2_SUSPC_CNTPTY_LIST
    , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
    , FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
    , FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
    , FL_3_ILLEGAL_GMBL AS FL_3_ILGL_GMBL
    , CASE WHEN br3_custlvl.ucif is not null THEN 1 ELSE 0 END AS FL_3_ILGL_GMBL_CUSTLVL
    , br3_custlvl.FL_3_SML_GMBL_CR_CNT
    , br3_custlvl.FL_3_GMBL_KW_LIST
    , COALESCE(cust_prfl.FL_4_OUTDATED_INFO, 0) AS FL_4_OUTDATED_INFO
    , cust_prfl.sts AS FL_4_STS
    , cust_prfl.`EXP_DT` AS FL_4_EXP_DT
    , COALESCE(FL_5_ABNML_FRGN_DEP, 0) AS FL_5_ABNML_FRGN_DEP
    , COALESCE(FL_6_PASSTHROUGH_LOWADB, 0) AS FL_6_PASSTHROUGH_LOW_ADB
    , COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW, 0) AS FL_7_SNGL_CP_ABNML_DEP_WDRW
    , COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL, 0 ) AS FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL
    , ROUND(FL_7_YRLY_CLEAN_CR_AMT, 2) AS FL_7_YRLY_CLEAN_CR_AMT
    , ROUND(FL_7_YRLY_DR_AMT , 2) AS FL_7_YRLY_DR_AMT

    , COALESCE(FL_8_NEW_INCORP_ABNML_DEP, 0) AS FL_8_NEW_INC_ABNML_DEP
    , COALESCE(FL_9_ABNML_CASH_DEP, 0) AS FL_9_ABNML_CASH_DEP
    , COALESCE(FL_10_PASSTHROUGH_CASH_WDRW, 0) AS FL_10_PASSTHROUGH_CASH_WDRW
    
    , COALESCE(FL_WHITELST_1_NO_TXN, 0) AS FL_WHITELST_1_NO_TXN
    , COALESCE(FL_WHITELST_2_MIN_TXN, 0) AS FL_WHITELST_2_MIN_TXN
    , COALESCE(FL_WHITELST_3_BANK_INIT_TXN_ONLY, 0) AS FL_WHITELST_3_BANK_INIT_TXN_ONLY
    -- , COALESCE(FL_WHITELST_4_CNSTY, 0) AS FL_WHITELST_4_CNSTY
    
    , COALESCE(FL_OOS_FD, 0) AS FL_OOS_FD
    , COALESCE(FL_OOS_SUSPC_LN_HP, 0) AS FL_OOS_SUSPC_LN_HP
    , COALESCE(FL_OOS_SUSPC_CR_CH_CRD, 0) AS FL_OOS_SUSPC_CC
    
  FROM
  (
    SELECT 
      CAL_DT
      , GCIF
      , UCIF
      , WRKF_ID
      , CUST_ID
      , RVIEW_PRD
      , txn_strt_dt
      , txn_end_dt
      , NM
      , legal_strc
      , `IDSTRY_DESC`
      , `INC_DT`
      , `AST`
      , sts 
      , exp_dt
    , CASE 
        WHEN `legal_strc` IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
        AND 
        (
          UPPER(TRIM(sts)) in ('DISSOLVED',  'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED')
          OR COALESCE(datediff(`EXP_DT_UPDT_DT`, `EXP_DT`), 0) > 365
        ) 
          THEN 1 
        ELSE 0 
      END AS FL_4_OUTDATED_INFO
    FROM dataiku_db.AAR_ENTITIES_CUST_PRFL_DLY_SNAP 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) cust_prfl

  
  LEFT JOIN 
  (
    SELECT 
       GCIF
      , UCIF
      , COUNT(acct_num) as n_accts
      , SUM(CASE WHEN  prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) AS n_casa_accts
      , SUM(CASE WHEN prod_hldng_type = 'Non CASA' THEN 1 ELSE 0 END) AS n_non_casa_accts
      , SUM(CASE WHEN prod_hldng_type = 'Other products' THEN 1 ELSE 0 END) AS n_other_accts
      , collect_set(PROD_HLDNG_TYPE) AS PROD_HLDNG_TYPE
      , CASE WHEN SUM( COALESCE(FL_BUSN_RULE_ACCT_1_YES, 0) )>=1 THEN 1 ELSE 0 END AS FL_1_ABNML_DEP
      , CASE WHEN SUM( COALESCE(FL_BUSN_RULE_ACCT_2_YES, 0) ) >=1 THEN 1 ELSE 0 END AS FL_2_SUSPC_CNTPTY
      , CASE WHEN SUM( COALESCE(FL_BUSN_RULE_ACCT_3_YES, 0) ) >=1 THEN 1 ELSE 0 END AS FL_3_ILLEGAL_GMBL
      , CASE WHEN ( SUM( COALESCE(fl_busn_rule_acct_5_profit_yes, 0) ) >=1 OR SUM( COALESCE(fl_busn_rule_acct_5_nonprofit_yes, 0) ) >=1 ) THEN 1 ELSE 0 END AS FL_5_ABNML_FRGN_DEP
      , CASE WHEN SUM( COALESCE(fl_busn_rule_acct_6_yes, 0) ) >=1 THEN 1 ELSE 0 END AS FL_6_PASSTHROUGH_LOWADB
      , CASE WHEN SUM( COALESCE(fl_busn_rule_acct_7_yes, 0) ) >=1 THEN 1 ELSE 0 END AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW
      , CASE WHEN SUM( COALESCE(fl_busn_rule_acct_8_yes, 0) )>=1 THEN 1 ELSE 0 END AS FL_8_NEW_INCORP_ABNML_DEP
      , CASE WHEN SUM(COALESCE(fl_busn_rule_acct_9_yes, 0)) >=1 THEN 1 ELSE 0 END AS FL_9_ABNML_CASH_DEP
      , CASE WHEN SUM(COALESCE(fl_busn_rule_acct_10_yes, 0)) >=1 THEN 1 ELSE 0 END AS FL_10_PASSTHROUGH_CASH_WDRW
      , CASE WHEN SUM( COALESCE(FL_OOS_SUSPC_FD_YES , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_FD
      , CASE WHEN SUM( COALESCE(FL_OOS_SUSPC_LN_HP_YES , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_LN_HP
      , CASE WHEN SUM( COALESCE(fl_oos_suspc_cc_yes , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD
      
      , CASE WHEN SUM( COALESCE(fl_whitelst_1_no_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_1_NO_TXN

      , CASE WHEN SUM( COALESCE(fl_whitelst_1_no_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS fl_whitelst_1_no_txn_acct
      , CASE WHEN SUM( COALESCE(fl_whitelst_2_min_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_2_MIN_TXN
      , CASE WHEN SUM( COALESCE(fl_whitelst_3_bank_init_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_3_BANK_INIT_TXN_ONLY
      -- , CASE WHEN SUM( COALESCE(FL_WHITELST_4_CNSTY_ACCT, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_4_CNSTY

      , SUM(COALESCE(FL_FINAL_WHITELIST_ACCT, 0) ) as n_casa_whitelist_accts
  
    FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    GROUP BY 
      gcif 
      , ucif 
  ) acct_risk 
  ON cust_prfl.gcif = acct_risk.gcif 
  
  LEFT JOIN 
  (
    SELECT 
      gcif 
      , ucif
      , cntpty_list AS FL_2_SUSPC_CNTPTY_LIST
      , cntpty_dr_cnt_list AS FL_2_SUSPC_CNTPTY_DR_CNT_LIST
      , cntpty_dr_amt_list AS FL_2_SUSPC_CNTPTY_DR_AMT_LIST
      , cntpty_cr_cnt_list AS FL_2_SUSPC_CNTPTY_CR_CNT_LIST
      , cntpty_cr_amt_list AS FL_2_SUSPC_CNTPTY_CR_AMT_LIST
      , cntpty_final_al_list aS FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
      , cntpty_mule_mlex_info_source_list AS FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
      , cntpty_mule_mlex_resolution_list AS FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
    FROM `dataiku_db`.`aar_entities_ent_yr_rev_cust_cntpty_cr_rnk`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) sus_cntpty_custlvl
  ON cust_prfl.gcif = sus_cntpty_custlvl.gcif 
  LEFT JOIN 
  (
    SELECT 
      ucif
      , gcif
      , SUM(`dly_small_gmbl_cr_cnt`) AS FL_3_SML_GMBL_CR_CNT
      , COLLECT_SET(sens_gmbl_kywd_list) AS FL_3_GMBL_KW_LIST

    FROM dataiku_db.AAR_ENTITIES_ENT_DLY_CUST_TXN_SUM
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `dly_g10_gmbl_cr_ind` = 1 
    GROUP BY 
      ucif
      , gcif
  ) br3_custlvl
  ON cust_prfl.gcif = br3_custlvl.gcif
  
  LEFT JOIN
  (
    SELECT 
      ucif
      , gcif 
      , fl_7_yrly_cr_amt AS FL_7_YRLY_CLEAN_CR_AMT
      , tot_yrly_dr_amt AS FL_7_YRLY_DR_AMT 
      , CASE WHEN ( FL_7_YRLY_CR_AMT >= 100000 OR TOT_YRLY_DR_AMT >= 100000 ) THEN 1 ELSE 0 END AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL
    FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CUST_MTRC 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `LEGAL_STRC` = 'PVLT'
    AND COALESCE(`PAIDUP_CAP`, 0) <=100
    AND `txn_end_dt_inc_dt_diff`<=365
    
  
  ) br7_custlevel
  ON cust_prfl.gcif = br7_custlevel.gcif
  
  LEFT JOIN
  (
       SELECT 
          gcif
          , ucif
          , tot_yrly_cr_amt
      FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CUST_MTRC 
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
  ) yrly_txn 
  ON cust_prfl.gcif = yrly_txn.gcif

) a 
;
