
INSERT OVERWRITE TABLE getObjectName("L","aar_cust_review_summary","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH acct_risk AS (
    SELECT *
    FROM getObjectName("L","ent_acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

cust_risk AS (
    SELECT *
    FROM getObjectName("L","ent_cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

wrtup_ref_all AS (
    SELECT *
    FROM getObjectName("L","s943015_aar_ref_writeup","BDC_Hive.my_eprd_tb_stg","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND scrp IS NOT NULL
      AND TRIM(scrp) <> ''
      AND cat IN ('DM', 'BR', 'WL', 'OOS')
),

-- =====================================================================
-- 1. Account-level rule generation (inlined from ENT_GENERATED_RULE)
-- =====================================================================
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
        30,
        'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes AS STRING),
        'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no AS STRING),
        'ANNUAL_SALES_TURNOVER', CAST(CASE WHEN prod_hldng_type = 'CASA' THEN COALESCE(CAST(annual_sales_turnover AS BIGINT), 0) ELSE NULL END AS STRING),
        'FL_1_CLEAN_CR_AMT', CAST(CASE WHEN prod_hldng_type = 'CASA' THEN COALESCE(CAST(fl_1_clean_cr_amt AS BIGINT), 0) ELSE NULL END AS STRING),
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
        'PAIDUP_CAPITAL', CAST(CASE WHEN prod_hldng_type = 'CASA' THEN COALESCE(CAST(paidup_capital AS BIGINT), 0) ELSE NULL END AS STRING),
        'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes AS STRING),
        'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no AS STRING),
        'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes AS STRING),
        'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no AS STRING),
        'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes AS STRING),
        'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no AS STRING),
        'fl_oos_suspc_fd_yes', CAST(fl_oos_suspc_fd_yes AS STRING),
        'FL_OOS_SUSPC_LN_HP_YES', CAST(fl_oos_suspc_ln_hp_yes AS STRING),
        'FL_OOS_SUSPC_LN_HP_NO', CAST(fl_oos_suspc_ln_hp_no AS STRING),
        'FL_OOS_SUSPC_CR_CH_CRD_YES', CAST(fl_oos_suspc_cr_ch_crd_yes AS STRING),
        'FL_OOS_SUSPC_CR_CH_CRD_NO', CAST(fl_oos_suspc_cr_ch_crd_no AS STRING),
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
        'FL_1_CLEAN_CR_AMT', CAST(fl_1_clean_cr_amt AS STRING),
        'FL_1_CLEAN_CR_AST_RATIO', CAST(fl_1_clean_cr_ast_ratio AS STRING),
        'ANNUAL_SALES_TURNOVER', CAST(COALESCE(annual_sales_turnover, 0) AS STRING),
        'FL_2_SUSPC_CNTPTY_LIST', CAST(fl_2_suspc_cntpty_list AS STRING),
        'FL_2_SUSPC_CNTPTY_DR_CNT_LIST', CAST(fl_2_suspc_cntpty_dr_cnt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_DR_AMT_LIST', CAST(fl_2_suspc_cntpty_dr_amt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_CR_CNT_LIST', CAST(fl_2_suspc_cntpty_cr_cnt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_CR_AMT_LIST', CAST(fl_2_suspc_cntpty_cr_amt_list AS STRING),
        'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST', CAST(fl_2_suspc_cntpty_final_al_list AS STRING),
        'FL_2_SUSPC_CNTPTY_TAG_LIST', CAST(fl_2_suspc_cntpty_tag_list AS STRING),
        'FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST', CAST(fl_2_suspc_cntpty_tag_resolution_list AS STRING),
        'FL_3_SML_GMBL_CR_CNT', CAST(fl_3_sml_gmbl_cr_cnt AS STRING),
        'FL_3_GMBL_KW_LIST', CAST(fl_3_gmbl_kw_list AS STRING),
        'FL_5_FGN_CR_AMT', CAST(fl_5_fgn_cr_amt AS STRING),
        'V_LEGAL_STRUCTURE', CAST(v_legal_structure AS STRING),
        'FL_6_N_DAYS_HIT', CAST(fl_6_n_days_hit AS STRING),
        'FL_6_T10_HIT_DAYS_LIST', CAST(fl_6_t10_hit_days_list AS STRING),
        'FL_6_T10_HIT_CLEAN_CR_LIST', CAST(fl_6_t10_hit_clean_cr_list AS STRING),
        'FL_6_T10_HIT_CLEAN_DR_LIST', CAST(fl_6_t10_hit_clean_dr_list AS STRING),
        'FL_6_T10_HIT_DR_CR_RATIO_LIST', CAST(fl_6_t10_hit_dr_cr_ratio_list AS STRING),
        'FL_6_ANL_ADB', CAST(fl_6_anl_adb AS STRING),
        'PAIDUP_CAPITAL', CAST(paidup_capital AS STRING),
        'FL_7_YRLY_CLEAN_CR_AMT', CAST(fl_7_yrly_clean_cr_amt AS STRING),
        'FL_7_YRLY_DR_AMT', CAST(fl_7_yrly_dr_amt AS STRING),
        'ACCT_OPND_DT', CAST(acct_opnd_dt AS STRING),
        'FL_8_30D_CLEAN_CR_AMT', CAST(fl_8_30d_clean_cr_amt AS STRING),
        'FL_9_HIT_CASH_DEP_AMT_LIST', CAST(fl_9_hit_cash_dep_amt_list AS STRING),
        'FL_9_HIT_MONTHS_LIST', CAST(fl_9_hit_months_list AS STRING),
        'FL_9_MTH_CASH_DEP_THRESHOLD', CAST(fl_9_mth_cash_dep_threshold AS STRING),
        'V_ORG_SIZE', CAST(v_org_size AS STRING),
        'FL_10_N_DAYS_HIT', CAST(fl_10_n_days_hit AS STRING),
        'FL_10_T10_HIT_DAYS_LIST', CAST(fl_10_t10_hit_days_list AS STRING),
        'FL_10_T10_HIT_CLEAN_CR_LIST', CAST(fl_10_t10_hit_clean_cr_list AS STRING),
        'FL_10_T10_HIT_CLEAN_DR_LIST', CAST(fl_10_t10_hit_clean_dr_list AS STRING),
        'FL_10_T10_HIT_DR_CR_RATIO_LIST', CAST(fl_10_t10_hit_dr_cr_ratio_list AS STRING),
        'FL_10_CASH_WDRW_CNT', CAST(fl_10_cash_wdrw_cnt AS STRING),
        'CURR_BAL_AMT', CAST(curr_bal_amt AS STRING),
        'FL_OOS_LN_BAL_CR_LMT_RATIO_PERC', CAST(fl_oos_ln_bal_cr_lmt_ratio_perc AS STRING),
        'FL_OOS_LN_CR_LMT', CAST(fl_oos_ln_cr_lmt AS STRING)
    ) s AS param_name, param_value
),

ent_generated_rule AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        rview_prd,
        prod_level4_desc,
        prod_level5_desc,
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
            '(^| )[0-9]{{5}}#@#',
            '$1'
        ) AS piece_text
    FROM (
        SELECT
            ar.gcif,
            ar.ucif,
            ar.wrkf_id,
            ar.acct_num,
            ar.rview_prd,
            ar.prod_level4_desc,
            ar.prod_level5_desc,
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
                WHEN wrtup_ref.cat = 'WL' AND wrtup_ref.sts = 'flagged' THEN '[CASA - WHITELIST]'
                WHEN wrtup_ref.cat = 'DM' THEN '[CASA - DORMANT]'
                WHEN wrtup_ref.cat = 'BR' AND wrtup_ref.sts = 'flagged' THEN '[CASA - RED FLAG]'
                WHEN wrtup_ref.cat = 'BR' AND wrtup_ref.sts = 'neutral' THEN '[CASA - NORMAL]'
                WHEN wrtup_ref.cat = 'OOS' AND wrtup_ref.sts = 'flagged' THEN '[NON CASA - REQUIRE FURTHER REVIEW]'
                WHEN wrtup_ref.cat = 'OOS' AND wrtup_ref.sts = 'neutral' THEN '[NON CASA - NORMAL]'
            END AS comment_tag,
            CASE
                WHEN wrtup_ref.param_nm IS NULL
                  OR TRIM(wrtup_ref.param_nm) = ''
                  OR wrtup_ref.scrp NOT LIKE '%<<%'
                    THEN wrtup_ref.scrp
                ELSE REPLACE(
                    wrtup_ref.scrp,
                    CONCAT('<<', wrtup_ref.param_nm, '>>'),
                    CASE
                        WHEN ap.param_value IS NULL OR TRIM(ap.param_value) = ''
                            THEN ''
                        WHEN UPPER(TRIM(wrtup_ref.dec_place)) IN ('AMOUNT_2DP', 'RATIO')
                         AND ap.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                            THEN FORMAT_NUMBER(CAST(ap.param_value AS DOUBLE), 2)
                        WHEN UPPER(TRIM(wrtup_ref.dec_place)) = 'PERCENT_2DP'
                         AND ap.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                            THEN FORMAT_NUMBER(CAST(ap.param_value AS DOUBLE) * 100, 2)
                        WHEN UPPER(TRIM(wrtup_ref.dec_place)) = 'RATIO_1DP'
                         AND ap.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                            THEN FORMAT_NUMBER(CAST(ap.param_value AS DOUBLE), 1)
                        WHEN wrtup_ref.dec_place IS NOT NULL
                         AND TRIM(wrtup_ref.dec_place) RLIKE '^[0-9]+$'
                         AND ap.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                            THEN FORMAT_NUMBER(CAST(ap.param_value AS DOUBLE), CAST(TRIM(wrtup_ref.dec_place) AS INT))
                        ELSE CAST(ap.param_value AS STRING)
                    END
                )
            END AS generated_script
        FROM acct_risk ar
        INNER JOIN acct_risk_trigger_col atc
            ON ar.gcif = atc.gcif
           AND ar.acct_num = atc.acct_num
        INNER JOIN (
            SELECT *
            FROM wrtup_ref_all
            WHERE TRIM(grnlt) = 'ACCT'
        ) wrtup_ref
            ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(atc.trigger_col_name))
           AND CAST(wrtup_ref.trigr_val AS STRING) = atc.trigger_col_value
        LEFT JOIN acct_risk_param_col ap
            ON ap.gcif = ar.gcif
           AND ap.acct_num = ar.acct_num
           AND UPPER(TRIM(wrtup_ref.param_nm)) = UPPER(TRIM(ap.param_name))
    ) generated_rule
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        rview_prd,
        prod_level4_desc,
        prod_level5_desc,
        prod_hldng_type,
        comment_tag,
        trigr_col,
        tag_priority
),

-- =====================================================================
-- 2. Account-level tag grouping (inlined from ENT_RULE_PIECE)
-- =====================================================================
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
                '(^|\n- )[0-9]{{5}}#@#',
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

-- =====================================================================
-- 3. Account-level comment blocks (inlined from ENT_ACCT_COMMENT)
-- =====================================================================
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
                        TRANSFORM(
                            SORT_ARRAY(
                                COLLECT_LIST(
                                    CASE
                                        WHEN comment_tag IN ('[CASA - RED FLAG]', '[NON CASA - REQUIRE FURTHER REVIEW]')
                                            THEN NAMED_STRUCT('prio', tag_priority, 'tag', comment_tag, 'txt', section_text)
                                        ELSE NULL
                                    END
                                )
                            ),
                            x -> x.txt
                        )
                    )
                )
            ELSE NULL
        END AS flag_writeup,
        CONCAT(
            acct_num,
            ':\n',
            CONCAT_WS(
                '\n\n',
                TRANSFORM(
                    SORT_ARRAY(
                        COLLECT_LIST(NAMED_STRUCT('prio', tag_priority, 'tag', comment_tag, 'txt', section_text))
                    ),
                    x -> x.txt
                )
            )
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
        CONCAT_WS(
            '\n\n',
            TRANSFORM(
                SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT('acct_num', acct_num, 'txt', acct_comment_block))),
                x -> x.txt
            )
        ) AS acct_custlvl_agg_comment,
        CONCAT_WS(
            '\n\n',
            TRANSFORM(
                SORT_ARRAY(
                    COLLECT_LIST(
                        CASE
                            WHEN flag_writeup IS NOT NULL
                                THEN NAMED_STRUCT('acct_num', acct_num, 'txt', flag_writeup)
                            ELSE NULL
                        END
                    )
                ),
                x -> x.txt
            )
        ) AS acct_custlvl_agg_fl_writeup
    FROM ent_acct_comment
    GROUP BY gcif, ucif, wrkf_id
),

-- =====================================================================
-- 4. Customer-level comments (inlined from CUST_TAGLEVEL_COMMENT)
-- =====================================================================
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
        'FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL', CAST(fl_7_single_cp_abnml_inflw_outflw_custlvl AS STRING),
        'fl_oos_suspc_cr_ch_crd', CAST(fl_oos_suspc_cr_ch_crd AS STRING)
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
        'FL_2_SUSPC_CNTPTY_TAG_LIST', CAST(fl_2_suspc_cntpty_tag_list AS STRING),
        'FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST', CAST(fl_2_suspc_cntpty_tag_resolution_list AS STRING),
        'FL_3_SML_GMBL_CR_CNT', CAST(fl_3_sml_gmbl_cr_cnt AS STRING),
        'FL_3_GMBL_KW_LIST', CAST(fl_3_gmbl_kw_list AS STRING),
        'FL_4_STATUS', CAST(fl_4_status AS STRING),
        'FL_4_EXPIRY_DT', CAST(fl_4_expiry_dt AS STRING),
        'FL_7_YRLY_CLEAN_CR_AMT', CAST(fl_7_yrly_clean_cr_amt AS STRING),
        'FL_7_YRLY_DR_AMT', CAST(fl_7_yrly_dr_amt AS STRING)
    ) s AS param_name, param_value
),

cust_comment AS (
    SELECT
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        prod_hldng,
        CONCAT_WS(
            '\n\n',
            TRANSFORM(
                SORT_ARRAY(
                    COLLECT_LIST(
                        NAMED_STRUCT(
                            'tag_ord', CASE WHEN comment_tag = '[CASA - CUSTOMER LEVEL RED FLAG]' THEN 1 ELSE 2 END,
                            'txt', CONCAT(comment_tag, '\n- ', tag_body)
                        )
                    )
                ),
                x -> x.txt
            )
        ) AS section_text
    FROM (
        SELECT
            gcif,
            ucif,
            wrkf_id,
            rview_prd,
            prod_hldng,
            comment_tag,
            CONCAT_WS(
                '\n- ',
                TRANSFORM(
                    SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT('trigr_col', trigr_col, 'txt', piece_text))),
                    x -> x.txt
                )
            ) AS tag_body
        FROM (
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
                    '(^| )[0-9]{{5}}#@#',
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
                        WHEN wrtup_ref.cat = 'OOS' AND wrtup_ref.sts = 'flagged'
                            THEN '[NON CASA - REQUIRE FURTHER REVIEW]'
                        ELSE '[CASA - CUSTOMER LEVEL RED FLAG]'
                    END AS comment_tag,
                    CASE
                        WHEN wrtup_ref.param_nm IS NULL
                          OR TRIM(wrtup_ref.param_nm) = ''
                          OR wrtup_ref.scrp NOT LIKE '%<<%'
                            THEN wrtup_ref.scrp
                        ELSE REPLACE(
                            wrtup_ref.scrp,
                            CONCAT('<<', wrtup_ref.param_nm, '>>'),
                            CASE
                                WHEN cp.param_value IS NULL OR TRIM(cp.param_value) = ''
                                    THEN ''
                                WHEN UPPER(TRIM(wrtup_ref.dec_place)) IN ('AMOUNT_2DP', 'RATIO')
                                 AND cp.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                                    THEN FORMAT_NUMBER(CAST(cp.param_value AS DOUBLE), 2)
                                WHEN UPPER(TRIM(wrtup_ref.dec_place)) = 'PERCENT_2DP'
                                 AND cp.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                                    THEN FORMAT_NUMBER(CAST(cp.param_value AS DOUBLE) * 100, 2)
                                WHEN UPPER(TRIM(wrtup_ref.dec_place)) = 'RATIO_1DP'
                                 AND cp.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                                    THEN FORMAT_NUMBER(CAST(cp.param_value AS DOUBLE), 1)
                                WHEN wrtup_ref.dec_place IS NOT NULL
                                 AND TRIM(wrtup_ref.dec_place) RLIKE '^[0-9]+$'
                                 AND cp.param_value RLIKE '^-?[0-9]+(\\.[0-9]+)?$'
                                    THEN FORMAT_NUMBER(CAST(cp.param_value AS DOUBLE), CAST(TRIM(wrtup_ref.dec_place) AS INT))
                                ELSE CAST(cp.param_value AS STRING)
                            END
                        )
                    END AS generated_script
                FROM cust_risk cr
                INNER JOIN cust_risk_trigger_col ctc
                    ON cr.gcif = ctc.gcif
                INNER JOIN (
                    SELECT *
                    FROM wrtup_ref_all
                    WHERE TRIM(grnlt) = 'CUST'
                ) wrtup_ref
                    ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(ctc.trigger_col_name))
                   AND CAST(wrtup_ref.trigr_val AS STRING) = ctc.trigger_col_value
                LEFT JOIN cust_risk_param_col cp
                    ON cp.gcif = cr.gcif
                   AND UPPER(TRIM(wrtup_ref.param_nm)) = UPPER(TRIM(cp.param_name))
            ) generated_rule
            GROUP BY
                gcif,
                ucif,
                wrkf_id,
                rview_prd,
                prod_hldng,
                comment_tag,
                trigr_col
        ) piece_text
        GROUP BY
            gcif,
            ucif,
            wrkf_id,
            rview_prd,
            prod_hldng,
            comment_tag
    ) tagged_comment
    GROUP BY
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        prod_hldng
),

-- =====================================================================
-- 5. Final Customer Review Summary
-- =====================================================================
final_table AS (
    SELECT
        cust.wrkf_id,
        cust.ucif,
        cust.cust_info,
        cust.prod_hldng,
        CONCAT(
            '**Current scope covers ONLY (1) CASA: Savings/Current accounts (2) FD accounts (3) Loans: Floor Stocking/Hire Purchase/Mortgage (4) Credit/Charge cards**\n\n',
            CASE
                WHEN cust_comment.section_text IS NOT NULL AND TRIM(cust_comment.section_text) != ''
                    THEN cust_comment.section_text
                ELSE ''
            END,
            '\n\n',
            CASE
                WHEN ac.acct_custlvl_agg_comment IS NOT NULL AND TRIM(ac.acct_custlvl_agg_comment) != ''
                    THEN ac.acct_custlvl_agg_comment
                ELSE ''
            END
        ) AS ta_comt_cmbn,
        CAST(NULL AS STRING) AS gos_rsn_cmbn,
        CASE
            -- 1. CASA only: whitelist
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts = 0
             AND cust.final_casa_whitelist_ind = 1
                THEN CONCAT(cust.prod_hldng, ': CASA profile whitelisted')
            -- 2. CASA only: non-suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts = 0
             AND cust.final_casa_whitelist_ind = 0
             AND cust.n_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA Non-Suspicious')
            -- 3. CASA only: suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 0
             AND cust.n_non_casa_accts = 0
             AND cust.n_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA Suspicious')
            -- 4. Non CASA only: non-suspicious
            WHEN cust.n_casa_accts = 0
             AND cust.n_non_casa_accts >= 1
             AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': Non CASA No Anomalies Detected')
            -- 5. Non CASA only: suspicious
            WHEN cust.n_casa_accts = 0
             AND cust.n_non_casa_accts >= 1
             AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': Non CASA Require Further Review')
            -- 6. CASA Whitelist + Non CASA non-suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 1
             AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA profile whitelisted ; Non CASA No Anomalies Detected')
            -- 7. CASA Whitelist + Non CASA suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 1
             AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA profile whitelisted ; Non CASA Require Further Review')
            -- 8. CASA Non-suspicious + Non CASA non-suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 0
             AND cust.n_casa_rf = 0
             AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA Non-Suspicious ; Non CASA No Anomalies Detected')
            -- 9. CASA Non-suspicious + Non CASA suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 0
             AND cust.n_casa_rf = 0
             AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA Non-Suspicious ; Non CASA Require Further Review')
            -- 10. CASA Suspicious + Non CASA non-suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 0
             AND cust.n_casa_rf >= 1
             AND cust.n_non_casa_rf = 0
                THEN CONCAT(cust.prod_hldng, ': CASA Suspicious ; Non CASA No Anomalies Detected')
            -- 11. CASA Suspicious + Non CASA suspicious
            WHEN cust.n_casa_accts >= 1
             AND cust.n_non_casa_accts >= 1
             AND cust.final_casa_whitelist_ind = 0
             AND cust.n_casa_rf >= 1
             AND cust.n_non_casa_rf >= 1
                THEN CONCAT(cust.prod_hldng, ': CASA Suspicious ; Non CASA Require Further Review')
            -- 12. Other product holding only
            WHEN cust.n_casa_accts = 0
             AND cust.n_non_casa_accts = 0
             AND cust.n_accts >= 1
                THEN CONCAT(cust.prod_hldng, ': Product with no balances')
            -- 13. No account holding
            WHEN cust.n_accts = 0
                THEN cust.prod_hldng
            ELSE CONCAT(cust.prod_hldng, ': Not applicable')
        END AS cncld,
        NULLIF(
            CONCAT_WS(
                '\n\n',
                NULLIF(TRIM(cust_comment.section_text), ''),
                NULLIF(TRIM(ac.acct_custlvl_agg_fl_writeup), '')
            ),
            ''
        ) AS fl_writeup,
        CAST(NULL AS STRING) AS v_inst_cd
    FROM (
        SELECT
            wrkf_id,
            ucif,
            gcif,
            prod_hldng,
            CONCAT(
                'Subject is an entity customer with total annual deposit of RM',
                FORMAT_NUMBER(COALESCE(tot_yrly_cr_amt, 0), 2),
                ' incorporated on ',
                COALESCE(CAST(incorp_dt AS STRING), 'NA'),
                ' with legal structure declared as ',
                COALESCE(v_legal_structure, 'NA'),
                '. The industrial sector classification is ',
                COALESCE(v_industry_desc, 'NA'),
                ' with declared Annual Sales Turnover of RM',
                COALESCE(FORMAT_NUMBER(annual_sales_turnover, 2), 'NA'),
                '. Review period ended ',
                COALESCE(CAST(txn_end_dt AS STRING), 'NA'),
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
    ) cust
    LEFT JOIN acct_custlvl_agg_comment ac
        ON cust.gcif = ac.gcif
    LEFT JOIN cust_comment
        ON cust.gcif = cust_comment.gcif
)

SELECT
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(ucif AS STRING) ucif,
    CAST(cust_info AS STRING) cust_info,
    CAST(ta_comt_cmbn AS STRING) ta_comt_cmbn,
    CAST(gos_rsn_cmbn AS STRING) gos_rsn_cmbn,
    CAST(cncld AS STRING) cncld,
    CAST(fl_writeup AS STRING) fl_writeup,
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
            OR cncld = 'Other products: Product with no balances'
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
    ) fnl_sts,
    CAST(v_inst_cd AS STRING) v_inst_cd,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM final_table
;
