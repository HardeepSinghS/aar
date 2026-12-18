/*
================================================================================
FILE_NAME:                   13_ent_cust_risk_prfl.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Comment
REPLACES_FILES:              87_dataiku_aar_custlevel_ttl_annual_deposit.sql,
                             88_dataiku_aar_custlevel_comment_mod.sql,
                             89_dataiku_aar_custlevel_comment_mod_incl_custlevel_rules.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.CUST_RISK_PRFL
GRANULARITY:                 CUSTOMER
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  - my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL
  - my_eprd_tb_fcc_cdd.ENT_BR4_OUTDT_CUST_INFO
  - my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP
================================================================================
*/

WITH acct_agg AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        cust_prod_hldng                                                          AS prod_hldng_type,
        nm,
        incorp_dt,
        v_legal_structure,
        v_industry_desc,
        annual_sales_turnover,
        paidup_capital,
        COUNT(acct_num)                                                          AS n_accts,
        SUM(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END)                AS n_casa_accts,
        SUM(CASE WHEN prod_hldng_type = 'Non CASA' THEN 1 ELSE 0 END)            AS n_non_casa_accts,
        SUM(CASE WHEN prod_hldng_type = 'Other products' THEN 1 ELSE 0 END)      AS n_other_prod_accts,
        SUM(casa_rf_hit)                                                         AS acct_casa_rf_hit,
        SUM(oos_rf_hit)                                                          AS n_oos_rf_hit,
        SUM(fl_oos_fd_dep)                                                       AS n_oos_fd_hit,
        SUM(fl_oos_suspc_ln_hp)                                                  AS n_oos_ln_hp_hit,
        SUM(fl_oos_suspc_cc)                                                     AS n_oos_cc_hit,
        SUM(eff_whitelst_ind)                                                    AS n_acct_whitelisted,
        MAX(fl_br1_excs_anl_dep)                                                 AS fl_br1_excs_anl_dep,
        MAX(fl_br2_suspc_cntpty)                                                 AS fl_br2_acct_suspc_cntpty,
        MAX(fl_br3_onln_gmbl)                                                    AS fl_br3_acct_onln_gmbl,
        MAX(fl_br5_irreg_fgn_inwrd)                                              AS fl_br5_irreg_fgn_inwrd,
        MAX(fl_br6_pass_thru)                                                    AS fl_br6_pass_thru,
        MAX(fl_br7_min_paidup_single_cp)                                         AS fl_br7_acct_min_paidup,
        MAX(fl_br8_new_acct_excs_dep)                                            AS fl_br8_new_acct_excs_dep,
        MAX(fl_br9_excs_cdm_csh_dep)                                             AS fl_br9_excs_cdm_csh_dep,
        MAX(fl_br10_pass_thru_dly)                                               AS fl_br10_pass_thru_dly,
        CONCAT(
            '**Current scope covers ONLY (1) CASA: Savings/Current accounts (2) FD accounts (3) Loans: Floor Stocking/Hire Purchase/Mortgage (4) Credit/Charge cards**\n',
            CONCAT_WS('\n', COLLECT_LIST(acct_ta_comt))
        )                                                                        AS acct_ta_comt_cmbn
    FROM my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL
    WHERE cal_dt = '${business_date_key}'
    GROUP BY
        cal_dt, gcif, ucif, wrkf_id, cust_id, rview_prd, cust_prod_hldng,
        nm, incorp_dt, v_legal_structure, v_industry_desc,
        annual_sales_turnover, paidup_capital
),

-- Fix: Applied valid_txn_ind = 1 (reversal/trans_type filter) missing in original file 87
cust_anl_dep AS (
    SELECT
        ucif,
        SUM(txn_amt) AS tot_anl_dep_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
      AND dr_cr_ind = 'C'
    GROUP BY ucif
),

cust_rules_joined AS (
    SELECT
        a.*,
        COALESCE(dep.tot_anl_dep_amt, 0.0)                                   AS tot_anl_dep_amt,
        COALESCE(br2c.fl_br2_suspc_cntpty, CAST(0 AS TINYINT))               AS fl_br2_cust_suspc_cntpty,
        COALESCE(br3c.fl_br3_onln_gmbl, CAST(0 AS TINYINT))                  AS fl_br3_cust_onln_gmbl,
        -- Fix: Includes BOTH status and expiry red flags in BR4 indicator (original 89 omitted status)
        COALESCE(br4c.fl_br4_outdt_cust_info, CAST(0 AS TINYINT))            AS fl_br4_outdt_cust_info,
        COALESCE(br7c.fl_br7_min_paidup_single_cp, CAST(0 AS TINYINT))       AS fl_br7_cust_min_paidup,

        CASE
            WHEN br2c.fl_br2_suspc_cntpty = 1 THEN CONCAT(
                '[Suspicious Counterparty] Top 10 counterparty based on total credit amount, [',
                CONCAT_WS(', ', br2c.top10_cntpty_nm_list), '] recorded [',
                CONCAT_WS(', ', br2c.top10_dr_cnt_list), '] debit transactions amounting [RM',
                CONCAT_WS(', RM', br2c.top10_dr_amt_list), '] and [',
                CONCAT_WS(', ', br2c.top10_cr_cnt_list), '] credit transactions amounting [RM',
                CONCAT_WS(', RM', br2c.top10_cr_amt_list), ']. v_final_al label: [',
                CONCAT_WS(', ', br2c.top10_v_final_al_list), '], v_info_source label: [',
                CONCAT_WS(', ', br2c.top10_v_info_src_list), '], v_resolution label: [',
                CONCAT_WS(', ', br2c.top10_v_rsltn_list), '] — ABNORMAL.'
            )
        END AS br2_cust_comt,
        CASE
            WHEN br3c.fl_br3_onln_gmbl = 1 THEN CONCAT(
                '[Gambling / Illegal Deposit Taking Indicator] Small deposits below RM100 totalled ',
                br3c.n_suspc_desc_dep, ' transactions with odd narrations [',
                CONCAT_WS(', ', br3c.suspc_odd_narration), '] — ABNORMAL.'
            )
        END AS br3_cust_comt,
        CASE
            WHEN br4c.fl_br4_outdt_cust_info = 1 THEN CONCAT(
                '[Outdated Customer Information] The customer status is ', COALESCE(br4c.status, 'NA'),
                '. If applicable, expiry date is ', COALESCE(CAST(br4c.expiry_dt AS STRING), 'NA'), '. — ABNORMAL.'
            )
        END AS br4_cust_comt,
        CASE
            WHEN br7c.fl_br7_min_paidup_single_cp = 1 THEN CONCAT(
                '[Minimal Paid-Up Capital with Single CP] The paid-up capital is RM',
                FORMAT_NUMBER(COALESCE(br7c.paidup_capital, 0), 2),
                ', which is below RM 100. The company is controlled by a single connected party and was newly incorporated within one year from the review period. Total clean deposits amount to RM',
                FORMAT_NUMBER(COALESCE(br7c.tot_cr_amt, 0), 2),
                ' and total withdrawals amount to RM',
                FORMAT_NUMBER(COALESCE(br7c.tot_dr_amt, 0), 2),
                ', with either one exceeding RM100,000 — ABNORMAL.'
            )
        END AS br7_cust_comt
    FROM acct_agg a
    LEFT JOIN cust_anl_dep dep
        ON a.ucif = dep.ucif
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY br2c
        ON a.ucif = br2c.ucif AND br2c.grnlt = 'CUSTOMER' AND br2c.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL br3c
        ON a.ucif = br3c.ucif AND br3c.grnlt = 'CUSTOMER' AND br3c.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR4_OUTDT_CUST_INFO br4c
        ON a.ucif = br4c.ucif AND br4c.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP br7c
        ON a.ucif = br7c.ucif AND br7c.grnlt = 'CUSTOMER' AND br7c.cal_dt = '${business_date_key}'
),

scored AS (
    SELECT
        c.*,
        (fl_br2_cust_suspc_cntpty + fl_br3_cust_onln_gmbl + fl_br4_outdt_cust_info + fl_br7_cust_min_paidup) AS n_casa_cust_rf_hit,
        (acct_casa_rf_hit + fl_br2_cust_suspc_cntpty + fl_br3_cust_onln_gmbl + fl_br4_outdt_cust_info + fl_br7_cust_min_paidup) AS n_casa_rf_hit,
        CONCAT_WS('\n', br2_cust_comt, br3_cust_comt, br4_cust_comt, br7_cust_comt) AS cust_rf_comt
    FROM cust_rules_joined c
)

SELECT
    s.*,
    (s.n_casa_rf_hit + s.n_oos_rf_hit) AS n_rf_hit,
    CAST(
        CASE WHEN s.n_casa_accts >= 1 AND s.n_acct_whitelisted = s.n_casa_accts AND s.n_casa_rf_hit = 0 THEN 1 ELSE 0 END AS TINYINT
    ) AS cust_whitelst_ind,
    CASE
        WHEN NULLIF(TRIM(s.cust_rf_comt), '') IS NOT NULL
            THEN CONCAT(COALESCE(s.acct_ta_comt_cmbn, ''), '\n[CASA - CUSTOMER LEVEL RED FLAG]\n', s.cust_rf_comt)
        ELSE s.acct_ta_comt_cmbn
    END AS ta_comt_cmbn,
    CASE
        WHEN s.n_casa_accts >= 1 AND s.n_acct_whitelisted = s.n_casa_accts AND s.n_non_casa_accts = 0 AND s.n_casa_rf_hit = 0
            THEN CONCAT(s.prod_hldng_type, ': CASA profile whitelisted')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts = 0 AND s.n_casa_rf_hit = 0
            THEN CONCAT(s.prod_hldng_type, ': CASA Non-Suspicious')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts = 0 AND s.n_casa_rf_hit >= 1
            THEN CONCAT(s.prod_hldng_type, ': CASA Suspicious')
        WHEN s.n_casa_accts = 0 AND s.n_non_casa_accts >= 1 AND s.n_oos_rf_hit >= 1
            THEN CONCAT(s.prod_hldng_type, ': Non CASA Require Further Review')
        WHEN s.n_casa_accts = 0 AND s.n_non_casa_accts >= 1 AND s.n_oos_rf_hit = 0
            THEN CONCAT(s.prod_hldng_type, ': Non CASA No Anomalies Detected')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts >= 1 AND s.n_acct_whitelisted = s.n_casa_accts AND s.n_casa_rf_hit = 0 AND s.n_oos_rf_hit = 0
            THEN CONCAT(s.prod_hldng_type, ': CASA profile whitelisted ; Non CASA No Anomalies Detected')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts >= 1 AND s.n_acct_whitelisted = s.n_casa_accts AND s.n_casa_rf_hit = 0 AND s.n_oos_rf_hit >= 1
            THEN CONCAT(s.prod_hldng_type, ': CASA profile whitelisted ; Non CASA Require Further Review')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts >= 1 AND s.n_casa_rf_hit = 0 AND s.n_oos_rf_hit = 0
            THEN CONCAT(s.prod_hldng_type, ': CASA Non-Suspicious ; Non CASA No Anomalies Detected')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts >= 1 AND s.n_casa_rf_hit = 0 AND s.n_oos_rf_hit >= 1
            THEN CONCAT(s.prod_hldng_type, ': CASA Non-Suspicious ; Non CASA Require Further Review')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts >= 1 AND s.n_casa_rf_hit >= 1 AND s.n_oos_rf_hit = 0
            THEN CONCAT(s.prod_hldng_type, ': CASA Suspicious ; Non CASA No Anomalies Detected')
        WHEN s.n_casa_accts >= 1 AND s.n_non_casa_accts >= 1 AND s.n_casa_rf_hit >= 1 AND s.n_oos_rf_hit >= 1
            THEN CONCAT(s.prod_hldng_type, ': CASA Suspicious ; Non CASA Require Further Review')
        WHEN s.n_accts >= 1 AND s.n_other_prod_accts = s.n_accts
            THEN CONCAT(s.prod_hldng_type, ': Product with no balances')
        WHEN s.n_accts = 0
            THEN s.prod_hldng_type
        ELSE CONCAT(s.prod_hldng_type, ': Not applicable')
    END AS cncld
FROM scored s
;
