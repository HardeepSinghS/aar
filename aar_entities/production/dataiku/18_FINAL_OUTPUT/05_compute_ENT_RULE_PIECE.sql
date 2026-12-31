SELECT  
  gcif
  , ucif 
  , wrkf_id 
  , acct_num 
  , comment_tag
  , tag_priority 
  , prod_hldng_type
  , CONCAT 
    ( comment_tag, '\n- ',
      REGEXP_REPLACE
      (
          CONCAT_WS
          (
              '\n- ',
  
              SORT_ARRAY
              (
                  COLLECT_LIST
                  (
                      CONCAT
                      (
                          LPAD
                          (
                              CAST(rule_piece.tag_priority AS STRING),
                              5,
                              '0'
                          ),
                          '#@#',
                          rule_piece.piece_text
                      )
                  )
              )
          ),
  
          '(^|\n- )[0-9]{5}#@#',
          '$1'
      ) 
    ) 
    AS section_text
FROM 
(
  SELECT 
        gcif
      , ucif 
      , wrkf_id 
      , acct_num 
      , comment_tag 
      , tag_priority 
      , prod_hldng_type
      , piece_text
  FROM dataiku_db.AAR_ENTITIES_ENT_GENERATED_RULE a 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) rule_piece
GROUP BY 
  gcif
  , ucif 
  , wrkf_id 
  , acct_num 
  , comment_tag 
  , tag_priority 
  , prod_hldng_type
;
