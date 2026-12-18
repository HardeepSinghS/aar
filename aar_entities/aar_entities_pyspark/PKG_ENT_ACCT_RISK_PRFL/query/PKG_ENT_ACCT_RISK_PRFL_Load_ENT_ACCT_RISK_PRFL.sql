
INSERT OVERWRITE TABLE getObjectName("L","ent_acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(final_table.gcif AS STRING) gcif,
    CAST(final_table.ucif AS BIGINT) ucif,
    CAST(final_table.wrkf_id AS STRING) wrkf_id,
    CAST(final_table.cust_id AS STRING) cust_id,
    CAST(final_table.rview_prd AS STRING) rview_prd,
    CAST(final_table.acct_num AS STRING) acct_num,
    CAST(final_table.prod_level4_desc AS STRING) prod_level4_desc,
    CAST(final_table.prod_level5_desc AS STRING) prod_level5_desc,
    CAST(final_table.prod_hldng_type AS STRING) prod_hldng_type,
    (TO_DATE(final_table.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(final_table.txn_end_dt)) txn_end_dt,
    (TO_DATE(final_table.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(final_table.prior_12m_end_dt)) prior_12m_end_dt,
    CAST(final_table.curr_bal_amt AS DECIMAL(20,2)) curr_bal_amt,
    CAST(final_table.tot_yrly_cr_amt AS DECIMAL(20,2)) tot_yrly_cr_amt,
    CAST(final_table.max_mo_cr_amt AS DECIMAL(20,2)) max_mo_cr_amt,
    CAST(final_table.max_mo_dr_amt AS DECIMAL(20,2)) max_mo_dr_amt,
    CAST(final_table.acct_txn_cnt AS BIGINT) acct_txn_cnt,
    CAST(final_table.annual_sales_turnover AS DECIMAL(20,2)) annual_sales_turnover,
    CAST(final_table.v_legal_structure AS STRING) v_legal_structure,
    CAST(final_table.v_org_size AS STRING) v_org_size,
    CAST(final_table.paidup_capital AS DECIMAL(20,2)) paidup_capital,
    (TO_DATE(final_table.incorp_dt)) incorp_dt,
    (TO_DATE(final_table.acct_opnd_dt)) acct_opnd_dt,
    CAST(final_table.fl_1_clean_cr_amt AS DECIMAL(20,2)) fl_1_clean_cr_amt,
    CAST(final_table.fl_1_clean_cr_ast_ratio AS DECIMAL(20,6)) fl_1_clean_cr_ast_ratio,
    final_table.fl_2_suspc_cntpty_list,
    final_table.fl_2_suspc_cntpty_dr_cnt_list,
    final_table.fl_2_suspc_cntpty_dr_amt_list,
    final_table.fl_2_suspc_cntpty_cr_cnt_list,
    final_table.fl_2_suspc_cntpty_cr_amt_list,
    final_table.fl_2_suspc_cntpty_final_al_list,
    final_table.fl_2_suspc_cntpty_tag_list,
    final_table.fl_2_suspc_cntpty_tag_resolution_list,
    CAST(final_table.fl_3_sml_gmbl_cr_cnt AS BIGINT) fl_3_sml_gmbl_cr_cnt,
    final_table.fl_3_gmbl_kw_list,
    CAST(final_table.fl_5_fgn_cr_amt AS DECIMAL(20,2)) fl_5_fgn_cr_amt,
    CAST(final_table.fl_5_frgn_cr_threshold AS DECIMAL(20,2)) fl_5_frgn_cr_threshold,
    CAST(final_table.fl_6_dly_clean_cr_threshold AS DECIMAL(20,2)) fl_6_dly_clean_cr_threshold,
    CAST(final_table.fl_6_yrly_clean_cr_threshold AS DECIMAL(20,2)) fl_6_yrly_clean_cr_threshold,
    CAST(final_table.fl_6_yrly_clean_cr_amt AS DECIMAL(20,2)) fl_6_yrly_clean_cr_amt,
    CAST(final_table.fl_6_yrly_clean_dr_amt AS DECIMAL(20,2)) fl_6_yrly_clean_dr_amt,
    CAST(final_table.fl_6_yrly_dr_cr_ratio AS DECIMAL(20,2)) fl_6_yrly_dr_cr_ratio,
    CAST(final_table.fl_6_yrly_passthrough_ind AS TINYINT) fl_6_yrly_passthrough_ind,
    CAST(final_table.fl_6_anl_adb AS DECIMAL(20,2)) fl_6_anl_adb,
    CAST(final_table.fl_6_n_days_hit AS BIGINT) fl_6_n_days_hit,
    final_table.fl_6_t10_hit_days_list,
    final_table.fl_6_t10_hit_clean_cr_list,
    final_table.fl_6_t10_hit_clean_dr_list,
    final_table.fl_6_t10_hit_dr_cr_ratio_list,
    CAST(final_table.fl_7_yrly_clean_cr_amt AS DECIMAL(20,2)) fl_7_yrly_clean_cr_amt,
    CAST(final_table.fl_7_yrly_dr_amt AS DECIMAL(20,2)) fl_7_yrly_dr_amt,
    CAST(final_table.fl_7_days_incorporated AS INT) fl_7_days_incorporated,
    CAST(final_table.fl_7_single_cp_ind AS TINYINT) fl_7_single_cp_ind,
    CAST(final_table.fl_8_new_incorp_ind AS TINYINT) fl_8_new_incorp_ind,
    CAST(final_table.fl_8_new_acct_ind AS TINYINT) fl_8_new_acct_ind,
    (TO_DATE(final_table.fl_8_new_acct_30d_end_dt)) fl_8_new_acct_30d_end_dt,
    CAST(final_table.fl_8_30d_clean_cr_amt AS DECIMAL(20,2)) fl_8_30d_clean_cr_amt,
    final_table.fl_9_hit_cash_dep_amt_list,
    final_table.fl_9_hit_months_list,
    CAST(final_table.fl_9_mth_cash_dep_threshold AS DECIMAL(20,2)) fl_9_mth_cash_dep_threshold,
    CAST(final_table.fl_10_n_days_hit AS BIGINT) fl_10_n_days_hit,
    final_table.fl_10_t10_hit_days_list,
    final_table.fl_10_t10_hit_clean_cr_list,
    final_table.fl_10_t10_hit_clean_dr_list,
    final_table.fl_10_t10_hit_dr_cr_ratio_list,
    CAST(final_table.fl_10_cash_wdrw_cnt AS INT) fl_10_cash_wdrw_cnt,
    CAST(final_table.fl_oos_ln_bal_cr_lmt_ratio_perc AS DECIMAL(18,6)) fl_oos_ln_bal_cr_lmt_ratio_perc,
    CAST(final_table.fl_oos_ln_cr_lmt AS DECIMAL(20,2)) fl_oos_ln_cr_lmt,
    CAST(final_table.fl_busn_rule_acct_1_yes AS TINYINT) fl_busn_rule_acct_1_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_1_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_1_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_1_no,
    CAST(final_table.fl_busn_rule_acct_2_yes AS TINYINT) fl_busn_rule_acct_2_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_2_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_2_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_2_no,
    CAST(final_table.fl_busn_rule_acct_3_yes AS TINYINT) fl_busn_rule_acct_3_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_3_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_3_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_3_no,
    CAST(final_table.fl_busn_rule_acct_5_profit_yes AS TINYINT) fl_busn_rule_acct_5_profit_yes,
    CAST(final_table.fl_busn_rule_acct_5_nonprofit_yes AS TINYINT) fl_busn_rule_acct_5_nonprofit_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_5_profit_yes = 1 OR final_table.fl_busn_rule_acct_5_nonprofit_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_5_profit_yes = 0 AND final_table.fl_busn_rule_acct_5_nonprofit_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_5_no,
    CAST(final_table.fl_busn_rule_acct_6_yes AS TINYINT) fl_busn_rule_acct_6_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_6_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_6_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_6_no,
    CAST(final_table.fl_busn_rule_acct_7_yes AS TINYINT) fl_busn_rule_acct_7_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_7_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_7_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_7_no,
    CAST(final_table.fl_busn_rule_acct_8_yes AS TINYINT) fl_busn_rule_acct_8_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_8_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_8_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_8_no,
    CAST(final_table.fl_busn_rule_acct_9_yes AS TINYINT) fl_busn_rule_acct_9_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_9_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_9_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_9_no,
    CAST(final_table.fl_busn_rule_acct_10_yes AS TINYINT) fl_busn_rule_acct_10_yes,
    CAST(
        CASE
            WHEN final_table.fl_busn_rule_acct_10_yes = 1 THEN 0
            WHEN final_table.fl_busn_rule_acct_10_yes = 0 THEN 1
            ELSE NULL
        END AS TINYINT
    ) fl_busn_rule_acct_10_no,
    CAST(final_table.fl_oos_suspc_fd_yes AS TINYINT) fl_oos_suspc_fd_yes,
    CAST(final_table.fl_oos_suspc_ln_hp_yes AS TINYINT) fl_oos_suspc_ln_hp_yes,
    CAST(final_table.fl_oos_suspc_ln_hp_no AS TINYINT) fl_oos_suspc_ln_hp_no,
    CAST(final_table.fl_oos_suspc_cr_ch_crd_yes AS TINYINT) fl_oos_suspc_cr_ch_crd_yes,
    CAST(final_table.fl_oos_suspc_cr_ch_crd_no AS TINYINT) fl_oos_suspc_cr_ch_crd_no,
    CAST(final_table.fl_whitelst_1_no_txn_acct AS TINYINT) fl_whitelst_1_no_txn_acct,
    CAST(final_table.fl_whitelst_2_min_txn_acct AS TINYINT) fl_whitelst_2_min_txn_acct,
    CAST(final_table.fl_whitelst_3_bank_init_txn_acct AS TINYINT) fl_whitelst_3_bank_init_txn_acct,
    CAST(final_table.fl_whitelst_4_cnsty_acct AS TINYINT) fl_whitelst_4_cnsty_acct,
    CAST(
        CASE
            WHEN final_table.prod_hldng_type = 'CASA'
             AND (
                 final_table.fl_whitelst_1_no_txn_acct = 1
                 OR final_table.fl_whitelst_2_min_txn_acct = 1
                 OR final_table.fl_whitelst_3_bank_init_txn_acct = 1
                 OR final_table.fl_whitelst_4_cnsty_acct = 1
             )
             AND (
                 final_table.fl_busn_rule_acct_1_yes = 0
                 AND final_table.fl_busn_rule_acct_2_yes = 0
                 AND final_table.fl_busn_rule_acct_3_yes = 0
                 AND final_table.fl_busn_rule_acct_5_profit_yes = 0
                 AND final_table.fl_busn_rule_acct_5_nonprofit_yes = 0
                 AND final_table.fl_busn_rule_acct_6_yes = 0
                 AND final_table.fl_busn_rule_acct_7_yes = 0
                 AND final_table.fl_busn_rule_acct_8_yes = 0
                 AND final_table.fl_busn_rule_acct_9_yes = 0
                 AND final_table.fl_busn_rule_acct_10_yes = 0
             )
                THEN 1
            WHEN final_table.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS TINYINT
    ) fl_final_whitelist_acct,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_ACCT_RISK_PRFL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        lvl1.cal_dt,
        lvl1.gcif,
        lvl1.ucif,
        lvl1.wrkf_id,
        lvl1.cust_id,
        lvl1.rview_prd,
        lvl1.acct_num,
        lvl1.prod_level4_desc,
        lvl1.prod_level5_desc,
        lvl1.prod_hldng_type,
        lvl1.txn_strt_dt,
        lvl1.txn_end_dt,
        lvl1.prior_12m_strt_dt,
        lvl1.prior_12m_end_dt,
        lvl1.curr_bal_amt,
        lvl1.tot_yrly_cr_amt,
        lvl1.max_mo_cr_amt,
        lvl1.max_mo_dr_amt,
        lvl1.acct_txn_cnt,
        lvl1.annual_sales_turnover,
        lvl1.v_legal_structure,
        lvl1.v_org_size,
        lvl1.paidup_capital,
        lvl1.incorp_dt,
        lvl1.acct_opnd_dt,
        lvl1.fl_1_clean_cr_amt,
        lvl1.fl_1_clean_cr_ast_ratio,
        lvl1.fl_2_suspc_cntpty_list,
        lvl1.fl_2_suspc_cntpty_dr_cnt_list,
        lvl1.fl_2_suspc_cntpty_dr_amt_list,
        lvl1.fl_2_suspc_cntpty_cr_cnt_list,
        lvl1.fl_2_suspc_cntpty_cr_amt_list,
        lvl1.fl_2_suspc_cntpty_final_al_list,
        lvl1.fl_2_suspc_cntpty_tag_list,
        lvl1.fl_2_suspc_cntpty_tag_resolution_list,
        lvl1.fl_3_sml_gmbl_cr_cnt,
        lvl1.fl_3_gmbl_kw_list,
        lvl1.fl_5_fgn_cr_amt,
        lvl1.fl_5_frgn_cr_threshold,
        lvl1.fl_6_dly_clean_cr_threshold,
        lvl1.fl_6_yrly_clean_cr_threshold,
        lvl1.fl_6_yrly_clean_cr_amt,
        lvl1.fl_6_yrly_clean_dr_amt,
        lvl1.fl_6_yrly_dr_cr_ratio,
        lvl1.fl_6_yrly_passthrough_ind,
        lvl1.fl_6_anl_adb,
        lvl1.fl_6_n_days_hit,
        lvl1.fl_6_t10_hit_days_list,
        lvl1.fl_6_t10_hit_clean_cr_list,
        lvl1.fl_6_t10_hit_clean_dr_list,
        lvl1.fl_6_t10_hit_dr_cr_ratio_list,
        lvl1.fl_7_yrly_clean_cr_amt,
        lvl1.fl_7_yrly_dr_amt,
        lvl1.fl_7_days_incorporated,
        lvl1.fl_7_single_cp_ind,
        br8_sum.fl_8_new_incorp_ind,
        br8_sum.fl_8_new_acct_ind,
        br8_sum.fl_8_new_acct_30d_end_dt,
        br8_sum.fl_8_30d_clean_cr_amt,
        lvl1.fl_9_hit_cash_dep_amt_list,
        lvl1.fl_9_hit_months_list,
        lvl1.fl_9_mth_cash_dep_threshold,
        lvl1.fl_10_n_days_hit,
        lvl1.fl_10_t10_hit_days_list,
        lvl1.fl_10_t10_hit_clean_cr_list,
        lvl1.fl_10_t10_hit_clean_dr_list,
        lvl1.fl_10_t10_hit_dr_cr_ratio_list,
        lvl1.fl_10_cash_wdrw_cnt,
        lvl1.fl_oos_ln_bal_cr_lmt_ratio_perc,
        lvl1.fl_oos_ln_cr_lmt,
        CASE
            WHEN lvl1.annual_sales_turnover IS NOT NULL
             AND lvl1.annual_sales_turnover > 0
             AND COALESCE(lvl1.fl_1_clean_cr_amt, 0) > 0
             AND ((COALESCE(lvl1.fl_1_clean_cr_amt, 0) + 1) / (lvl1.annual_sales_turnover + 1)) > 2
             AND TRIM(lvl1.v_legal_structure) IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_1_yes,
        CASE
            WHEN lvl1.fl_2_suspc_cntpty_list IS NOT NULL
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND lvl1.fl_2_suspc_cntpty_list IS NULL
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_2_yes,
        CASE
            WHEN lvl1.fl_3_dly_g10_gmbl_cr_ind_sum >= 1
             AND TRIM(lvl1.v_legal_structure) IN ('PVLT', 'SOLE', 'PTNR')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_3_yes,
        CASE
            WHEN lvl1.annual_sales_turnover IS NOT NULL
             AND lvl1.annual_sales_turnover > 0
             AND lvl1.fl_5_frgn_cr_threshold IS NOT NULL
             AND COALESCE(lvl1.fl_5_fgn_cr_amt, 0) > lvl1.fl_5_frgn_cr_threshold
             AND TRIM(lvl1.v_legal_structure) IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
             AND COALESCE(lvl1.acct_sub_type, '') <> 'TRADE FINANCE'
             AND UPPER(COALESCE(lvl1.nature_of_business, '')) NOT LIKE '%EXPORT%'
             AND UPPER(COALESCE(lvl1.nature_of_business, '')) NOT LIKE '%IMPORT%'
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_5_profit_yes,
        CASE
            WHEN lvl1.fl_5_frgn_cr_threshold IS NOT NULL
             AND COALESCE(lvl1.fl_5_fgn_cr_amt, 0) > lvl1.fl_5_frgn_cr_threshold
             AND TRIM(lvl1.v_legal_structure) IN ('TRUS', 'CLUB', 'COOP')
             AND COALESCE(lvl1.acct_sub_type, '') <> 'TRADE FINANCE'
             AND UPPER(COALESCE(lvl1.nature_of_business, '')) NOT LIKE '%EXPORT%'
             AND UPPER(COALESCE(lvl1.nature_of_business, '')) NOT LIKE '%IMPORT%'
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_5_nonprofit_yes,
        CASE
            WHEN (lvl1.fl_6_yrly_passthrough_ind = 1 OR lvl1.fl_6_n_days_hit >= 1)
             AND lvl1.fl_6_anl_adb IS NOT NULL
             AND lvl1.fl_6_anl_adb <= 100
             AND TRIM(lvl1.v_legal_structure) IN ('PROF', 'SOLE', 'PTNR')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_6_yes,
        CASE
            WHEN TRIM(lvl1.v_legal_structure) = 'PVLT'
             AND lvl1.paidup_capital IS NOT NULL
             AND lvl1.paidup_capital <= 100
             AND lvl1.incorp_dt IS NOT NULL
             AND DATEDIFF(lvl1.txn_end_dt, lvl1.incorp_dt) <= 365
             AND lvl1.fl_7_single_cp_ind = 1
             AND (COALESCE(lvl1.fl_7_yrly_clean_cr_amt, 0) >= 100000 OR COALESCE(lvl1.fl_7_yrly_dr_amt, 0) >= 100000)
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_7_yes,
        CASE
            WHEN TRIM(lvl1.v_legal_structure) IN ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
             AND lvl1.v_org_size IN ('MC', 'MI')
             AND lvl1.prod_hldng_type = 'CASA'
             AND br8_sum.fl_8_new_incorp_ind = 1
             AND br8_sum.fl_8_new_acct_ind = 1
             AND COALESCE(br8_sum.fl_8_30d_clean_cr_amt, 0) > 25000
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_8_yes,
        CASE
            WHEN TRIM(lvl1.v_legal_structure) IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND lvl1.prod_hldng_type = 'CASA'
             AND lvl1.v_org_size IN ('MC', 'MI')
             AND TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
             AND (
                 TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) NOT LIKE '%FOOD%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%WHOLESALE%'
             )
             AND (
                 TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) NOT LIKE '%BEVERAGE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%WHOLESALE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%PACKING%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%GROWING%'
             )
             AND lvl1.fl_9_hit_months_list IS NOT NULL
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_9_yes,
        CASE
            WHEN lvl1.v_org_size IN ('MC', 'MI')
             AND lvl1.prod_hldng_type = 'CASA'
             AND TRIM(lvl1.v_legal_structure) IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
             AND TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
             AND (
                 TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) NOT LIKE '%FOOD%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%WHOLESALE%'
             )
             AND (
                 TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) NOT LIKE '%BEVERAGE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%WHOLESALE%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%PACKING%'
                 OR TRIM(UPPER(COALESCE(lvl1.v_industry_desc, ''))) LIKE '%GROWING%'
             )
             AND (COALESCE(lvl1.fl_10_n_days_hit, 0) >= 1 OR COALESCE(lvl1.fl_10_cash_wdrw_cnt, 0) >= 300)
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_10_yes,
        CASE
            WHEN lvl1.prod_level4_desc = 'Term Deposits'
             AND COALESCE(lvl1.curr_bal_amt, 0) > 0
                THEN 1
            ELSE NULL
        END AS fl_oos_suspc_fd_yes,
        lvl1.fl_oos_suspc_ln_hp_yes,
        lvl1.fl_oos_suspc_ln_hp_no,
        lvl1.fl_oos_suspc_cr_ch_crd_yes,
        lvl1.fl_oos_suspc_cr_ch_crd_no,
        CASE
            WHEN (COALESCE(lvl1.max_mo_cr_amt, 0) = 0 AND COALESCE(lvl1.max_mo_dr_amt, 0) = 0)
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_whitelst_1_no_txn_acct,
        CASE
            WHEN (COALESCE(lvl1.max_mo_cr_amt, 0) < 1000 AND COALESCE(lvl1.max_mo_dr_amt, 0) < 1000)
             AND (COALESCE(lvl1.max_mo_cr_amt, 0) > 0 OR COALESCE(lvl1.max_mo_dr_amt, 0) > 0)
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_whitelst_2_min_txn_acct,
        CASE
            WHEN COALESCE(lvl1.yrly_bank_init_amt, 0) > 0
             AND COALESCE(lvl1.yrly_non_bank_init_cnt, 0) = 0
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_whitelst_3_bank_init_txn_acct,
        CASE
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND MONTHS_BETWEEN(lvl1.txn_end_dt, lvl1.acct_opnd_dt) >= 24
             AND (
                 (
                     lvl1.dom_no_mo_outlier_ind = 1
                     AND lvl1.dom_12m_cnsty_ind = 1
                     AND COALESCE(lvl1.fgn_ctry_dist_cnsty_ind, 1) <> 0
                     AND COALESCE(lvl1.fgn_ctry_cnsty_ind, 1) <> 0
                 )
                 OR (
                     lvl1.fgn_ctry_dist_cnsty_ind = 1
                     AND lvl1.fgn_ctry_cnsty_ind = 1
                     AND COALESCE(lvl1.dom_no_mo_outlier_ind, 1) <> 0
                     AND COALESCE(lvl1.dom_12m_cnsty_ind, 1) <> 0
                 )
             )
             AND lvl1.last_review_date IS NOT NULL
             AND lvl1.estr_raised_ind = 0
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
                THEN 0
            ELSE NULL
        END AS fl_whitelst_4_cnsty_acct
    FROM
    (
        SELECT
            acct.cal_dt,
            acct.gcif,
            acct.ucif,
            acct.wrkf_id,
            acct.cust_id,
            acct.rview_prd,
            acct.acct_num,
            acct.prod_level4_desc,
            acct.prod_level5_desc,
            acct.prod_hldng_type,
            acct.acct_sub_type,
            acct.txn_strt_dt,
            acct.txn_end_dt,
            acct.prior_12m_strt_dt,
            acct.prior_12m_end_dt,
            ROUND(acct.curr_bal_amt, 2) AS curr_bal_amt,
            ROUND(yr_txn.tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt,
            yr_txn.yrly_non_bank_init_amt,
            COALESCE(bnk_cnt.yrly_non_bank_init_cnt, 0) AS yrly_non_bank_init_cnt,
            ROUND(yr_txn.max_mo_cr_amt, 2) AS max_mo_cr_amt,
            ROUND(yr_txn.max_mo_dr_amt, 2) AS max_mo_dr_amt,
            COALESCE(yr_txn.tot_yrly_cr_cnt, 0) + COALESCE(yr_txn.tot_yrly_dr_cnt, 0) AS acct_txn_cnt,
            ROUND(CAST(cust.annual_sales_turnover AS DOUBLE), 2) AS annual_sales_turnover,
            cust.v_legal_structure,
            cust.v_industry_desc,
            cust.v_org_size,
            cust.nature_of_business,
            ROUND(CAST(cust.paidup_capital AS DOUBLE), 2) AS paidup_capital,
            cust.incorp_dt,
            acct.acct_opnd_dt,
            yr_txn.yrly_bank_init_amt,
            yr_txn.fl_1_yrly_clean_cr_amt AS fl_1_clean_cr_amt,
            CASE
                WHEN yr_txn.fl_1_yrly_clean_cr_amt > 0
                 AND cust.annual_sales_turnover IS NOT NULL
                 AND cust.annual_sales_turnover > 0
                    THEN (yr_txn.fl_1_yrly_clean_cr_amt + 1) / (cust.annual_sales_turnover + 1)
                ELSE 0
            END AS fl_1_clean_cr_ast_ratio,
            cntpty_rnk.cntpty_list AS fl_2_suspc_cntpty_list,
            cntpty_rnk.cntpty_dr_cnt_list AS fl_2_suspc_cntpty_dr_cnt_list,
            cntpty_rnk.cntpty_cr_cnt_list AS fl_2_suspc_cntpty_cr_cnt_list,
            cntpty_rnk.cntpty_dr_amt_list AS fl_2_suspc_cntpty_dr_amt_list,
            cntpty_rnk.cntpty_cr_amt_list AS fl_2_suspc_cntpty_cr_amt_list,
            cntpty_rnk.cntpty_v_final_al_list AS fl_2_suspc_cntpty_final_al_list,
            cntpty_rnk.cntpty_mule_mlex_info_source_list AS fl_2_suspc_cntpty_tag_list,
            cntpty_rnk.cntpty_mule_mlex_resolution_list AS fl_2_suspc_cntpty_tag_resolution_list,
            dly_txn.dly_g10_gmbl_cr_ind_sum AS fl_3_dly_g10_gmbl_cr_ind_sum,
            br3.fl_3_sml_gmbl_cr_cnt,
            br3.fl_3_gmbl_kw_list,
            yr_txn.fl_5_yrly_frgn_cr_amt AS fl_5_fgn_cr_amt,
            CASE
                WHEN TRIM(cust.v_legal_structure) IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
                 AND cust.annual_sales_turnover IS NOT NULL
                 AND cust.annual_sales_turnover > 0
                    THEN 0.5 * cust.annual_sales_turnover
                WHEN TRIM(cust.v_legal_structure) IN ('TRUS', 'CLUB', 'COOP')
                    THEN 25000
                ELSE NULL
            END AS fl_5_frgn_cr_threshold,
            dly_txn.br6_dly_clean_cr_threshold AS fl_6_dly_clean_cr_threshold,
            yr_txn.fl_6_yrly_cr_threshold AS fl_6_yrly_clean_cr_threshold,
            yr_txn.fl_6_yrly_cr_amt AS fl_6_yrly_clean_cr_amt,
            yr_txn.fl_6_yrly_dr_amt AS fl_6_yrly_clean_dr_amt,
            yr_txn.fl_6_yrly_cr_dr_ratio AS fl_6_yrly_dr_cr_ratio,
            CASE
                WHEN yr_txn.fl_6_yrly_cr_threshold > 1
                 AND yr_txn.fl_6_yrly_cr_amt > yr_txn.fl_6_yrly_cr_threshold
                 AND yr_txn.fl_6_yrly_dr_amt > 0
                 AND (yr_txn.fl_6_yrly_dr_amt / yr_txn.fl_6_yrly_cr_amt) > 0.95
                    THEN 1
                ELSE 0
            END AS fl_6_yrly_passthrough_ind,
            acct.anl_adb AS fl_6_anl_adb,
            dly_txn.fl_6_n_days_hit,
            br6_rnk.fl_6_t10_hit_days_list,
            br6_rnk.fl_6_t10_hit_clean_cr_list,
            br6_rnk.fl_6_t10_hit_clean_dr_list,
            br6_rnk.fl_6_t10_hit_dr_cr_ratio_list,
            yr_txn.fl_7_yrly_cr_amt AS fl_7_yrly_clean_cr_amt,
            yr_txn.tot_yrly_dr_amt AS fl_7_yrly_dr_amt,
            DATEDIFF(acct.txn_end_dt, cust.incorp_dt) AS fl_7_days_incorporated,
            cust.single_cp_ind AS fl_7_single_cp_ind,
            br9_list.fl_9_hit_cash_dep_amt_list,
            br9_list.fl_9_hit_months_list,
            br9_list.fl_9_mo_cash_dep_threshold AS fl_9_mth_cash_dep_threshold,
            dly_txn.fl_10_n_days_hit,
            br10_rnk.fl_10_t10_hit_days_list,
            br10_rnk.fl_10_t10_hit_clean_cr_list,
            br10_rnk.fl_10_t10_hit_clean_dr_list,
            br10_rnk.fl_10_t10_hit_dr_cr_ratio_list,
            yr_txn.fl_10_yrly_cash_wdrw_cnt AS fl_10_cash_wdrw_cnt,
            loan.bal_cr_lmt_ratio_pct AS fl_oos_ln_bal_cr_lmt_ratio_perc,
            loan.cr_lmt_amt AS fl_oos_ln_cr_lmt,
            loan.fl_oos_suspc_ln_hp_yes,
            loan.fl_oos_suspc_ln_hp_no,
            CASE
                WHEN cards.gcif IS NOT NULL AND TRIM(acct.prod_level5_desc) IN ('Credit Cards', 'Charge Cards') THEN 1
                WHEN cards.gcif IS NULL AND TRIM(acct.prod_level5_desc) IN ('Credit Cards', 'Charge Cards') THEN 0
            END AS fl_oos_suspc_cr_ch_crd_yes,
            CASE
                WHEN cards.gcif IS NOT NULL AND TRIM(acct.prod_level5_desc) IN ('Credit Cards', 'Charge Cards') THEN 0
                WHEN cards.gcif IS NULL AND TRIM(acct.prod_level5_desc) IN ('Credit Cards', 'Charge Cards') THEN 1
            END AS fl_oos_suspc_cr_ch_crd_no,
            dom_mo_c.dom_no_mo_outlier_ind,
            dom_yr_c.dom_12m_cnsty_ind,
            fgn_ctry_c.fgn_ctry_cnsty_ind,
            fgn_dist_c.fgn_ctry_dist_cnsty_ind,
            estr_ref.last_review_date,
            estr_ref.estr_raised_ind
        FROM
        (
            SELECT *
            FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
              AND acct_incl_ind = 1
        ) acct
        LEFT JOIN
        (
            SELECT
                acct_num,
                tot_yrly_cr_cnt,
                tot_yrly_dr_cnt,
                tot_yrly_cr_amt,
                tot_yrly_dr_amt,
                max_mo_cr_amt,
                max_mo_dr_amt,
                fl_1_yrly_clean_cr_amt,
                fl_5_yrly_frgn_cr_amt,
                fl_7_yrly_cr_amt,
                fl_10_yrly_cash_wdrw_cnt,
                fl_6_yrly_cr_threshold,
                fl_6_yrly_cr_amt,
                fl_6_yrly_dr_amt,
                fl_6_yrly_cr_dr_ratio,
                yrly_non_bank_init_amt,
                yrly_bank_init_amt
            FROM getObjectName("L","ent_yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) yr_txn
            ON acct.acct_num = yr_txn.acct_num
        LEFT JOIN
        (
            SELECT
                ucif,
                txn_strt_dt,
                annual_sales_turnover,
                v_legal_structure,
                v_org_size,
                v_industry_desc,
                nature_of_business,
                paidup_capital,
                incorp_dt,
                single_cp_ind
            FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) cust
            ON acct.ucif = cust.ucif
        LEFT JOIN
        (
            SELECT
                acct_num,
                cntpty_list,
                cntpty_dr_cnt_list,
                cntpty_dr_amt_list,
                cntpty_cr_cnt_list,
                cntpty_cr_amt_list,
                cntpty_v_final_al_list,
                cntpty_mule_mlex_info_source_list,
                cntpty_mule_mlex_resolution_list
            FROM getObjectName("L","ent_yr_rev_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) cntpty_rnk
            ON acct.acct_num = cntpty_rnk.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                SUM(CASE WHEN bank_init_man_ind = 0 THEN 1 ELSE 0 END) AS yrly_non_bank_init_cnt
            FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
              AND monetary_txn_ind = 1
              AND reversal_ind = 0
            GROUP BY acct_num
        ) bnk_cnt
            ON acct.acct_num = bnk_cnt.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                MIN(whitelist_domestic_no_outlier_ind) AS dom_no_mo_outlier_ind
            FROM getObjectName("L","ent_mo_dom_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY acct_num
        ) dom_mo_c
            ON acct.acct_num = dom_mo_c.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                MAX(whitelist_yrly_domestic_cnsty_ind) AS dom_12m_cnsty_ind
            FROM getObjectName("L","ent_yr_dom_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY acct_num
        ) dom_yr_c
            ON acct.acct_num = dom_yr_c.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                MIN(whitelist_frgn_ctry_cnsty_ind) AS fgn_ctry_cnsty_ind
            FROM getObjectName("L","ent_remt_ctry_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY acct_num
        ) fgn_ctry_c
            ON acct.acct_num = fgn_ctry_c.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                MIN(whitelist_frgn_ctry_dist_cnsty_ind) AS fgn_ctry_dist_cnsty_ind
            FROM getObjectName("L","ent_remt_ctry_dist_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY acct_num
        ) fgn_dist_c
            ON acct.acct_num = fgn_dist_c.acct_num
        LEFT JOIN
        (
            SELECT
                gcif,
                MAX(review_date) AS last_review_date,
                MAX(CASE WHEN raise_estr = 'Y' THEN 1 ELSE 0 END) AS estr_raised_ind
            FROM (
                SELECT DISTINCT
                    wim.v_external_instance_id AS workflow_id,
                    LPAD(CAST(cr.v_cust_cif_id AS STRING), 9, '0') AS gcif,
                    COALESCE(crra.f_estr_download, 'NA') AS raise_estr,
                    CAST(wim.d_updated_dtm AS DATE) AS review_date
                FROM getObjectName("L","si553014_trt_party_global","BDC_Hive.sg_eprd_tb_si","D","HIVE") pg
                INNER JOIN getObjectName("L","si553016_trt_party_local","BDC_Hive.sg_eprd_tb_si","D","HIVE") pl
                    ON LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(pl.v_ucif_id AS STRING), 16, '0')
                   AND pl.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                   AND pl.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                   AND pl.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                INNER JOIN getObjectName("L","si553001_trt_cross_reference","BDC_Hive.sg_eprd_tb_si","D","HIVE") cr
                    ON LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(cr.v_ucif_id AS STRING), 16, '0')
                   AND cr.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                   AND cr.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                   AND cr.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                INNER JOIN getObjectName("L","si557005_workflow_instance_mgr","BDC_Hive.my_eprd_tb_si","D","HIVE") wim
                    ON LPAD(CAST(wim.v_primary_entity_id AS STRING), 16, '0') = LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0')
                   AND wim.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                   AND wim.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                   AND wim.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                LEFT JOIN getObjectName("L","si557001_crr_risk_rating_approval","BDC_Hive.my_eprd_tb_si","D","HIVE") crra
                    ON LPAD(CAST(crra.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0')
                   AND crra.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                   AND crra.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                   AND crra.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                WHERE pg.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND pg.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND pg.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                  AND wim.v_extn_column_1 NOT LIKE 'CSC'
                  AND wim.v_status = 'COMPLETED'
                  AND CAST(wim.d_updated_dtm AS DATE)
                      BETWEEN DATE_SUB(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'), CAST('{FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD}' AS INT))
                          AND TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
            ) estr_raw
            GROUP BY gcif
        ) estr_ref
            ON LPAD(CAST(acct.gcif AS STRING), 9, '0') = estr_ref.gcif
        LEFT JOIN
        (
            SELECT
                acct_num,
                SUM(dly_g10_gmbl_cr_ind) AS dly_g10_gmbl_cr_ind_sum,
                MAX(br6_dly_clean_cr_threshold) AS br6_dly_clean_cr_threshold,
                SUM(CASE WHEN br6_dly_passthrough_ind = 1 THEN 1 ELSE 0 END) AS fl_6_n_days_hit,
                SUM(CASE WHEN br10_passthrough_ind = 1 THEN 1 ELSE 0 END) AS fl_10_n_days_hit
            FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY acct_num
        ) dly_txn
            ON acct.acct_num = dly_txn.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                SUM(dly_small_gmbl_cr_cnt) AS fl_3_sml_gmbl_cr_cnt,
                SORT_ARRAY(ARRAY_DISTINCT(FLATTEN(COLLECT_LIST(sens_gmbl_kywd_list)))) AS fl_3_gmbl_kw_list
            FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
              AND dly_g10_gmbl_cr_ind = 1
            GROUP BY acct_num
        ) br3
            ON acct.acct_num = br3.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                TRANSFORM(top10_arr, x -> x.txn_dt) AS fl_6_t10_hit_days_list,
                TRANSFORM(top10_arr, x -> x.cr_amt) AS fl_6_t10_hit_clean_cr_list,
                TRANSFORM(top10_arr, x -> x.dr_amt) AS fl_6_t10_hit_clean_dr_list,
                TRANSFORM(top10_arr, x -> x.ratio) AS fl_6_t10_hit_dr_cr_ratio_list
            FROM
            (
                SELECT
                    acct_num,
                    SORT_ARRAY(
                        COLLECT_LIST(
                            NAMED_STRUCT(
                                'rnk', rnk,
                                'txn_dt', txn_dt,
                                'cr_amt', br6_dly_clean_cr_amt,
                                'dr_amt', br6_dly_clean_dr_amt,
                                'ratio', br6_dly_clean_dr_cr_ratio
                            )
                        )
                    ) AS top10_arr
                FROM
                (
                    SELECT
                        acct_num,
                        txn_dt,
                        br6_dly_clean_cr_amt,
                        br6_dly_clean_dr_amt,
                        br6_dly_clean_dr_cr_ratio,
                        ROW_NUMBER() OVER (PARTITION BY acct_num ORDER BY br6_dly_clean_cr_amt DESC, txn_dt DESC) AS rnk
                    FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                      AND br6_dly_passthrough_ind = 1
                ) passthrough_rnk
                WHERE rnk <= 10
                GROUP BY acct_num
            ) br6_sorted
        ) br6_rnk
            ON acct.acct_num = br6_rnk.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                fl_9_mo_cash_dep_threshold,
                TRANSFORM(hit_arr, x -> x.amt) AS fl_9_hit_cash_dep_amt_list,
                TRANSFORM(hit_arr, x -> x.rview_mo) AS fl_9_hit_months_list
            FROM
            (
                SELECT
                    acct_num,
                    fl_9_mo_cash_dep_threshold,
                    SORT_ARRAY(
                        COLLECT_LIST(
                            NAMED_STRUCT(
                                'rview_mo', rview_mo,
                                'amt', fl_9_mo_cash_dep_amt
                            )
                        )
                    ) AS hit_arr
                FROM getObjectName("L","ent_mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                  AND fl_9_mo_cash_dep_amt > fl_9_mo_cash_dep_threshold
                GROUP BY
                    acct_num,
                    fl_9_mo_cash_dep_threshold
            ) br9_sorted
        ) br9_list
            ON acct.acct_num = br9_list.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                TRANSFORM(top10_arr, x -> x.txn_dt) AS fl_10_t10_hit_days_list,
                TRANSFORM(top10_arr, x -> x.cr_amt) AS fl_10_t10_hit_clean_cr_list,
                TRANSFORM(top10_arr, x -> x.dr_amt) AS fl_10_t10_hit_clean_dr_list,
                TRANSFORM(top10_arr, x -> x.ratio) AS fl_10_t10_hit_dr_cr_ratio_list
            FROM
            (
                SELECT
                    acct_num,
                    SORT_ARRAY(
                        COLLECT_LIST(
                            NAMED_STRUCT(
                                'rnk', rnk,
                                'txn_dt', txn_dt,
                                'cr_amt', br10_dly_clean_cr_amt,
                                'dr_amt', br10_dly_clean_dr_amt,
                                'ratio', br10_dly_clean_dr_cr_ratio
                            )
                        )
                    ) AS top10_arr
                FROM
                (
                    SELECT
                        acct_num,
                        txn_dt,
                        br10_dly_clean_cr_amt,
                        br10_dly_clean_dr_amt,
                        br10_dly_clean_dr_cr_ratio,
                        ROW_NUMBER() OVER (PARTITION BY acct_num ORDER BY br10_dly_clean_cr_amt DESC, txn_dt DESC) AS rnk
                    FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                      AND br10_passthrough_ind = 1
                ) passthrough_rnk
                WHERE rnk <= 10
                GROUP BY acct_num
            ) br10_sorted
        ) br10_rnk
            ON acct.acct_num = br10_rnk.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num,
                cr_lmt_amt,
                curr_bal_amt,
                bal_cr_lmt_ratio_pct,
                fl_oos_suspc_ln_hp AS fl_oos_suspc_ln_hp_yes,
                CASE
                    WHEN fl_oos_suspc_ln_hp = 0 THEN 1
                    WHEN fl_oos_suspc_ln_hp = 1 THEN 0
                    ELSE NULL
                END AS fl_oos_suspc_ln_hp_no
            FROM getObjectName("L","ent_mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) loan
            ON acct.acct_num = loan.acct_num
        LEFT JOIN
        (
            SELECT DISTINCT
                gcif
            FROM
            (
                SELECT
                    ucif,
                    gcif,
                    CASE WHEN COUNT(DISTINCT rview_mo) >= 4 THEN 1 ELSE 0 END AS fl_oos_suspc_cr_ch_crd
                FROM getObjectName("L","ent_mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                  AND fl_oos_suspc_cc_mo_ind = 1
                GROUP BY ucif, gcif

                UNION ALL

                SELECT
                    ucif,
                    gcif,
                    CASE WHEN COUNT(DISTINCT rview_mo) >= 4 THEN 1 ELSE 0 END AS fl_oos_suspc_cr_ch_crd
                FROM getObjectName("L","ent_mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                  AND fl_oos_suspc_charge_mo_ind = 1
                GROUP BY ucif, gcif
            ) cards_union
            WHERE fl_oos_suspc_cr_ch_crd = 1
        ) cards
            ON acct.gcif = cards.gcif
           AND TRIM(acct.prod_level5_desc) IN ('Credit Cards', 'Charge Cards')
    ) lvl1
    LEFT JOIN
    (
        SELECT
            br8_lvl1.acct_num,
            br8_lvl1.fl_8_new_incorp_ind,
            br8_lvl1.fl_8_new_acct_ind,
            br8_lvl1.fl_8_new_acct_30d_end_dt,
            SUM(d30.br8_dly_clean_cr_amt) AS fl_8_30d_clean_cr_amt
        FROM
        (
            SELECT
                acct.acct_num,
                cust.incorp_dt,
                acct.acct_opnd_dt,
                CASE WHEN cust.incorp_dt >= cust.txn_strt_dt THEN 1 ELSE 0 END AS fl_8_new_incorp_ind,
                CASE WHEN acct.acct_opnd_dt >= cust.txn_strt_dt THEN 1 ELSE 0 END AS fl_8_new_acct_ind,
                CASE
                    WHEN cust.incorp_dt >= cust.txn_strt_dt
                     AND acct.acct_opnd_dt >= cust.txn_strt_dt
                        THEN DATE_ADD(acct.acct_opnd_dt, 30)
                    ELSE NULL
                END AS fl_8_new_acct_30d_end_dt
            FROM
            (
                SELECT
                    acct_num,
                    ucif,
                    acct_opnd_dt
                FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) acct
            LEFT JOIN
            (
                SELECT
                    ucif,
                    txn_strt_dt,
                    incorp_dt
                FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
                  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
                  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) cust
                ON acct.ucif = cust.ucif
        ) br8_lvl1
        LEFT JOIN
        (
            SELECT
                acct_num,
                txn_dt,
                br8_dly_clean_cr_amt
            FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
              AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
              AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) d30
            ON br8_lvl1.acct_num = d30.acct_num
           AND d30.txn_dt >= br8_lvl1.acct_opnd_dt
           AND d30.txn_dt <= br8_lvl1.fl_8_new_acct_30d_end_dt
           AND br8_lvl1.fl_8_new_acct_ind = 1
           AND br8_lvl1.fl_8_new_incorp_ind = 1
        GROUP BY
            br8_lvl1.acct_num,
            br8_lvl1.fl_8_new_incorp_ind,
            br8_lvl1.fl_8_new_acct_ind,
            br8_lvl1.fl_8_new_acct_30d_end_dt
    ) br8_sum
        ON lvl1.acct_num = br8_sum.acct_num
) final_table
;
