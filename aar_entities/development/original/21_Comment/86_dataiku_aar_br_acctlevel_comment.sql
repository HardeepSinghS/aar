/*
Annotations:
file_name: "86_dataiku_aar_br_acctlevel_comment.sql"
file_type: "sql"
dataiku_zone: "Comment"
inputs:
  - "dataiku_db.cddc_aar_entities_passthough_acct_final_writeup_info"
  - "dataiku_db.cddc_aar_entities_final_business_rule_acctlevel"
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_writeup"
  - "dataiku_db.cddc_aar_entities_passthrough_acctlevel_industry_writeup"
  - "dataiku_db.cddc_aar_entities_counterparty_acctlevel_writeup"
outputs:
  - "dataiku_db.cddc_aar_entities_br_acctlevel_comment"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/12_ent_acct_risk_prfl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1337-1599).
- Standalone intermediate table dataiku_db.cddc_aar_entities_br_acctlevel_comment is retired;
  this file is consolidated with file 84 (and the per-account whitelist/comment assembly from file 88)
  into 12_ent_acct_risk_prfl.sql:
    * Subqueries a..e (final_business_rule_acctlevel + 4 separate writeup tables) ->
      Retired; writeup arrays/metrics are already carried directly on ENT_BR2_SUSPC_CNTPTY,
      ENT_BR6_PASS_THRU_INDSTRY, ENT_BR9_EXCS_CDM_CSH_DEP, and ENT_BR10_PASS_THRU_DLY, joined once
      in CTE acct_rules (L27-157) with cal_dt = '${business_date_key}' (replacing hardcoded
      dataiku_db.cddc_aar_entities_* tables and year/month/day run partitions).
    * Inner per-rule comments + outer CONCATs & hit-count sums ->
      Collapsed into CTE comments_built (L159-218), using CONCAT_WS('\n', ...) directly into
      normal_comt (L168-188), rf_comt (L191-204), oos_normal_comt (L207-210), and oos_rf_comt (L212-216)
      (dropping intermediate rule*_normal_comment / rule*_rf_comment / oos_*_comment columns).
    * Final SELECT (L220-241) adds n_rf_hit (L222), eff_whitelst_ind (TINYINT, L223), and
      acct_ta_comt (L224-239, moved upstream from file 88 with NULLIF(TRIM(...), '') safety).
- Key text, formatting & logic fixes in prod:
    1. BR10 physical cash withdrawal count (dev L311 -> prod L203): Fixed FORMAT_NUMBER(..., 2) + INT 0
       to COALESCE(FORMAT_NUMBER(tot_phys_csh_wdrw_cnt, 0), '0').
    2. BR8 spacing & DATE cast (dev L254-255 -> prod L201): Added missing space after 'opened on' and
       explicit CAST(acct_opnd_dt AS STRING).
    3. OOS Loan typos & spacing (dev L337, L360 -> prod L208, L214): Fixed 'with a utlised' (missing
       leading space + typo) -> ' with a utilised'; 'Possible of early redemption' -> 'Possible early redemption'.
    4. OOS CC hardening (dev L366-371 -> prod L209, L215): Added TRIM(prod_level5_desc), ANSI quote
       escape customer''s, and fixed fl_oos_suspc_cc (previously always 0 in dev file 84).
    5. Minor formatting fixes: BR2 'v_resolution label: [', BR6 CONCAT_WS(', ', br6_ratio_list),
       BR7 extra spaces & trailing spaces stripped on BR1/BR7/BR10.
*/

-- [PROD -> CTE: comments_built (12_ent_acct_risk_prfl.sql L159-218) + Final SELECT (L220-241)]
-- [PROD] Also adds eff_whitelst_ind (L223) and per-account acct_ta_comt (L224-239, pulled upstream from file 88).
SELECT
    *
    -- [PROD -> CTE comments_built (L162-164)]: Pre-COALESCEd TINYINT flags summed directly without outer COALESCE:
    --        (fl_br1_excs_anl_dep + fl_br2_suspc_cntpty + fl_br3_onln_gmbl + fl_br5_irreg_fgn_inwrd
    --         + fl_br6_pass_thru + fl_br7_min_paidup_single_cp + fl_br8_new_acct_excs_dep
    --         + fl_br9_excs_cdm_csh_dep + fl_br10_pass_thru_dly) AS casa_rf_hit
    , COALESCE((rule1_ind + rule2_ind + rule3_ind + rule5_ind + rule6_ind + rule7_ind + rule8_ind + rule9_ind + rule10_ind), 0) as casa_rf_hit
    -- [PROD -> CTE comments_built (L165)]: (fl_oos_fd_dep + fl_oos_suspc_ln_hp + fl_oos_suspc_cc) AS oos_rf_hit
    , COALESCE((oos_fd_rule_ind + oos_loan_rule_ind + oos_cc_rule_ind), 0) as oos_rf_hit
    -- [PROD -> Final SELECT (L222)]: Simplified to (c.casa_rf_hit + c.oos_rf_hit) AS n_rf_hit
    , COALESCE((rule1_ind + rule2_ind + rule3_ind + rule5_ind + rule6_ind + rule7_ind + rule8_ind + rule9_ind + rule10_ind + oos_fd_rule_ind + oos_loan_rule_ind + oos_cc_rule_ind), 0) as n_rf_hit
    -- [PROD -> CTE comments_built (L168-188)]: Renamed to normal_comt; built inline via CONCAT_WS('\n', CASE ... END, ...)
    --        (automatically skips NULLs without trailing blank lines and removes intermediate rule*_normal_comment columns).
    , CONCAT
        (
            CASE WHEN rule1_normal_comment is not null then CONCAT(rule1_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule2_normal_comment is not null then CONCAT(rule2_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule3_normal_comment is not null then CONCAT(rule3_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule5_normal_comment is not null then CONCAT(rule5_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule6_normal_comment is not null then CONCAT(rule6_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule7_normal_comment is not null then CONCAT(rule7_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule8_normal_comment is not null then CONCAT(rule8_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule9_normal_comment is not null then CONCAT(rule9_normal_comment, '\n') ELSE '' END
            , CASE WHEN rule10_normal_comment is not null then CONCAT(rule10_normal_comment, '\n') ELSE '' END
        )
    as normal_comment
    -- [PROD -> CTE comments_built (L191-204)]: Renamed to rf_comt; built inline via CONCAT_WS('\n', CASE ... END, ...)
    , CONCAT
        (
            CASE WHEN rule1_rf_comment is not null then CONCAT(rule1_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule2_rf_comment is not null then CONCAT(rule2_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule3_rf_comment is not null then CONCAT(rule3_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule5_rf_comment is not null then CONCAT(rule5_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule6_rf_comment is not null then CONCAT(rule6_rf_comment, '\n') ELSE '' END
            ,  CASE WHEN rule7_rf_comment is not null then CONCAT(rule7_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule8_rf_comment is not null then CONCAT(rule8_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule9_rf_comment is not null then CONCAT(rule9_rf_comment, '\n') ELSE '' END
            , CASE WHEN rule10_rf_comment is not null then CONCAT(rule10_rf_comment, '\n') ELSE '' END
        )
    as rf_comment
    -- [PROD -> CTE comments_built (L207-210)]: Renamed to oos_normal_comt; built inline via CONCAT_WS('\n', ...)
    , CONCAT
        (
            CASE WHEN oos_loan_normal_comment is not null THEN CONCAT(oos_loan_normal_comment, '\n') ELSE '' END
            , CASE WHEN oos_cc_normal_comment is not null THEN CONCAT(oos_cc_normal_comment, '\n') ELSE '' END
        )
    as oos_normal_comment
    -- [PROD -> CTE comments_built (L212-216)]: Renamed to oos_rf_comt; built inline via CONCAT_WS('\n', ...)
    , CONCAT
        (
            CASE WHEN oos_term_dep_rf_comment IS NOT NULL THEN CONCAT(oos_term_dep_rf_comment, '\n') ELSE '' END
            , CASE WHEN oos_loan_rf_comment IS NOT NULL THEN CONCAT(oos_loan_rf_comment, '\n') ELSE '' END
            , CASE WHEN oos_cc_rf_comment IS NOT NULL THEN CONCAT(oos_cc_rf_comment, '\n') ELSE '' END
        )
    as oos_rf_comment


FROM
(
    -- [PROD] Inner comment-generation subquery merged into CTE comments_built (12_ent_acct_risk_prfl.sql L159-218),
    --        reading directly from CTE acct_rules r (which already carries all base profile, flag, and writeup columns).
    SELECT
        a.`gcif`
        , a.`v_ucif_id`                                                           -- [PROD] ucif (BIGINT)
        , a.`review_period_start_dt`                                              -- [PROD] Replaced by rview_prd (also carries cal_dt, wrkf_id, cust_id, cust_prod_hldng)
        , a.`review_period_end_dt`
        , a.v_regd_party_name                                                     -- [PROD] nm
        , a.v_legal_structure
        , a.v_industry_desc
        , a.industry_type_mapped                                                  -- [PROD] industry_type
        , a.consolidated_ast                                                      -- [PROD] annual_sales_turnover
        , a.`incorp_dt_consolidated`                                              -- [PROD] incorp_dt
        , a.v_org_size
        , a.active_ind
        , a.acct_num
        , a.acct_sts
        , a.acct_clsd_ind
        , a.acct_clsd_dt
        , a.prod_id
        , a.prod_cd
        , a.acct_type
        , a.prod_desc
        , a.acct_sub_type
        , a.product_casa_category                                                 -- [PROD] prod_hldng_type

        -- [PROD -> BR1 comments inlined in normal_comt (L169-173) & rf_comt (L192)]:
        --        * Uses prod_hldng_type, ast_data_avail_ind, tot_qual_cr_amt, anl_cr_ast_ratio (fixes 'annnual' typo),
        --          annual_sales_turnover, fl_br1_excs_anl_dep.
        --        * Strips trailing space after 'No qualified transactions recorded.' (L171); removes redundant CAST(FORMAT_NUMBER(...) AS STRING).
        , excessive_annual_deposit_acctlevel_red_flag as rule1_ind
        , CASE
            WHEN product_casa_category = 'CASA' AND a.ast_data_available_ind = 0
                THEN '(Annual Deposits Exceed Declared Annual Sales Turnover) No AST data available.'
            WHEN product_casa_category = 'CASA' AND COALESCE(a.total_qualified_credit_amt, 0) = 0
                 THEN '(Annual Deposits Exceed Declared Annual Sales Turnover) No qualified transactions recorded. '
            WHEN product_casa_category = 'CASA' AND a.excessive_annual_deposit_acctlevel_red_flag = 0
                THEN
                    CONCAT
                    (
                    '(Annual Deposits Exceed Declared Annual Sales Turnover) Clean annual deposit amount is RM'
                    , CAST(FORMAT_NUMBER(a.total_qualified_credit_amt, 2) AS STRING)
                    , ' which is '
                    , CAST(FORMAT_NUMBER(annnual_credit_ast_ratio, 2) AS STRING)
                    , 'x of declared Annual Sales Turnover of RM'
                    , CAST(FORMAT_NUMBER(consolidated_ast, 2) AS STRING)
                    , ' — WITHIN THRESHOLD.'
                    )
             ELSE null
         END AS rule1_normal_comment
         , CASE
            WHEN product_casa_category = 'CASA' AND a.excessive_annual_deposit_acctlevel_red_flag = 1
                THEN CONCAT('[Annual Deposits Exceed Declared Annual Sales Turnover] Total clean annual deposit amount is RM',
                    CAST(FORMAT_NUMBER(total_qualified_credit_amt, 2) AS STRING),
                    '. This is ', CAST(FORMAT_NUMBER(annnual_credit_ast_ratio, 2) AS STRING),
                    'x higher than the declared Annual Sales Turnover of RM', CAST(FORMAT_NUMBER(consolidated_ast, 2) AS STRING),
                    ' — ABNORMAL.')
            ELSE null
          END AS rule1_rf_comment

        -- [PROD -> BR2 comments inlined in normal_comt (L174) & rf_comt (L193)]:
        --        * Uses fl_br2_suspc_cntpty and top10_*_list columns directly from CTE acct_rules (no extra join b).
        --        * Fixes missing space in 'v_resolution label:[' -> 'v_resolution label: [' (L193).
        , suspicious_counterparty_acctlevel_red_flag as rule2_ind
        , CASE
             WHEN product_casa_category = 'CASA' AND suspicious_counterparty_acctlevel_red_flag = 0
                THEN '(Suspicious Counterparty) No suspicious counterparty relationship identified.'
             ELSE null
         END AS rule2_normal_comment
        , CASE
            WHEN product_casa_category = 'CASA' AND a.suspicious_counterparty_acctlevel_red_flag = 1
                THEN CONCAT('[Suspicious Counterparty] Top 10 counterparty based on total credit amount, [',
                    concat_ws(', ', b.counterparty_name_cleaned_list),
                    '] recorded [', concat_ws(', ', b.ttl_debit_count_list),
                    '] debit transactions amounting [RM', concat_ws(', RM', b.ttl_debit_amount_list),
                    '] and [', concat_ws(', ', b.ttl_credit_count_list),
                    '] credit transactions amounting [RM', concat_ws(', RM', b.ttl_credit_amount_list),
                    ']. v_final_al label: ['
                    , concat_ws(', ', counterparty_v_final_al_list), '], v_info_source label: ['
                    , concat_ws(', ', counterparty_v_info_source_list), '], v_resolution label:['
                    , concat_ws(', ', counterparty_v_resolution_list)
                    , '] — ABNORMAL.')
                ELSE null
          END AS rule2_rf_comment

        -- [PROD -> BR3 comments inlined in normal_comt (L175) & rf_comt (L194)]:
        --        * Uses fl_br3_onln_gmbl, n_suspc_desc_dep, suspc_odd_narration; drops redundant CONCAT() on L143.
        , suspicious_desc_txn_acctlevel_red_flag as rule3_ind
        , CASE
            WHEN product_casa_category = 'CASA' AND suspicious_desc_txn_acctlevel_red_flag = 0
                THEN CONCAT('(Gambling / Illegal Deposit Taking Indicator) No online gambling or illegal deposit-taking pattern detected.')
            ELSE null
         END AS rule3_normal_comment
        , CASE
            WHEN product_casa_category = 'CASA' AND suspicious_desc_txn_acctlevel_red_flag = 1
                THEN CONCAT
                (
                '[Gambling / Illegal Deposit Taking Indicator] Small deposits below RM100 totalled '
                , n_suspicious_desc_deposits
                , ' transactions with odd narrations ['
                , concat_ws(', ', suspicious_odd_narration)
                , '] — ABNORMAL.'
                )
            ELSE null
          END AS rule3_rf_comment


        -- [PROD -> BR5 comments inlined in normal_comt (L176-179) & rf_comt (L195-198)]:
        --        * Uses fl_br5_irreg_fgn_inwrd, ast_data_avail_ind, prft_orient_cat, tot_fgn_inwrd_cr_amt, annual_sales_turnover.
        , irregular_foreign_inward_acctlevel_red_flag as rule5_ind
        , CASE
            WHEN product_casa_category = 'CASA' AND ast_data_available_ind = 0
                 THEN '(Foreign Transfer Irregularity) No AST data available.'
            WHEN product_casa_category = 'CASA' AND irregular_foreign_inward_acctlevel_red_flag = 0
                THEN '(Foreign Transfer Irregularity) No irregular foreign inward transfer activity observed.'
            ELSE null
         END AS rule5_normal_comment
        , CASE
            WHEN product_casa_category = 'CASA'
            AND irregular_foreign_inward_acctlevel_red_flag = 1
            AND profit_non_profit_oriented_category = 'profit oriented'
            AND ast_data_available_ind = 1
                THEN CONCAT
                (
                    '[Foreign Transfer Irregularity] Foreign inward transfer amount is RM '
                    , FORMAT_NUMBER(ttl_foreign_dep_amt, 2)
                    , '. For '
                    , a.v_legal_structure
                    , ', the amount is assessed against 50% of declared Annual Sales Turnover of RM '
                    , CAST(FORMAT_NUMBER(consolidated_ast, 2) AS STRING)
                    , ' and has exceeded the threshold — ABNORMAL.'
                )
            WHEN product_casa_category = 'CASA'
            AND irregular_foreign_inward_acctlevel_red_flag = 1
            AND profit_non_profit_oriented_category = 'non profit oriented'
                THEN CONCAT
                (
                    '[Foreign Transfer Irregularity] Foreign inward transfer amount is RM '
                    , FORMAT_NUMBER(ttl_foreign_dep_amt, 2)
                    , '. For '
                    , a.v_legal_structure
                    , ', the amount is assessed against RM 25,000.00 and has exceeded the threshold — ABNORMAL.'
                )
            ELSE null
         END AS rule5_rf_comment

        -- [PROD -> BR6 comments inlined in normal_comt (L180) & rf_comt (L199)]:
        --        * Uses fl_br6_pass_thru and br6_* columns directly from CTE acct_rules (no extra join c).
        --        * Fixes separator on ratio list: concat_ws(',', ...) -> CONCAT_WS(', ', br6_ratio_list) (L199).
        , a.pass_through_acctlevel_red_flag as rule6_ind
        , CASE
             WHEN product_casa_category = 'CASA' AND a.pass_through_acctlevel_red_flag = 0
                THEN '(Pass-Through Account) No pass-through pattern observed.'
             ELSE null
          END AS rule6_normal_comment
        , CASE
            WHEN product_casa_category = 'CASA' AND a.pass_through_acctlevel_red_flag = 1
                THEN
                CONCAT
                (
                    '[Pass-Through Account] Account recorded ', CAST(c.n_days_hit AS STRING)
                    , ' hit days. Top 10 days based on total credit include [', concat_ws(', ', c.txn_date_set)
                    , '], with total credit of [RM', concat_ws(', RM', c.ttl_credit_amt_set)
                    , '] and total debit of [RM', concat_ws(', RM', c.ttl_debit_amt_set)
                    , ']. Debit-to-credit ratio is [', concat_ws(',', c.debit_credit_ratio_set)
                    , '] with an average daily balance of RM', FORMAT_NUMBER(c.avg_annual_adb, 2)
                    , ' — ABNORMAL.'
                )
            ELSE null
          END AS rule6_rf_comment

        -- [PROD -> BR7 comments inlined in normal_comt (L181-184) & rf_comt (L200)]:
        --        * Uses fl_br7_min_paidup_single_cp, paidup_cap_avail_ind, paidup_capital, br7_tot_cr_amt, br7_tot_dr_amt.
        --        * Cleans up spacing: removes trailing space on normal/rf comments, space before ', which is below',
        --          and double space in 'either one  exceeding'.
        , a.excessive_txn_single_cp_acctlevel_red_flag as rule7_ind
        ,  CASE
             WHEN product_casa_category = 'CASA' AND  a.paid_up_capital_data_available_ind = 0
                THEN '(Minimal Paid-Up Capital with Single CP) No Paid-up Capital data available.'
             WHEN product_casa_category = 'CASA' AND a.excessive_txn_single_cp_acctlevel_red_flag = 0
               THEN '(Minimal Paid-Up Capital with Single CP) Account does not consist of single CP with Paid up capital < RM100 with <1 year incorporated AND meet the deposit & withdrawal threshold. '
             ELSE null
          END AS rule7_normal_comment
        , CASE
           WHEN product_casa_category = 'CASA' AND a.excessive_txn_single_cp_acctlevel_red_flag = 1
               THEN
                   CONCAT
                   (
                       '[Minimal Paid-Up Capital with Single CP] The paid-up capital is RM'
                       , FORMAT_NUMBER(a.`consolidated_paidup_capital`, 2)
                       , ' , which is below RM 100. The company is controlled by a single connected party and was newly incorporated within one year from the review period. Total clean deposits amount to RM'
                       , FORMAT_NUMBER(a.ttl_credit_amt, 2)
                       , ' and total withdrawals amount to RM'
                       , FORMAT_NUMBER(a.ttl_debit_amt, 2)
                       , ', with either one  exceeding RM100,000 — ABNORMAL. '
                   )
            ELSE null
          END AS rule7_rf_comment

        -- [PROD -> BR8 comments inlined in normal_comt (L185) & rf_comt (L201)]:
        --        * Uses fl_br8_new_acct_excs_dep, acct_opnd_dt (from base snap), br8_tot_dep_amt.
        --        * Bugfix: adds missing space after 'opened on' and casts DATE via CAST(acct_opnd_dt AS STRING) (L201).
        , a.new_acct_annual_deposit_acctlevel_red_flag as rule8_ind
        , CASE
             WHEN product_casa_category = 'CASA' AND a.new_acct_annual_deposit_acctlevel_red_flag = 0
               THEN '(New Account Deposit Spike) No unusual new account deposit spike observed.'
             ELSE null
          END AS rule8_normal_comment
        , CASE
           WHEN product_casa_category = 'CASA' AND a.new_acct_annual_deposit_acctlevel_red_flag = 1
               THEN
                   CONCAT
                   (
                       '[New Account Deposit Spike] Account was opened on'
                       , a.acct_opnd_dt
                       , ' and received total inward funds of RM'
                       , FORMAT_NUMBER(ttl_deposit_amt, 2)
                       , ' within the first 30 days, exceeding the RM25,000 threshold - ABNORMAL.'
                   )
         ELSE null
        END AS rule8_rf_comment

        -- [PROD -> BR9 comments inlined in normal_comt (L186) & rf_comt (L202)]:
        --        * Uses fl_br9_excs_cdm_csh_dep, rf_txn_mo_amt_list, rf_txn_mo_list, mo_csh_dep_threshold
        --          directly from CTE acct_rules (no extra join d).
        , a.excessive_cdm_cash_deposit_acctlevel_red_flag as rule9_ind
        , CASE
             WHEN product_casa_category = 'CASA' AND excessive_cdm_cash_deposit_acctlevel_red_flag = 0
                 THEN '(High CDM Cash Deposit) No high CDM cash deposit observed.'
             ELSE null
          END AS rule9_normal_comment
        , CASE
             WHEN product_casa_category = 'CASA' AND excessive_cdm_cash_deposit_acctlevel_red_flag = 1
                 THEN
                     CONCAT
                    (
                        '[High CDM Cash Deposit] Total CDM cash deposit is [RM'
                         , concat_ws(', RM', d.rf_txn_month_amt_set)
                         , '] for ['
                         , concat_ws(', ', rf_txn_month_set)
                         , ']. This exceeds the applicable threshold of RM'
                         , FORMAT_NUMBER(monthly_cash_dep_threshold, 2)
                         , ' for '
                         , a.v_org_size
                         , ' from '
                         , a.v_legal_structure
                         , ' — ABNORMAL.'
                    )
             ELSE NULL
          END AS rule9_rf_comment

        -- [PROD -> BR10 comments inlined in normal_comt (L187) & rf_comt (L203)]:
        --        * Uses fl_br10_pass_thru_dly and br10_* / tot_phys_csh_wdrw_cnt directly from CTE acct_rules (no extra join e).
        --        * Bugfix (L203): Dev formatted integer txn count to 2 decimals with unquoted 0 fallback;
        --          prod fixes to COALESCE(FORMAT_NUMBER(tot_phys_csh_wdrw_cnt, 0), '0').
        --        * Strips trailing space on normal comment (L187); simplifies double CAST to CAST(br10_n_days_hit AS STRING).
        , a.final_passthrough_acctlevel_red_flag as rule10_ind
        , CASE
             WHEN product_casa_category = 'CASA' AND final_passthrough_acctlevel_red_flag = 0
                 THEN '(Large Same-Day Withdrawal Spike) No large same-day withdrawal observed. '
             ELSE null
          END AS rule10_normal_comment
        , CASE
             WHEN product_casa_category = 'CASA' AND a.final_passthrough_acctlevel_red_flag = 1
                 THEN
                     CONCAT
                     (
                         '[Large Same-Day Withdrawal Spike] Account recorded '
                         , CAST(CAST(e.n_txn_date_flagged as int) as string)
                         , ' days of unusual transaction spikes. The top 10 days by total credit, including ['
                         , concat_ws(', ', e.flagged_txn_date_set)
                         , '], show total credit of [RM'
                         , concat_ws(', RM', e.flagged_credit_amt_set)
                         , '] and total debit of [RM'
                         , concat_ws(', RM', e.flagged_debit_amt_set)
                         , ']. The debit-to-credit ratio is ['
                         , concat_ws(', ', e.flagged_debit_credit_ratio_set)
                         , '], with total physical cash withdrawal transactions of '
                         , COALESCE(FORMAT_NUMBER(a.ttl_physical_cash_txn_cnt, 2), 0)
                         , ', exceeding either the debit/credit threshold condition or the physical cash withdrawal threshold - ABNORMAL.'
                     )
             ELSE NULL
         END AS rule10_rf_comment

        -- [PROD -> OOS FD comment inlined in oos_rf_comt (L213)]: uses fl_oos_fd_dep = 1 and curr_bal_amt.
        , COALESCE(oos_active_fd_ind , 0) as oos_fd_rule_ind
        , CASE
            WHEN oos_active_fd_ind = 1
                THEN
                    CONCAT
                    (
                        '(FD Account) Account has a balance of RM'
                        , FORMAT_NUMBER(term_dep_balance, 2)
                        , ' - require further review.'
                    )
             ELSE null
         END AS oos_term_dep_rf_comment
        -- [PROD -> OOS Loan comments inlined in oos_normal_comt (L208) & oos_rf_comt (L214)]:
        --        * Uses oos_active_ln_hp_ind, fl_oos_suspc_ln_hp, acct_opnd_dt, cr_lmt_amt, curr_bal_amt, outst_bal_cr_lmt_ratio.
        --        * Bugfix/typo fixes: L337 'with a utlised' -> ' with a utilised' (missing leading space + spelling);
        --          L360 'Possible of early redemption' -> 'Possible early redemption'.
        , COALESCE(loan_acct_red_flag, 0) as oos_loan_rule_ind
        , CASE
             WHEN oos_active_loan_ind = 1 AND loan_acct_red_flag = 0
                 THEN
                     CONCAT
                     (
                         '(Loan Account) Loan account was opened on '
                         , DATE_FORMAT(loan_acct_opnd_dt, 'yyyy-MM-dd')
                         , 'with a utlised credit limit of RM'
                         , FORMAT_NUMBER(loan_cr_lmt_utilised, 2)
                         , ' and a balance of RM'
                         , FORMAT_NUMBER(loan_balance, 2)
                         , '. The loan amount reduced by '
                         , FORMAT_NUMBER(((1-outstanding_bal_credit_limit_ratio) * 100) , 2)
                         , '% - no anomalies detected.'
                     )
             ELSE NULL
         END AS oos_loan_normal_comment
        , CASE
             WHEN oos_active_loan_ind = 1 AND loan_acct_red_flag = 1
                 THEN
                     CONCAT
                     (
                         '(Loan Account) Loan account was opened on '
                         , DATE_FORMAT(loan_acct_opnd_dt, 'yyyy-MM-dd')
                         , ', within 2 years, the loan amount reduced by '
                         , FORMAT_NUMBER(((1-outstanding_bal_credit_limit_ratio) * 100), 2)
                         , '% (from RM'
                         , FORMAT_NUMBER(loan_cr_lmt_utilised, 2)
                         , ' to RM'
                         , FORMAT_NUMBER(loan_balance, 2)
                         , '). Possible of early redemption or overpayment - require further review.'
                     )
            ELSE NULL
         END AS oos_loan_rf_comment
        -- [PROD -> OOS Credit/Charge Card comments inlined in oos_normal_comt (L209) & oos_rf_comt (L215)]:
        --        * Hardened with TRIM(prod_level5_desc) IN ('Credit Cards', 'Charge Cards'), ANSI quote escape
        --          customer''s, and fixed fl_oos_suspc_cc (previously always 0 due to dev file 84 dead check).
        , COALESCE(credit_charge_card_red_flag, 0) as oos_cc_rule_ind
        , CASE
             WHEN prod_level5_desc IN ('Credit Cards', 'Charge Cards') AND credit_charge_card_red_flag = 0
                 THEN '(Credit/Charge Cards) Card balance is commensurate with customer\'s profile - no anomalies detected.'
             ELSE NULL
         END AS oos_cc_normal_comment
        , CASE
             WHEN prod_level5_desc IN ('Credit Cards', 'Charge Cards')AND credit_charge_card_red_flag = 1
                 THEN '(Credit/Charge Cards) Anomaly detected - require further review.'
             ELSE null
         END AS oos_cc_rf_comment
    FROM
    (
        -- [PROD] All 5 hardcoded Dataiku tables below (missing ${projectKey}, using year/month/day run partitions)
        --        are retired; CTE comments_built reads directly from CTE acct_rules r (12_ent_acct_risk_prfl.sql L27-157),
        --        which joins ENT_CUST_ACCT_REL_DLY_SNAP, ENT_WL_ACCT_SUMMARY, ENT_BR1..ENT_BR10, and ENT_NON_CASA_OOS_ASES
        --        with cal_dt = '${business_date_key}'.
        SELECT *
        FROM dataiku_db.cddc_aar_entities_final_business_rule_acctlevel

        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a
    LEFT JOIN
    (
        -- [PROD] Retired: top10_*_list columns carried directly on my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY (grnlt='ACCOUNT', L138-139)
        SELECT *
        FROM dataiku_db.cddc_aar_entities_counterparty_acctlevel_writeup
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) b
    ON a.acct_num = b.acct_number
    LEFT JOIN
    (
        -- [PROD] Retired: br6_* writeup columns carried directly on my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY (L144-145)
        SELECT *
        FROM dataiku_db.cddc_aar_entities_passthrough_acctlevel_industry_writeup
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) c
    ON a.acct_num = c.acct_number
    LEFT JOIN
    (
        -- [PROD] Retired: mo_csh_dep_threshold & rf_txn_mo_*_list carried directly on my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP (L150-151)
        SELECT *
        FROM dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_writeup
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) d
    ON a.acct_num = d.acct_number
    LEFT JOIN
    (
        -- [PROD] Retired: br10_* writeup columns carried directly on my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (L152-153)
        SELECT *
        FROM dataiku_db.cddc_aar_entities_passthough_acct_final_writeup_info
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) e
    ON a.acct_num = e.acct_num
) a;
