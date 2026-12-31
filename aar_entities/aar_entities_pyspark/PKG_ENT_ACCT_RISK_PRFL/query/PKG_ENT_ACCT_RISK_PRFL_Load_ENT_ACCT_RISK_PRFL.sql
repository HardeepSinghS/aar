WITH acct_base AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        acct_num,
        prod_lvl4_desc,
        prod_lvl5_desc,
        prod_hldng_type,
        txn_strt_dt,
        txn_end_dt,
        curr_bal_amt,
        acct_opnd_dt,
        acct_age_days,
        anl_adb
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND acct_incl_ind = 1
),

acct_all AS (
    SELECT
        acct_num,
        ucif,
        acct_opnd_dt
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

cust AS (
    SELECT
        ucif,
        txn_strt_dt,
        nm,
        ast,
        legal_strc,
        org_size,
        idstry_desc,
        paidup_cap,
        inc_dt,
        sngl_cp_ind
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

yr_txn AS (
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
        fl_7_yrly_clean_cr_amt,
        fl_10_yrly_cash_wdrw_cnt,
        fl_6_yrly_cr_thrsh,
        fl_6_yrly_clean_cr_amt,
        fl_6_yrly_clean_dr_amt,
        fl_6_yrly_clean_cr_dr_ratio,
        yrly_non_bank_init_amt,
        yrly_bank_init_amt
    FROM getObjectName("L","ent_yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

cntpty_rnk AS (
    SELECT
        acct_num,
        cntpty_list,
        cntpty_dr_cnt_list,
        cntpty_dr_amt_list,
        cntpty_cr_cnt_list,
        cntpty_cr_amt_list,
        cntpty_final_al_list,
        cntpty_mule_mlex_info_source_list,
        cntpty_mule_mlex_resolution_list
    FROM getObjectName("L","ent_yr_rev_acct_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

dly_src AS (
    SELECT
        acct_num,
        txn_dt,
        dly_g10_gmbl_cr_ind,
        dly_small_gmbl_cr_cnt,
        sens_gmbl_kywd_list,
        br6_dly_clean_cr_thrsh,
        br6_dly_passthrough_ind,
        br6_dly_clean_cr_amt,
        br6_dly_clean_dr_amt,
        br6_dly_clean_dr_cr_ratio,
        br8_dly_clean_cr_amt,
        br10_passthrough_ind,
        br10_dly_clean_cr_amt,
        br10_dly_clean_dr_amt,
        br10_dly_clean_dr_cr_ratio
    FROM getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

dly_txn AS (
    SELECT
        acct_num,
        SUM(dly_g10_gmbl_cr_ind) AS dly_g10_gmbl_cr_ind_sum,
        br6_dly_clean_cr_thrsh,
        SUM(CASE WHEN br6_dly_passthrough_ind = 1 THEN 1 ELSE 0 END) AS fl_6_n_days_hit,
        SUM(CASE WHEN br10_passthrough_ind = 1 THEN 1 ELSE 0 END)    AS fl_10_n_days_hit
    FROM dly_src
    GROUP BY
        acct_num,
        br6_dly_clean_cr_thrsh
),

br3_cnt AS (
    SELECT
        acct_num,
        SUM(dly_small_gmbl_cr_cnt) AS fl_3_sml_gmbl_cr_cnt
    FROM dly_src
    WHERE dly_g10_gmbl_cr_ind = 1
    GROUP BY acct_num
),

br3_kw AS (
    SELECT
        acct_num,
        COLLECT_SET(CASE WHEN TRIM(kw.kywd) <> '' THEN TRIM(kw.kywd) ELSE NULL END) AS fl_3_gmbl_kw_list
    FROM dly_src
    LATERAL VIEW OUTER EXPLODE(SPLIT(COALESCE(sens_gmbl_kywd_list, ''), ',\\s*')) kw AS kywd
    WHERE dly_g10_gmbl_cr_ind = 1
    GROUP BY acct_num
),

br6_rnk AS (
    SELECT
        acct_num,
        COLLECT_LIST(CAST(txn_dt AS STRING))                    AS fl_6_t10_hit_days_list,
        COLLECT_LIST(FORMAT_NUMBER(br6_dly_clean_cr_amt, 2))    AS fl_6_t10_hit_clean_cr_list,
        COLLECT_LIST(FORMAT_NUMBER(br6_dly_clean_dr_amt, 2))    AS fl_6_t10_hit_clean_dr_list,
        COLLECT_LIST(CAST(br6_dly_clean_dr_cr_ratio AS DOUBLE)) AS fl_6_t10_hit_dr_cr_ratio_list
    FROM (
        SELECT
            acct_num,
            txn_dt,
            br6_dly_clean_cr_amt,
            br6_dly_clean_dr_amt,
            ROUND(br6_dly_clean_dr_cr_ratio, 2) AS br6_dly_clean_dr_cr_ratio,
            ROW_NUMBER() OVER (PARTITION BY acct_num ORDER BY br6_dly_clean_cr_amt DESC) AS rnk
        FROM dly_src
        WHERE br6_dly_passthrough_ind = 1
    ) passthrough_rnk
    WHERE rnk <= 10
    GROUP BY acct_num
),

br9_list AS (
    SELECT
        acct_num,
        fl_9_mo_cash_dep_thrsh,
        COLLECT_LIST(FORMAT_NUMBER(mo_cash_dep_amt, 2)) AS fl_9_hit_cash_dep_amt_list,
        COLLECT_LIST(CAST(rview_mo AS STRING))          AS fl_9_hit_months_list
    FROM getObjectName("L","ent_mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND mo_cash_dep_amt > fl_9_mo_cash_dep_thrsh
    GROUP BY
        acct_num,
        fl_9_mo_cash_dep_thrsh
),

br10_rnk AS (
    SELECT
        acct_num,
        COLLECT_LIST(CAST(txn_dt AS STRING))                     AS fl_10_t10_hit_days_list,
        COLLECT_LIST(FORMAT_NUMBER(br10_dly_clean_cr_amt, 2))    AS fl_10_t10_hit_clean_cr_list,
        COLLECT_LIST(FORMAT_NUMBER(br10_dly_clean_dr_amt, 2))    AS fl_10_t10_hit_clean_dr_list,
        COLLECT_LIST(CAST(br10_dly_clean_dr_cr_ratio AS DOUBLE)) AS fl_10_t10_hit_dr_cr_ratio_list
    FROM (
        SELECT
            acct_num,
            txn_dt,
            br10_dly_clean_cr_amt,
            br10_dly_clean_dr_amt,
            ROUND(br10_dly_clean_dr_cr_ratio, 2) AS br10_dly_clean_dr_cr_ratio,
            ROW_NUMBER() OVER (PARTITION BY acct_num ORDER BY br10_dly_clean_cr_amt DESC) AS rnk
        FROM dly_src
        WHERE br10_passthrough_ind = 1
    ) passthrough_rnk
    WHERE rnk <= 10
    GROUP BY acct_num
),

loan AS (
    SELECT
        acct_num,
        cr_lmt_amt,
        curr_bal_amt,
        bal_cr_lmt_reduc_pct,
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
),

cards AS (
    SELECT DISTINCT
        ucif,
        gcif
    FROM (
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
),

br8_lvl1 AS (
    SELECT
        a.acct_num,
        c.inc_dt,
        a.acct_opnd_dt,
        CASE WHEN c.inc_dt >= c.txn_strt_dt THEN 1 ELSE 0 END       AS fl_8_new_inc_ind,
        CASE WHEN a.acct_opnd_dt >= c.txn_strt_dt THEN 1 ELSE 0 END AS fl_8_new_acct_ind,
        CASE
            WHEN c.inc_dt >= c.txn_strt_dt AND a.acct_opnd_dt >= c.txn_strt_dt
                THEN DATE_ADD(a.acct_opnd_dt, 30)
            ELSE NULL
        END AS fl_8_new_acct_30d_end_dt
    FROM acct_all a
    LEFT JOIN cust c
        ON a.ucif = c.ucif
),

br8_sum AS (
    SELECT
        b.acct_num,
        b.fl_8_new_inc_ind,
        b.fl_8_new_acct_ind,
        b.fl_8_new_acct_30d_end_dt,
        SUM(d.br8_dly_clean_cr_amt) AS fl_8_30d_clean_cr_amt
    FROM br8_lvl1 b
    LEFT JOIN dly_src d
        ON b.acct_num = d.acct_num
       AND d.txn_dt <= b.fl_8_new_acct_30d_end_dt
       AND b.fl_8_new_acct_ind = 1
       AND b.fl_8_new_inc_ind = 1
    GROUP BY
        b.acct_num,
        b.fl_8_new_inc_ind,
        b.fl_8_new_acct_ind,
        b.fl_8_new_acct_30d_end_dt
),

lvl1 AS (
    SELECT
        acct.cal_dt,
        acct.gcif,
        acct.ucif,
        acct.wrkf_id,
        acct.rview_prd,
        acct.acct_num,
        acct.prod_lvl4_desc,
        acct.prod_lvl5_desc,
        acct.prod_hldng_type,
        acct.txn_strt_dt,
        acct.txn_end_dt,
        ROUND(acct.curr_bal_amt, 2)                                     AS curr_bal_amt,
        ROUND(yr_txn.tot_yrly_cr_amt, 2)                                AS tot_yrly_cr_amt,
        yr_txn.yrly_non_bank_init_amt,
        ROUND(yr_txn.max_mo_cr_amt, 2)                                  AS max_mo_cr_amt,
        ROUND(yr_txn.max_mo_dr_amt, 2)                                  AS max_mo_dr_amt,
        COALESCE(yr_txn.tot_yrly_cr_cnt, 0) + COALESCE(yr_txn.tot_yrly_dr_cnt, 0) AS acct_txn_cnt,
        ROUND(CAST(cust.ast AS DOUBLE), 2)                              AS ast,
        cust.nm,
        cust.legal_strc,
        cust.idstry_desc,
        cust.org_size,
        ROUND(CAST(cust.paidup_cap AS DOUBLE), 2)                       AS paidup_cap,
        cust.inc_dt,
        acct.acct_opnd_dt,
        acct.acct_age_days,
        yr_txn.yrly_bank_init_amt,
        yr_txn.fl_1_yrly_clean_cr_amt                                   AS fl_1_clean_cr_amt,
        CASE
            WHEN yr_txn.fl_1_yrly_clean_cr_amt > 0 AND cust.ast > 0
                THEN yr_txn.fl_1_yrly_clean_cr_amt / (CASE WHEN cust.ast = 0 THEN NULL ELSE cust.ast END)
            ELSE 0
        END                                                             AS fl_1_clean_cr_ast_ratio,
        cntpty_rnk.cntpty_list                                          AS fl_2_suspc_cntpty_list,
        cntpty_rnk.cntpty_dr_cnt_list                                   AS fl_2_suspc_cntpty_dr_cnt_list,
        cntpty_rnk.cntpty_dr_amt_list                                   AS fl_2_suspc_cntpty_dr_amt_list,
        cntpty_rnk.cntpty_cr_cnt_list                                   AS fl_2_suspc_cntpty_cr_cnt_list,
        cntpty_rnk.cntpty_cr_amt_list                                   AS fl_2_suspc_cntpty_cr_amt_list,
        cntpty_rnk.cntpty_final_al_list                                 AS fl_2_suspc_cntpty_final_al_list,
        cntpty_rnk.cntpty_mule_mlex_info_source_list                    AS fl_2_suspc_cntpty_mule_mlex_info_source_list,
        cntpty_rnk.cntpty_mule_mlex_resolution_list                     AS fl_2_suspc_cntpty_mule_mlex_resolution_list,
        dly_txn.dly_g10_gmbl_cr_ind_sum                                 AS fl_3_dly_g10_gmbl_cr_ind_sum,
        br3_cnt.fl_3_sml_gmbl_cr_cnt,
        br3_kw.fl_3_gmbl_kw_list,
        yr_txn.fl_5_yrly_frgn_cr_amt                                    AS fl_5_fgn_cr_amt,
        CASE
            WHEN cust.legal_strc IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') THEN 0.5 * cust.ast
            WHEN cust.legal_strc IN ('TRUS', 'CLUB', 'COOP') THEN 25000
            ELSE 0
        END                                                             AS fl_5_frgn_cr_thrsh,
        dly_txn.br6_dly_clean_cr_thrsh,
        yr_txn.fl_6_yrly_cr_thrsh,
        yr_txn.fl_6_yrly_clean_cr_amt,
        yr_txn.fl_6_yrly_clean_dr_amt,
        yr_txn.fl_6_yrly_clean_cr_dr_ratio                              AS fl_6_yrly_dr_cr_ratio,
        CASE
            WHEN yr_txn.fl_6_yrly_cr_thrsh > 0
             AND yr_txn.fl_6_yrly_clean_cr_amt > yr_txn.fl_6_yrly_cr_thrsh
             AND yr_txn.fl_6_yrly_clean_cr_dr_ratio > 0.95
                THEN 1
            ELSE 0
        END                                                             AS fl_6_yrly_passthrough_ind,
        acct.anl_adb                                                    AS fl_6_anl_adb,
        dly_txn.fl_6_n_days_hit,
        br6_rnk.fl_6_t10_hit_days_list,
        br6_rnk.fl_6_t10_hit_clean_cr_list,
        br6_rnk.fl_6_t10_hit_clean_dr_list,
        br6_rnk.fl_6_t10_hit_dr_cr_ratio_list,
        yr_txn.fl_7_yrly_clean_cr_amt,
        yr_txn.tot_yrly_dr_amt                                          AS fl_7_yrly_dr_amt,
        DATEDIFF(CONCAT('{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '-', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'), '-', LPAD('{FCC_DM.VAR_TRAN_END_DT_DD_STD}', 2, '0')), cust.inc_dt)                    AS fl_7_days_incorporated,
        cust.sngl_cp_ind                                                AS fl_7_sngl_cp_ind,
        br9_list.fl_9_hit_cash_dep_amt_list,
        br9_list.fl_9_hit_months_list,
        br9_list.fl_9_mo_cash_dep_thrsh,
        dly_txn.fl_10_n_days_hit,
        br10_rnk.fl_10_t10_hit_days_list,
        br10_rnk.fl_10_t10_hit_clean_cr_list,
        br10_rnk.fl_10_t10_hit_clean_dr_list,
        br10_rnk.fl_10_t10_hit_dr_cr_ratio_list,
        yr_txn.fl_10_yrly_cash_wdrw_cnt                                 AS fl_10_cash_wdrw_cnt,
        loan.bal_cr_lmt_reduc_pct                                       AS fl_oos_ln_bal_cr_lmt_reduc_pct,
        loan.cr_lmt_amt                                                 AS fl_oos_ln_cr_lmt,
        loan.fl_oos_suspc_ln_hp_yes,
        loan.fl_oos_suspc_ln_hp_no,
        CASE
            WHEN cards.gcif IS NOT NULL AND acct.prod_lvl5_desc IN ('Credit Cards', 'Charge Cards') THEN 1
            WHEN cards.gcif IS NULL     AND acct.prod_lvl5_desc IN ('Credit Cards', 'Charge Cards') THEN 0
        END                                                             AS fl_oos_suspc_cc_yes,
        CASE
            WHEN cards.gcif IS NOT NULL AND acct.prod_lvl5_desc IN ('Credit Cards', 'Charge Cards') THEN 0
            WHEN cards.gcif IS NULL     AND acct.prod_lvl5_desc IN ('Credit Cards', 'Charge Cards') THEN 1
        END                                                             AS fl_oos_suspc_cc_no
    FROM acct_base acct
    LEFT JOIN yr_txn
        ON acct.acct_num = yr_txn.acct_num
    LEFT JOIN cust
        ON acct.ucif = cust.ucif
    LEFT JOIN cntpty_rnk
        ON acct.acct_num = cntpty_rnk.acct_num
    LEFT JOIN dly_txn
        ON acct.acct_num = dly_txn.acct_num
    LEFT JOIN br3_cnt
        ON acct.acct_num = br3_cnt.acct_num
    LEFT JOIN br3_kw
        ON acct.acct_num = br3_kw.acct_num
    LEFT JOIN br6_rnk
        ON acct.acct_num = br6_rnk.acct_num
    LEFT JOIN br9_list
        ON acct.acct_num = br9_list.acct_num
    LEFT JOIN br10_rnk
        ON acct.acct_num = br10_rnk.acct_num
    LEFT JOIN loan
        ON acct.acct_num = loan.acct_num
    LEFT JOIN cards
        ON acct.gcif = cards.gcif
),

rules_eval AS (
    SELECT
        lvl1.*,
        br8_sum.fl_8_new_inc_ind,
        br8_sum.fl_8_new_acct_ind,
        br8_sum.fl_8_new_acct_30d_end_dt,
        br8_sum.fl_8_30d_clean_cr_amt,
        CASE
            WHEN lvl1.ast > 0
             AND lvl1.fl_1_clean_cr_amt > 0
             AND (lvl1.fl_1_clean_cr_amt / (CASE WHEN lvl1.ast = 0 THEN NULL ELSE lvl1.ast END)) > 2
             AND lvl1.legal_strc IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND (
                 lvl1.fl_1_clean_cr_amt = 0
                 OR lvl1.ast = 0
                 OR (lvl1.fl_1_clean_cr_amt / (CASE WHEN lvl1.ast = 0 THEN NULL ELSE lvl1.ast END)) <= 2
                 OR lvl1.legal_strc NOT IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
             )
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_1_yes,
        CASE
            WHEN lvl1.fl_2_suspc_cntpty_list IS NOT NULL AND lvl1.prod_hldng_type = 'CASA' THEN 1
            WHEN lvl1.fl_2_suspc_cntpty_list IS NULL     AND lvl1.prod_hldng_type = 'CASA' THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_2_yes,
        CASE
            WHEN lvl1.fl_3_dly_g10_gmbl_cr_ind_sum >= 1
             AND lvl1.legal_strc IN ('PVLT', 'SOLE', 'PTNR')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND (
                 lvl1.legal_strc NOT IN ('PVLT', 'SOLE', 'PTNR')
                 OR COALESCE(lvl1.fl_3_dly_g10_gmbl_cr_ind_sum, 0) = 0
             )
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_3_yes,
        CASE
            WHEN lvl1.fl_5_fgn_cr_amt > lvl1.fl_5_frgn_cr_thrsh
             AND lvl1.ast > 0
             AND lvl1.legal_strc IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA' THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_5_profit_yes,
        CASE
            WHEN lvl1.fl_5_fgn_cr_amt > lvl1.fl_5_frgn_cr_thrsh
             AND lvl1.legal_strc IN ('TRUS', 'CLUB', 'COOP')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA' THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_5_nonprofit_yes,
        CASE
            WHEN (lvl1.fl_6_yrly_passthrough_ind = 1 OR lvl1.fl_6_n_days_hit >= 1)
             AND COALESCE(lvl1.fl_6_anl_adb, 0) <= 100
             AND lvl1.legal_strc IN ('PROF', 'SOLE', 'PTNR')
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND (
                 lvl1.legal_strc NOT IN ('PROF', 'SOLE', 'PTNR')
                 OR COALESCE(lvl1.fl_6_anl_adb, 0) > 100
                 OR (COALESCE(lvl1.fl_6_yrly_passthrough_ind, 0) = 0 AND COALESCE(lvl1.fl_6_n_days_hit, 0) = 0)
             )
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_6_yes,
        CASE
            WHEN lvl1.legal_strc = 'PVLT'
             AND COALESCE(lvl1.paidup_cap, 0) <= 100
             AND DATEDIFF(lvl1.txn_end_dt, lvl1.inc_dt) <= 365
             AND lvl1.fl_7_sngl_cp_ind = 1
             AND (lvl1.fl_7_yrly_clean_cr_amt >= 100000 OR lvl1.fl_7_yrly_dr_amt >= 100000)
             AND lvl1.prod_hldng_type = 'CASA'
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND (
                 lvl1.legal_strc != 'PVLT'
                 OR COALESCE(lvl1.paidup_cap, 0) > 100
                 OR DATEDIFF(lvl1.txn_end_dt, lvl1.inc_dt) > 365
                 OR COALESCE(lvl1.fl_7_sngl_cp_ind, 0) != 1
                 OR (lvl1.fl_7_yrly_clean_cr_amt < 100000 AND lvl1.fl_7_yrly_dr_amt < 100000)
             )
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_7_yes,
        CASE
            WHEN lvl1.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
             AND lvl1.org_size IN ('MC', 'MI')
             AND lvl1.prod_hldng_type = 'CASA'
             AND br8_sum.fl_8_new_inc_ind = 1
             AND br8_sum.fl_8_new_acct_ind = 1
             AND br8_sum.fl_8_30d_clean_cr_amt > 25000
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND (
                 lvl1.legal_strc NOT IN ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
                 OR lvl1.org_size NOT IN ('MC', 'MI')
                 OR COALESCE(br8_sum.fl_8_new_inc_ind, 0) = 0
                 OR COALESCE(br8_sum.fl_8_new_acct_ind, 0) = 0
                 OR br8_sum.fl_8_30d_clean_cr_amt <= 25000
             )
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_8_yes,
        CASE
            WHEN lvl1.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND lvl1.prod_hldng_type = 'CASA'
             AND lvl1.org_size IN ('MC', 'MI')
             AND TRIM(UPPER(lvl1.idstry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
             AND (
                 TRIM(UPPER(lvl1.idstry_desc)) NOT LIKE '%FOOD%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%WHOLESALE%'
             )
             AND (
                 TRIM(UPPER(lvl1.idstry_desc)) NOT LIKE '%BEVERAGE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%WHOLESALE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%PACKING%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%GROWING%'
             )
             AND lvl1.fl_9_hit_months_list IS NOT NULL
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA'
             AND NOT (
                 lvl1.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
                 AND lvl1.org_size IN ('MC', 'MI')
                 AND TRIM(UPPER(lvl1.idstry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
                 AND (
                     TRIM(UPPER(lvl1.idstry_desc)) NOT LIKE '%FOOD%'
                     OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%WHOLESALE%'
                 )
                 AND (
                     TRIM(UPPER(lvl1.idstry_desc)) NOT LIKE '%BEVERAGE%'
                     OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%WHOLESALE%'
                     OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%PACKING%'
                     OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%GROWING%'
                 )
                 AND lvl1.fl_9_hit_months_list IS NOT NULL
             )
                THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_9_yes,
        CASE
            WHEN lvl1.org_size IN ('MC', 'MI')
             AND lvl1.prod_hldng_type = 'CASA'
             AND lvl1.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
             AND TRIM(UPPER(lvl1.idstry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
             AND (
                 TRIM(UPPER(lvl1.idstry_desc)) NOT LIKE '%FOOD%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%WHOLESALE%'
             )
             AND (
                 TRIM(UPPER(lvl1.idstry_desc)) NOT LIKE '%BEVERAGE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%MANUFACTURE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%WHOLESALE%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%PACKING%'
                 OR TRIM(UPPER(lvl1.idstry_desc)) LIKE '%GROWING%'
             )
             AND (lvl1.fl_10_n_days_hit >= 1 OR lvl1.fl_10_cash_wdrw_cnt >= 300)
                THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA' THEN 0
            ELSE NULL
        END AS fl_busn_rule_acct_10_yes,
        CASE
            WHEN lvl1.prod_lvl4_desc = 'Term Deposits' AND COALESCE(lvl1.curr_bal_amt, 0) > 0 THEN 1
            ELSE NULL
        END AS fl_oos_suspc_fd_yes,
        CASE
            WHEN COALESCE(lvl1.max_mo_cr_amt, 0) = 0 AND COALESCE(lvl1.max_mo_dr_amt, 0) = 0 AND lvl1.prod_hldng_type = 'CASA' THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA' AND COALESCE(lvl1.max_mo_cr_amt, 0) > 0 AND COALESCE(lvl1.max_mo_dr_amt, 0) > 0 THEN 0
            ELSE NULL
        END AS fl_whitelst_1_no_txn_acct,
        CASE
            WHEN COALESCE(lvl1.max_mo_cr_amt, 0) < 1000 AND COALESCE(lvl1.max_mo_dr_amt, 0) < 1000 AND lvl1.prod_hldng_type = 'CASA' THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA' AND COALESCE(lvl1.max_mo_cr_amt, 0) >= 1000 AND COALESCE(lvl1.max_mo_dr_amt, 0) >= 1000 THEN 0
            ELSE NULL
        END AS fl_whitelst_2_min_txn_acct,
        CASE
            WHEN lvl1.yrly_bank_init_amt > 0 AND COALESCE(lvl1.yrly_non_bank_init_amt, 0) = 0 AND lvl1.prod_hldng_type = 'CASA' THEN 1
            WHEN lvl1.prod_hldng_type = 'CASA' AND COALESCE(lvl1.yrly_non_bank_init_amt, 0) > 0 THEN 0
            ELSE NULL
        END AS fl_whitelst_3_bank_init_txn_acct
    FROM lvl1
    LEFT JOIN br8_sum
        ON lvl1.acct_num = br8_sum.acct_num
)

INSERT OVERWRITE TABLE getObjectName("L","ent_acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                                               AS cal_dt,
    CAST(gcif AS STRING)                                               AS gcif,
    CAST(ucif AS BIGINT)                                               AS ucif,
    CAST(wrkf_id AS STRING)                                            AS wrkf_id,
    CAST(rview_prd AS STRING)                                          AS rview_prd,
    CAST(acct_num AS STRING)                                           AS acct_num,
    CAST(prod_lvl4_desc AS STRING)                                     AS prod_lvl4_desc,
    CAST(prod_lvl5_desc AS STRING)                                     AS prod_lvl5_desc,
    CAST(prod_hldng_type AS STRING)                                    AS prod_hldng_type,
    CAST(txn_strt_dt AS DATE)                                          AS txn_strt_dt,
    CAST(txn_end_dt AS DATE)                                           AS txn_end_dt,
    CAST(curr_bal_amt AS DECIMAL(18,6))                                AS curr_bal_amt,
    CAST(tot_yrly_cr_amt AS DECIMAL(18,6))                             AS tot_yrly_cr_amt,
    CAST(max_mo_cr_amt AS DECIMAL(18,6))                               AS max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(18,6))                               AS max_mo_dr_amt,
    CAST(acct_txn_cnt AS BIGINT)                                       AS acct_txn_cnt,
    CAST(ast AS DECIMAL(18,6))                                         AS ast,
    CAST(nm AS STRING)                                                 AS nm,
    CAST(legal_strc AS STRING)                                         AS legal_strc,
    CAST(idstry_desc AS STRING)                                        AS idstry_desc,
    CAST(org_size AS STRING)                                           AS org_size,
    CAST(paidup_cap AS DECIMAL(18,6))                                  AS paidup_cap,
    CAST(inc_dt AS DATE)                                               AS inc_dt,
    CAST(acct_opnd_dt AS DATE)                                         AS acct_opnd_dt,
    CAST(acct_age_days AS INT)                                         AS acct_age_days,
    CAST(fl_1_clean_cr_amt AS DECIMAL(18,6))                           AS fl_1_clean_cr_amt,
    CAST(fl_1_clean_cr_ast_ratio AS DECIMAL(18,6))                     AS fl_1_clean_cr_ast_ratio,
    CAST(fl_2_suspc_cntpty_list AS STRING)                             AS fl_2_suspc_cntpty_list,
    CAST(fl_2_suspc_cntpty_dr_cnt_list AS STRING)                      AS fl_2_suspc_cntpty_dr_cnt_list,
    CAST(fl_2_suspc_cntpty_dr_amt_list AS STRING)                      AS fl_2_suspc_cntpty_dr_amt_list,
    CAST(fl_2_suspc_cntpty_cr_cnt_list AS STRING)                      AS fl_2_suspc_cntpty_cr_cnt_list,
    CAST(fl_2_suspc_cntpty_cr_amt_list AS STRING)                      AS fl_2_suspc_cntpty_cr_amt_list,
    CAST(fl_2_suspc_cntpty_final_al_list AS STRING)                    AS fl_2_suspc_cntpty_final_al_list,
    CAST(fl_2_suspc_cntpty_mule_mlex_info_source_list AS STRING)       AS fl_2_suspc_cntpty_mule_mlex_info_source_list,
    CAST(fl_2_suspc_cntpty_mule_mlex_resolution_list AS STRING)        AS fl_2_suspc_cntpty_mule_mlex_resolution_list,
    CAST(fl_3_sml_gmbl_cr_cnt AS BIGINT)                               AS fl_3_sml_gmbl_cr_cnt,
    fl_3_gmbl_kw_list,
    CAST(fl_5_fgn_cr_amt AS DECIMAL(18,6))                             AS fl_5_fgn_cr_amt,
    CAST(fl_5_frgn_cr_thrsh AS DECIMAL(18,6))                          AS fl_5_frgn_cr_thrsh,
    CAST(br6_dly_clean_cr_thrsh AS DECIMAL(18,6))                      AS br6_dly_clean_cr_thrsh,
    CAST(fl_6_yrly_cr_thrsh AS DECIMAL(18,6))                          AS fl_6_yrly_cr_thrsh,
    CAST(fl_6_yrly_clean_cr_amt AS DECIMAL(18,6))                      AS fl_6_yrly_clean_cr_amt,
    CAST(fl_6_yrly_clean_dr_amt AS DECIMAL(18,6))                      AS fl_6_yrly_clean_dr_amt,
    CAST(fl_6_yrly_dr_cr_ratio AS DECIMAL(18,6))                       AS fl_6_yrly_dr_cr_ratio,
    CAST(fl_6_yrly_passthrough_ind AS TINYINT)                         AS fl_6_yrly_passthrough_ind,
    CAST(fl_6_anl_adb AS DECIMAL(18,6))                                AS fl_6_anl_adb,
    CAST(fl_6_n_days_hit AS BIGINT)                                    AS fl_6_n_days_hit,
    fl_6_t10_hit_days_list,
    fl_6_t10_hit_clean_cr_list,
    fl_6_t10_hit_clean_dr_list,
    fl_6_t10_hit_dr_cr_ratio_list,
    CAST(fl_7_yrly_clean_cr_amt AS DECIMAL(18,6))                      AS fl_7_yrly_clean_cr_amt,
    CAST(fl_7_yrly_dr_amt AS DECIMAL(18,6))                            AS fl_7_yrly_dr_amt,
    CAST(fl_7_days_incorporated AS INT)                                AS fl_7_days_incorporated,
    CAST(fl_7_sngl_cp_ind AS TINYINT)                                  AS fl_7_sngl_cp_ind,
    CAST(fl_8_new_inc_ind AS TINYINT)                                  AS fl_8_new_inc_ind,
    CAST(fl_8_new_acct_ind AS TINYINT)                                 AS fl_8_new_acct_ind,
    CAST(fl_8_new_acct_30d_end_dt AS DATE)                             AS fl_8_new_acct_30d_end_dt,
    CAST(fl_8_30d_clean_cr_amt AS DECIMAL(18,6))                       AS fl_8_30d_clean_cr_amt,
    fl_9_hit_cash_dep_amt_list,
    fl_9_hit_months_list,
    CAST(fl_9_mo_cash_dep_thrsh AS DECIMAL(18,6))                      AS fl_9_mo_cash_dep_thrsh,
    CAST(fl_10_n_days_hit AS BIGINT)                                   AS fl_10_n_days_hit,
    fl_10_t10_hit_days_list,
    fl_10_t10_hit_clean_cr_list,
    fl_10_t10_hit_clean_dr_list,
    fl_10_t10_hit_dr_cr_ratio_list,
    CAST(fl_10_cash_wdrw_cnt AS INT)                                   AS fl_10_cash_wdrw_cnt,
    CAST(fl_oos_ln_bal_cr_lmt_reduc_pct AS DECIMAL(18,6))              AS fl_oos_ln_bal_cr_lmt_reduc_pct,
    CAST(fl_oos_ln_cr_lmt AS DECIMAL(18,6))                            AS fl_oos_ln_cr_lmt,
    CAST(fl_busn_rule_acct_1_yes AS TINYINT)                           AS fl_busn_rule_acct_1_yes,
    CAST(CASE WHEN fl_busn_rule_acct_1_yes = 1 THEN 0 WHEN fl_busn_rule_acct_1_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_1_no,
    CAST(fl_busn_rule_acct_2_yes AS TINYINT)                           AS fl_busn_rule_acct_2_yes,
    CAST(CASE WHEN fl_busn_rule_acct_2_yes = 1 THEN 0 WHEN fl_busn_rule_acct_2_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_2_no,
    CAST(fl_busn_rule_acct_3_yes AS TINYINT)                           AS fl_busn_rule_acct_3_yes,
    CAST(CASE WHEN fl_busn_rule_acct_3_yes = 1 THEN 0 WHEN fl_busn_rule_acct_3_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_3_no,
    CAST(fl_busn_rule_acct_5_profit_yes AS TINYINT)                    AS fl_busn_rule_acct_5_profit_yes,
    CAST(fl_busn_rule_acct_5_nonprofit_yes AS TINYINT)                 AS fl_busn_rule_acct_5_nonprofit_yes,
    CAST(CASE WHEN (fl_busn_rule_acct_5_profit_yes = 1 OR fl_busn_rule_acct_5_nonprofit_yes = 1) THEN 0 WHEN (fl_busn_rule_acct_5_profit_yes = 0 AND fl_busn_rule_acct_5_nonprofit_yes = 0) THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_5_no,
    CAST(fl_busn_rule_acct_6_yes AS TINYINT)                           AS fl_busn_rule_acct_6_yes,
    CAST(CASE WHEN fl_busn_rule_acct_6_yes = 1 THEN 0 WHEN fl_busn_rule_acct_6_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_6_no,
    CAST(fl_busn_rule_acct_7_yes AS TINYINT)                           AS fl_busn_rule_acct_7_yes,
    CAST(CASE WHEN fl_busn_rule_acct_7_yes = 1 THEN 0 WHEN fl_busn_rule_acct_7_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_7_no,
    CAST(fl_busn_rule_acct_8_yes AS TINYINT)                           AS fl_busn_rule_acct_8_yes,
    CAST(CASE WHEN fl_busn_rule_acct_8_yes = 1 THEN 0 WHEN fl_busn_rule_acct_8_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_8_no,
    CAST(fl_busn_rule_acct_9_yes AS TINYINT)                           AS fl_busn_rule_acct_9_yes,
    CAST(CASE WHEN fl_busn_rule_acct_9_yes = 1 THEN 0 WHEN fl_busn_rule_acct_9_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_9_no,
    CAST(fl_busn_rule_acct_10_yes AS TINYINT)                          AS fl_busn_rule_acct_10_yes,
    CAST(CASE WHEN fl_busn_rule_acct_10_yes = 1 THEN 0 WHEN fl_busn_rule_acct_10_yes = 0 THEN 1 ELSE NULL END AS TINYINT) AS fl_busn_rule_acct_10_no,
    CAST(fl_oos_suspc_fd_yes AS TINYINT)                               AS fl_oos_suspc_fd_yes,
    CAST(fl_oos_suspc_ln_hp_yes AS TINYINT)                            AS fl_oos_suspc_ln_hp_yes,
    CAST(fl_oos_suspc_ln_hp_no AS TINYINT)                             AS fl_oos_suspc_ln_hp_no,
    CAST(fl_oos_suspc_cc_yes AS TINYINT)                               AS fl_oos_suspc_cc_yes,
    CAST(fl_oos_suspc_cc_no AS TINYINT)                                AS fl_oos_suspc_cc_no,
    CAST(fl_whitelst_1_no_txn_acct AS TINYINT)                         AS fl_whitelst_1_no_txn_acct,
    CAST(fl_whitelst_2_min_txn_acct AS TINYINT)                        AS fl_whitelst_2_min_txn_acct,
    CAST(fl_whitelst_3_bank_init_txn_acct AS TINYINT)                  AS fl_whitelst_3_bank_init_txn_acct,
    CAST(
        CASE
            WHEN prod_hldng_type = 'CASA'
             AND (
                 fl_whitelst_1_no_txn_acct = 1
                 OR fl_whitelst_2_min_txn_acct = 1
                 OR fl_whitelst_3_bank_init_txn_acct = 1
             )
             AND (
                 fl_busn_rule_acct_1_yes = 0
                 AND fl_busn_rule_acct_2_yes = 0
                 AND fl_busn_rule_acct_3_yes = 0
                 AND fl_busn_rule_acct_5_profit_yes = 0
                 AND fl_busn_rule_acct_5_nonprofit_yes = 0
                 AND fl_busn_rule_acct_6_yes = 0
                 AND fl_busn_rule_acct_7_yes = 0
                 AND fl_busn_rule_acct_8_yes = 0
                 AND fl_busn_rule_acct_9_yes = 0
                 AND fl_busn_rule_acct_10_yes = 0
             )
                THEN 1
            WHEN prod_hldng_type = 'CASA' THEN 0
            ELSE NULL
        END AS TINYINT
    )                                                                  AS fl_final_whitelist_acct,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_ACCT_RISK_PRFL'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM rules_eval

