SELECT 
    cust.wrkf_id
    , CUST.UCIF 
    , cust.GCIF 
    , cust.NM
    , cust.INC_DT
    , cust.LEGAL_STRC
    , cust.IDSTRY_DESC
    , cust.aST
    , cust.PAIDUP_CAP
    , cust.NOB
    , cust.RVIEW_PRD
    , tot_yrly_cr_amt
FROM 
(
    SELECT 
        wrkf_id
        , UCIF 
        , GCIF
        , NM
        , INC_DT 
        , `LEGAL_STRC` 
        , `IDSTRY_DESC` 
        , AST
        , PAIDUP_CAP 
        , NOB
        , `RVIEW_PRD`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}' 
) CUST
LEFT JOIN 
(
    SELECT 
        UCIF 
        , gcif 
        , FORMAT_NUMBER(tot_yrly_cr_amt,2) AS tot_yrly_cr_amt
    FROM `dataiku_db`.`aar_entities_ent_yr_rev_cust_mtrc`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}' 
) CUST_RISK 
ON CUST.gcif = CUST_RISK.gcif  ;
