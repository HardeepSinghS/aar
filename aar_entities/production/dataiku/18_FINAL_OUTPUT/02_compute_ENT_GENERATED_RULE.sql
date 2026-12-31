SELECT 
   gcif
  , ucif
  , wrkf_id
  , acct_num 
  , rview_prd
  , prod_level4_desc
  , prod_level5_desc
  , prod_hldng_type
  , comment_tag
  , tag_priority
  , TRIGR_COL
  
  , REGEXP_REPLACE
    (
      CONCAT_WS
      (
        ' '
        , SORT_ARRAY
          (
            COLLECT_LIST
            (
              TRIM
              (
                CONCAT
                (
                  LPAD
                  (
                    CAST(id AS STRING), 5, 0
                  ), '#@#', TRIM(generated_script)
                ) 
              )
            )
          )
      ) 
    , '(^| )[0-9]{5}#@#', '$1') as piece_text
  
  -- , CONCAT_WS(' ', TRANSFORM( SORT_ARRAY( COLLECT_LIST(NAMED_STRUCT('id', id, 'generated_script',generated_script) ) ), x ->x.generated_script) ) as piece_text_mod

FROM 
(
  SELECT 
    acct_risk.gcif
    , acct_risk.ucif
    , acct_risk.wrkf_id
    , acct_risk.acct_num 
    , acct_risk.rview_prd
    , acct_risk.prod_level4_desc
    , acct_risk.prod_level5_desc
    , acct_risk.prod_hldng_type
    
    
    , acct_risk_trigger_col.trigger_col_name
    , acct_risk_trigger_col.trigger_col_value
    , wrtup_ref.ID -- for arrangement purpose
    , wrtup_ref.TRIGR_COL
    , wrtup_ref.TRIGR_VAL
    , wrtup_ref.STS
    , wrtup_ref.PARAM_NM
    , wrtup_ref.FL
    , wrtup_ref.SCRP 
    
    , acct_risk_param_col.param_name 
    , acct_risk_param_col.param_value 
    
    , CASE
    		WHEN wrtup_ref.cat = 'WL'
    			 AND wrtup_ref.sts = 'flagged'
    			THEN 1
    		
    		WHEN  wrtup_ref.cat  = 'DM'
    			THEN 2
    
    		WHEN wrtup_ref.sts = 'flagged'
    			THEN 3
    
    		WHEN wrtup_ref.sts = 'neutral'
    			THEN 4
    
    		ELSE 9
    	END AS tag_priority
    , CASE 
        WHEN CAT = 'WL' 
        AND sts = 'flagged' 
          THEN '[CASA - WHITELIST]' 
        
        WHEN CAT = 'BR' 
        AND sts = 'flagged' 
          THEN '[CASA - RED FLAG]'
        
        WHEN CAT = 'BR'
        AND sts= 'neutral' 
          THEN '[CASA - NORMAL]'
          
        WHEN CAT = 'OOS' 
        AND sts = 'flagged'
          THEN '[NON CASA - REQUIRE FURTHER REVIEW]'
          
        WHEN CAT = 'OOS' 
        AND sts = 'neutral'
          THEN '[NON CASA - Normal]'
      END AS comment_tag
      
    , CASE
  			WHEN wrtup_ref.param_nm IS NULL
  				 OR TRIM(wrtup_ref.param_nm) = ''
  				 OR wrtup_ref.scrp NOT LIKE '%<<%'
  				THEN wrtup_ref.scrp
  			ELSE REGEXP_REPLACE
  			(
  				wrtup_ref.scrp,
  				CONCAT('<<', wrtup_ref.param_nm, '>>'),
  				CASE
  					WHEN acct_risk_param_col.param_value IS NULL
  						 OR TRIM(acct_risk_param_col.param_value) = ''
  						THEN ''
  					ELSE CAST(acct_risk_param_col.param_value AS STRING)
  				END
  			)
  		END AS generated_script
          
          
  
  FROM 
  (
    SELECT 
          gcif
        , ucif
        , wrkf_id
        , acct_num 
        , rview_prd
        , prod_level4_desc
        , prod_level5_desc
        , prod_hldng_type
    FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
  
  ) acct_risk
  -- INNER JOIN Keep rows with comment only 
  LEFT JOIN 
  (
        SELECT 
        cal_dt
        , gcif
        , ucif 
        , acct_num
        , wrkf_id
        , trigger_col_name
        , trigger_col_value
        FROM 
        (
          SELECT 
             cal_dt
            , gcif
            , ucif 
            , acct_num
            , wrkf_id
            , fl_busn_rule_acct_1_yes
            , fl_busn_rule_acct_1_no
            , fl_busn_rule_acct_2_yes
            , fl_busn_rule_acct_2_no
            , fl_busn_rule_acct_3_yes
            , fl_busn_rule_acct_3_no
            , fl_busn_rule_acct_5_profit_yes
            , fl_busn_rule_acct_5_nonprofit_yes
            , fl_busn_rule_acct_5_no
            , fl_busn_rule_acct_6_yes
            , fl_busn_rule_acct_6_no
            , fl_busn_rule_acct_7_yes
            , fl_busn_rule_acct_7_no
            , fl_busn_rule_acct_8_yes
            , fl_busn_rule_acct_8_no
            , fl_busn_rule_acct_9_yes
            , fl_busn_rule_acct_9_no
            , fl_busn_rule_acct_10_yes
            , fl_busn_rule_acct_10_no
            , fl_oos_suspc_fd_yes
            , FL_OOS_SUSPC_LN_HP_YES
            , FL_OOS_SUSPC_LN_HP_NO
            , FL_OOS_SUSPC_CC_YES
            , FL_OOS_SUSPC_CC_NO
            , fl_whitelst_1_no_txn_acct
            , fl_whitelst_2_min_txn_acct
            , fl_whitelst_3_bank_init_txn_acct
          FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) a 
        LATERAL VIEW STACK
        (
            27
            , 'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes as string)
            , 'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no as string)
            -- , 'fl_busn_rule_acct_1_no_ast', CAST(fl_busn_rule_acct_1_no_ast AS STRING)
            -- , 'FL_1_CLEAN_CR_AMT', CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(FL_1_CLEAN_CR_AMT AS INT), 0) ELSE NULL END AS STRING)


            , 'fl_busn_rule_acct_2_yes', CAST(fl_busn_rule_acct_2_yes as string)
            , 'fl_busn_rule_acct_2_no', CAST(fl_busn_rule_acct_2_no as string)

            , 'fl_busn_rule_acct_3_yes', CAST(fl_busn_rule_acct_3_yes as string)
            , 'fl_busn_rule_acct_3_no', CAST(fl_busn_rule_acct_3_no as string)

            , 'fl_busn_rule_acct_5_profit_yes', CAST(fl_busn_rule_acct_5_profit_yes as string)
            , 'fl_busn_rule_acct_5_nonprofit_yes', CAST(fl_busn_rule_acct_5_nonprofit_yes as string)
            , 'fl_busn_rule_acct_5_no', CAST(fl_busn_rule_acct_5_no as string)
            -- , 'fl_busn_rule_acct_5_no_ast', CAST(fl_busn_rule_acct_1_no_ast as string)

            , 'fl_busn_rule_acct_6_yes', CAST(fl_busn_rule_acct_6_yes as string)
            , 'fl_busn_rule_acct_6_no', CAST(fl_busn_rule_acct_6_no as string)

            , 'fl_busn_rule_acct_7_yes', CAST(fl_busn_rule_acct_7_yes as string)
            , 'fl_busn_rule_acct_7_no', CAST(fl_busn_rule_acct_7_no as string)
            -- , 'PAIDUP_CAPITAL',  CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(PAIDUP_CAPITAL AS INT), 0) ELSE NULL END AS STRING)

            , 'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes as string)
            , 'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no as string)
            , 'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes as string)
            , 'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no as string)
            , 'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes as string)

            , 'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no as string)
            , 'fl_oos_suspc_fd_yes', CAST(fl_oos_suspc_fd_yes as string)
            , 'FL_OOS_SUSPC_LN_HP_YES', CAST(FL_OOS_SUSPC_LN_HP_YES as string)
            , 'FL_OOS_SUSPC_LN_HP_NO', CAST(FL_OOS_SUSPC_LN_HP_NO as string)
            , 'FL_OOS_SUSPC_CC_YES', cAST(FL_OOS_SUSPC_CC_YES as string)
            , 'FL_OOS_SUSPC_CC_NO', cAST(FL_OOS_SUSPC_CC_NO as string)

            , 'fl_whitelst_1_no_txn_acct', CAST(fl_whitelst_1_no_txn_acct as string)
            , 'fl_whitelst_2_min_txn_acct', CAST(fl_whitelst_2_min_txn_acct as string)
            , 'fl_whitelst_3_bank_init_txn_acct', CAST(fl_whitelst_3_bank_init_txn_acct as string)
            -- , 'FL_WHITELST_4_CNSTY_ACCT', CAST(FL_WHITELST_4_CNSTY_ACCT as string)

            -- , 'fl_final_whitelist_acct', CAST(fl_final_whitelist_acct as string)
        ) s AS trigger_col_name, trigger_col_value
  
  ) acct_risk_trigger_col
  ON acct_risk.gcif = acct_risk_trigger_col.gcif 
  AND acct_risk.acct_num = acct_risk_trigger_col.acct_num
  INNER JOIN 
  (
      SELECT 
         ID
         , TRIGR_COL
         , TRIGR_VAL
         , STS
         , PARAM_NM
         , FL
         , SCRP
         , CAT
      FROM dataiku_db.AAR_ENTITIES_WRTUP_REF_COPY wrtup_ref
      WHERE TRIM(GRNLT) = 'ACCT'
  ) wrtup_ref
  ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(acct_risk_trigger_col.trigger_col_name))
  AND wrtup_ref.TRIGR_VAL = acct_risk_trigger_col.trigger_col_value
  
  LEFT JOIN 
  (
    SELECT 
      cal_dt
      , gcif
      , ucif 
      , acct_num
      , wrkf_id
      , param_name
      , param_value
    FROM 
    (
      SELECT 
        cal_dt
        , gcif
        , ucif 
        , acct_num
        , wrkf_id
        , FL_1_CLEAN_CR_AMT
        , FL_1_CLEAN_CR_AST_RATIO
        , AST
        , FL_2_SUSPC_CNTPTY_LIST
        , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
        , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
        , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
        , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
        , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
        , FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
        , FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
        , FL_3_SML_GMBL_CR_CNT
        , FL_3_GMBL_KW_LIST
        , FL_5_FGN_CR_AMT
        , LEGAL_STRC
        , FL_6_N_DAYS_HIT
        , FL_6_T10_HIT_DAYS_LIST
        , FL_6_T10_HIT_CLEAN_CR_LIST 
        , FL_6_T10_HIT_CLEAN_DR_LIST
        , FL_6_T10_HIT_DR_CR_RATIO_LIST
        , FL_6_ANL_ADB
        , PAIDUP_CAP
        , FL_7_YRLY_CLEAN_CR_AMT
        , FL_7_YRLY_DR_AMT
        , ACCT_OPND_DT
        , FL_8_30D_CLEAN_CR_AMT
        , FL_9_HIT_CASH_DEP_AMT_LIST
        , FL_9_HIT_MONTHS_LIST
        , FL_9_MO_CASH_DEP_THRSH
        , ORG_SIZE
        , FL_10_N_DAYS_HIT
        , FL_10_T10_HIT_DAYS_LIST
        , FL_10_T10_HIT_CLEAN_CR_LIST
        , FL_10_T10_HIT_CLEAN_DR_LIST
        , FL_10_CASH_WDRW_CNT
        , FL_10_T10_HIT_DR_CR_RATIO_LIST
        , CURR_BAL_AMT
        , FL_OOS_LN_BAL_CR_LMT_REDUC_PCT
        , FL_OOS_LN_CR_LMT

      FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a 
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a 
    LATERAL VIEW STACK
    (
      39
      , 'FL_1_CLEAN_CR_AMT' , CAST(FORMAT_NUMBER(FL_1_CLEAN_CR_AMT, 2) AS STRING)
      , 'FL_1_CLEAN_CR_AST_RATIO' , cAST(FORMAT_NUMBER(FL_1_CLEAN_CR_AST_RATIO,2) AS STRING)
      , 'AST' , CAST(FORMAT_NUMBER(COALESCE(AST, 0),2) AS STRING)     
      , 'FL_2_SUSPC_CNTPTY_LIST' , CAST(FL_2_SUSPC_CNTPTY_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_DR_CNT_LIST' , cAST(FL_2_SUSPC_CNTPTY_DR_CNT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_DR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_DR_AMT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_CR_CNT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_CNT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_CR_AMT_LIST' , cAST(FL_2_SUSPC_CNTPTY_CR_AMT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST' , CAST(FL_2_SUSPC_CNTPTY_FINAL_AL_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST' , cAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST' , CAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST AS STRING) 
      , 'FL_3_SML_GMBL_CR_CNT' , CAST(FL_3_SML_GMBL_CR_CNT AS STRING)
      , 'FL_3_GMBL_KW_LIST' , cAST(FL_3_GMBL_KW_LIST AS STRING)   
      , 'FL_5_FGN_CR_AMT' , CAST(FORMAT_NUMBER(FL_5_FGN_CR_AMT,2) AS STRING)
      , 'LEGAL_STRC' , CAST(LEGAL_STRC AS STRING)
      , 'FL_6_N_DAYS_HIT' , cAST(FL_6_N_DAYS_HIT AS STRING)
      , 'FL_6_T10_HIT_DAYS_LIST' , CAST(FL_6_T10_HIT_DAYS_LIST AS STRING)
      , 'FL_6_T10_HIT_CLEAN_CR_LIST' , cAST(FL_6_T10_HIT_CLEAN_CR_LIST  AS STRING)
      , 'FL_6_T10_HIT_CLEAN_DR_LIST' , CAST(FL_6_T10_HIT_CLEAN_DR_LIST AS STRING)
      , 'FL_6_T10_HIT_DR_CR_RATIO_LIST' , cAST(FL_6_T10_HIT_DR_CR_RATIO_LIST AS STRING)
      , 'FL_6_ANL_ADB' , CAST(FORMAT_NUMBER(FL_6_ANL_ADB,2) AS STRING)  
      , 'PAIDUP_CAP' , cAST(FORMAT_NUMBER(PAIDUP_CAP,2)  AS STRING)
      , 'FL_7_YRLY_CLEAN_CR_AMT' , CAST(FORMAT_NUMBER(FL_7_YRLY_CLEAN_CR_AMT,2) AS STRING)
      , 'FL_7_YRLY_DR_AMT' , CAST(FORMAT_NUMBER(FL_7_YRLY_DR_AMT,2)  AS STRING)
      , 'ACCT_OPND_DT' , cAST(ACCT_OPND_DT  AS STRING)
      , 'FL_8_30D_CLEAN_CR_AMT' , CAST(FORMAT_NUMBER(FL_8_30D_CLEAN_CR_AMT,2) AS STRING)
      , 'FL_9_HIT_CASH_DEP_AMT_LIST' , CAST(FL_9_HIT_CASH_DEP_AMT_LIST  AS STRING)
      , 'FL_9_HIT_MONTHS_LIST' , CAST(FL_9_HIT_MONTHS_LIST  AS STRING)
      , 'FL_9_MO_CASH_DEP_THRSH' , CAST(FORMAT_NUMBER(FL_9_MO_CASH_DEP_THRSH,0)  AS STRING)
      , 'ORG_SIZE' , CAST(ORG_SIZE  AS STRING) 
      , 'FL_10_N_DAYS_HIT' , CAST(FL_10_N_DAYS_HIT  AS STRING)
      , 'FL_10_T10_HIT_DAYS_LIST' , CAST(FL_10_T10_HIT_DAYS_LIST AS STRING)
      , 'FL_10_T10_HIT_CLEAN_CR_LIST' , CAST(FL_10_T10_HIT_CLEAN_CR_LIST AS STRING)
      , 'FL_10_T10_HIT_CLEAN_DR_LIST' , CAST(FL_10_T10_HIT_CLEAN_DR_LIST AS STRING)
      , 'FL_10_T10_HIT_DR_CR_RATIO_LIST' , cAST(FL_10_T10_HIT_DR_CR_RATIO_LIST AS STRING)
      , 'FL_10_CASH_WDRW_CNT' , CAST(FL_10_CASH_WDRW_CNT AS STRING)
      
      , 'CURR_BAL_AMT' , CAST(FORMAT_NUMBER(CURR_BAL_AMT,2) AS STRING)
      , 'FL_OOS_LN_BAL_CR_LMT_REDUC_PCT' , CAST(FORMAT_NUMBER(FL_OOS_LN_BAL_CR_LMT_REDUC_PCT,2) AS STRING)
      , 'FL_OOS_LN_CR_LMT' , cAST(FORMAT_NUMBER(FL_OOS_LN_CR_LMT,2)   AS STRING)
    
      
    )s AS param_name, param_value
  
  ) acct_risk_param_col 
  ON acct_risk_param_col.gcif = acct_risk.gcif 
  AND acct_risk_param_col.acct_num = acct_risk.acct_num
  AND TRIM(UPPER(wrtup_ref.param_nm)) = TRIM(UPPER(acct_risk_param_col.param_name))
  
  
  WHERE wrtup_ref.`scrp` IS NOT NULL
    AND TRIM(wrtup_ref.`scrp`) <> ''
    AND wrtup_ref.`cat` IN ('DM', 'BR', 'WL', 'OOS')

) generated_rule 

GROUP BY 
  gcif
  , ucif
  , wrkf_id
  , acct_num 
  , rview_prd
  , prod_level4_desc
  , prod_level5_desc
  , prod_hldng_type
  , comment_tag
  , TRIGR_COL
  , tag_priority

;
