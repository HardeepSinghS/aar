SELECT 
  *
  , CASE 
    WHEN (YRLY_CNTPTY_DR_CNT > 150 OR YRLY_CNTPTY_CR_CNT > 150) 
    AND TRIM(`CNTPTY_FINAL_AL`) != 'NA' 
      THEN 1 
    WHEN YRLY_CNTPTY_CR_AMT > 25000 
    AND CNTPTY_MULE_MLEX_INFO_SOURCE in ('MULE', 'MLEX') 
    AND CNTPTY_MULE_MLEX_RESOLUTION = 'TH'
    AND TRIM(`CNTPTY_FINAL_AL`) != 'NA' 
      THEN 1 
    ELSE 0 
  END AS FL_2_SUSPC_CNTPTY
FROM 
(
  SELECT 
    cal_dt
    , gcif 
    , ucif 
    , wrkf_id  
    , cntpty 
    , SUM(YRLY_CNTPTY_DR_AMT) AS YRLY_CNTPTY_DR_AMT
    , SUM(YRLY_CNTPTY_DR_CNT) AS YRLY_CNTPTY_DR_CNT
    , SUM(YRLY_CNTPTY_CR_AMT) AS YRLY_CNTPTY_CR_AMT
    , SUM(YRLY_CNTPTY_CR_CNT) AS YRLY_CNTPTY_CR_CNT
    , n_cntpty_nm_match
    , CNTPTY_CUST_NM_MATCH_IND
    , cntpty_ucif 
    , CNTPTY_GCIF
    , `CNTPTY_IDSTRY_DESC`
    , `CNTPTY_FINAL_AL`
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
  FROM 
  (
    SELECT 
       cal_dt
        , gcif 
        , ucif 
        , wrkf_id  
        , cntpty 
        , SUM(YRLY_CNTPTY_DR_AMT) AS YRLY_CNTPTY_DR_AMT
        , SUM(YRLY_CNTPTY_DR_CNT) AS YRLY_CNTPTY_DR_CNT
        , SUM(YRLY_CNTPTY_CR_AMT) AS YRLY_CNTPTY_CR_AMT
        , SUM(YRLY_CNTPTY_CR_CNT) AS YRLY_CNTPTY_CR_CNT
        , n_cntpty_nm_match
        , CNTPTY_CUST_NM_MATCH_IND
        , cntpty_ucif 
        , CNTPTY_GCIF
        , `CNTPTY_IDSTRY_DESC`
        , `CNTPTY_FINAL_AL`
        , CNTPTY_MULE_MLEX_INFO_SOURCE
        , CNTPTY_MULE_MLEX_RESOLUTION
    FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CNTPTY_TXN_SUM 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) txn_cntpty
  GROUP BY 
    cal_dt 
    , gcif 
    , ucif 
    , wrkf_id  
    , cntpty 
    , n_cntpty_nm_match
    , CNTPTY_CUST_NM_MATCH_IND
    , cntpty_ucif 
    , CNTPTY_GCIF
    , `CNTPTY_IDSTRY_DESC`
    , `CNTPTY_FINAL_AL`
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
) sub ;
