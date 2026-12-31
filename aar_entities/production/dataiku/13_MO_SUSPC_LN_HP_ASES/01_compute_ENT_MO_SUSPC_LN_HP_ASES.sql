SELECT 
    *
    , CASE 
        WHEN acct_age_days between 0 and 730 AND COALESCE(BAL_CR_LMT_REDUC_PCT,0) >50
          THEN 1  
        ELSE 0
      END AS FL_OOS_SUSPC_LN_HP
FROM 
(
    SELECT 
       cal_dt
        , gcif 
        , ucif
        , wrkf_id 
        -- , cust_id 
        -- , rview_prd 
        , acct_num 
        -- , acct_sub_type 
        , acct_age_days
        , CR_LMT_AMT
        , CURR_BAL_AMT
        , cr_lmt_amt - curr_bal_amt as VAR_AMT
        , CASE 
            WHEN COALESCE(cr_lmt_amt, 0) > 0  
            AND COALESCE(cr_lmt_amt, 0) > 0 
              THEN ((cr_lmt_amt - curr_bal_amt) / cr_lmt_amt)* 100
            ELSE NULL 
          END AS BAL_CR_LMT_REDUC_PCT
    FROM 
    (
        SELECT 
            cal_dt
            , gcif
            , ucif 
            , wrkf_id 
            , acct_num
            , ACCT_AGE_DAYS
            , acct_id
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        AND TRIM(PROD_LEVEL5_DESC) in ('Floor Stocking', 'Hire Purchase', 'Mortgage')
    ) a 
    LEFT JOIN 
    (
        SELECT 
            acct_id
            , me_dt as bal_cal_dt
            , bal_outst_globl_amt as CURR_BAL_AMT
            -- , record_deleted_flag
        -- SM: UAT WORKAROUND 
        --  FROM `dataiku_db`.`aar_entities_mo_acct_bal_hive`
        FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
        WHERE year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
        AND month =  SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
        AND day = SUBSTR('${cdd_mo_bal_latest_partition}', 9, 2)
        
    ) b 
    ON a.acct_id = b.acct_id
    
    LEFT JOIN 
    (
        SELECT 
            acct_id
            , cal_dt as credit_lmt_cal_dt
            , CR_LMT_UTILISED_GLOBL_AMT as CR_LMT_AMT
        -- SM: UAT WORKAROUND 
        -- FROM `dataiku_db`.`aar_entities_mo_acct_lmt_hive`
        FROM `my_eprd_td_hdp_transit`.`mo_acct_lmt`
        -- WHERE year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
        -- AND month =  SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
        -- AND day = SUBSTR('${cdd_mo_bal_latest_partition}', 9, 2)
        
    ) c 
    ON a.acct_id = c.acct_id 
) sub_table
 ;
