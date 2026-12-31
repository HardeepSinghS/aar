SELECT 
    `cal_dt`,
    `TXN_STRT_DT`,
    `TXN_END_DT`,
    `RVIEW_PRD`,
    `prior_12m_start_dt`,
    `prior_12m_end_dt`,
    `gcif`,
    `ucif`,
    `cust_id`,
    `nm`,
    `v_prty_clas`,
    `wrkf_id`,
    `v_wrkf_type`,
    `wrkf_crt_dt`,
    `last_review_dt`,
    `v_industry_code`,
    `v_industry_desc`,
    `industry_type`,
    `v_final_al`,
    `v_legal_structure`,
    `v_org_size`,
    `EXPERIAN_INCORP_DT`,
    `REDW_INCORP_DT`,
    `expiry_dt`,
    `update_dt`,
    `status`,
    `nature_of_business`,
    `financial_year_end`,
    `experian_ast`,
    `redw_ast`,
    `experian_paidup_capital`,
    `redw_paidup_capital`,
    `experian_n_directors`,
    `redw_n_directors`,
    `sole_director_id`,
    `shareholder_id`,
    `shareholder_shares_perc`,
    `redw_single_cp_ind`,
    `experian_single_cp_ind`
  FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}' 
ORDER BY RAND() 
LIMIT 100; 

;
