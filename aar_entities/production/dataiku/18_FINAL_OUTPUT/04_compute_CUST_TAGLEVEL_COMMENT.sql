SELECT 
  gcif
  , ucif
  , wrkf_id
  , rview_prd
  , prod_hldng
  , CONCAT( '[CASA - CUSTOMER LEVEL RED FLAG]' , '\n- ', CONCAT_WS( '\n- ', COLLECT_LIST(piece_text) )) as section_text

FROM 
(
  SELECT 
     gcif
    , ucif
    , wrkf_id
    , rview_prd
    , prod_hldng
    , comment_tag
    -- , tag_priority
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
      cust_risk.gcif
      , cust_risk.ucif
      , cust_risk.wrkf_id
      , cust_risk.rview_prd
      , cust_risk.prod_hldng
      
      
      , cust_risk_trigger_col.trigger_col_name
      , cust_risk_trigger_col.trigger_col_value
      , wrtup_ref.ID -- for arrangement purpose
      , wrtup_ref.TRIGR_COL
      , wrtup_ref.TRIGR_VAL
      , wrtup_ref.STS
      , wrtup_ref.PARAM_NM
      , wrtup_ref.FL
      , wrtup_ref.SCRP 
      
      , cust_risk_param_col.param_name 
      , cust_risk_param_col.param_value 
      
      , CASE 
          
          WHEN CAT = 'BR' 
          AND sts = 'flagged' 
            THEN '[CASA - CUSTOMER LEVEL RED FLAG]'
        END AS comment_tag
        
      , CASE
    			WHEN wrtup_ref.param_nm IS NULL
    				 OR TRIM(wrtup_ref.param_nm) = ''
    				 OR wrtup_ref.scrp NOT LIKE '%<<%'
    				  THEN wrtup_ref.scrp
    			ELSE 
    			  REGEXP_REPLACE
      			(
      				wrtup_ref.scrp,
      				CONCAT('<<', wrtup_ref.param_nm, '>>'),
      				CASE
      					WHEN cust_risk_param_col.param_value IS NULL
      						 OR TRIM(cust_risk_param_col.param_value) = ''
      						THEN ''
      					ELSE CAST(cust_risk_param_col.param_value AS STRING)
      				END
      			)
    		END AS generated_script
    FROM 
    (
      SELECT 
            gcif
          , ucif
          , wrkf_id
          , rview_prd
          , prod_hldng
      FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
    
    ) cust_risk
    -- INNER JOIN Keep rows with comment only 
    LEFT JOIN 
    (
      SELECT 
          cal_dt
          , gcif
          , ucif 
          , wrkf_id
          , trigger_col_name
          , trigger_col_value
      FROM 
      (
        SELECT 
          cal_dt
          , gcif
          , ucif 
          , wrkf_id
          , FL_2_SUSPC_CNTPTY_CUSTLVL
          , FL_3_ILGL_GMBL_CUSTLVL
          , FL_4_OUTDATED_INFO
          , FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL
          , fl_oos_suspc_cc
          
        FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL a 
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
      ) a 
      LATERAL VIEW STACK
      (
          5
          , 'FL_2_SUSPC_CNTPTY_CUSTLVL', CAST(FL_2_SUSPC_CNTPTY_CUSTLVL as string)
          , 'FL_3_ILGL_GMBL_CUSTLVL', CAST(FL_3_ILGL_GMBL_CUSTLVL as string)
          , 'FL_4_OUTDATED_INFO', CAST(COALESCE(FL_4_OUTDATED_INFO, 0) AS STRING)
          
          
          , 'FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL', CAST(FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL as string)
          , 'fl_oos_suspc_cc', CAST(fl_oos_suspc_cc as string)
      
      ) s AS trigger_col_name, trigger_col_value
    
    ) cust_risk_trigger_col
    ON cust_risk.gcif = cust_risk_trigger_col.gcif 
    INNER JOIN 
    (
      SELECT 
            ID -- for arrangement purpose
          , TRIGR_COL
          , TRIGR_VAL
          , STS
          , PARAM_NM
          , FL
          , SCRP 
          , cat
           
      FROM dataiku_db.AAR_ENTITIES_WRTUP_REF_COPY wrtup_ref
      WHERE TRIM(GRNLT) = 'CUST'
    ) wrtup_ref
    ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(cust_risk_trigger_col.trigger_col_name))
    AND CAST(wrtup_ref.TRIGR_VAL AS STRING) = cust_risk_trigger_col.trigger_col_value
    
    LEFT JOIN 
    (
      SELECT 
        cal_dt
        , gcif
        , ucif 
        , wrkf_id
        , param_name
        , param_value
      FROM 
      (
        SELECT 
              cal_dt
            , gcif
            , ucif 
            , wrkf_id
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
            , FL_4_STS
            , FL_4_EXP_DT
            , FL_7_YRLY_CLEAN_CR_AMT
            , FL_7_YRLY_DR_AMT
        FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL a 
          WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
      ) a 
      LATERAL VIEW STACK
      (
        14
        , 'FL_2_SUSPC_CNTPTY_LIST' , CAST(FL_2_SUSPC_CNTPTY_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_DR_CNT_LIST' , cAST(FL_2_SUSPC_CNTPTY_DR_CNT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_DR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_DR_AMT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_CR_CNT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_CNT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_CR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_AMT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST' , CAST(FL_2_SUSPC_CNTPTY_FINAL_AL_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST' , CAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST' , CAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST AS STRING)
        
        , 'FL_3_SML_GMBL_CR_CNT' , CAST(FL_3_SML_GMBL_CR_CNT AS STRING)
        , 'FL_3_GMBL_KW_LIST' , CAST(FL_3_GMBL_KW_LIST AS STRING)
        
        , 'FL_4_STS' , CAST(FL_4_STS AS STRING)
        , 'FL_4_EXP_DT' , CAST(FL_4_EXP_DT AS STRING)
  
        , 'FL_7_YRLY_CLEAN_CR_AMT' , CAST(FL_7_YRLY_CLEAN_CR_AMT AS STRING)
        , 'FL_7_YRLY_DR_AMT ' , CAST(FL_7_YRLY_DR_AMT  AS STRING)      
        
      )s AS param_name, param_value
    
    ) cust_risk_param_col 
    ON cust_risk_param_col.gcif = cust_risk.gcif 
    AND wrtup_ref.param_nm = cust_risk_param_col.param_name
    
    
    WHERE wrtup_ref.`scrp` IS NOT NULL
      AND TRIM(wrtup_ref.`scrp`) <> ''
      AND wrtup_ref.`cat` IN ('DM', 'BR', 'WL', 'OOS')
  
  ) generated_rule 
  
  
  
  GROUP BY 
    gcif
    , ucif
    , wrkf_id
    , rview_prd
    , prod_hldng
    , comment_tag
    , TRIGR_COL
) piece_text
GROUP BY 
  gcif
  , ucif
  , wrkf_id
  , rview_prd
  , prod_hldng

;
