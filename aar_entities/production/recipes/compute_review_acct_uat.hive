SELECT 
    cust_info.cal_dt 
    , cust_info.`TXN_STRT_DT`
    , cust_info.`TXN_END_DT`
    , cust_info.`gcif`
    , cust_info.`ucif`
    , cust_info.`cust_id`
    , cust_info.`nm`
    , acct.acct_id
   , acct.acct_num
   , acct.acct_type
   , acct.acct_sts
   , acct.acct_clsd_ind
   , acct.acct_opnd_dt
   , acct.acct_clsd_dt
   , acct.acct_sub_type
   , acct.prmry_cust_id
   , acct.prod_id
FROM 
(
    SELECT *
    FROM dataiku_db.${projectKey}_CUST_PRFL_DLY_SNAP 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust_info
LEFT JOIN 
(
    SELECT
        acct_id
       , acct_num
       , acct_type
       , acct_sts
       , acct_clsd_ind
       , acct_opnd_dt
       , acct_clsd_dt
       , acct_sub_type
       , prmry_cust_id
       , prod_id
    -- SM: UAT workaround 
    -- FROM `my_eprd_td_hdp_transit`.`acct_mo_snap`
    FROM `dataiku_db`.`aar_entities_acct_mo_snap_hive_uat`
) acct
ON cust_info.cust_id = acct.prmry_cust_id
