WITH cust_prfl AS (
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
        legal_strc,
        idstry_desc,
        inc_dt,
        ast,
        sts,
        exp_dt,
        CASE
            WHEN legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
             AND (
                 UPPER(TRIM(sts)) IN ('DISSOLVED', 'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED')
                 OR COALESCE(DATEDIFF(exp_dt_updt_dt, exp_dt), 0) > 365
             )
                THEN 1
            ELSE 0
        END AS fl_4_outdated_info
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

acct_risk AS (
    SELECT
        gcif,
        ucif,
        COUNT(acct_num)                                                               AS n_accts,
        SUM(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END)                     AS n_casa_accts,
        SUM(CASE WHEN prod_hldng_type = 'Non CASA' THEN 1 ELSE 0 END)                 AS n_non_casa_accts,
        SUM(CASE WHEN prod_hldng_type = 'Other products' THEN 1 ELSE 0 END)           AS n_other_accts,
        COLLECT_SET(prod_hldng_type)                                                  AS prod_hldng_type,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_1_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_1_abnml_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_2_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_2_suspc_cntpty,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_3_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_3_ilgl_gmbl,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_5_profit_yes, 0)) >= 1
               OR SUM(COALESCE(fl_busn_rule_acct_5_nonprofit_yes, 0)) >= 1
             THEN 1 ELSE 0 END                                                        AS fl_5_abnml_frgn_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_6_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_6_passthrough_low_adb,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_7_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_7_sngl_cp_abnml_dep_wdrw,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_8_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_8_new_inc_abnml_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_9_yes, 0)) >= 1 THEN 1 ELSE 0 END    AS fl_9_abnml_cash_dep,
        CASE WHEN SUM(COALESCE(fl_busn_rule_acct_10_yes, 0)) >= 1 THEN 1 ELSE 0 END   AS fl_10_passthrough_cash_wdrw,
        CASE WHEN SUM(COALESCE(fl_oos_suspc_fd_yes, 0)) >= 1 THEN 1 ELSE 0 END        AS fl_oos_fd,
        CASE WHEN SUM(COALESCE(fl_oos_suspc_ln_hp_yes, 0)) >= 1 THEN 1 ELSE 0 END     AS fl_oos_suspc_ln_hp,
        CASE WHEN SUM(COALESCE(fl_oos_suspc_cc_yes, 0)) >= 1 THEN 1 ELSE 0 END        AS fl_oos_suspc_cc,
        CASE WHEN SUM(COALESCE(fl_whitelst_1_no_txn_acct, 0)) >= 1 THEN 1 ELSE 0 END  AS fl_whitelst_1_no_txn,
        CASE WHEN SUM(COALESCE(fl_whitelst_2_min_txn_acct, 0)) >= 1 THEN 1 ELSE 0 END AS fl_whitelst_2_min_txn,
        CASE WHEN SUM(COALESCE(fl_whitelst_3_bank_init_txn_acct, 0)) >= 1 THEN 1 ELSE 0 END AS fl_whitelst_3_bank_init_txn_only,
        SUM(COALESCE(fl_final_whitelist_acct, 0))                                     AS n_casa_whitelist_accts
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
        cntpty_list                       AS fl_2_suspc_cntpty_list,
        cntpty_dr_cnt_list                AS fl_2_suspc_cntpty_dr_cnt_list,
        cntpty_dr_amt_list                AS fl_2_suspc_cntpty_dr_amt_list,
        cntpty_cr_cnt_list                AS fl_2_suspc_cntpty_cr_cnt_list,
        cntpty_cr_amt_list                AS fl_2_suspc_cntpty_cr_amt_list,
        cntpty_final_al_list              AS fl_2_suspc_cntpty_final_al_list,
        cntpty_mule_mlex_info_source_list AS fl_2_suspc_cntpty_mule_mlex_info_source_list,
        cntpty_mule_mlex_resolution_list  AS fl_2_suspc_cntpty_mule_mlex_resolution_list
    FROM getObjectName("L","ent_yr_rev_cust_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

dly_cust_br3 AS (
    SELECT
        ucif,
        gcif,
        dly_small_gmbl_cr_cnt,
        sens_gmbl_kywd_list
    FROM getObjectName("L","ent_dly_cust_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND dly_g10_gmbl_cr_ind = 1
),

br3_custlvl_cnt AS (
    SELECT
        ucif,
        gcif,
        SUM(dly_small_gmbl_cr_cnt) AS fl_3_sml_gmbl_cr_cnt
    FROM dly_cust_br3
    GROUP BY ucif, gcif
),

br3_custlvl_kw AS (
    SELECT
        ucif,
        gcif,
        COLLECT_SET(CASE WHEN TRIM(kw.kywd) <> '' THEN TRIM(kw.kywd) ELSE NULL END) AS fl_3_gmbl_kw_list
    FROM dly_cust_br3
    LATERAL VIEW OUTER EXPLODE(SPLIT(COALESCE(sens_gmbl_kywd_list, ''), ',\\s*')) kw AS kywd
    GROUP BY ucif, gcif
),

yr_cust_src AS (
    SELECT
        ucif,
        gcif,
        legal_strc,
        paidup_cap,
        txn_end_dt_inc_dt_diff,
        tot_yrly_cr_amt,
        tot_yrly_dr_amt,
        fl_7_yrly_clean_cr_amt
    FROM getObjectName("L","ent_yr_rev_cust_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

br7_custlevel AS (
    SELECT
        ucif,
        gcif,
        fl_7_yrly_clean_cr_amt,
        tot_yrly_dr_amt AS fl_7_yrly_dr_amt,
        CASE
            WHEN fl_7_yrly_clean_cr_amt >= 100000 OR tot_yrly_dr_amt >= 100000 THEN 1
            ELSE 0
        END AS fl_7_sngl_cp_abnml_dep_wdrw_custlvl
    FROM yr_cust_src
    WHERE legal_strc = 'PVLT'
      AND COALESCE(paidup_cap, 0) <= 100
      AND txn_end_dt_inc_dt_diff <= 365
),

cust_assembled AS (
    SELECT
        cust_prfl.cal_dt,
        cust_prfl.gcif,
        cust_prfl.ucif,
        cust_prfl.wrkf_id,
        cust_prfl.cust_id,
        cust_prfl.rview_prd,
        cust_prfl.txn_strt_dt,
        cust_prfl.txn_end_dt,
        cust_prfl.inc_dt,
        ROUND(cust_prfl.ast, 2) AS ast,
        CASE
            WHEN SIZE(acct_risk.prod_hldng_type) = 0
              OR CONCAT_WS(' and ', SORT_ARRAY(acct_risk.prod_hldng_type)) = ''
                THEN 'No product holding'
            ELSE CONCAT_WS(' and ', SORT_ARRAY(acct_risk.prod_hldng_type))
        END AS prod_hldng,
        cust_prfl.nm,
        cust_prfl.legal_strc,
        cust_prfl.idstry_desc,
        COALESCE(acct_risk.n_accts, 0)                       AS n_accts,
        COALESCE(acct_risk.n_casa_accts, 0)                  AS n_casa_accts,
        COALESCE(acct_risk.n_non_casa_accts, 0)              AS n_non_casa_accts,
        COALESCE(acct_risk.n_other_accts, 0)                 AS n_other_accts,
        COALESCE(acct_risk.n_casa_whitelist_accts, 0)        AS n_casa_whitelist_accts,
        ROUND(yrly_txn.tot_yrly_cr_amt, 2)                   AS tot_yrly_cr_amt,
        COALESCE(acct_risk.fl_1_abnml_dep, 0)                AS fl_1_abnml_dep,
        COALESCE(acct_risk.fl_2_suspc_cntpty, 0)             AS fl_2_suspc_cntpty,
        CASE WHEN sus_cntpty_custlvl.fl_2_suspc_cntpty_list IS NOT NULL THEN 1 ELSE 0 END AS fl_2_suspc_cntpty_custlvl,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_dr_cnt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_dr_amt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_cr_cnt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_cr_amt_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_final_al_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_mule_mlex_info_source_list,
        sus_cntpty_custlvl.fl_2_suspc_cntpty_mule_mlex_resolution_list,
        acct_risk.fl_3_ilgl_gmbl,
        CASE WHEN br3_cnt.ucif IS NOT NULL THEN 1 ELSE 0 END AS fl_3_ilgl_gmbl_custlvl,
        br3_cnt.fl_3_sml_gmbl_cr_cnt,
        br3_kw.fl_3_gmbl_kw_list,
        COALESCE(cust_prfl.fl_4_outdated_info, 0)            AS fl_4_outdated_info,
        cust_prfl.sts                                        AS fl_4_sts,
        cust_prfl.exp_dt                                     AS fl_4_exp_dt,
        COALESCE(acct_risk.fl_5_abnml_frgn_dep, 0)           AS fl_5_abnml_frgn_dep,
        COALESCE(acct_risk.fl_6_passthrough_low_adb, 0)      AS fl_6_passthrough_low_adb,
        COALESCE(acct_risk.fl_7_sngl_cp_abnml_dep_wdrw, 0)   AS fl_7_sngl_cp_abnml_dep_wdrw,
        COALESCE(br7_custlevel.fl_7_sngl_cp_abnml_dep_wdrw_custlvl, 0) AS fl_7_sngl_cp_abnml_dep_wdrw_custlvl,
        ROUND(br7_custlevel.fl_7_yrly_clean_cr_amt, 2)       AS fl_7_yrly_clean_cr_amt,
        ROUND(br7_custlevel.fl_7_yrly_dr_amt, 2)             AS fl_7_yrly_dr_amt,
        COALESCE(acct_risk.fl_8_new_inc_abnml_dep, 0)        AS fl_8_new_inc_abnml_dep,
        COALESCE(acct_risk.fl_9_abnml_cash_dep, 0)           AS fl_9_abnml_cash_dep,
        COALESCE(acct_risk.fl_10_passthrough_cash_wdrw, 0)   AS fl_10_passthrough_cash_wdrw,
        COALESCE(acct_risk.fl_whitelst_1_no_txn, 0)          AS fl_whitelst_1_no_txn,
        COALESCE(acct_risk.fl_whitelst_2_min_txn, 0)         AS fl_whitelst_2_min_txn,
        COALESCE(acct_risk.fl_whitelst_3_bank_init_txn_only, 0) AS fl_whitelst_3_bank_init_txn_only,
        COALESCE(acct_risk.fl_oos_fd, 0)                     AS fl_oos_fd,
        COALESCE(acct_risk.fl_oos_suspc_ln_hp, 0)            AS fl_oos_suspc_ln_hp,
        COALESCE(acct_risk.fl_oos_suspc_cc, 0)               AS fl_oos_suspc_cc
    FROM cust_prfl
    LEFT JOIN acct_risk
        ON cust_prfl.gcif = acct_risk.gcif
    LEFT JOIN sus_cntpty_custlvl
        ON cust_prfl.gcif = sus_cntpty_custlvl.gcif
    LEFT JOIN br3_custlvl_cnt br3_cnt
        ON cust_prfl.gcif = br3_cnt.gcif
    LEFT JOIN br3_custlvl_kw br3_kw
        ON cust_prfl.gcif = br3_kw.gcif
    LEFT JOIN br7_custlevel
        ON cust_prfl.gcif = br7_custlevel.gcif
    LEFT JOIN yr_cust_src yrly_txn
        ON cust_prfl.gcif = yrly_txn.gcif
)

INSERT OVERWRITE TABLE getObjectName("L","ent_cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                                               AS cal_dt,
    CAST(gcif AS STRING)                                               AS gcif,
    CAST(ucif AS BIGINT)                                               AS ucif,
    CAST(wrkf_id AS STRING)                                            AS wrkf_id,
    CAST(cust_id AS STRING)                                            AS cust_id,
    CAST(rview_prd AS STRING)                                          AS rview_prd,
    CAST(txn_strt_dt AS DATE)                                          AS txn_strt_dt,
    CAST(txn_end_dt AS DATE)                                           AS txn_end_dt,
    CAST(inc_dt AS DATE)                                               AS inc_dt,
    CAST(ast AS DECIMAL(18,6))                                         AS ast,
    CAST(prod_hldng AS STRING)                                         AS prod_hldng,
    CAST(nm AS STRING)                                                 AS nm,
    CAST(legal_strc AS STRING)                                         AS legal_strc,
    CAST(idstry_desc AS STRING)                                        AS idstry_desc,
    CAST(n_accts AS BIGINT)                                            AS n_accts,
    CAST(n_casa_accts AS BIGINT)                                       AS n_casa_accts,
    CAST(n_non_casa_accts AS BIGINT)                                   AS n_non_casa_accts,
    CAST(n_other_accts AS BIGINT)                                      AS n_other_accts,
    CAST(n_casa_whitelist_accts AS BIGINT)                             AS n_casa_whitelist_accts,
    CAST(tot_yrly_cr_amt AS DECIMAL(18,6))                             AS tot_yrly_cr_amt,
    CAST(fl_1_abnml_dep AS TINYINT)                                    AS fl_1_abnml_dep,
    CAST(fl_2_suspc_cntpty AS TINYINT)                                 AS fl_2_suspc_cntpty,
    CAST(fl_2_suspc_cntpty_custlvl AS TINYINT)                         AS fl_2_suspc_cntpty_custlvl,
    CAST(fl_2_suspc_cntpty_list AS STRING)                             AS fl_2_suspc_cntpty_list,
    CAST(fl_2_suspc_cntpty_dr_cnt_list AS STRING)                      AS fl_2_suspc_cntpty_dr_cnt_list,
    CAST(fl_2_suspc_cntpty_dr_amt_list AS STRING)                      AS fl_2_suspc_cntpty_dr_amt_list,
    CAST(fl_2_suspc_cntpty_cr_cnt_list AS STRING)                      AS fl_2_suspc_cntpty_cr_cnt_list,
    CAST(fl_2_suspc_cntpty_cr_amt_list AS STRING)                      AS fl_2_suspc_cntpty_cr_amt_list,
    CAST(fl_2_suspc_cntpty_final_al_list AS STRING)                    AS fl_2_suspc_cntpty_final_al_list,
    CAST(fl_2_suspc_cntpty_mule_mlex_info_source_list AS STRING)       AS fl_2_suspc_cntpty_mule_mlex_info_source_list,
    CAST(fl_2_suspc_cntpty_mule_mlex_resolution_list AS STRING)        AS fl_2_suspc_cntpty_mule_mlex_resolution_list,
    CAST(fl_3_ilgl_gmbl AS TINYINT)                                    AS fl_3_ilgl_gmbl,
    CAST(fl_3_ilgl_gmbl_custlvl AS TINYINT)                            AS fl_3_ilgl_gmbl_custlvl,
    CAST(fl_3_sml_gmbl_cr_cnt AS BIGINT)                               AS fl_3_sml_gmbl_cr_cnt,
    fl_3_gmbl_kw_list,
    CAST(fl_4_outdated_info AS TINYINT)                                AS fl_4_outdated_info,
    CAST(fl_4_sts AS STRING)                                           AS fl_4_sts,
    CAST(fl_4_exp_dt AS DATE)                                          AS fl_4_exp_dt,
    CAST(fl_5_abnml_frgn_dep AS TINYINT)                               AS fl_5_abnml_frgn_dep,
    CAST(fl_6_passthrough_low_adb AS TINYINT)                          AS fl_6_passthrough_low_adb,
    CAST(fl_7_sngl_cp_abnml_dep_wdrw AS TINYINT)                       AS fl_7_sngl_cp_abnml_dep_wdrw,
    CAST(fl_7_sngl_cp_abnml_dep_wdrw_custlvl AS TINYINT)               AS fl_7_sngl_cp_abnml_dep_wdrw_custlvl,
    CAST(fl_7_yrly_clean_cr_amt AS DECIMAL(18,6))                      AS fl_7_yrly_clean_cr_amt,
    CAST(fl_7_yrly_dr_amt AS DECIMAL(18,6))                            AS fl_7_yrly_dr_amt,
    CAST(fl_8_new_inc_abnml_dep AS TINYINT)                            AS fl_8_new_inc_abnml_dep,
    CAST(fl_9_abnml_cash_dep AS TINYINT)                               AS fl_9_abnml_cash_dep,
    CAST(fl_10_passthrough_cash_wdrw AS TINYINT)                       AS fl_10_passthrough_cash_wdrw,
    CAST(fl_whitelst_1_no_txn AS TINYINT)                              AS fl_whitelst_1_no_txn,
    CAST(fl_whitelst_2_min_txn AS TINYINT)                             AS fl_whitelst_2_min_txn,
    CAST(fl_whitelst_3_bank_init_txn_only AS TINYINT)                  AS fl_whitelst_3_bank_init_txn_only,
    CAST(fl_oos_fd AS TINYINT)                                         AS fl_oos_fd,
    CAST(fl_oos_suspc_ln_hp AS TINYINT)                                AS fl_oos_suspc_ln_hp,
    CAST(fl_oos_suspc_cc AS TINYINT)                                   AS fl_oos_suspc_cc,
    CAST(
        COALESCE(fl_1_abnml_dep, 0)
        + COALESCE(fl_2_suspc_cntpty, 0)
        + COALESCE(fl_2_suspc_cntpty_custlvl, 0)
        + COALESCE(fl_3_ilgl_gmbl, 0)
        + COALESCE(fl_4_outdated_info, 0)
        + COALESCE(fl_5_abnml_frgn_dep, 0)
        + COALESCE(fl_6_passthrough_low_adb, 0)
        + COALESCE(fl_7_sngl_cp_abnml_dep_wdrw, 0)
        + COALESCE(fl_7_sngl_cp_abnml_dep_wdrw_custlvl, 0)
        + COALESCE(fl_8_new_inc_abnml_dep, 0)
        + COALESCE(fl_9_abnml_cash_dep, 0)
        + COALESCE(fl_10_passthrough_cash_wdrw, 0)
        AS INT
    )                                                                  AS n_casa_rf,
    CAST(
        COALESCE(fl_oos_fd, 0)
        + COALESCE(fl_oos_suspc_ln_hp, 0)
        + COALESCE(fl_oos_suspc_cc, 0)
        AS INT
    )                                                                  AS n_non_casa_rf,
    CAST(
        CASE
            WHEN n_casa_accts = n_casa_whitelist_accts
             AND fl_2_suspc_cntpty_custlvl = 0
             AND fl_3_ilgl_gmbl_custlvl = 0
             AND fl_4_outdated_info = 0
             AND fl_7_sngl_cp_abnml_dep_wdrw_custlvl = 0
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                                  AS final_casa_whitelist_ind,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_CUST_RISK_PRFL'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM cust_assembled

