SELECT
      b.*
    , CASE
        WHEN dr_diff_perc IS NULL THEN 0
        WHEN dr_diff_perc > 10    THEN 0
        ELSE 1
      END AS whitelist_dr_ind
    , CASE
        WHEN cr_diff_perc IS NULL THEN 0
        WHEN cr_diff_perc > 10    THEN 0
        ELSE 1
      END AS whitelist_cr_ind
    , CASE
        WHEN dr_diff_perc <= 10 AND cr_diff_perc <= 10 THEN 1
        ELSE 0
      END AS domestic_whitelist_ind
FROM (
    SELECT
          a.*
        , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_var
        , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_var
        , ROUND((current_12m_dr_avg  - prior_12m_dr_avg)  / NULLIF(prior_12m_dr_avg, 0)  * 100, 0) AS dr_diff_perc
        , ROUND((current_12m_cr_avg - prior_12m_cr_avg) / NULLIF(prior_12m_cr_avg, 0) * 100, 0) AS cr_diff_perc
    FROM (
        SELECT
              `acct_num`
            , `gcif`
            , `ucif`
            , `wrkf_id`
            , `cust_id`
            , `rview_prd`
            , `txn_strt_dt`
            , `txn_end_dt`
            , `p12m_txn_strt_dt`
            , `p12m_txn_end_dt`
            , `acct_opnd_dt`
            , `account_type`
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_dr_amt`  ELSE 0 END), 2) AS prior_12m_dr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_dr_amt`  ELSE 0 END), 2) AS current_12m_dr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_cr_amt` ELSE 0 END), 2) AS prior_12m_cr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_cr_amt` ELSE 0 END), 2) AS current_12m_cr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_dr_amt`  END) / 12, 2) AS prior_12m_dr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_dr_amt`  END) / 12, 2) AS current_12m_dr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_cr_amt` END) / 12, 2) AS prior_12m_cr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_cr_amt` END) / 12, 2) AS current_12m_cr_avg
        FROM `dataiku_db`.`aar_entities_ent_mo_domestic_casa_txn_sum`
        GROUP BY
              `acct_num`
            , `gcif`
            , `ucif`
            , `wrkf_id`
            , `cust_id`
            , `rview_prd`
            , `txn_strt_dt`
            , `txn_end_dt`
            , `p12m_txn_strt_dt`
            , `p12m_txn_end_dt`
            , `acct_opnd_dt`
            , `account_type`
    ) a
) b
