SELECT 
  gcif 
  , ucif 
  , wrkf_id 
  , acct_num 
  , prod_hldng_type

  , CASE 
      WHEN ARRAY_CONTAINS(COLLECT_SET(comment_tag), '[CASA - RED FLAG]')
      OR  ARRAY_CONTAINS(COLLECT_SET(comment_tag), '[NON CASA - REQUIRE FURTHER REVIEW]')
        THEN 
        CONCAT
          (
            acct_num
            , ':'
            , '\n'
      
            , CONCAT_WS
            (
              '\n\n'
      
             , COLLECT_LIST 
              (
                CASE 
                  WHEN comment_tag in ('[CASA - RED FLAG]', '[NON CASA - REQUIRE FURTHER REVIEW]')
                    THEN section_text
                  ELSE NULL 
                END
              )
            ) 
          ) 
        
      ELSE NULL 
    END AS flag_writeup
  
  
  , CONCAT
    (
      acct_num
      , ':'
      , '\n'

      , CONCAT_WS
      (
        '\n\n'

       , COLLECT_LIST (section_text)
       )
    ) 
  AS acct_comment_block
  
  
  
FROM
(
  SELECT 
        gcif 
      , ucif 
      , wrkf_id 
      , acct_num 
      , prod_hldng_type
      , comment_tag
      , section_text
  FROM dataiku_db.AAR_ENTITIES_ENT_RULE_PIECE a 
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a 

GROUP BY 
  gcif 
  , ucif 
  , wrkf_id 
  , acct_num 
  , prod_hldng_type
;
