SELECT
      b.*
    , estr_raised_ind
    , CASE
        WHEN (avg_dr_var_pct IS NOT NULL AND avg_dr_var_pct <= 10)
        AND rview_dt_list is not null 
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_dom_dr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_pct IS NOT NULL AND avg_cr_var_pct <= 10)
        AND rview_dt_list is not null 
        AND estr_raised_ind = 0
            THEN 1 
        ELSE 0 
      END AS whitelist_dom_cr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_pct IS NOT NULL AND avg_cr_var_pct <= 10)
        AND (avg_dr_var_pct IS NOT NULL AND avg_dr_var_pct <= 10)
        AND rview_dt_list is not null 
        AND estr_raised_ind = 0
            THEN 1 
        ELSE 0
      END AS whitelist_yrly_dom_cnsty_ind
FROM (
    SELECT
          a.*
        -- , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_amt_var
        -- , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_amt_var
        , ( ((cur_12_mo_dr_avg +1) - (prior_12_mo_dr_avg +1)  ) / (prior_12_mo_dr_avg +1) ) * 100 AS avg_dr_var_pct 
        , ( ((cur_12_mo_cr_avg +1) - (prior_12_mo_cr_avg +1)  ) / (prior_12_mo_cr_avg +1) ) * 100 AS avg_cr_var_pct 
    FROM (
        SELECT
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_dr_amt`  ELSE 0 END), 2) AS prior_12_mo_dr_amt
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_dr_amt`  ELSE 0 END), 2) AS cur_12_mo_dr_amt
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_cr_amt` ELSE 0 END), 2) AS prior_12_mo_cr_amt
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_cr_amt` ELSE 0 END), 2) AS cur_12_mo_cr_amt
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_dr_amt`  END) / 12, 2), 0) AS prior_12_mo_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_dr_amt`  END) / 12, 2), 0) AS cur_12_mo_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_cr_amt` END) / 12, 2), 0) AS prior_12_mo_cr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_cr_amt` END) / 12, 2), 0) AS cur_12_mo_cr_avg
        FROM `dataiku_db`.`aar_entities_ent_mo_dom_txn_sum`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
           
    ) a
) b
LEFT JOIN 
(
    SELECT 
        gcif
        , `last_rview_dt`
        , `rview_dt_list`
        , `estr_tagging_list`
        , `estr_raised_ind`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}'
) estr
ON b.gcif = estr.gcif


;
