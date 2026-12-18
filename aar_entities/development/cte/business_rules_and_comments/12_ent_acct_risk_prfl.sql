/*
================================================================================
FILE_NAME:                   12_ent_acct_risk_prfl.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule consolidated - acctlevel; Comment
REPLACES_FILES:              84_dataiku_aar_final_business_rule_acctlevel.sql,
                             86_dataiku_aar_br_acctlevel_comment.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL
GRANULARITY:                 CUSTOMER_ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_WL_ACCT_SUMMARY
  - my_eprd_tb_fcc_cdd.ENT_BR1_EXCS_ANL_DEP
  - my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  - my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL
  - my_eprd_tb_fcc_cdd.ENT_BR5_IRREG_FGN_INWRD
  - my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY
  - my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP
  - my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP
  - my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP
  - my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY
  - my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
================================================================================
*/

WITH acct_rules AS (
    SELECT
        a.cal_dt,
        a.gcif,
        a.ucif,
        a.wrkf_id,
        a.cust_id,
        a.rview_prd,
        a.nm,
        a.active_ind,
        a.v_legal_structure,
        a.v_industry_desc,
        a.industry_type,
        a.v_org_size,
        a.v_final_al,
        a.cust_prod_hldng,
        a.acct_num,
        a.acct_sts,
        a.acct_clsd_ind,
        a.acct_clsd_dt,
        a.acct_opnd_dt,
        a.prod_id,
        a.prod_cd,
        a.acct_type,
        a.prod_desc,
        a.acct_sub_type,
        a.prod_level4_desc,
        a.prod_level5_desc,
        a.prod_hldng_type,
        a.incorp_dt,
        a.financial_year_end,
        a.annual_sales_turnover,
        a.ast_data_avail_ind,
        a.paidup_capital,
        a.paidup_cap_avail_ind,
        COALESCE(wl.acct_whitelst_ind, CAST(0 AS TINYINT))                  AS acct_whitelst_ind,
        wl.fnl_whitelst_comt,

        -- BR1: Annual Deposit
        br1.tot_qual_cr_amt,
        br1.anl_cr_ast_ratio,
        COALESCE(br1.fl_br1_excs_anl_dep, CAST(0 AS TINYINT))               AS fl_br1_excs_anl_dep,

        -- BR2: Suspicious Counterparty (Account level)
        br2.top10_cntpty_nm_list,
        br2.top10_dr_cnt_list,
        br2.top10_dr_amt_list,
        br2.top10_cr_cnt_list,
        br2.top10_cr_amt_list,
        br2.top10_v_final_al_list,
        br2.top10_v_info_src_list,
        br2.top10_v_rsltn_list,
        COALESCE(br2.fl_br2_suspc_cntpty, CAST(0 AS TINYINT))               AS fl_br2_suspc_cntpty,

        -- BR3: Online Gambling (Account level)
        br3.n_suspc_desc_dep,
        br3.tot_suspc_desc_amt,
        br3.suspc_odd_narration,
        COALESCE(br3.fl_br3_onln_gmbl, CAST(0 AS TINYINT))                  AS fl_br3_onln_gmbl,

        -- BR5: Irregular Foreign Inward
        br5.prft_orient_cat,
        br5.tot_fgn_inwrd_cr_amt,
        COALESCE(br5.fl_br5_irreg_fgn_inwrd, CAST(0 AS TINYINT))            AS fl_br5_irreg_fgn_inwrd,

        -- BR6: Pass-Through Account (Industry + ADB)
        br6.n_days_hit                                                      AS br6_n_days_hit,
        br6.top10_txn_dt_list                                               AS br6_txn_dt_list,
        br6.top10_cr_amt_list                                               AS br6_cr_amt_list,
        br6.top10_dr_amt_list                                               AS br6_dr_amt_list,
        br6.top10_ratio_list                                                AS br6_ratio_list,
        br6.anl_adb                                                         AS br6_anl_adb,
        COALESCE(br6.fl_br6_pass_thru, CAST(0 AS TINYINT))                  AS fl_br6_pass_thru,

        -- BR7: Min Paid-Up Capital Single CP (Account level)
        br7.tot_cr_amt                                                      AS br7_tot_cr_amt,
        br7.tot_dr_amt                                                      AS br7_tot_dr_amt,
        COALESCE(br7.fl_br7_min_paidup_single_cp, CAST(0 AS TINYINT))       AS fl_br7_min_paidup_single_cp,

        -- BR8: New Account Deposit Spike
        br8.tot_dep_amt                                                     AS br8_tot_dep_amt,
        COALESCE(br8.fl_br8_new_acct_excs_dep, CAST(0 AS TINYINT))          AS fl_br8_new_acct_excs_dep,

        -- BR9: Excessive CDM Cash Deposit
        br9.mo_csh_dep_threshold,
        br9.rf_txn_mo_list,
        br9.rf_txn_mo_amt_list,
        COALESCE(br9.fl_br9_excs_cdm_csh_dep, CAST(0 AS TINYINT))           AS fl_br9_excs_cdm_csh_dep,

        -- BR10: Daily Pass-Through & Cash Withdrawal
        br10.n_days_hit                                                     AS br10_n_days_hit,
        br10.flgd_txn_dt_list                                               AS br10_txn_dt_list,
        br10.flgd_cr_amt_list                                               AS br10_cr_amt_list,
        br10.flgd_dr_amt_list                                               AS br10_dr_amt_list,
        br10.flgd_ratio_list                                                AS br10_ratio_list,
        br10.tot_phys_csh_wdrw_cnt,
        COALESCE(br10.fl_br10_pass_thru_dly, CAST(0 AS TINYINT))            AS fl_br10_pass_thru_dly,

        -- Non-CASA OOS (Fixes dead CC check & m.acct_num = 1 bug from original file 84)
        oos.curr_bal_amt,
        oos.cr_lmt_amt,
        oos.outst_bal_cr_lmt_ratio,
        COALESCE(oos.fl_oos_fd_dep, CAST(0 AS TINYINT))                     AS fl_oos_fd_dep,
        COALESCE(oos.oos_active_ln_hp_ind, CAST(0 AS TINYINT))              AS oos_active_ln_hp_ind,
        COALESCE(oos.fl_oos_suspc_ln_hp, CAST(0 AS TINYINT))                AS fl_oos_suspc_ln_hp,
        COALESCE(oos.fl_oos_suspc_cc, CAST(0 AS TINYINT))                   AS fl_oos_suspc_cc
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP a
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL_ACCT_SUMMARY wl
        ON a.acct_num = wl.acct_num AND wl.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR1_EXCS_ANL_DEP br1
        ON a.acct_num = br1.acct_num AND br1.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY br2
        ON a.acct_num = br2.acct_num AND br2.grnlt = 'ACCOUNT' AND br2.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL br3
        ON a.acct_num = br3.acct_num AND br3.grnlt = 'ACCOUNT' AND br3.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR5_IRREG_FGN_INWRD br5
        ON a.acct_num = br5.acct_num AND br5.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY br6
        ON a.acct_num = br6.acct_num AND br6.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP br7
        ON a.acct_num = br7.acct_num AND br7.grnlt = 'ACCOUNT' AND br7.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP br8
        ON a.acct_num = br8.acct_num AND br8.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP br9
        ON a.acct_num = br9.acct_num AND br9.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY br10
        ON a.acct_num = br10.acct_num AND br10.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES oos
        ON a.acct_num = oos.acct_num AND oos.cal_dt = '${business_date_key}'
    WHERE a.cal_dt = '${business_date_key}'
),

comments_built AS (
    SELECT
        r.*,
        (fl_br1_excs_anl_dep + fl_br2_suspc_cntpty + fl_br3_onln_gmbl + fl_br5_irreg_fgn_inwrd
         + fl_br6_pass_thru + fl_br7_min_paidup_single_cp + fl_br8_new_acct_excs_dep
         + fl_br9_excs_cdm_csh_dep + fl_br10_pass_thru_dly)                              AS casa_rf_hit,
        (fl_oos_fd_dep + fl_oos_suspc_ln_hp + fl_oos_suspc_cc)                           AS oos_rf_hit,

        -- Normal comments
        CONCAT_WS('\n',
            CASE
                WHEN prod_hldng_type = 'CASA' AND ast_data_avail_ind = 0 THEN '(Annual Deposits Exceed Declared Annual Sales Turnover) No AST data available.'
                WHEN prod_hldng_type = 'CASA' AND COALESCE(tot_qual_cr_amt, 0) = 0 THEN '(Annual Deposits Exceed Declared Annual Sales Turnover) No qualified transactions recorded.'
                WHEN prod_hldng_type = 'CASA' AND fl_br1_excs_anl_dep = 0 THEN CONCAT('(Annual Deposits Exceed Declared Annual Sales Turnover) Clean annual deposit amount is RM', FORMAT_NUMBER(tot_qual_cr_amt, 2), ' which is ', FORMAT_NUMBER(anl_cr_ast_ratio, 2), 'x of declared Annual Sales Turnover of RM', FORMAT_NUMBER(annual_sales_turnover, 2), ' — WITHIN THRESHOLD.')
            END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br2_suspc_cntpty = 0 THEN '(Suspicious Counterparty) No suspicious counterparty relationship identified.' END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br3_onln_gmbl = 0 THEN '(Gambling / Illegal Deposit Taking Indicator) No online gambling or illegal deposit-taking pattern detected.' END,
            CASE
                WHEN prod_hldng_type = 'CASA' AND ast_data_avail_ind = 0 THEN '(Foreign Transfer Irregularity) No AST data available.'
                WHEN prod_hldng_type = 'CASA' AND fl_br5_irreg_fgn_inwrd = 0 THEN '(Foreign Transfer Irregularity) No irregular foreign inward transfer activity observed.'
            END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br6_pass_thru = 0 THEN '(Pass-Through Account) No pass-through pattern observed.' END,
            CASE
                WHEN prod_hldng_type = 'CASA' AND paidup_cap_avail_ind = 0 THEN '(Minimal Paid-Up Capital with Single CP) No Paid-up Capital data available.'
                WHEN prod_hldng_type = 'CASA' AND fl_br7_min_paidup_single_cp = 0 THEN '(Minimal Paid-Up Capital with Single CP) Account does not consist of single CP with Paid up capital < RM100 with <1 year incorporated AND meet the deposit & withdrawal threshold.'
            END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br8_new_acct_excs_dep = 0 THEN '(New Account Deposit Spike) No unusual new account deposit spike observed.' END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br9_excs_cdm_csh_dep = 0 THEN '(High CDM Cash Deposit) No high CDM cash deposit observed.' END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br10_pass_thru_dly = 0 THEN '(Large Same-Day Withdrawal Spike) No large same-day withdrawal observed.' END
        ) AS normal_comt,

        -- Red-flag comments
        CONCAT_WS('\n',
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br1_excs_anl_dep = 1 THEN CONCAT('[Annual Deposits Exceed Declared Annual Sales Turnover] Total clean annual deposit amount is RM', FORMAT_NUMBER(tot_qual_cr_amt, 2), '. This is ', FORMAT_NUMBER(anl_cr_ast_ratio, 2), 'x higher than the declared Annual Sales Turnover of RM', FORMAT_NUMBER(annual_sales_turnover, 2), ' — ABNORMAL.') END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br2_suspc_cntpty = 1 THEN CONCAT('[Suspicious Counterparty] Top 10 counterparty based on total credit amount, [', CONCAT_WS(', ', top10_cntpty_nm_list), '] recorded [', CONCAT_WS(', ', top10_dr_cnt_list), '] debit transactions amounting [RM', CONCAT_WS(', RM', top10_dr_amt_list), '] and [', CONCAT_WS(', ', top10_cr_cnt_list), '] credit transactions amounting [RM', CONCAT_WS(', RM', top10_cr_amt_list), ']. v_final_al label: [', CONCAT_WS(', ', top10_v_final_al_list), '], v_info_source label: [', CONCAT_WS(', ', top10_v_info_src_list), '], v_resolution label: [', CONCAT_WS(', ', top10_v_rsltn_list), '] — ABNORMAL.') END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br3_onln_gmbl = 1 THEN CONCAT('[Gambling / Illegal Deposit Taking Indicator] Small deposits below RM100 totalled ', n_suspc_desc_dep, ' transactions with odd narrations [', CONCAT_WS(', ', suspc_odd_narration), '] — ABNORMAL.') END,
            CASE
                WHEN prod_hldng_type = 'CASA' AND fl_br5_irreg_fgn_inwrd = 1 AND prft_orient_cat = 'profit oriented' AND ast_data_avail_ind = 1 THEN CONCAT('[Foreign Transfer Irregularity] Foreign inward transfer amount is RM ', FORMAT_NUMBER(tot_fgn_inwrd_cr_amt, 2), '. For ', v_legal_structure, ', the amount is assessed against 50% of declared Annual Sales Turnover of RM ', FORMAT_NUMBER(annual_sales_turnover, 2), ' and has exceeded the threshold — ABNORMAL.')
                WHEN prod_hldng_type = 'CASA' AND fl_br5_irreg_fgn_inwrd = 1 AND prft_orient_cat = 'non profit oriented' THEN CONCAT('[Foreign Transfer Irregularity] Foreign inward transfer amount is RM ', FORMAT_NUMBER(tot_fgn_inwrd_cr_amt, 2), '. For ', v_legal_structure, ', the amount is assessed against RM 25,000.00 and has exceeded the threshold — ABNORMAL.')
            END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br6_pass_thru = 1 THEN CONCAT('[Pass-Through Account] Account recorded ', CAST(br6_n_days_hit AS STRING), ' hit days. Top 10 days based on total credit include [', CONCAT_WS(', ', br6_txn_dt_list), '], with total credit of [RM', CONCAT_WS(', RM', br6_cr_amt_list), '] and total debit of [RM', CONCAT_WS(', RM', br6_dr_amt_list), ']. Debit-to-credit ratio is [', CONCAT_WS(', ', br6_ratio_list), '] with an average daily balance of RM', FORMAT_NUMBER(br6_anl_adb, 2), ' — ABNORMAL.') END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br7_min_paidup_single_cp = 1 THEN CONCAT('[Minimal Paid-Up Capital with Single CP] The paid-up capital is RM', FORMAT_NUMBER(paidup_capital, 2), ', which is below RM 100. The company is controlled by a single connected party and was newly incorporated within one year from the review period. Total clean deposits amount to RM', FORMAT_NUMBER(br7_tot_cr_amt, 2), ' and total withdrawals amount to RM', FORMAT_NUMBER(br7_tot_dr_amt, 2), ', with either one exceeding RM100,000 — ABNORMAL.') END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br8_new_acct_excs_dep = 1 THEN CONCAT('[New Account Deposit Spike] Account was opened on ', CAST(acct_opnd_dt AS STRING), ' and received total inward funds of RM', FORMAT_NUMBER(br8_tot_dep_amt, 2), ' within the first 30 days, exceeding the RM25,000 threshold - ABNORMAL.') END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br9_excs_cdm_csh_dep = 1 THEN CONCAT('[High CDM Cash Deposit] Total CDM cash deposit is [RM', CONCAT_WS(', RM', rf_txn_mo_amt_list), '] for [', CONCAT_WS(', ', rf_txn_mo_list), ']. This exceeds the applicable threshold of RM', FORMAT_NUMBER(mo_csh_dep_threshold, 2), ' for ', v_org_size, ' from ', v_legal_structure, ' — ABNORMAL.') END,
            CASE WHEN prod_hldng_type = 'CASA' AND fl_br10_pass_thru_dly = 1 THEN CONCAT('[Large Same-Day Withdrawal Spike] Account recorded ', CAST(br10_n_days_hit AS STRING), ' days of unusual transaction spikes. The top 10 days by total credit, including [', CONCAT_WS(', ', br10_txn_dt_list), '], show total credit of [RM', CONCAT_WS(', RM', br10_cr_amt_list), '] and total debit of [RM', CONCAT_WS(', RM', br10_dr_amt_list), ']. The debit-to-credit ratio is [', CONCAT_WS(', ', br10_ratio_list), '], with total physical cash withdrawal transactions of ', COALESCE(FORMAT_NUMBER(tot_phys_csh_wdrw_cnt, 0), '0'), ', exceeding either the debit/credit threshold condition or the physical cash withdrawal threshold - ABNORMAL.') END
        ) AS rf_comt,

        -- OOS Normal & Red-Flag comments
        CONCAT_WS('\n',
            CASE WHEN oos_active_ln_hp_ind = 1 AND fl_oos_suspc_ln_hp = 0 THEN CONCAT('(Loan Account) Loan account was opened on ', DATE_FORMAT(acct_opnd_dt, 'yyyy-MM-dd'), ' with a utilised credit limit of RM', FORMAT_NUMBER(cr_lmt_amt, 2), ' and a balance of RM', FORMAT_NUMBER(curr_bal_amt, 2), '. The loan amount reduced by ', FORMAT_NUMBER((1 - outst_bal_cr_lmt_ratio) * 100, 2), '% - no anomalies detected.') END,
            CASE WHEN TRIM(prod_level5_desc) IN ('Credit Cards', 'Charge Cards') AND fl_oos_suspc_cc = 0 THEN '(Credit/Charge Cards) Card balance is commensurate with customer''s profile - no anomalies detected.' END
        ) AS oos_normal_comt,

        CONCAT_WS('\n',
            CASE WHEN fl_oos_fd_dep = 1 THEN CONCAT('(FD Account) Account has a balance of RM', FORMAT_NUMBER(curr_bal_amt, 2), ' - require further review.') END,
            CASE WHEN oos_active_ln_hp_ind = 1 AND fl_oos_suspc_ln_hp = 1 THEN CONCAT('(Loan Account) Loan account was opened on ', DATE_FORMAT(acct_opnd_dt, 'yyyy-MM-dd'), ', within 2 years, the loan amount reduced by ', FORMAT_NUMBER((1 - outst_bal_cr_lmt_ratio) * 100, 2), '% (from RM', FORMAT_NUMBER(cr_lmt_amt, 2), ' to RM', FORMAT_NUMBER(curr_bal_amt, 2), '). Possible early redemption or overpayment - require further review.') END,
            CASE WHEN TRIM(prod_level5_desc) IN ('Credit Cards', 'Charge Cards') AND fl_oos_suspc_cc = 1 THEN '(Credit/Charge Cards) Anomaly detected - require further review.' END
        ) AS oos_rf_comt
    FROM acct_rules r
)

SELECT
    c.*,
    (c.casa_rf_hit + c.oos_rf_hit) AS n_rf_hit,
    CAST(CASE WHEN c.acct_whitelst_ind = 1 AND c.casa_rf_hit = 0 THEN 1 ELSE 0 END AS TINYINT) AS eff_whitelst_ind,
    CASE
        WHEN NULLIF(TRIM(c.fnl_whitelst_comt), '') IS NULL
         AND NULLIF(TRIM(c.normal_comt), '') IS NULL
         AND NULLIF(TRIM(c.rf_comt), '') IS NULL
         AND NULLIF(TRIM(c.oos_normal_comt), '') IS NULL
         AND NULLIF(TRIM(c.oos_rf_comt), '') IS NULL
        THEN NULL
        ELSE CONCAT(
            c.acct_num, ':\n',
            CASE WHEN NULLIF(TRIM(c.fnl_whitelst_comt), '') IS NOT NULL THEN CONCAT('[CASA - WHITELIST]\n', c.fnl_whitelst_comt, '\n') ELSE '' END,
            CASE WHEN NULLIF(TRIM(c.rf_comt), '') IS NOT NULL THEN CONCAT('[CASA - RED FLAG]\n', c.rf_comt, '\n') ELSE '' END,
            CASE WHEN NULLIF(TRIM(c.normal_comt), '') IS NOT NULL THEN CONCAT('[CASA - NORMAL]\n', c.normal_comt, '\n') ELSE '' END,
            CASE WHEN NULLIF(TRIM(c.oos_normal_comt), '') IS NOT NULL THEN CONCAT('[Non CASA - NORMAL]\n', c.oos_normal_comt, '\n') ELSE '' END,
            CASE WHEN NULLIF(TRIM(c.oos_rf_comt), '') IS NOT NULL THEN CONCAT('[Non CASA - Require further review]\n', c.oos_rf_comt, '\n') ELSE '' END
        )
    END AS acct_ta_comt
FROM comments_built c
;
