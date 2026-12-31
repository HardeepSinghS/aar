SELECT
    acct.cal_dt
    , acct.me_dt
    , acct.gcif
    , acct.ucif
    , acct.wrkf_id 
    , acct.cust_id 
    , acct.RVIEW_PRD  
    , acct.nm
    , acct.v_prty_clas
    , acct.TXN_STRT_DT
    , acct.TXN_END_DT
    , acct.`prior_12m_strt_dt`
    , acct.`prior_12m_end_dt`
    

    , acct.acct_id
    , acct.acct_num
    , acct.acct_type
    , acct.acct_sub_type
    , acct.acct_sts
    , acct.acct_clsd_ind
    , acct.acct_clsd_dt
    , acct.acct_opnd_dt

    , acct.acct_age_days 
    
    , acct.prod_id
    , acct.prod_level4_desc
    , acct.prod_level5_desc
    , acct.bal_oust_amt
    , acct.anl_adb
    , acct.prod_hldng_type
    , acct.ACCT_INCL_IND

FROM 
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) acct
INNER JOIN 
(
    SELECT
        ucif
    FROM `dataiku_db`.`aar_entities_cust_prfl_sample`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust_sample
ON acct.ucif = cust_sample.ucif

;
