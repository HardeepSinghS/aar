
INSERT OVERWRITE TABLE getObjectName("L","ent_cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH cust_base AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        txn_strt_dt,
        txn_end_dt,
        nm,
        v_legal_structure,
        v_industry_desc,
        incorp_dt,
        annual_sales_turnover,
        paidup_capital,
        nature_of_business,
        status,
        expiry_dt,
        CASE
            WHEN TRIM(v_legal_structure) IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
             AND (
                 UPPER(TRIM(status)) IN ('DISSOLVED', 'WINDING UP', 'STRICKING OFF', 'STRIKING OFF', 'EXPIRED', 'TERMINATED')
                 OR COALESCE(DATEDIFF(update_dt, expiry_dt), 0) > 365
             )
                THEN 1
            ELSE 0
        END AS fl_4_outdated_info
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

-- Customer-level daily gambling summary read from ENT_DLY_CUST_TXN_SUM (filtered to BR3 eligible legal structures)
dly_cust_txn_sum AS (
    SELECT
        cb.ucif,
        cb.gcif,
        dly.txn_dt,
        dly.rview_mo,
        dly.dly_small_gmbl_cr_cnt_custlvl,
        dly.sens_gmbl_kywd_list,
        dly.dly_g10_gmbl_cr_ind_custlvl
    FROM cust_base cb
    INNER JOIN (
        SELECT
            ucif,
            txn_dt,
            rview_mo,
            dly_small_gmbl_cr_cnt_custlvl,
            sens_gmbl_kywd_list,
            dly_g10_gmbl_cr_ind_custlvl
        FROM getObjectName("L","ent_dly_cust_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) dly
        ON cb.ucif = dly.ucif
    WHERE TRIM(cb.v_legal_structure) IN ('PVLT', 'SOLE', 'PTNR')
),

acct_risk AS (
    SELECT
        gcif,
        ucif,
        COUNT(acct_num) AS n_accts,
        SUM(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) AS n_casa_accts,
        SUM(CASE WHEN prod_hldng_type = 'Non CASA' THEN 1 ELSE 0 END) AS n_non_casa_accts,
        SUM(CASE WHEN prod_hldng_type = 'Other products' THEN 1 ELSE 0 END) AS n_other_accts,
        COLLECT_SET(prod_hldng_type) AS prod_hldng_type,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_1_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_1_abnml_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_2_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_2_suspc_cntpty,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_3_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_3_illegal_gmbl,
        CASE
            WHEN SUM(COALESCE(fl_busn_rule_acct_5_profit_yes, 0)) >= 1
              OR SUM(COALESCE(fl_busn_rule_acct_5_nonprofit_yes, 0)) >= 1
                THEN 1
            ELSE 0
        END AS fl_5_abnml_frgn_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_6_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_6_passthrough_lowadb,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_7_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_7_single_cp_abnml_inflw_outflw,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_8_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_8_new_incorp_abnml_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_9_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_9_abnml_cash_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_10_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_10_passthrough_cash_wdrw,
        CASE WHEN SUM(COALESCE(fl_oos_suspc_fd_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_oos_fd,
        CASE WHEN SUM(COALESCE(fl_oos_suspc_ln_hp_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_oos_suspc_ln_hp,
        CASE WHEN SUM(COALESCE(fl_oos_suspc_cr_ch_crd_yes, 0)) >= 1 THEN 1 ELSE 0 END AS fl_oos_suspc_cr_ch_crd,
        CASE WHEN SUM(COALESCE(fl_whitelst_1_no_txn_acct, 0)) >= 1 THEN 1 ELSE 0 END AS fl_whitelst_1_no_txn,
        CASE WHEN SUM(COALESCE(fl_whitelst_2_min_txn_acct, 0)) >= 1 THEN 1 ELSE 0 END AS fl_whitelst_2_min_txn,
        CASE WHEN SUM(COALESCE(fl_whitelst_3_bank_init_txn_acct, 0)) >= 1 THEN 1 ELSE 0 END AS fl_whitelst_3_bank_init_txn_only,
        CASE WHEN SUM(COALESCE(fl_whitelst_4_cnsty_acct, 0)) >= 1 THEN 1 ELSE 0 END AS fl_whitelst_4_cnsty,
        SUM(COALESCE(fl_final_whitelist_acct, 0)) AS n_casa_whitelist_accts
    FROM getObjectName("L","ent_acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    GROUP BY gcif, ucif
),

sus_cntpty_custlvl AS (
    SELECT
        gcif,
        ucif,
        cntpty_list AS fl_2_suspc_cntpty_list,
        cntpty_dr_cnt_list AS fl_2_suspc_cntpty_dr_cnt_list,
        cntpty_dr_amt_list AS fl_2_suspc_cntpty_dr_amt_list,
        cntpty_cr_cnt_list AS fl_2_suspc_cntpty_cr_cnt_list,
        cntpty_cr_amt_list AS fl_2_suspc_cntpty_cr_amt_list,
        cntpty_v_final_al_list AS fl_2_suspc_cntpty_final_al_list,
        cntpty_mule_mlex_info_source_list AS fl_2_suspc_cntpty_tag_list,
        cntpty_mule_mlex_resolution_list AS fl_2_suspc_cntpty_tag_resolution_list
    FROM getObjectName("L","ent_yr_rev_cntpty_cr_rnk_custlvl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

br3_custlvl AS (
    SELECT
        ucif,
        gcif,
        SUM(dly_small_gmbl_cr_cnt_custlvl) AS fl_3_sml_gmbl_cr_cnt,
        SORT_ARRAY(ARRAY_DISTINCT(FLATTEN(COLLECT_LIST(sens_gmbl_kywd_list)))) AS fl_3_gmbl_kw_list
    FROM dly_cust_txn_sum
    WHERE dly_g10_gmbl_cr_ind_custlvl = 1
    GROUP BY ucif, gcif
),

yrly_cust_mtrc AS (
    SELECT
        gcif,
        ucif,
        v_legal_structure,
        paidup_capital,
        txn_end_dt_incorp_dt_diff,
        single_cp_ind,
        tot_yrly_cr_amt,
        tot_yrly_dr_amt,
        fl_7_yrly_cr_amt_custlvl
    FROM getObjectName("L","ent_yr_rev_cust_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

br7_custlevel AS (
    SELECT
        ucif,
        gcif,
        fl_7_yrly_cr_amt_custlvl AS fl_7_yrly_clean_cr_amt,
        tot_yrly_dr_amt AS fl_7_yrly_dr_amt,
        CASE
            WHEN fl_7_yrly_cr_amt_custlvl >= 100000 OR tot_yrly_dr_amt >= 100000 THEN 1
            ELSE 0
        END AS fl_7_single_cp_abnml_inflw_outflw_custlvl
    FROM yrly_cust_mtrc
    WHERE TRIM(v_legal_structure) = 'PVLT'
      AND paidup_capital IS NOT NULL
      AND paidup_capital <= 100
      AND single_cp_ind = 1
      AND txn_end_dt_incorp_dt_diff IS NOT NULL
      AND txn_end_dt_incorp_dt_diff <= 365
),

a AS (
    SELECT
        cust_base.cal_dt,
        cust_base.gcif,
        cust_base.ucif,
        cust_base.wrkf_id,
        cust_base.cust_id,
        cust_base.rview_prd,
        cust_base.txn_strt_dt,
        cust_base.txn_end_dt,
        cust_base.incorp_dt,
        ROUND(cust_base.annual_sales_turnover, 2) AS annual_sales_turnover,
        ROUND(cust_base.paidup_capital, 2) AS paidup_capital,
        cust_base.nature_of_business,
        CASE
            WHEN SIZE(acct_risk.prod_hldng_type) = 0
              OR CONCAT_WS(' and ', SORT_ARRAY(acct_risk.prod_hldng_type)) = ''
                THEN 'No product holding'
            ELSE CONCAT_WS(' and ', SORT_ARRAY(acct_risk.prod_hldng_type))
        END AS prod_hldng,
        cust_base.nm,
        cust_base.v_legal_structure,
        cust_base.v_industry_desc,
        COALESCE(acct_risk.n_accts, 0) AS n_accts,
        COALESCE(acct_risk.n_casa_accts, 0) AS n_casa_accts,
        COALESCE(acct_risk.n_non_casa_accts, 0) AS n_non_casa_accts,
        COALESCE(acct_risk.n_other_accts, 0) AS n_other_accts,
        COALESCE(acct_risk.n_casa_whitelist_accts, 0) AS n_casa_whitelist_accts,
        ROUND(yrly_txn.tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt,
        COALESCE(acct_risk.fl_1_abnml_dep, 0) AS fl_1_abnml_dep,
        COALESCE(acct_risk.fl_2_suspc_cntpty, 0) AS fl_2_suspc_cntpty,
        CASE WHEN sus_cntpty_custlvl.fl_2_suspc_cntpty_list IS NOT NULL THEN 1 ELSE 0 END AS fl_2_suspc_cntpty_custlvl,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_dr_cnt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_dr_amt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_cr_cnt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_cr_amt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_final_al_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_tag_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_tag_resolution_list,
        COALESCE(acct_risk.fl_3_illegal_gmbl, 0) AS fl_3_ilgl_gmbl,
        CASE WHEN br3_custlvl.ucif IS NOT NULL THEN 1 ELSE 0 END AS fl_3_ilgl_gmbl_custlvl,
        br3_custlvl.fl_3_sml_gmbl_cr_cnt,
        br3_custlvl.fl_3_gmbl_kw_list,
        COALESCE(cust_base.fl_4_outdated_info, 0) AS fl_4_outdated_info,
        cust_base.status AS fl_4_status,
        cust_base.expiry_dt AS fl_4_expiry_dt,
        COALESCE(acct_risk.fl_5_abnml_frgn_dep, 0) AS fl_5_abnml_frgn_dep,
        COALESCE(acct_risk.fl_6_passthrough_lowadb, 0) AS fl_6_passthrough_lowadb,
        COALESCE(acct_risk.fl_7_single_cp_abnml_inflw_outflw, 0) AS fl_7_single_cp_abnml_inflw_outflw,
        COALESCE(br7_custlevel.fl_7_single_cp_abnml_inflw_outflw_custlvl, 0) AS fl_7_single_cp_abnml_inflw_outflw_custlvl,
        ROUND(br7_custlevel.fl_7_yrly_clean_cr_amt, 2) AS fl_7_yrly_clean_cr_amt,
        ROUND(br7_custlevel.fl_7_yrly_dr_amt, 2) AS fl_7_yrly_dr_amt,
        COALESCE(acct_risk.fl_8_new_incorp_abnml_dep, 0) AS fl_8_new_incorp_abnml_dep,
        COALESCE(acct_risk.fl_9_abnml_cash_dep, 0) AS fl_9_abnml_cash_dep,
        COALESCE(acct_risk.fl_10_passthrough_cash_wdrw, 0) AS fl_10_passthrough_cash_wdrw,
        COALESCE(acct_risk.fl_whitelst_1_no_txn, 0) AS fl_whitelst_1_no_txn,
        COALESCE(acct_risk.fl_whitelst_2_min_txn, 0) AS fl_whitelst_2_min_txn,
        COALESCE(acct_risk.fl_whitelst_3_bank_init_txn_only, 0) AS fl_whitelst_3_bank_init_txn_only,
        COALESCE(acct_risk.fl_whitelst_4_cnsty, 0) AS fl_whitelst_4_cnsty,
        COALESCE(acct_risk.fl_oos_fd, 0) AS fl_oos_fd,
        COALESCE(acct_risk.fl_oos_suspc_ln_hp, 0) AS fl_oos_suspc_ln_hp,
        COALESCE(acct_risk.fl_oos_suspc_cr_ch_crd, 0) AS fl_oos_suspc_cr_ch_crd
    FROM cust_base
    LEFT JOIN acct_risk
        ON cust_base.gcif = acct_risk.gcif
    LEFT JOIN sus_cntpty_custlvl
        ON cust_base.gcif = sus_cntpty_custlvl.gcif
    LEFT JOIN br3_custlvl
        ON cust_base.gcif = br3_custlvl.gcif
    LEFT JOIN br7_custlevel
        ON cust_base.gcif = br7_custlevel.gcif
    LEFT JOIN yrly_cust_mtrc yrly_txn
        ON cust_base.gcif = yrly_txn.gcif
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(a.gcif AS STRING) gcif,
    CAST(a.ucif AS BIGINT) ucif,
    CAST(a.wrkf_id AS STRING) wrkf_id,
    CAST(a.cust_id AS STRING) cust_id,
    CAST(a.rview_prd AS STRING) rview_prd,
    (TO_DATE(a.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(a.txn_end_dt)) txn_end_dt,
    (TO_DATE(a.incorp_dt)) incorp_dt,
    CAST(a.annual_sales_turnover AS DECIMAL(20,2)) annual_sales_turnover,
    CAST(a.paidup_capital AS DECIMAL(20,2)) paidup_capital,
    CAST(a.nature_of_business AS STRING) nature_of_business,
    CAST(a.prod_hldng AS STRING) prod_hldng,
    CAST(a.nm AS STRING) nm,
    CAST(a.v_legal_structure AS STRING) v_legal_structure,
    CAST(a.v_industry_desc AS STRING) v_industry_desc,
    CAST(a.n_accts AS BIGINT) n_accts,
    CAST(a.n_casa_accts AS BIGINT) n_casa_accts,
    CAST(a.n_non_casa_accts AS BIGINT) n_non_casa_accts,
    CAST(a.n_other_accts AS BIGINT) n_other_accts,
    CAST(a.n_casa_whitelist_accts AS BIGINT) n_casa_whitelist_accts,
    CAST(a.tot_yrly_cr_amt AS DECIMAL(20,2)) tot_yrly_cr_amt,
    CAST(a.fl_1_abnml_dep AS TINYINT) fl_1_abnml_dep,
    CAST(a.fl_2_suspc_cntpty AS TINYINT) fl_2_suspc_cntpty,
    CAST(a.fl_2_suspc_cntpty_custlvl AS TINYINT) fl_2_suspc_cntpty_custlvl,
    a.fl_2_suspc_cntpty_list,
    a.fl_2_suspc_cntpty_dr_cnt_list,
    a.fl_2_suspc_cntpty_dr_amt_list,
    a.fl_2_suspc_cntpty_cr_cnt_list,
    a.fl_2_suspc_cntpty_cr_amt_list,
    a.fl_2_suspc_cntpty_final_al_list,
    a.fl_2_suspc_cntpty_tag_list,
    a.fl_2_suspc_cntpty_tag_resolution_list,
    CAST(a.fl_3_ilgl_gmbl AS TINYINT) fl_3_ilgl_gmbl,
    CAST(a.fl_3_ilgl_gmbl_custlvl AS TINYINT) fl_3_ilgl_gmbl_custlvl,
    CAST(a.fl_3_sml_gmbl_cr_cnt AS BIGINT) fl_3_sml_gmbl_cr_cnt,
    a.fl_3_gmbl_kw_list,
    CAST(a.fl_4_outdated_info AS TINYINT) fl_4_outdated_info,
    CAST(a.fl_4_status AS STRING) fl_4_status,
    (TO_DATE(a.fl_4_expiry_dt)) fl_4_expiry_dt,
    CAST(a.fl_5_abnml_frgn_dep AS TINYINT) fl_5_abnml_frgn_dep,
    CAST(a.fl_6_passthrough_lowadb AS TINYINT) fl_6_passthrough_lowadb,
    CAST(a.fl_7_single_cp_abnml_inflw_outflw AS TINYINT) fl_7_single_cp_abnml_inflw_outflw,
    CAST(a.fl_7_single_cp_abnml_inflw_outflw_custlvl AS TINYINT) fl_7_single_cp_abnml_inflw_outflw_custlvl,
    CAST(a.fl_7_yrly_clean_cr_amt AS DECIMAL(20,2)) fl_7_yrly_clean_cr_amt,
    CAST(a.fl_7_yrly_dr_amt AS DECIMAL(20,2)) fl_7_yrly_dr_amt,
    CAST(a.fl_8_new_incorp_abnml_dep AS TINYINT) fl_8_new_incorp_abnml_dep,
    CAST(a.fl_9_abnml_cash_dep AS TINYINT) fl_9_abnml_cash_dep,
    CAST(a.fl_10_passthrough_cash_wdrw AS TINYINT) fl_10_passthrough_cash_wdrw,
    CAST(a.fl_whitelst_1_no_txn AS TINYINT) fl_whitelst_1_no_txn,
    CAST(a.fl_whitelst_2_min_txn AS TINYINT) fl_whitelst_2_min_txn,
    CAST(a.fl_whitelst_3_bank_init_txn_only AS TINYINT) fl_whitelst_3_bank_init_txn_only,
    CAST(a.fl_whitelst_4_cnsty AS TINYINT) fl_whitelst_4_cnsty,
    CAST(a.fl_oos_fd AS TINYINT) fl_oos_fd,
    CAST(a.fl_oos_suspc_ln_hp AS TINYINT) fl_oos_suspc_ln_hp,
    CAST(a.fl_oos_suspc_cr_ch_crd AS TINYINT) fl_oos_suspc_cr_ch_crd,
    CAST(
        COALESCE(a.fl_1_abnml_dep, 0)
        + COALESCE(a.fl_2_suspc_cntpty, 0)
        + COALESCE(a.fl_2_suspc_cntpty_custlvl, 0)
        + COALESCE(a.fl_3_ilgl_gmbl, 0)
        + COALESCE(a.fl_3_ilgl_gmbl_custlvl, 0)
        + COALESCE(a.fl_4_outdated_info, 0)
        + COALESCE(a.fl_5_abnml_frgn_dep, 0)
        + COALESCE(a.fl_6_passthrough_lowadb, 0)
        + COALESCE(a.fl_7_single_cp_abnml_inflw_outflw, 0)
        + COALESCE(a.fl_7_single_cp_abnml_inflw_outflw_custlvl, 0)
        + COALESCE(a.fl_8_new_incorp_abnml_dep, 0)
        + COALESCE(a.fl_9_abnml_cash_dep, 0)
        + COALESCE(a.fl_10_passthrough_cash_wdrw, 0) AS INT
    ) n_casa_rf,
    CAST(
        COALESCE(a.fl_oos_fd, 0)
        + COALESCE(a.fl_oos_suspc_ln_hp, 0)
        + COALESCE(a.fl_oos_suspc_cr_ch_crd, 0) AS INT
    ) n_non_casa_rf,
    CAST(
        CASE
            WHEN a.n_casa_accts > 0
             AND a.n_casa_accts = a.n_casa_whitelist_accts
             AND a.fl_2_suspc_cntpty_custlvl = 0
             AND a.fl_3_ilgl_gmbl_custlvl = 0
             AND a.fl_4_outdated_info = 0
             AND a.fl_7_single_cp_abnml_inflw_outflw_custlvl = 0
                THEN 1
            ELSE 0
        END AS TINYINT
    ) final_casa_whitelist_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_CUST_RISK_PRFL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM a
;
