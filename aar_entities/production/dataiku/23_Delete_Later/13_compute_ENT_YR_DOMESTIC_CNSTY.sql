SELECT
      b.*
    , review_dates_list
    , estr_tagging_list
    , estr_raised_ind
    , CASE
        WHEN (avg_dr_var_perc IS NOT NULL AND avg_dr_var_perc <= 10)
        AND review_dates_list is not null 
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_domestic_dr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_perc IS NOT NULL AND avg_cr_var_perc <= 10)
        AND review_dates_list is not null 
        AND estr_raised_ind = 0
            THEN 1 
        ELSE 0 
      END AS whitelist_domestic_cr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_perc IS NOT NULL AND avg_cr_var_perc <= 10)
        AND (avg_dr_var_perc IS NOT NULL AND avg_dr_var_perc <= 10)
        AND review_dates_list is not null 
        AND estr_raised_ind = 0
            THEN 1 
        ELSE 0
      END AS whitelist_yrly_domestic_cnsty_ind
FROM (
    SELECT
          a.*
        , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_amt_var
        , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_amt_var
        , ( ((current_12m_dr_avg +1) - (prior_12m_dr_avg +1)  ) / (prior_12m_dr_avg +1) ) * 100 AS avg_dr_var_perc 
        , ( ((current_12m_cr_avg +1) - (prior_12m_cr_avg +1)  ) / (prior_12m_cr_avg +1) ) * 100 AS avg_cr_var_perc 
    FROM (
        SELECT
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            , rview_prd
            , txn_strt_dt
            , txn_end_dt
            , PRIOR_12m_strt_dt
            , PRIOR_12m_end_dt
            , acct_opnd_dt
            , acct_age_days
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_dr_amt`  ELSE 0 END), 2) AS prior_12m_dr_amt
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_dr_amt`  ELSE 0 END), 2) AS current_12m_dr_amt
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_cr_amt` ELSE 0 END), 2) AS prior_12m_cr_amt
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_cr_amt` ELSE 0 END), 2) AS current_12m_cr_amt
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_dr_amt`  END) / 12, 2), 0) AS prior_12m_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_dr_amt`  END) / 12, 2), 0) AS current_12m_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_cr_amt` END) / 12, 2), 0) AS prior_12m_cr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_cr_amt` END) / 12, 2), 0) AS current_12m_cr_avg
        FROM `dataiku_db`.`aar_entities_ent_mo_domestic_txn_sum`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            , rview_prd
            , txn_strt_dt
            , txn_end_dt
            , PRIOR_12m_strt_dt
            , PRIOR_12m_end_dt
            , acct_opnd_dt
            , acct_age_days
    ) a
) b
LEFT JOIN 
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}'
) estr
ON b.gcif = estr.gcif


;
