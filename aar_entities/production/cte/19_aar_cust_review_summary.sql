/*
================================================================================
FILE_NAME:         19_aar_cust_review_summary.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         7 (Final Trinity Customer Review Summary)
SOURCE_RECIPES:    18_FINAL_OUTPUT/02_compute_ENT_GENERATED_RULE.sql
                   18_FINAL_OUTPUT/04_compute_CUST_TAGLEVEL_COMMENT.sql
                   18_FINAL_OUTPUT/05_compute_ENT_RULE_PIECE.sql
                   18_FINAL_OUTPUT/06_compute_ENT_ACCT_COMMENT.sql
                   18_FINAL_OUTPUT/07_compute_AAR_CUST_REVIEW_SUMMARY.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #19, 9 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.aar_cust_review_summary
PRIMARY_KEY:       (wrkf_id, ucif)
NOTES:
  - Inlines all 4 intermediate comment recipes into pure CTEs (Option 1A).
  - Reads my_eprd_tb_fcc_cdd.wrtup_ref (Decision 4).
  - Preserves B7 original Dataiku design as-is ([NON CASA - Normal], OTHER PRODUCTS -> Suspicious).
  - Uses V4 prod_lvl4_desc / prod_lvl5_desc column names.
================================================================================
*/

WITH acct_risk AS (
    SELECT *
    FROM my_eprd_tb_fcc_cdd.ent_acct_risk_prfl
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

cust_risk AS (
    SELECT *
    FROM my_eprd_tb_fcc_cdd.ent_cust_risk_prfl
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

wrtup_ref_all AS (
    SELECT
        id,
        trigr_col,
        trigr_val,
        sts,
        param_nm,
        fl,
        scrp,
        cat,
        grnlt
    FROM my_eprd_tb_fcc_cdd.wrtup_ref
    WHERE scrp IS NOT NULL
      AND TRIM(scrp) <> ''
      AND cat IN ('DM', 'BR', 'WL', 'OOS')
),

-- ============================================================================
-- 1. Account-Level Rule Generation (inlined from ENT_GENERATED_RULE)
-- ============================================================================
acct_risk_trigger_col AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        acct_num,
        wrkf_id,
        trigger_col_name,
        trigger_col_value
    FROM acct_risk
    LATERAL VIEW STACK(
        27,
        'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes AS STRING),
        'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no AS STRING),
        'fl_busn_rule_acct_2_yes', CAST(fl_busn_rule_acct_2_yes AS STRING),
        'fl_busn_rule_acct_2_no', CAST(fl_busn_rule_acct_2_no AS STRING),
        'fl_busn_rule_acct_3_yes', CAST(fl_busn_rule_acct_3_yes AS STRING),
        'fl_busn_rule_acct_3_no', CAST(fl_busn_rule_acct_3_no AS STRING),
        'fl_busn_rule_acct_5_profit_yes', CAST(fl_busn_rule_acct_5_profit_yes AS STRING),
        'fl_busn_rule_acct_5_nonprofit_yes', CAST(fl_busn_rule_acct_5_nonprofit_yes AS STRING),
        'fl_busn_rule_acct_5_no', CAST(fl_busn_rule_acct_5_no AS STRING),
        'fl_busn_rule_acct_6_yes', CAST(fl_busn_rule_acct_6_yes AS STRING),
        'fl_busn_rule_acct_6_no', CAST(fl_busn_rule_acct_6_no AS STRING),
        'fl_busn_rule_acct_7_yes', CAST(fl_busn_rule_acct_7_yes AS STRING),
        'fl_busn_rule_acct_7_no', CAST(fl_busn_rule_acct_7_no AS STRING),
        'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes AS STRING),
        'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no AS STRING),
        'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes AS STRING),
        'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no AS STRING),
        'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes AS STRING),
        'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no AS STRING),
        'fl_oos_suspc_fd_yes', CAST(fl_oos_suspc_fd_yes AS STRING),
        'FL_OOS_SUSPC_LN_HP_YES', CAST(fl_oos_suspc_ln_hp_yes AS STRING),
        'FL_OOS_SUSPC_LN_HP_NO', CAST(fl_oos_suspc_ln_hp_no AS STRING),
        'FL_OOS_SUSPC_CC_YES', CAST(fl_oos_suspc_cc_yes AS STRING),
        'FL_OOS_SUSPC_CC_NO', CAST(fl_oos_suspc_cc_no AS STRING),
        'fl_whitelst_1_no_txn_acct', CAST(fl_whitelst_1_no_txn_acct AS STRING),
        'fl_whitelst_2_min_txn_acct', CAST(fl_whitelst_2_min_txn_acct AS STRING),
        'fl_whitelst_3_bank_init_txn_acct', CAST(fl_whitelst_3_bank_init_txn_acct AS STRING)
    ) s AS trigger_col_name, trigger_col_value
),

acct_risk_param_col AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        acct_num,
        wrkf_id,
        param_name,
        param_value
    FROM acct_risk
    LATERAL VIEW STACK(
        39,
        'FL_1_CLEAN_CR_AMT', CAST(FORMAT_NUMBER(fl_1_clean_cr_amt, 2) AS STRING),
        'FL_1_CLEAN_CR_AST_RATIO', CAST(FORMAT_NUMBER(fl_1_clean_cr_ast_ratio, 2) AS STRING),
        'AST', CAST(FORMAT_NUMBER(COALESCE(ast, 0), 2) AS STRING),
        'FL_2_SUSPC_CNTPTY_LIST', CAST(fl_2_suspc_cntpty_list AS STRING),
        'FL_2_SUSPC_CNTPTY_DR_CNT_LIST', CAST(fl_2_suspc_cntpty_dr_cnt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_DR_AMT_LIST', CAST(fl_2_suspc_cntpty_dr_amt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_CR_CNT_LIST', CAST(fl_2_suspc_cntpty_cr_cnt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_CR_AMT_LIST', CAST(fl_2_suspc_cntpty_cr_amt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST', CAST(fl_2_suspc_cntpty_final_al_list AS STRING),
        'FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST', CAST(fl_2_suspc_cntpty_mule_mlex_info_source_list AS STRING),
        'FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST', CAST(fl_2_suspc_cntpty_mule_mlex_resolution_list AS STRING),
        'FL_3_SML_GMBL_CR_CNT', CAST(fl_3_sml_gmbl_cr_cnt AS STRING),
        'FL_3_GMBL_KW_LIST', CAST(fl_3_gmbl_kw_list AS STRING),
        'FL_5_FGN_CR_AMT', CAST(FORMAT_NUMBER(fl_5_fgn_cr_amt, 2) AS STRING),
        'LEGAL_STRC', CAST(legal_strc AS STRING),
        'FL_6_N_DAYS_HIT', CAST(fl_6_n_days_hit AS STRING),
        'FL_6_T10_HIT_DAYS_LIST', CAST(fl_6_t10_hit_days_list AS STRING),
        'FL_6_T10_HIT_CLEAN_CR_LIST', CAST(fl_6_t10_hit_clean_cr_list AS STRING),
        'FL_6_T10_HIT_CLEAN_DR_LIST', CAST(fl_6_t10_hit_clean_dr_list AS STRING),
        'FL_6_T10_HIT_DR_CR_RATIO_LIST', CAST(fl_6_t10_hit_dr_cr_ratio_list AS STRING),
        'FL_6_ANL_ADB', CAST(FORMAT_NUMBER(fl_6_anl_adb, 2) AS STRING),
        'PAIDUP_CAP', CAST(FORMAT_NUMBER(paidup_cap, 2) AS STRING),
        'FL_7_YRLY_CLEAN_CR_AMT', CAST(FORMAT_NUMBER(fl_7_yrly_clean_cr_amt, 2) AS STRING),
        'FL_7_YRLY_DR_AMT', CAST(FORMAT_NUMBER(fl_7_yrly_dr_amt, 2) AS STRING),
        'ACCT_OPND_DT', CAST(acct_opnd_dt AS STRING),
        'FL_8_30D_CLEAN_CR_AMT', CAST(FORMAT_NUMBER(fl_8_30d_clean_cr_amt, 2) AS STRING),
        'FL_9_HIT_CASH_DEP_AMT_LIST', CAST(fl_9_hit_cash_dep_amt_list AS STRING),
        'FL_9_HIT_MONTHS_LIST', CAST(fl_9_hit_months_list AS STRING),
        'FL_9_MO_CASH_DEP_THRSH', CAST(FORMAT_NUMBER(fl_9_mo_cash_dep_thrsh, 0) AS STRING),
        'ORG_SIZE', CAST(org_size AS STRING),
        'FL_10_N_DAYS_HIT', CAST(fl_10_n_days_hit AS STRING),
        'FL_10_T10_HIT_DAYS_LIST', CAST(fl_10_t10_hit_days_list AS STRING),
        'FL_10_T10_HIT_CLEAN_CR_LIST', CAST(fl_10_t10_hit_clean_cr_list AS STRING),
        'FL_10_T10_HIT_CLEAN_DR_LIST', CAST(fl_10_t10_hit_clean_dr_list AS STRING),
        'FL_10_T10_HIT_DR_CR_RATIO_LIST', CAST(fl_10_t10_hit_dr_cr_ratio_list AS STRING),
        'FL_10_CASH_WDRW_CNT', CAST(fl_10_cash_wdrw_cnt AS STRING),
        'CURR_BAL_AMT', CAST(FORMAT_NUMBER(curr_bal_amt, 2) AS STRING),
        'FL_OOS_LN_BAL_CR_LMT_REDUC_PCT', CAST(FORMAT_NUMBER(fl_oos_ln_bal_cr_lmt_reduc_pct, 2) AS STRING),
        'FL_OOS_LN_CR_LMT', CAST(FORMAT_NUMBER(fl_oos_ln_cr_lmt, 2) AS STRING)
    ) s AS param_name, param_value
),

ent_generated_rule AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        rview_prd,
        prod_lvl4_desc,
        prod_lvl5_desc,
        prod_hldng_type,
        comment_tag,
        tag_priority,
        trigr_col,
        REGEXP_REPLACE(
            CONCAT_WS(
                ' ',
                SORT_ARRAY(
                    COLLECT_LIST(
                        TRIM(
                            CONCAT(
                                LPAD(CAST(id AS STRING), 5, '0'),
                                '#@#',
                                TRIM(generated_script)
                            )
                        )
                    )
                )
            ),
            '(^| )[0-9]{5}#@#',
            '$1'
        ) AS piece_text
    FROM (
        SELECT
            ar.gcif,
            ar.ucif,
            ar.wrkf_id,
            ar.acct_num,
            ar.rview_prd,
            ar.prod_lvl4_desc,
            ar.prod_lvl5_desc,
            ar.prod_hldng_type,
            wrtup_ref.id,
            wrtup_ref.trigr_col,
            CASE
                WHEN wrtup_ref.cat = 'WL' AND wrtup_ref.sts = 'flagged' THEN 1
                WHEN wrtup_ref.cat = 'DM' THEN 2
                WHEN wrtup_ref.sts = 'flagged' THEN 3
                WHEN wrtup_ref.sts = 'neutral' THEN 4
                ELSE 9
            END AS tag_priority,
            CASE
                WHEN wrtup_ref.cat = 'WL'  AND wrtup_ref.sts = 'flagged' THEN '[CASA - WHITELIST]'
                WHEN wrtup_ref.cat = 'BR'  AND wrtup_ref.sts = 'flagged' THEN '[CASA - RED FLAG]'
                WHEN wrtup_ref.cat = 'BR'  AND wrtup_ref.sts = 'neutral' THEN '[CASA - NORMAL]'
                WHEN wrtup_ref.cat = 'OOS' AND wrtup_ref.sts = 'flagged' THEN '[NON CASA - REQUIRE FURTHER REVIEW]'
                WHEN wrtup_ref.cat = 'OOS' AND wrtup_ref.sts = 'neutral' THEN '[NON CASA - Normal]'
            END AS comment_tag,
            CASE
                WHEN wrtup_ref.param_nm IS NULL
                  OR TRIM(wrtup_ref.param_nm) = ''
                  OR wrtup_ref.scrp NOT LIKE '%<<%'
                    THEN wrtup_ref.scrp
                ELSE REGEXP_REPLACE(
                    wrtup_ref.scrp,
                    CONCAT('<<', wrtup_ref.param_nm, '>>'),
                    CASE
                        WHEN ap.param_value IS NULL OR TRIM(ap.param_value) = '' THEN ''
                        ELSE CAST(ap.param_value AS STRING)
                    END
                )
            END AS generated_script
        FROM acct_risk ar
        LEFT JOIN acct_risk_trigger_col atc
            ON ar.gcif = atc.gcif
           AND ar.acct_num = atc.acct_num
        INNER JOIN (
            SELECT * FROM wrtup_ref_all WHERE TRIM(grnlt) = 'ACCT'
        ) wrtup_ref
            ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(atc.trigger_col_name))
           AND CAST(wrtup_ref.trigr_val AS STRING) = atc.trigger_col_value
        LEFT JOIN acct_risk_param_col ap
            ON ap.gcif = ar.gcif
           AND ap.acct_num = ar.acct_num
           AND TRIM(UPPER(wrtup_ref.param_nm)) = TRIM(UPPER(ap.param_name))
    ) generated_rule
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        rview_prd,
        prod_lvl4_desc,
        prod_lvl5_desc,
        prod_hldng_type,
        comment_tag,
        trigr_col,
        tag_priority
),

-- ============================================================================
-- 2. Account-Level Tag Grouping (inlined from ENT_RULE_PIECE)
-- ============================================================================
ent_rule_piece AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        comment_tag,
        tag_priority,
        prod_hldng_type,
        CONCAT(
            comment_tag,
            '\n- ',
            REGEXP_REPLACE(
                CONCAT_WS(
                    '\n- ',
                    SORT_ARRAY(
                        COLLECT_LIST(
                            CONCAT(
                                LPAD(CAST(tag_priority AS STRING), 5, '0'),
                                '#@#',
                                piece_text
                            )
                        )
                    )
                ),
                '(^|\n- )[0-9]{5}#@#',
                '$1'
            )
        ) AS section_text
    FROM ent_generated_rule
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        comment_tag,
        tag_priority,
        prod_hldng_type
),

-- ============================================================================
-- 3. Account-Level Comment Blocks (inlined from ENT_ACCT_COMMENT)
-- ============================================================================
ent_acct_comment AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        prod_hldng_type,
        CASE
            WHEN ARRAY_CONTAINS(COLLECT_SET(comment_tag), '[CASA - RED FLAG]')
              OR ARRAY_CONTAINS(COLLECT_SET(comment_tag), '[NON CASA - REQUIRE FURTHER REVIEW]')
                THEN CONCAT(
                    acct_num,
                    ':\n',
                    CONCAT_WS(
                        '\n\n',
                        COLLECT_LIST(
                            CASE
                                WHEN comment_tag IN ('[CASA - RED FLAG]', '[NON CASA - REQUIRE FURTHER REVIEW]')
                                    THEN section_text
                                ELSE NULL
                            END
                        )
                    )
                )
            ELSE NULL
        END AS flag_writeup,
        CONCAT(
            acct_num,
            ':\n',
            CONCAT_WS('\n\n', COLLECT_LIST(section_text))
        ) AS acct_comment_block
    FROM ent_rule_piece
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        prod_hldng_type
),

acct_custlvl_agg_comment AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        CONCAT_WS('\n\n', COLLECT_LIST(acct_comment_block)) AS acct_custlvl_agg_comment,
        CONCAT_WS('\n\n', COLLECT_LIST(flag_writeup))       AS acct_custlvl_agg_fl_writeup
    FROM ent_acct_comment
    GROUP BY gcif, ucif, wrkf_id
),

-- ============================================================================
-- 4. Customer-Level Comments (inlined from CUST_TAGLEVEL_COMMENT)
-- ============================================================================
cust_risk_trigger_col AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        trigger_col_name,
        trigger_col_value
    FROM cust_risk
    LATERAL VIEW STACK(
        5,
        'FL_2_SUSPC_CNTPTY_CUSTLVL', CAST(fl_2_suspc_cntpty_custlvl AS STRING),
        'FL_3_ILGL_GMBL_CUSTLVL', CAST(fl_3_ilgl_gmbl_custlvl AS STRING),
        'FL_4_OUTDATED_INFO', CAST(COALESCE(fl_4_outdated_info, 0) AS STRING),
        'FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL', CAST(fl_7_sngl_cp_abnml_dep_wdrw_custlvl AS STRING),
        'fl_oos_suspc_cc', CAST(fl_oos_suspc_cc AS STRING)
    ) s AS trigger_col_name, trigger_col_value
),

cust_risk_param_col AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        param_name,
        param_value
    FROM cust_risk
    LATERAL VIEW STACK(
        14,
        'FL_2_SUSPC_CNTPTY_LIST', CAST(fl_2_suspc_cntpty_list AS STRING),
        'FL_2_SUSPC_CNTPTY_DR_CNT_LIST', CAST(fl_2_suspc_cntpty_dr_cnt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_DR_AMT_LIST', CAST(fl_2_suspc_cntpty_dr_amt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_CR_CNT_LIST', CAST(fl_2_suspc_cntpty_cr_cnt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_CR_AMT_LIST', CAST(fl_2_suspc_cntpty_cr_amt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST', CAST(fl_2_suspc_cntpty_final_al_list AS STRING),
        'FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST', CAST(fl_2_suspc_cntpty_mule_mlex_info_source_list AS STRING),
        'FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST', CAST(fl_2_suspc_cntpty_mule_mlex_resolution_list AS STRING),
        'FL_3_SML_GMBL_CR_CNT', CAST(fl_3_sml_gmbl_cr_cnt AS STRING),
        'FL_3_GMBL_KW_LIST', CAST(fl_3_gmbl_kw_list AS STRING),
        'FL_4_STS', CAST(fl_4_sts AS STRING),
        'FL_4_EXP_DT', CAST(fl_4_exp_dt AS STRING),
        'FL_7_YRLY_CLEAN_CR_AMT', CAST(fl_7_yrly_clean_cr_amt AS STRING),
        'FL_7_YRLY_DR_AMT', CAST(fl_7_yrly_dr_amt AS STRING)
    ) s AS param_name, param_value
),

cust_comment_pieces AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        prod_hldng,
        comment_tag,
        trigr_col,
        REGEXP_REPLACE(
            CONCAT_WS(
                ' ',
                SORT_ARRAY(
                    COLLECT_LIST(
                        TRIM(
                            CONCAT(
                                LPAD(CAST(id AS STRING), 5, '0'),
                                '#@#',
                                TRIM(generated_script)
                            )
                        )
                    )
                )
            ),
            '(^| )[0-9]{5}#@#',
            '$1'
        ) AS piece_text
    FROM (
        SELECT
            cr.gcif,
            cr.ucif,
            cr.wrkf_id,
            cr.rview_prd,
            cr.prod_hldng,
            wrtup_ref.id,
            wrtup_ref.trigr_col,
            CASE
                WHEN wrtup_ref.cat = 'BR' AND wrtup_ref.sts = 'flagged'
                    THEN '[CASA - CUSTOMER LEVEL RED FLAG]'
            END AS comment_tag,
            CASE
                WHEN wrtup_ref.param_nm IS NULL
                  OR TRIM(wrtup_ref.param_nm) = ''
                  OR wrtup_ref.scrp NOT LIKE '%<<%'
                    THEN wrtup_ref.scrp
                ELSE REGEXP_REPLACE(
                    wrtup_ref.scrp,
                    CONCAT('<<', wrtup_ref.param_nm, '>>'),
                    CASE
                        WHEN cp.param_value IS NULL OR TRIM(cp.param_value) = '' THEN ''
                        ELSE CAST(cp.param_value AS STRING)
                    END
                )
            END AS generated_script
        FROM cust_risk cr
        LEFT JOIN cust_risk_trigger_col ctc
            ON cr.gcif = ctc.gcif
        INNER JOIN (
            SELECT * FROM wrtup_ref_all WHERE TRIM(grnlt) = 'CUST'
        ) wrtup_ref
            ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(ctc.trigger_col_name))
           AND CAST(wrtup_ref.trigr_val AS STRING) = ctc.trigger_col_value
        LEFT JOIN cust_risk_param_col cp
            ON cp.gcif = cr.gcif
           AND TRIM(UPPER(wrtup_ref.param_nm)) = TRIM(UPPER(cp.param_name))
    ) generated_rule
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        prod_hldng,
        comment_tag,
        trigr_col
),

cust_comment AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        prod_hldng,
        CONCAT('[CASA - CUSTOMER LEVEL RED FLAG]\n- ', CONCAT_WS('\n- ', COLLECT_LIST(piece_text))) AS section_text
    FROM cust_comment_pieces
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        prod_hldng
),

-- ============================================================================
-- 5. Final Customer Review Summary
-- ============================================================================
cust_info_base AS (
    SELECT
        wrkf_id,
        ucif,
        gcif,
        prod_hldng,
        CONCAT(
            'Subject is an entity customer with total annual deposit of RM',
            FORMAT_NUMBER(COALESCE(tot_yrly_cr_amt, 0), 2),
            ' incorporated on ',
            COALESCE(CAST(inc_dt AS STRING), 'NA'),
            ' with legal structure declared as ',
            COALESCE(legal_strc, 'NA'),
            '. The industrial sector classification is ',
            COALESCE(idstry_desc, 'NA'),
            ' with declared Annual Sales Turnover of RM',
            COALESCE(FORMAT_NUMBER(ast, 2), 'NA'),
            '. Review period ended ',
            CAST(txn_end_dt AS STRING),
            ' and covers 12 months. '
        ) AS cust_info,
        n_accts,
        n_casa_accts,
        n_non_casa_accts,
        n_other_accts,
        n_casa_whitelist_accts,
        n_casa_rf,
        n_non_casa_rf,
        final_casa_whitelist_ind
    FROM cust_risk
),

final_table AS (
    SELECT
        cust.wrkf_id,
        cust.ucif,
        cust.cust_info,
        cust.prod_hldng,
        CONCAT(
            '**Current scope covers ONLY (1) CASA: Savings/Current accounts (2) FD accounts (3) Loans: Floor Stocking/Hire Purchase/Mortgage (4) Credit/Charge cards**\n',
            '\n',
            CASE
                WHEN cc.section_text IS NOT NULL AND TRIM(cc.section_text) != ''
                    THEN CONCAT(cc.section_text, '\n\n')
                ELSE ''
            END,
            CASE
                WHEN ac.acct_custlvl_agg_comment IS NOT NULL AND TRIM(ac.acct_custlvl_agg_comment) != ''
                    THEN ac.acct_custlvl_agg_comment
                ELSE ''
            END
        ) AS ta_comt_cmbn,
        CAST(NULL AS STRING) AS gos_rsn_cmbn,
        CASE
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts = 0 AND cust.final_casa_whitelist_ind = 1
                THEN CONCAT(cust.prod_hldng, ': CASA profile whitelisted')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts = 0 AND cust.final_casa_whitelist_ind = 0 AND cust.n_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA Non-Suspicious')
            WHEN cust.n_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 0 AND cust.n_non_casa_accts = 0 AND cust.n_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA Suspicious')
            WHEN cust.n_casa_accts = 0 AND cust.n_non_casa_accts >= 1 AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': Non CASA No Anomalies Detected')
            WHEN cust.n_casa_accts = 0 AND cust.n_non_casa_accts >= 1 AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': Non CASA Require Further Review')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 1 AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA profile whitelisted ; Non CASA No Anomalies Detected')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 1 AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA profile whitelisted ; Non CASA Require Further Review')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 0 AND cust.n_casa_rf = 0 AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA Non-Suspicious ; Non CASA No Anomalies Detected')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 0 AND cust.n_casa_rf = 0 AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA Non-Suspicious ; Non CASA Require Further Review')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 0 AND cust.n_casa_rf >= 1 AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA Suspicious ; Non CASA No Anomalies Detected')
            WHEN cust.n_casa_accts >= 1 AND cust.n_non_casa_accts >= 1 AND cust.final_casa_whitelist_ind = 0 AND cust.n_casa_rf >= 1 AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA Suspicious ; Non CASA Require Further Review')
            WHEN cust.n_casa_accts = 0 AND cust.n_non_casa_accts = 0 AND cust.n_accts >= 1
                THEN CONCAT(cust.prod_hldng, ': Product with no balances')
            WHEN cust.n_accts = 0
                THEN cust.prod_hldng
        END AS cncld,
        CAST(NULL AS STRING) AS fl_writeup,
        CAST(NULL AS STRING) AS v_inst_cd
    FROM cust_info_base cust
    LEFT JOIN acct_custlvl_agg_comment ac
        ON cust.gcif = ac.gcif
    LEFT JOIN cust_comment cc
        ON cust.gcif = cc.gcif
)

SELECT
    CAST(wrkf_id AS STRING)      AS wrkf_id,
    CAST(ucif AS STRING)         AS ucif,
    CAST(cust_info AS STRING)    AS cust_info,
    CAST(ta_comt_cmbn AS STRING) AS ta_comt_cmbn,
    CAST(gos_rsn_cmbn AS STRING) AS gos_rsn_cmbn,
    CAST(cncld AS STRING)        AS cncld,
    CAST(fl_writeup AS STRING)   AS fl_writeup,
    CAST(
        CASE
            WHEN cncld = 'CASA: CASA profile whitelisted'
                THEN 'Whitelisted'
            WHEN cncld IN (
                'CASA: CASA Suspicious',
                'Non CASA: Non CASA Require Further Review',
                'CASA and Non CASA: CASA profile whitelisted ; Non CASA Require Further Review',
                'CASA and Non CASA: CASA Non-Suspicious ; Non CASA Require Further Review',
                'CASA and Non CASA: CASA Suspicious ; Non CASA No Anomalies Detected',
                'CASA and Non CASA: CASA Suspicious ; Non CASA Require Further Review'
            )
              OR UPPER(cncld) LIKE '%OTHER PRODUCTS%'
                THEN 'Suspicious'
            WHEN cncld IN (
                'CASA: CASA Non-Suspicious',
                'Non CASA: Non CASA No Anomalies Detected',
                'CASA and Non CASA: CASA profile whitelisted ; Non CASA No Anomalies Detected',
                'CASA and Non CASA: CASA Non-Suspicious ; Non CASA No Anomalies Detected',
                'No product holding'
            )
                THEN 'Non-Suspicious'
        END AS STRING
    )                            AS fnl_sts,
    CAST(v_inst_cd AS STRING)    AS v_inst_cd
FROM final_table
;
