SELECT 
    `cal_dt`,
    `RVIEW_PRD`,
    `gcif`,
    `ucif`,
    `cust_id`,
    `nm`,
    `dob`,
    `age`,
    `v_prty_clas`,
    `wrkf_id`,
    `v_wrkf_type`,
    `wrkf_crt_dt`,
    `tran_strt_dt`,
    `TRAN_END_DT`,
    `incm_rng_desc`,
    `incm_last_updt`,
    `mo_sal`,
    `anl_sal`,
    `mo_sal_blw_20k`,
    `ok_incm_recency`,
    `occp`,
    `occp_sectr`,
    `occp_sectr_cd`,
    `emplr`,
    `emp_type`,
    `mm2h`,
    `prft_mrgn`,
    `busn_occp_ind`,
    `stdnt_ind`,
    `housemaker_ind`,
    `unemployed_ind`,
    `stdnt_ovr_26_age_ind`,
    `chief_exec_ind`,
    `whitelist_salr_ind`
    , n_annual_sales_turnover
    , n_paid_up_capital
    , date_add(tran_strt_dt, -1) as prior_12m_end_dt
    , as prior_12m_start_dt
FROM `dataiku_db`.`aar_indi_test_test_cust_prfl_dly_snap` a 
LEFT JOIN 
(
    SELECT 
        n_annual_sales_turnover
        , n_paid_up_capital
        , v_ucif_id
    FROM trt_financials 
    WHERE year
    AND 
) b 
ON a.v_ucif_id = b.v_ucif_id
LEFT JOIN 
(
    SELECT 
    FROM party
    WHERE
    GROUP BY 
) 
)
