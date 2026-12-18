WITH flag_1_cntpty_cte AS (
SELECT
    base.gcif,
    base.acct_num,
    base.tot_yrly_clean_cr_amt,
    CASE
        WHEN base.anl_sal > 0
        THEN base.tot_yrly_clean_cr_amt / base.anl_sal
        ELSE NULL
    END AS fl_1_clean_cr_ratio,
    base.fl_1_top_clean_dep,
    CASE
        WHEN (
                (base.busn_occp_ind = 0 AND base.mo_sal_blw_20k_ind = 1)
                OR base.cnstt_cpty_amt_ind = 0
             )
             AND NOT (
                base.stdnt_ind = 1
                AND base.tot_customer_clean_cr_amt < 24000
             )
             AND NOT (
                base.housemaker_ind = 1
                AND base.cust_uniq_cpty_cnt <= 10
                AND base.tot_customer_clean_cr_amt < 24000
             )
             AND base.tot_yrly_clean_cr_amt > (3 * base.anl_sal)
        THEN 1
        ELSE 0
    END AS fl_1_clean_dep_gt3x
FROM (
    SELECT
        aam.gcif,
        aam.acct_num,
        aam.tot_yrly_clean_cr_amt,
        am.stdnt_ind,
        am.housemaker_ind,
        am.anl_sal,
        am.busn_occp_ind,
        am.mo_sal_blw_20k_ind,
        cpty.cnstt_cpty_amt_ind,
        cpty.fl_1_top_clean_dep,
        cust.tot_customer_clean_cr_amt,
        cust.cust_uniq_cpty_cnt
    FROM (
        SELECT
            gcif,
            acct_num,
            CAST(REGEXP_REPLACE(tot_yrly_clean_cr_amt, ',', '')AS DOUBLE) AS tot_yrly_clean_cr_amt
        FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) aam

    LEFT JOIN (
        SELECT
            gcif,
            acct_num,
            MAX(stdnt_ind) AS stdnt_ind,
            MAX(housemaker_ind) AS housemaker_ind,
            MAX(anl_sal) AS anl_sal,
            MAX(busn_occp_ind) AS busn_occp_ind,
            MAX(mo_sal_blw_20k_ind) AS mo_sal_blw_20k_ind
        FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        GROUP BY
            gcif,
            acct_num
    ) am
        ON aam.gcif = am.gcif
       AND aam.acct_num = am.acct_num

    LEFT JOIN (

        SELECT
            acp.gcif,
            acp.acct_num,
            CASE
                WHEN
                    SUM(
                        CASE
                            WHEN ct.cnstt_ind = 1
                            THEN acp.yrly_cntpty_incm_cr_amt
                            ELSE 0
                        END
                    ) > 0
                    AND
                    SUM(
                        CASE
                            WHEN ct.cnstt_ind = 1
                            THEN acp.yrly_cntpty_incm_cr_amt
                            ELSE 0
                        END
                    ) = MAX(aam2.tot_yrly_cr_amt)
                THEN 1
                ELSE 0
            END AS cnstt_cpty_amt_ind,
            MAX(top3.fl_1_top_clean_dep) AS fl_1_top_clean_dep

        FROM (
            SELECT *
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) acp
		
        LEFT JOIN (
            SELECT
                cp.gcif,
                cp.acct_num,
                cp.cntpty,
                cp.fx_incm_cat,
                cp.cntpty_incm_cr_amt,
                CASE
                    WHEN COUNT(DISTINCT cp.rview_mo)
                         = MAX(am.acct_mth_cnt)
                    THEN 1
                    ELSE 0
                END AS cnstt_ind
            FROM getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") cp

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    COUNT(DISTINCT rview_mo) AS acct_mth_cnt
                FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                GROUP BY
                    gcif,
                    acct_num
            ) am
                ON cp.gcif = am.gcif
               AND cp.acct_num = am.acct_num
            WHERE cp.cntpty_incm_cr_amt > 0
            AND cp.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND cp.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND cp.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
			
            GROUP BY
                cp.gcif,
                cp.acct_num,
                cp.cntpty,
                cp.fx_incm_cat,
                cp.cntpty_incm_cr_amt
        ) ct
            ON acp.gcif = ct.gcif
           AND acp.acct_num = ct.acct_num
           AND acp.cntpty = ct.cntpty
           AND COALESCE(
                   acp.fx_incm_cat,
                   'N/A'
               ) = COALESCE(
                   ct.fx_incm_cat,
                   'N/A'
               )

        LEFT JOIN (
            SELECT
                gcif,
                acct_num,
                CAST(REGEXP_REPLACE(tot_yrly_cr_amt, ',', '')AS DOUBLE) AS tot_yrly_cr_amt
            FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) aam2
            ON acp.gcif = aam2.gcif
           AND acp.acct_num = aam2.acct_num

        LEFT JOIN (
            SELECT
                gcif,
                acct_num,
                CONCAT_WS(
                    ', ',
                    COLLECT_LIST(cntpty)
                ) AS fl_1_top_clean_dep
            FROM (
                SELECT
                    gcif,
                    acct_num,
                    cntpty,
                    ROW_NUMBER() OVER (
                        PARTITION BY gcif, acct_num
                        ORDER BY yrly_cntpty_incm_cr_amt DESC
                    ) AS rn
                FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) t
            WHERE rn <= 3
            GROUP BY
                gcif,
                acct_num
        ) top3
            ON acp.gcif = top3.gcif
           AND acp.acct_num = top3.acct_num
        GROUP BY
            acp.gcif,
            acp.acct_num
    ) cpty
        ON aam.gcif = cpty.gcif
       AND aam.acct_num = cpty.acct_num

    LEFT JOIN (
        SELECT
            clean.gcif,
            clean.tot_customer_clean_cr_amt,
            cp.cust_uniq_cpty_cnt
        FROM (
            SELECT
                gcif,
                SUM(CAST(REGEXP_REPLACE(tot_yrly_clean_cr_amt, ',', '')AS DOUBLE)) AS tot_customer_clean_cr_amt
            FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY
                gcif
        ) clean

        LEFT JOIN (
            SELECT
                gcif,
                COUNT(DISTINCT cntpty) AS cust_uniq_cpty_cnt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY
                gcif
        ) cp
            ON clean.gcif = cp.gcif
    ) cust
        ON aam.gcif = cust.gcif
) base
)

INSERT OVERWRITE TABLE getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    CAST(frm_acct_num AS STRING) frm_acct_num,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(tot_yrly_cr_amt AS STRING) tot_yrly_cr_amt,
    CAST(tot_yrly_clean_cr_amt AS STRING) tot_yrly_clean_cr_amt,
    CAST(clean_yrly_dep_cnt AS BIGINT) clean_yrly_dep_cnt,
    CAST(max_yrly_cntpty_dr_cnt AS BIGINT) max_yrly_cntpty_dr_cnt,
    CAST(cntpty_dr_cnt_rank_list AS STRING) cntpty_dr_cnt_rank_list,
    CAST(tot_yrly_cash_cr_amt AS STRING) tot_yrly_cash_cr_amt,
    CAST(tot_cash_rltd_wdrw_amt AS STRING) tot_cash_rltd_wdrw_amt,
    CAST(tot_chq_dep_amt AS STRING) tot_chq_dep_amt,
    CAST(tot_chq_wdrw_amt AS STRING) tot_chq_wdrw_amt,
    CAST(unrec_ratio AS STRING) unrec_ratio,
    CAST(tot_yrly_cash_dep_in_rng_amt AS STRING) tot_yrly_cash_dep_in_rng_amt,
    CAST(tot_yrly_cash_dep_in_rng_cnt AS STRING) tot_yrly_cash_dep_in_rng_cnt,
    CAST(uniq_cntpty_cr_cnt AS BIGINT) uniq_cntpty_cr_cnt,
    CAST(cntpty_cr_cnt_rank_list AS STRING) cntpty_cr_cnt_rank_list,
    CAST(tot_yrly_ewlt_cr_amt AS STRING) tot_yrly_ewlt_cr_amt,
    CAST(tot_yrly_ewlt_cr_cnt AS BIGINT) tot_yrly_ewlt_cr_cnt,
    CAST(tot_yrly_ewlt_dr_amt AS STRING) tot_yrly_ewlt_dr_amt,
    CAST(tot_yrly_ewlt_dr_cnt AS BIGINT) tot_yrly_ewlt_dr_cnt,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_mony_lend_ind AS TINYINT) sens_mony_lend_ind,
    CAST(sens_tf_ind AS TINYINT) sens_tf_ind,
    CAST(max_mo_cr_amt AS DECIMAL(20,2)) max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(20,2)) max_mo_dr_amt,
    CAST(hr_ctry_ind AS TINYINT) hr_ctry_ind,
    CAST(hr_ctry_list AS STRING) hr_ctry_list,
    CAST(active_acct_txn_cnt AS BIGINT) active_acct_txn_cnt,
    CAST(acct_txn_cnt AS BIGINT) acct_txn_cnt,
    CAST(drmt_acct_ind AS TINYINT) drmt_acct_ind,
    CAST(bank_init_man_drmt_ind AS TINYINT) bank_init_man_drmt_ind,
    CAST(tot_mo_cust_cr_cnt AS BIGINT) tot_mo_cust_cr_cnt,
    CAST(tot_mo_cust_dr_cnt AS BIGINT) tot_mo_cust_dr_cnt,
    CAST(tot_mo_cust_salr_cr_cnt AS BIGINT) tot_mo_cust_salr_cr_cnt,
    CAST(tot_mo_cust_rcur_dr_cnt AS BIGINT) tot_mo_cust_rcur_dr_cnt,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(tot_rview_mo AS INT) tot_rview_mo,
    CAST(fl_1_clean_cr_ratio AS STRING) fl_1_clean_cr_ratio,
    CAST(fl_1_top_clean_dep AS STRING) fl_1_top_clean_dep,
    CAST(fl_2_spike_cr_amt_list AS STRING) fl_2_spike_cr_amt_list,
    CAST(fl_2_spike_cr_ratio AS STRING) fl_2_spike_cr_ratio,
    CAST(fl_2_spike_cr_mo_list AS STRING) fl_2_spike_cr_mo_list,
    CAST(fl_3_spike_dr_mo_list AS STRING) fl_3_spike_dr_mo_list,
    CAST(fl_5_me_jump_mo_list AS STRING) fl_5_me_jump_mo_list,
    CAST(fl_6_high_me_bal_vs_incm_mo AS STRING) fl_6_high_me_bal_vs_incm_mo,
    CAST(fl_6_me_bal_vs_incm_ratio AS STRING) fl_6_me_bal_vs_incm_ratio,
    CAST(fl_6_high_me_bal_vs_incm_prev_mo AS STRING) fl_6_high_me_bal_vs_incm_prev_mo,
    CAST(fl_7_cash_vs_sal_ratio AS STRING) fl_7_cash_vs_sal_ratio,
    CAST(fl_8_cash_wdrw_vs_dep_ratio AS STRING) fl_8_cash_wdrw_vs_dep_ratio,
    CAST(fl_9_chq_vs_sal_ratio AS STRING) fl_9_chq_vs_sal_ratio,
    CAST(fl_10_chq_wdrw_vs_dep_ratio AS STRING) fl_10_chq_wdrw_vs_dep_ratio,
    CAST(fl_12_cash_dep_cnt_list AS STRING) fl_12_cash_dep_cnt_list,
    CAST(fl_12_cash_dep_mo_list AS STRING) fl_12_cash_dep_mo_list,
    CAST(fl_13_immdt_wdrw_amt_list AS STRING) fl_13_immdt_wdrw_amt_list,
    CAST(fl_13_immdt_wdrw_mo_list AS STRING) fl_13_immdt_wdrw_mo_list,
    CAST(fl_14_wdrw_affct_me_drop_40_pct_mo_list AS STRING) fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    CAST(fl_15_frgn_tt_cr_mo_list AS STRING) fl_15_frgn_tt_cr_mo_list,
    CAST(fl_15_frgn_tt_cr_kywd_list AS STRING) fl_15_frgn_tt_cr_kywd_list,
    CAST(fl_16_frgn_tt_dr_mo_list AS STRING) fl_16_frgn_tt_dr_mo_list,
    CAST(fl_16_frgn_tt_dr_kywd_list AS STRING) fl_16_frgn_tt_dr_kywd_list,
    CAST(fl_18_high_days_small_dep_cnt AS STRING) fl_18_high_days_small_dep_cnt,
    CAST(fl_18_high_days_small_dep_list AS STRING) fl_18_high_days_small_dep_list,
    CAST(fl_21_abnml_ewlt_inflw_mo_list AS STRING) fl_21_abnml_ewlt_inflw_mo_list,
    CAST(fl_22_abnml_ewlt_outflw_mo_list AS STRING) fl_22_abnml_ewlt_outflw_mo_list,
    CAST(fl_busn_rule_acct_1_yes AS TINYINT) fl_busn_rule_acct_1_yes,
    CAST(fl_busn_rule_acct_1_no AS TINYINT) fl_busn_rule_acct_1_no,
    CAST(fl_busn_rule_acct_2_yes AS TINYINT) fl_busn_rule_acct_2_yes,
    CAST(fl_busn_rule_acct_2_no AS TINYINT) fl_busn_rule_acct_2_no,
    CAST(fl_busn_rule_acct_3_yes AS TINYINT) fl_busn_rule_acct_3_yes,
    CAST(fl_busn_rule_acct_3_no AS TINYINT) fl_busn_rule_acct_3_no,
    CAST(fl_busn_rule_acct_4_yes AS TINYINT) fl_busn_rule_acct_4_yes,
    CAST(fl_busn_rule_acct_4_no AS TINYINT) fl_busn_rule_acct_4_no,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4a' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4a_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4b' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4b_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4c' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4c_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4d' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4d_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4e' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4e_yes,
    CAST(
		CASE
        WHEN prod_hldng_type = 'CASA'
            THEN
                CASE
                    WHEN fl_4_condition = '4f' THEN 1
                    ELSE 0
                END
        ELSE NULL
    END AS TINYINT
	) fl_busn_rule_acct_4f_yes,
    CAST(fl_busn_rule_acct_5_yes AS TINYINT) fl_busn_rule_acct_5_yes,
    CAST(fl_busn_rule_acct_5_no AS TINYINT) fl_busn_rule_acct_5_no,
    CAST(fl_busn_rule_acct_6_yes AS TINYINT) fl_busn_rule_acct_6_yes,
    CAST(fl_busn_rule_acct_6_no AS TINYINT) fl_busn_rule_acct_6_no,
    CAST(fl_busn_rule_acct_7_yes AS TINYINT) fl_busn_rule_acct_7_yes,
    CAST(fl_busn_rule_acct_7_no AS TINYINT) fl_busn_rule_acct_7_no,
    CAST(fl_busn_rule_acct_8_yes AS TINYINT) fl_busn_rule_acct_8_yes,
    CAST(fl_busn_rule_acct_8_no AS TINYINT) fl_busn_rule_acct_8_no,
    CAST(fl_busn_rule_acct_9_yes AS TINYINT) fl_busn_rule_acct_9_yes,
    CAST(fl_busn_rule_acct_9_no AS TINYINT) fl_busn_rule_acct_9_no,
    CAST(fl_busn_rule_acct_10_yes AS TINYINT) fl_busn_rule_acct_10_yes,
    CAST(fl_busn_rule_acct_10_no AS TINYINT) fl_busn_rule_acct_10_no,
    CAST(fl_busn_rule_acct_11_yes AS TINYINT) fl_busn_rule_acct_11_yes,
    CAST(fl_busn_rule_acct_11_no AS TINYINT) fl_busn_rule_acct_11_no,
    CAST(fl_busn_rule_acct_12_yes AS TINYINT) fl_busn_rule_acct_12_yes,
    CAST(fl_busn_rule_acct_12_no AS TINYINT) fl_busn_rule_acct_12_no,
    CAST(fl_busn_rule_acct_13_yes AS TINYINT) fl_busn_rule_acct_13_yes,
    CAST(fl_busn_rule_acct_13_no AS TINYINT) fl_busn_rule_acct_13_no,
    CAST(fl_busn_rule_acct_14_yes AS TINYINT) fl_busn_rule_acct_14_yes,
    CAST(fl_busn_rule_acct_14_no AS TINYINT) fl_busn_rule_acct_14_no,
    CAST(fl_busn_rule_acct_15_yes AS TINYINT) fl_busn_rule_acct_15_yes,
    CAST(fl_busn_rule_acct_15_no AS TINYINT) fl_busn_rule_acct_15_no,
    CAST(fl_busn_rule_acct_16_yes AS TINYINT) fl_busn_rule_acct_16_yes,
    CAST(fl_busn_rule_acct_16_no AS TINYINT) fl_busn_rule_acct_16_no,
    CAST(fl_busn_rule_acct_17_yes AS TINYINT) fl_busn_rule_acct_17_yes,
    CAST(fl_busn_rule_acct_17_no AS TINYINT) fl_busn_rule_acct_17_no,
    CAST(fl_busn_rule_acct_18_yes AS TINYINT) fl_busn_rule_acct_18_yes,
    CAST(fl_busn_rule_acct_18_no AS TINYINT) fl_busn_rule_acct_18_no,
    CAST(fl_busn_rule_acct_19_yes AS TINYINT) fl_busn_rule_acct_19_yes,
    CAST(fl_busn_rule_acct_19_no AS TINYINT) fl_busn_rule_acct_19_no,
    CAST(fl_busn_rule_acct_20_yes AS TINYINT) fl_busn_rule_acct_20_yes,
    CAST(fl_busn_rule_acct_20_no AS TINYINT) fl_busn_rule_acct_20_no,
    CAST(fl_busn_rule_acct_21_yes AS TINYINT) fl_busn_rule_acct_21_yes,
    CAST(fl_busn_rule_acct_21_no AS TINYINT) fl_busn_rule_acct_21_no,
    CAST(fl_busn_rule_acct_22_yes AS TINYINT) fl_busn_rule_acct_22_yes,
    CAST(fl_busn_rule_acct_22_no AS TINYINT) fl_busn_rule_acct_22_no,
    CAST(
		CASE
			WHEN mo_sal IS NOT NULL
			 AND whitelst_salr_ind = 1
			 AND max_mo_cr_amt <= (2 * mo_sal)
			 AND max_mo_dr_amt <= (2 * mo_sal)
			 AND sens_gmbl_man_ind = 0
			 AND sens_mony_lend_ind = 0
			 AND sens_tf_ind = 0
			 AND hr_ctry_ind = 0
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_whitelst_1_low_rsk_cust_acct,
    CAST(
		CASE
			WHEN SUBSTR(acct_num,1,1) = 1
			 AND jnt_acct_ind = 1
			 AND yrly_allowed_cr_ind = 1
			 AND yrly_allowed_dr_ind = 1
			 AND tot_yrly_cr_cnt > 0
			 AND tot_yrly_dr_cnt > 0
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_whitelst_5_jnt_acct,
    CAST(fl_oos_suspc_cc_yes AS TINYINT) fl_oos_suspc_cc_yes,
    CAST(fl_oos_suspc_cc_no AS TINYINT) fl_oos_suspc_cc_no,
    CAST(fl_oos_fd_yes AS TINYINT) fl_oos_fd_yes,
    CAST(fl_oos_fd_no AS TINYINT) fl_oos_fd_no,
    CAST(fl_oos_suspc_ln_yes AS TINYINT) fl_oos_suspc_ln_yes,
    CAST(fl_oos_suspc_ln_no AS TINYINT) fl_oos_suspc_ln_no, 
    CAST(fl_oos_suspc_hp_yes AS TINYINT) fl_oos_suspc_hp_yes,
    CAST(fl_oos_suspc_hp_no AS TINYINT) fl_oos_suspc_hp_no,
    CAST(fl_oos_cr_lmt_amt AS DECIMAL(20,2)) fl_oos_cr_lmt_amt,
    CAST(fl_oos_curr_bal_amt AS DECIMAL(20,2)) fl_oos_curr_bal_amt,
    CAST(fl_oos_pct_bal_chg AS DECIMAL(20,2)) fl_oos_pct_bal_chg,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ACCT_RISK_PRFL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num,
        frm_acct_num,
        prod_hldng_type,
        rview_mo,
        mo_sal,
        anl_sal,

        --COMMENT METRICS
        --BR1, BR4, BR19
        tot_yrly_cr_amt,
        --BR1
        tot_yrly_clean_cr_amt,
        --BR4
        clean_yrly_dep_cnt,
        --BR4
        max_yrly_cntpty_dr_cnt,
        --BR4
        cntpty_dr_cnt_rank_list,
        --BR7
        tot_yrly_cash_cr_amt,
        --BR8
        tot_cash_rltd_wdrw_amt,
        --BR9
        tot_chq_dep_amt,
        --BR10
        tot_chq_wdrw_amt,
        --BR11
        unrec_ratio,
        --BR12
        tot_yrly_cash_dep_in_rng_amt,
        tot_yrly_cash_dep_in_rng_cnt,
        --BR17
        uniq_cntpty_cr_cnt,
        cntpty_cr_cnt_rank_list,
        --BR21
        tot_yrly_ewlt_cr_amt,
        tot_yrly_ewlt_cr_cnt,
        --BR22
        tot_yrly_ewlt_dr_amt,
        tot_yrly_ewlt_dr_cnt,

        --WHITELIST_METRICS
        -- fl_whitelist_1_low_risk_customer
        incm_recency_ind,
        whitelst_salr_ind,
        sens_gmbl_man_ind,
        sens_mony_lend_ind,
        sens_tf_ind,
        max_mo_cr_amt, --WL3 use also
        max_mo_dr_amt,
        hr_ctry_ind,
        hr_ctry_list, --not sure use or not, kiv

        -- fl_whitelist_2_bank_initiated_txn
        active_acct_txn_cnt,
        acct_txn_cnt,
        drmt_acct_ind,

        CASE
            WHEN bank_init_man_ind = 1
              OR drmt_acct_ind = 1
            THEN 1
            ELSE 0
        END AS bank_init_man_drmt_ind,

        -- fl_whitelist_3_minimal_activity
        --max_mo_cr_non_bank_amt,
        --max_mo_dr_non_bank_amt,

        -- fl_whitelist_4_recurring_utilities
        tot_mo_cust_cr_cnt,
        tot_mo_cust_dr_cnt,
        tot_mo_cust_salr_cr_cnt,
        tot_mo_cust_rcur_dr_cnt,

        --CASE
            --WHEN tot_mo_cust_cr_cnt = tot_mo_cust_salaried_cr_cnt
             --AND tot_mo_cust_dr_cnt = tot_mo_cust_recurring_dr_cnt
             --AND tot_mo_cust_cr_cnt = 1
            --THEN 1
            --ELSE 0
        --END AS rcur_util,

        -- fl_whitelist_5_joint_accounts
        jnt_acct_ind,
        yrly_allowed_cr_ind,
        yrly_allowed_dr_ind,
        tot_yrly_cr_cnt,
        tot_yrly_dr_cnt,

        tot_rview_mo,

        --COMMENTS
        --BR1 COMMENT
        fl_1_clean_cr_ratio,
        fl_1_top_clean_dep,
        --BR2 COMMENT
        fl_2_spike_cr_amt_list,
        fl_2_spike_cr_ratio,
        fl_2_spike_cr_mo_list,
        --BR3 COMMENT
        fl_3_spike_dr_mo_list,
        --BR5 COMMENT
        fl_5_me_jump_mo_list,
        --BR6 COMMENT
        fl_6_high_me_bal_vs_incm_mo,
        fl_6_me_bal_vs_incm_ratio,
        fl_6_high_me_bal_vs_incm_prev_mo,
        --BR7 COMMENT
        fl_7_cash_vs_sal_ratio,
        --BR8 COMMENT
        fl_8_cash_wdrw_vs_dep_ratio,
        --BR9 COMMENT
        fl_9_chq_vs_sal_ratio,
        --BR10 COMMENT
        fl_10_chq_wdrw_vs_dep_ratio,
        --BR12 COMMENT
        fl_12_cash_dep_cnt_list,
        fl_12_cash_dep_mo_list,
        --BR13 COMMENT
        fl_13_immdt_wdrw_amt_list, --withdrawal but they want deposit so they would raise CR later
        fl_13_immdt_wdrw_mo_list,
        --BR14 COMMENT
        fl_14_wdrw_affct_me_drop_40_pct_mo_list,
        --BR15 COMMENT
        fl_15_frgn_tt_cr_mo_list,
        fl_15_frgn_tt_cr_kywd_list,
        --BR16 COMMENT
        fl_16_frgn_tt_dr_mo_list,
        fl_16_frgn_tt_dr_kywd_list,
        --BR18 COMMENT
        fl_18_high_days_small_dep_cnt,
        fl_18_high_days_small_dep_list,
        --BR21 COMMENT
        fl_21_abnml_ewlt_inflw_mo_list,
        --BR22 COMMENT
        fl_22_abnml_ewlt_outflw_mo_list,

        --fl_INDICATORS
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_1_clean_dep_gt3x_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_1_yes,
        CASE
           WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_1_clean_dep_gt3x_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_1_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN 
                    CASE
                        WHEN fl_2_spike_cr_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_2_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN 
                    CASE
                        WHEN fl_2_spike_cr_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_2_no,

        -- CASE
            -- WHEN fl_3_spike_dr = 1
            -- THEN 1
            -- ELSE 0
        -- END AS fl_busn_rule_acct_3_yes,
        -- CASE
            -- WHEN fl_3_spike_dr = 0
            -- THEN 1
            -- ELSE 0
        -- END AS fl_busn_rule_acct_3_no,
        --DISCREPANCY EDIT
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN spike_dr_mo_cnt > 2
                             AND busn_occp_ind = 0
                             AND mo_sal_blw_20k_ind = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_3_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN NOT (
                                 spike_dr_mo_cnt > 2
                                 AND busn_occp_ind = 0
                                 AND mo_sal_blw_20k_ind = 1
                             )
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_3_no,

        --fl_4_high_dep_cnt, --subfl for comment
        --fl_4_high_dr_cnt, --subfl for comment
         CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_4_dep_greater_than_threshold = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_4_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_4_dep_greater_than_threshold = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_4_no,

        -- SUBflS FOR fl 4 COMMENT 
        -- Ordered CASE follows the original Python if/elif priority
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        -- 4a: Exempt occupation, deposits above 240, no withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(busn_occp_ind, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 240
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) < 96
                        THEN '4a'

                        -- 4b: Exempt occupation, deposits below 240, has withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(busn_occp_ind, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) < 240
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4b'

                        -- 4c: Exempt occupation, deposits above 240, has withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(busn_occp_ind, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 240
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4c'

                        -- 4d: Deposits above 120, no withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 120
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) < 96
                        THEN '4d'

                        -- 4e: Deposits above 120, has withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 120
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4e'

                        -- 4f: Has withdrawal only
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4f'

                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_4_condition,
         -- SUBflS FOR fl 4 COMMENT 

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_5_me_50pct_yr_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_5_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_5_me_50pct_yr_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_5_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_6_high_me_bal_vs_incm_final= 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_6_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_6_high_me_bal_vs_incm_final= 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_6_no,

         CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_7_abnml_cash_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_7_yes,
       CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_7_abnml_cash_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_7_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_8_cash_wd_50_pct_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_8_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_8_cash_wd_50_pct_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_8_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_9_chq_dep_per_yr_30000_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_9_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_9_chq_dep_per_yr_30000_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_9_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_10_chq_wd_50_pct_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_10_yes,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_10_chq_wd_50_pct_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_10_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_11_unrec_gt30pct = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_11_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_11_unrec_gt30pct = 0
                        THEN 1
                        ELSE 0
                    END
        END AS fl_busn_rule_acct_11_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_12_yrly_cash_dep_in_rng_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_12_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_12_yrly_cash_dep_in_rng_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_12_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_13_yrly_immdt_wd_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_13_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_13_yrly_immdt_wd_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_13_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_14_wd_affct_me_drop_40pct_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_14_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_14_wd_affct_me_drop_40pct_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_14_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_15_frgn_tt_cr_spike_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_15_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_15_frgn_tt_cr_spike_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_15_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_16_frgn_tt_dr_spike_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_16_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_16_frgn_tt_dr_spike_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_16_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_17_many_counterparty = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_17_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_17_many_counterparty = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_17_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_18_gmbl_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_18_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_18_gmbl_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_18_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_19_outdated_cust_info_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_19_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_19_outdated_cust_info_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_19_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_20_high_yrly_prft_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_20_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_20_high_yrly_prft_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_20_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_21_abnml_ewallet_inflow_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_21_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_21_abnml_ewallet_inflow_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_21_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_22_abnml_ewallet_outflow_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_22_yes,
         CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_22_abnml_ewallet_outflow_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_22_no,

        --OOS_fl
        CASE
            WHEN prod_hldng_type = 'Credit Card'
                THEN
                    CASE
                        WHEN fl_oos_sus_credit_card = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_suspc_cc_yes,
        CASE
            WHEN prod_hldng_type = 'Credit Card'
                THEN
                    CASE
                        WHEN fl_oos_sus_credit_card = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_suspc_cc_no,

        CASE
            WHEN prod_hldng_type = 'Fixed Deposit'
                THEN
                    CASE
                        WHEN fl_oos_fixed_deposit = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_fd_yes,
        CASE
            WHEN prod_hldng_type = 'Fixed Deposit'
                THEN
                    CASE
                        WHEN fl_oos_fixed_deposit = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_fd_no,

        CASE
            WHEN prod_hldng_type = 'Loan'
                THEN
                    CASE
                        WHEN fl_oos_sus_loan = 1
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_ln_yes,
        CASE
            WHEN prod_hldng_type = 'Loan'
                THEN
                    CASE
                        WHEN fl_oos_sus_loan = 0
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_ln_no, 

        CASE
            WHEN prod_hldng_type = 'Hire Purchase'
                THEN
                    CASE
                        WHEN fl_oos_sus_hp = 1
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_hp_yes,
        CASE
            WHEN prod_hldng_type = 'Hire Purchase'
                THEN
                    CASE
                        WHEN fl_oos_sus_hp = 0
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_hp_no ,

        cr_lmt_amt AS fl_oos_cr_lmt_amt,
        curr_bal_amt AS fl_oos_curr_bal_amt,
        var_pct AS fl_oos_pct_bal_chg

    FROM (
        SELECT
            lvl1.*,

            COUNT(lvl1.rview_mo) OVER (
                PARTITION BY lvl1.gcif, lvl1.acct_num
            ) AS tot_rview_mo,

            CASE
                WHEN lvl1.cc_ind = 1
                THEN CONCAT(
                        REPEAT('X', LENGTH(CAST(lvl1.acct_num AS STRING)) - 4),
                        SUBSTR(CAST(lvl1.acct_num AS STRING), -4)
                )
                ELSE CONCAT(
                        SUBSTR(CAST(lvl1.acct_num AS STRING), 1, 1),
                        '-',
                        SUBSTR(CAST(lvl1.acct_num AS STRING), -4)
                )
            END AS frm_acct_num,

            --CASE
                --WHEN lvl1.cnstt_cntpty_amt_ind = 0
                    --AND NOT (
                        --lvl1.stdnt_ind = 1
                        --AND lvl1.tot_yrly_clean_cr_amt <= 24000
                    --)
                    --AND NOT (
                        --lvl1.housemaker_ind = 1
                        --AND lvl1.yrly_cntpty_cr_cnt <= 10
                        --AND lvl1.tot_yrly_clean_cr_amt <= 24000
                    --)
                    --AND lvl1.tot_yrly_clean_cr_amt > (3 * lvl1.anl_sal)
                --THEN 1
                --ELSE 0
            --END AS fl_1_clean_dep_gt3x,

            COALESCE(lvl1.fl_1_clean_dep_gt3x, 0) AS fl_1_clean_dep_gt3x_final,
            COALESCE(lvl1.fl_2_spike_cr, 0) AS fl_2_spike_cr_final,

            -- CASE
                -- WHEN lvl1.spike_dr_mo_cnt > 2
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- ELSE 0
            -- END AS fl_3_spike_dr,

            --DISCREPANCY EDIT
            SUM(spike_dr_mo_ind) OVER (
                PARTITION BY gcif, acct_num
            ) AS spike_dr_mo_cnt,

            --DISCREPANCY EDIT
            CONCAT_WS(
                ',',
                SORT_ARRAY(
                    COLLECT_SET(
                        CASE
                            WHEN spike_dr_mo_ind = 1
                            THEN rview_mo
                        END
                    ) OVER (
                        PARTITION BY gcif, acct_num
                    )
                )
            ) AS fl_3_spike_dr_mo_list, --need to see Spark support window function in COLLECT_SET or not

            -- CASE
                -- WHEN lvl1.clean_yrly_dep_cnt > 120
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- WHEN lvl1.clean_yrly_dep_cnt > 240
                -- THEN 1
                -- ELSE 0
            -- END AS fl_4_high_dep_cnt, --subfl for comment

            --DISCREPANCY EDIT
            --CASE
                --WHEN lvl1.clean_yrly_dep_cnt > 120
                    --AND lvl1.busn_occp_ind = 0
                    --AND lvl1.mo_sal_blw_20k_ind = 1
                --THEN 1
                --WHEN lvl1.clean_yrly_dep_cnt >= 240
                --THEN 1
                --ELSE 0
            --END AS fl_4_high_dep_cnt, --subfl for comment

            --CASE
                --WHEN lvl1.max_yrly_cntpty_dr_cnt > 96
                --THEN 1
                --ELSE 0
            --END AS fl_4_high_dr_cnt, --subfl for comment

            -- CASE
                -- WHEN lvl1.clean_yrly_dep_cnt > 120
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- WHEN lvl1.clean_yrly_dep_cnt > 240
                -- THEN 1
                -- WHEN lvl1.max_yrly_cntpty_dr_cnt > 96
                -- THEN 1
                -- ELSE 0
            -- END AS fl_4_dep_greater_than_threshold,

            --DISCREPANCY EDIT
            CASE
                WHEN lvl1.clean_yrly_dep_cnt > 120
                    AND lvl1.busn_occp_ind = 0
                    AND lvl1.mo_sal_blw_20k_ind = 1
                THEN 1
                WHEN lvl1.clean_yrly_dep_cnt >= 240
                THEN 1
                WHEN lvl1.max_yrly_cntpty_dr_cnt > 96
                THEN 1
                ELSE 0
            END AS fl_4_dep_greater_than_threshold,



            COALESCE(lvl1.fl_5_me_50_pct_yr, 0) AS fl_5_me_50pct_yr_final,
            COALESCE(lvl1.fl_6_high_me_bal_vs_incm, 0) AS fl_6_high_me_bal_vs_incm_final,
            COALESCE(lvl1.fl_7_abnml_cash, 0) AS fl_7_abnml_cash_final,
            COALESCE(lvl1.fl_8_cash_wdrw_50_pct, 0) AS fl_8_cash_wd_50_pct_final,
            COALESCE(lvl1.fl_9_chq_dep_per_yr_30000, 0) AS fl_9_chq_dep_per_yr_30000_final,
            COALESCE(lvl1.fl_10_chq_wdrw_50_pct, 0) AS fl_10_chq_wd_50_pct_final,

            CASE
                WHEN lvl1.cnstt_cntpty_amt_ind = 0
                    AND lvl1.unrec_ratio > 0.3
                    AND lvl1.unrec_cntpty_cr_amt >= 10000
                    AND lvl1.busn_occp_ind = 0
                    AND lvl1.mo_sal_blw_20k_ind = 1
                THEN 1
                ELSE 0
            END AS fl_11_unrec_gt30pct,

            COALESCE(lvl1.fl_12_yrly_cash_dep_in_rng, 0) AS fl_12_yrly_cash_dep_in_rng_final,
            COALESCE(lvl1.fl_13_yrly_immdt_wdrw, 0) AS fl_13_yrly_immdt_wd_final,
            COALESCE(lvl1.fl_14_wdrw_affct_me_drop_40_pct, 0) AS fl_14_wd_affct_me_drop_40pct_final,
            COALESCE(lvl1.fl_15_frgn_tt_cr_spike, 0) AS fl_15_frgn_tt_cr_spike_final,
            COALESCE(lvl1.fl_16_frgn_tt_dr_spike, 0) AS fl_16_frgn_tt_dr_spike_final,

            --DISCREPANCY EDIT
            CASE
                WHEN uniq_cntpty_cr_cnt > 20
                     AND (
                            cnstt_cntpty_amt_ind = 0
                            OR (busn_occp_ind = 0 AND mo_sal_blw_20k_ind = 1)
                         )
                THEN 1
                ELSE 0
            END AS fl_17_many_counterparty,

            -- CASE
                -- WHEN lvl1.cnstt_cntpty_amt_ind = 0
                    -- AND lvl1.uniq_cntpty_cr_cnt > 20
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- ELSE 0
            -- END AS fl_17_many_counterparty,

            COALESCE(lvl1.fl_18_gmbl, 0) AS fl_18_gmbl_final,
            COALESCE(lvl1.fl_19_outdt_cust_info, 0) AS fl_19_outdated_cust_info_final,
            COALESCE(lvl1.fl_20_high_yrly_prft, 0) AS fl_20_high_yrly_prft_final,
            COALESCE(lvl1.fl_21_abnml_ewlt_inflw, 0) AS fl_21_abnml_ewallet_inflow_final,
            COALESCE(lvl1.fl_22_abnml_ewlt_outflw, 0) AS fl_22_abnml_ewallet_outflow_final,

            SUM(lvl1.tot_mo_cr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_cr_cnt,

            SUM(lvl1.tot_mo_dr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_dr_cnt,

            SUM(lvl1.tot_mo_salr_cr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_salr_cr_cnt,

            SUM(lvl1.tot_mo_rcur_dr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_rcur_dr_cnt

        FROM (
            SELECT
                mth.cal_dt,
                mth.gcif,
                mth.ucif,
                mth.wrkf_id,
                mth.cust_id,
                mth.rview_prd,
                mth.acct_num,
                --mth.prod_hldng_type, -- 27/10/26
                CASE
                    WHEN mth.prod_hldng_type = 'Other'
                    THEN 
                        CASE
                            /* Highest Priority */
                            WHEN COALESCE(cc.cc_ind, 0) = 1
                            THEN 'Credit Card'

                            /* Next Priority */
                            WHEN COALESCE(ln.hp_acct_ind, 0) = 1
                            THEN 'Hire Purchase'

                            /* Next Priority */
                            WHEN COALESCE(ln.ln_acct_ind, 0) = 1
                            THEN 'Loan'

                            /* Remaining accounts */
                            WHEN SUBSTR(COALESCE(mth.acct_num, ''), 1, 1) = '2'
                            THEN 'Fixed Deposit'

                            ELSE 'Other'
                        END
                    ELSE mth.prod_hldng_type
                END AS prod_hldng_type,
                mth.rview_mo,

                --ws.spike_dr_mo_cnt,
                am.unrec_ratio,
                am.unrec_cntpty_cr_amt,
                am.busn_occp_ind,
                am.mo_sal_blw_20k_ind,
                am.mo_sal,
                am.anl_sal,
                am.stdnt_ind,
                am.housemaker_ind,
                am.prft_mrgn,
                am.incm_recency_ind,
                aam.jnt_acct_ind,
                ccr.uniq_cntpty_cr_cnt,
                cpty.yrly_cntpty_cr_cnt,--might need to be removed
                cpty.yrly_cntpty_dr_cnt,--might need to be removed
                cpty.cnstt_cntpty_amt_ind,

                f1.fl_1_clean_dep_gt3x,
                aam.fl_2_spike_cr,            
                aam.fl_5_me_50_pct_yr,
                aam.fl_6_high_me_bal_vs_incm,
                aam.fl_7_abnml_cash,
                aam.fl_8_cash_wdrw_50_pct,
                aam.fl_9_chq_dep_per_yr_30000,
                aam.fl_10_chq_wdrw_50_pct,
                aam.fl_12_yrly_cash_dep_in_rng,
                aam.fl_13_yrly_immdt_wdrw,
                aam.fl_14_wdrw_affct_me_drop_40_pct,
                aam.fl_15_frgn_tt_cr_spike,
                aam.fl_16_frgn_tt_dr_spike,
                aam.fl_18_gmbl,
                aam.fl_19_outdt_cust_info,
                aam.fl_20_high_yrly_prft,
                aam.fl_21_abnml_ewlt_inflw,
                aam.fl_22_abnml_ewlt_outflw,

                aam.max_mo_cr_amt,
                aam.max_mo_dr_amt,
                --BR1
                aam.tot_yrly_cr_amt,
                aam.tot_yrly_clean_cr_amt,
                aam.fl_1_clean_cr_ratio,
                f1.fl_1_top_clean_dep,
                --BR2
                aam.fl_2_spike_cr_amt_list,
                aam.fl_2_spike_cr_ratio,
                aam.fl_2_spike_cr_mo_list,
                --BR3
                --ws.fl_3_spike_dr_mo_list,
                --DISCREPANCY EDIT
                CASE
                    WHEN am.tot_mo_dr_amt > 3 * aam.avg_yrly_dr_amt
                    THEN 1
                    ELSE 0
                END AS spike_dr_mo_ind,
                --BR4
                aam.clean_yrly_dep_cnt,
                cdr.max_yrly_cntpty_dr_cnt,
                --cdr.cntpty_dr_cnt_rank_list, -- ORI 27/10/26
                REPLACE(
                    REPLACE(
                        REPLACE(cdr.cntpty_dr_cnt_rank_list, '[', '('),
                        ']', ')'
                    ),
                    '|',
                    ', '
                ) AS cntpty_dr_cnt_rank_list,
                --BR5
                aam.fl_5_me_jump_mo_list,
                --BR6
                am.high_me_bal_vs_incm_mo AS fl_6_high_me_bal_vs_incm_mo,
                am.me_bal_vs_incm_ratio AS fl_6_me_bal_vs_incm_ratio,
                am.high_me_bal_vs_incm_prev_mo AS fl_6_high_me_bal_vs_incm_prev_mo,
                --BR7
                aam.tot_yrly_cash_cr_amt,
                aam.fl_7_cash_vs_sal_ratio,
                --BR8
                aam.tot_cash_rltd_wdrw_amt,
                aam.fl_8_cash_wdrw_vs_dep_ratio,
                --BR9
                aam.tot_chq_dep_amt,
                aam.fl_9_chq_vs_sal_ratio,
                --BR10
                aam.tot_chq_wdrw_amt,
                aam.fl_10_chq_wdrw_vs_dep_ratio,
                --BR12
                aam.fl_12_cash_dep_cnt_list,
                aam.fl_12_cash_dep_mo_list,
                aam.tot_yrly_cash_dep_in_rng_amt,
                aam.tot_yrly_cash_dep_in_rng_cnt,
                --BR13
                aam.fl_13_immdt_wdrw_amt_list, --withdrawal but they want deposit so they would raise CR later
                aam.fl_13_immdt_wdrw_mo_list,
                --BR14
                aam.fl_14_wdrw_affct_me_drop_40_pct_mo_list,
                --BR15
                aam.fl_15_frgn_tt_cr_mo_list,
                aam.fl_15_frgn_tt_cr_kywd_list,
                --BR16
                aam.fl_16_frgn_tt_dr_mo_list,
                aam.fl_16_frgn_tt_dr_kywd_list,
                --BR17
                --ccr.uniq_cntpty_cr_cnt, --upper
                ccr.max_yrly_cntpty_cr_cnt,
                --ccr.cntpty_cr_cnt_rank_list, -- ORI 27/10/26
                REPLACE(
                    REPLACE(
                        REPLACE(ccr.cntpty_cr_cnt_rank_list, '[', '('),
                        ']', ')'
                    ),
                    '|',
                    ', '
                ) AS cntpty_cr_cnt_rank_list,
                --BR18
                aam.fl_18_high_days_small_dep_cnt,
                aam.fl_18_high_days_small_dep_list,
                --BR21
                aam.fl_21_abnml_ewlt_inflw_mo_list,
                aam.tot_yrly_ewlt_cr_amt,
                aam.tot_yrly_ewlt_cr_cnt,
                --BR22
                aam.fl_22_abnml_ewlt_outflw_mo_list,
                aam.tot_yrly_ewlt_dr_amt,
                aam.tot_yrly_ewlt_dr_cnt,

                -- fl_whitelist_1_low_risk_customer
                am.whitelst_salr_ind,
                am.sens_gmbl_man_ind,
                am.sens_mony_lend_ind,
                am.sens_tf_ind,
                COALESCE(rmt.hr_ctry_ind, 0) AS hr_ctry_ind,
                rmt.hr_ctry_list,
                -- fl_whitelist_2_bank_initiated_txn
                aam.active_acct_txn_cnt,
                aam.acct_txn_cnt,

                CASE
                    WHEN aam.active_acct_txn_cnt = 0
                    THEN 1
                    ELSE 0
                END AS drmt_acct_ind,

                aam.bank_init_man_ind,

                -- fl_whitelist_3_minimal_activity
                --aam.max_mo_cr_non_bank_amt,
                --aam.max_mo_dr_non_bank_amt,
                -- fl_whitelist_4_recurring_utilities
                am.tot_mo_cr_cnt,
                am.tot_mo_dr_cnt,
                am.tot_mo_salr_cr_cnt,
                am.tot_mo_rcur_dr_cnt,
                -- fl_whitelist_5_joint_accounts
                aam.tot_yrly_cr_cnt,
                aam.tot_yrly_dr_cnt,
				aam.yrly_allowed_cr_ind,
				aam.yrly_allowed_dr_ind,

                --CASE
                    --WHEN extr_prty_txn_cnt >= 1
                    --THEN 'HAS_EXTERNAL'
                    --ELSE 'RELATED_ONLY'
                --END AS account_tag,

                -- OOS 
                cc.cc_ind,

                cc.fl_oos_suspc_cc AS fl_oos_sus_credit_card,
            --changed here

				CASE 
					WHEN am.acct_num LIKE '2%' then 1 
					ELSE 0 
				END AS fl_oos_fixed_deposit,


            --    CASE
              --      WHEN am.is_fd_acct = 1
              --      THEN 1
               --     ELSE 0
              --  END AS fl_oos_fixed_deposit,

                CASE
                    WHEN ln.ln_acct_ind = 1 THEN
                        CASE 
                            WHEN ln.fl_oos_suspc_ln_hp = 1 THEN 1
                            ELSE 0
                        END
                    ELSE NULL
                END AS fl_oos_sus_loan,

                CASE
                    WHEN ln.hp_acct_ind = 1 THEN
                        CASE 
                            WHEN ln.fl_oos_suspc_ln_hp = 1 THEN 1
                            ELSE 0
                        END
                    ELSE NULL
                END AS fl_oos_sus_hp,

                ln.cr_lmt_amt,
                ln.curr_bal_amt,
                ln.var_pct

            FROM (
                SELECT *
                FROM getObjectName("L","acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE acct_num IS NOT NULL 
                AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) mth

            LEFT JOIN (
                SELECT *
                FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) am
                ON mth.gcif = am.gcif
               AND mth.acct_num = am.acct_num
               AND mth.rview_mo = am.rview_mo

            LEFT JOIN (
                SELECT
                    *,

                    COALESCE(tot_yrly_active_cr_cnt, 0)
                  + COALESCE(tot_yrly_active_dr_cnt, 0) AS active_acct_txn_cnt,

                    COALESCE(tot_yrly_cr_cnt, 0)
                  + COALESCE(tot_yrly_dr_cnt, 0) AS acct_txn_cnt

                FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) aam
               ON mth.gcif = aam.gcif
               AND mth.acct_num = aam.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    uniq_cntpty_cr_cnt,
                    cntpty_cr_cnt_rank_list,
                    max_yrly_cntpty_cr_cnt
                FROM getObjectName("L","yr_rev_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) ccr
                ON mth.gcif = ccr.gcif
               AND mth.acct_num = ccr.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    cntpty_dr_cnt_rank_list,
                    max_yrly_cntpty_dr_cnt
                FROM getObjectName("L","yr_rev_cntpty_dr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) cdr
                ON mth.gcif = cdr.gcif
               AND mth.acct_num = cdr.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    ln_acct_ind,
                    hp_acct_ind,
                    cr_lmt_amt,
                    curr_bal_amt,
                    var_pct,
                    fl_oos_suspc_ln_hp
                FROM getObjectName("L","mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) ln        
                ON mth.gcif = ln.gcif
               AND mth.acct_num = ln.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    --rview_mo,
                    1 as cc_ind,
                    fl_oos_suspc_cc
                FROM getObjectName("L","mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) cc        
                ON mth.gcif = cc.gcif
               AND mth.acct_num = cc.acct_num
          --     AND mth.rview_mo = cc.rview_mo

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    1 AS hr_ctry_ind,
                    CONCAT_WS(
                        ',',
                        SORT_ARRAY(
                            COLLECT_SET(hr_ctry)
                        )
                    ) AS hr_ctry_list
                FROM getObjectName("L","remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                GROUP BY
                    gcif,
                    acct_num
            ) rmt
                ON mth.gcif = rmt.gcif
               AND mth.acct_num = rmt.acct_num

            LEFT JOIN (
                SELECT *
                FROM flag_1_cntpty_cte
            ) f1
                ON mth.gcif = f1.gcif
               AND mth.acct_num = f1.acct_num

            LEFT JOIN (
                SELECT
                    acp.gcif,
                    acp.acct_num,
                    -- MIN(
                        -- CASE
                            -- WHEN ct.cnstt_ind = 1
                                -- AND aam.tot_yrly_cr_amt = acp.yrly_cpty_incm_cr_amt
                            -- THEN 1
                            -- ELSE 0
                        -- END
                    -- ) AS cnstt_cntpty_amt_ind,
                    --DISCREPANCY EDIT
                    CASE
                        WHEN
                            SUM(
                                CASE
                                    WHEN ct.cnstt_ind = 1
                                    THEN acp.yrly_cntpty_rcur_cr_amt
                                    ELSE 0
                                END
                            ) > 0
                            AND
                            SUM(
                                CASE
                                    WHEN ct.cnstt_ind = 1
                                    THEN --acp.yrly_cpty_incm_cr_amt
                                    acp.yrly_cntpty_rcur_cr_amt
                                    ELSE 0
                                END
                            ) = MAX(CAST(REGEXP_REPLACE(aam.tot_yrly_cr_amt, ',', '') AS DOUBLE))
                        THEN 1
                        ELSE 0
                    END AS cnstt_cntpty_amt_ind,
                    SUM(acp.yrly_cntpty_cr_cnt) AS yrly_cntpty_cr_cnt, 
                    MAX(acp.yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt 
                FROM (
                    SELECT * 
                    FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) acp

                LEFT JOIN (
                    SELECT *
                    FROM getObjectName("L","cntpty_cnsty_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) ct
                    ON acp.gcif = ct.gcif
                   AND acp.acct_num = ct.acct_num
                   AND acp.cntpty = ct.cntpty
                   AND COALESCE(acp.fx_incm_cat,'N/A') = COALESCE(ct.fx_incm_cat,'N/A')

                LEFT JOIN (
                    SELECT *
                    FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) aam
                    ON acp.gcif = aam.gcif
                   AND acp.acct_num = aam.acct_num

                GROUP BY
                    acp.gcif,
                    acp.acct_num
            ) cpty
                ON mth.gcif = cpty.gcif
               AND mth.acct_num = cpty.acct_num
        ) lvl1
    ) base
) main