SELECT 
    gcif
    , ucif
    , MAX(review_date)  AS LAST_RVIEW_DT
    , COLLECT_LIST(review_date)  AS RVIEW_DT_LIST
    , COLLECT_LIST(RAISE_ESTR) AS ESTR_TAGGING_LIST
    , CASE 
         WHEN ARRAY_CONTAINS(COLLECT_LIST(RAISE_ESTR), 'Y')
             THEN 1
         ELSE 0 
      END  AS ESTR_RAISED_IND
FROM 
(
    SELECT 
        *
        , CAST(from_unixtime(unix_timestamp(date_1, 'dd-MMM-yy'), 'yyyy-MM-dd') AS DATE) AS review_date
    FROM `dataiku_db`.`aar_entities_estr_tagging_copy`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}'
) a 

GROUP BY gcif, ucif;
