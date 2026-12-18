
INSERT OVERWRITE TABLE getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd ,
    CAST(acct_num AS STRING) acct_num,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(stdnt_ind AS TINYINT) stdnt_ind, 
    CAST(housemaker_ind AS TINYINT) housemaker_ind, 
    CAST(unemployed_ind AS TINYINT) unemployed_ind, 
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind, 
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(MAX(acct_sens_gmbl_ind) OVER (PARTITION BY gcif) AS TINYINT) sens_gmbl_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(COALESCE(tot_yrly_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_cr_amt,
    CAST(tot_yrly_dr_amt AS DECIMAL(20,2)) tot_yrly_dr_amt,
    CAST(tot_yrly_cr_cnt AS BIGINT) tot_yrly_cr_cnt,
    CAST(tot_yrly_dr_cnt AS BIGINT) tot_yrly_dr_cnt,
    CAST(COALESCE(tot_yrly_clean_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_clean_cr_amt,
    CAST(max_mo_cr_amt AS DECIMAL(20,2)) max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(20,2)) max_mo_dr_amt,
    CAST(max_mo_cr_non_bank_amt AS DECIMAL(20,2)) max_mo_cr_non_bank_amt,
    CAST(max_mo_dr_non_bank_amt AS DECIMAL(20,2)) max_mo_dr_non_bank_amt,
    CAST(avg_yrly_dr_amt AS DECIMAL(20,2)) avg_yrly_dr_amt,
    CAST(clean_yrly_dep_cnt AS BIGINT) clean_yrly_dep_cnt,
    CAST(COALESCE(tot_yrly_cash_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_cash_cr_amt,
    CAST(tot_yrly_cash_cr_cnt AS BIGINT) tot_yrly_cash_cr_cnt,
    CAST(tot_yrly_cash_dr_amt AS DECIMAL(20,2)) tot_yrly_cash_dr_amt,
    CAST(tot_yrly_cash_dr_cnt AS BIGINT) tot_yrly_cash_dr_cnt,
    CAST(COALESCE(tot_cash_rltd_wdrw_amt, 0.00) AS DECIMAL(20,2)) tot_cash_rltd_wdrw_amt, 
    CAST(COALESCE(tot_yrly_cash_dep_in_rng_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_cash_dep_in_rng_amt,
    CAST(COALESCE(tot_yrly_cash_dep_in_rng_cnt, 0.00) AS BIGINT) tot_yrly_cash_dep_in_rng_cnt,
    CAST(COALESCE(tot_chq_dep_amt, 0.00) AS DECIMAL(20,2)) tot_chq_dep_amt,
    CAST(tot_chq_dep_cnt AS BIGINT) tot_chq_dep_cnt,
    CAST(COALESCE(tot_chq_wdrw_amt, 0.00) AS DECIMAL(20,2)) tot_chq_wdrw_amt,
    CAST(tot_chq_wdrw_cnt AS BIGINT) tot_chq_wdrw_cnt,
    CAST(COALESCE(tot_yrly_ewlt_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_ewlt_cr_amt,
    CAST(tot_yrly_ewlt_cr_cnt AS BIGINT) tot_yrly_ewlt_cr_cnt,
    CAST(COALESCE(tot_yrly_ewlt_dr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_ewlt_dr_amt,
    CAST(tot_yrly_ewlt_dr_cnt AS BIGINT) tot_yrly_ewlt_dr_cnt,
    CAST(tot_yrly_active_cr_cnt AS BIGINT) tot_yrly_active_cr_cnt,
    CAST(tot_yrly_active_dr_cnt AS BIGINT) tot_yrly_active_dr_cnt,
    CAST(yrly_allowed_cr_ind AS TINYINT) yrly_allowed_cr_ind,
    CAST(yrly_allowed_dr_ind AS TINYINT) yrly_allowed_dr_ind,
    CAST(COALESCE(fl_1_clean_cr_ratio, 0.00) AS DECIMAL(20,2)) fl_1_clean_cr_ratio,
    CAST(fl_2_spike_cr_amt_list AS STRING) fl_2_spike_cr_amt_list,
    CAST(fl_2_spike_cr_ratio AS DECIMAL(20,2)) fl_2_spike_cr_ratio,
    CAST(fl_2_spike_cr_mo_list AS STRING) fl_2_spike_cr_mo_list,
    CAST(fl_2_spike_cr AS TINYINT) fl_2_spike_cr,
    CAST(fl_5_me_jump_cnt AS BIGINT) fl_5_me_jump_cnt,
    CAST(
		CASE
			WHEN fl_5_me_jump_cnt > 3
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_5_me_50_pct_yr,
    CAST(fl_5_me_jump_mo_list AS STRING) fl_5_me_jump_mo_list,
    CAST(fl_6_high_me_bal_vs_incm AS TINYINT) fl_6_high_me_bal_vs_incm,
    CAST(
		CASE
			WHEN (tot_yrly_cash_cr_amt > 3 * anl_sal
			OR cash_dep_per_day_gt_30000_fl = 1
			OR tot_yrly_cash_cr_cnt > 20) 
			AND tot_yrly_cash_cr_amt >= 15000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_7_abnml_cash,
	CAST(
		COALESCE(
			CASE
				WHEN anl_sal > 0
				THEN tot_yrly_cash_cr_amt / anl_sal
				ELSE NULL
			END,
			0.00
			) 
		AS DECIMAL(20,2)
	) fl_7_cash_vs_sal_ratio,
    CAST(
		CASE
			WHEN tot_cash_rltd_wdrw_amt > 0.5 * tot_yrly_cr_amt
			AND tot_cash_rltd_wdrw_amt >= 15000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_8_cash_wdrw_50_pct,
	CAST(
		COALESCE(
			CASE
				WHEN tot_yrly_cr_amt > 0
				THEN tot_cash_rltd_wdrw_amt / tot_yrly_cr_amt
				ELSE NULL
			END,
			0.00
			) 
		AS DECIMAL(20,2)
	) fl_8_cash_wdrw_vs_dep_ratio,
    CAST(
		CASE
			WHEN tot_chq_dep_amt > 3 * anl_sal
			AND tot_chq_dep_amt >= 30000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_9_chq_dep_per_yr_30000,
	CAST(
		COALESCE(
			CASE
				WHEN anl_sal > 0
				THEN tot_chq_dep_amt / anl_sal
				ELSE NULL
			END,
			0.00) 
		AS DECIMAL(20,2)
	) fl_9_chq_vs_sal_ratio,
    CAST(
		CASE
			WHEN tot_chq_wdrw_amt > 0.5 * tot_yrly_cr_amt
			AND tot_chq_wdrw_amt >= 30000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_10_chq_wdrw_50_pct,
	CAST(
		COALESCE(
			CASE
				WHEN tot_yrly_cr_amt > 0
				THEN tot_chq_wdrw_amt / tot_yrly_cr_amt
				ELSE NULL
			END ,
			0.00) 
		AS DECIMAL(20,2)
	) fl_10_chq_wdrw_vs_dep_ratio,
    CAST(fl_12_cash_dep_cnt_list AS STRING) fl_12_cash_dep_cnt_list,
    CAST(fl_12_cash_dep_mo_list AS STRING) fl_12_cash_dep_mo_list,
    CAST(fl_12_yrly_cash_dep_in_rng AS TINYINT) fl_12_yrly_cash_dep_in_rng,
    CAST(fl_13_yrly_immdt_wdrw AS TINYINT) fl_13_yrly_immdt_wdrw,
    CAST(fl_13_immdt_wdrw_amt_list AS STRING) fl_13_immdt_wdrw_amt_list,
    CAST(fl_13_immdt_wdrw_mo_list AS STRING) fl_13_immdt_wdrw_mo_list,
    CAST(fl_14_wdrw_affct_me_drop_40_pct AS TINYINT) fl_14_wdrw_affct_me_drop_40_pct,
    CAST(fl_14_wdrw_affct_me_drop_40_pct_mo_list AS STRING) fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    CAST(fl_15_frgn_tt_cr_spike AS TINYINT) fl_15_frgn_tt_cr_spike,
    CAST(fl_15_frgn_tt_cr_mo_list AS STRING) fl_15_frgn_tt_cr_mo_list,
    CAST(fl_15_frgn_tt_cr_kywd_list AS STRING) fl_15_frgn_tt_cr_kywd_list,
    CAST(fl_16_frgn_tt_dr_spike AS TINYINT) fl_16_frgn_tt_dr_spike,
    CAST(fl_16_frgn_tt_dr_mo_list AS STRING) fl_16_frgn_tt_dr_mo_list,
    CAST(fl_16_frgn_tt_dr_kywd_list AS STRING) fl_16_frgn_tt_dr_kywd_list,
    CAST(fl_18_high_days_small_dep_cnt AS BIGINT) fl_18_high_days_small_dep_cnt,
    CAST(fl_18_high_days_small_dep_list AS STRING) fl_18_high_days_small_dep_list,
    CAST(
		CASE
			WHEN fl_18_high_days_small_dep_cnt >= 10
			AND MAX(acct_sens_gmbl_ind) OVER (PARTITION BY gcif) = 1
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_18_gmbl,
    CAST(fl_19_outdt_cust_info AS TINYINT) fl_19_outdt_cust_info,
    CAST(
		CASE
			WHEN chief_exec_ind = 1
				AND (tot_yrly_cr_amt * (prft_mrgn / 100)) > 34000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_20_high_yrly_prft,
    CAST(fl_21_abnml_ewlt_inflw AS TINYINT) fl_21_abnml_ewlt_inflw,
    CAST(fl_21_abnml_ewlt_inflw_mo_list AS STRING) fl_21_abnml_ewlt_inflw_mo_list,
    CAST(fl_22_abnml_ewlt_outflw AS TINYINT) fl_22_abnml_ewlt_outflw,
    CAST(fl_22_abnml_ewlt_outflw_mo_list AS STRING) fl_22_abnml_ewlt_outflw_mo_list,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_ACCT_MTRC'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM(
    SELECT
        am.cal_dt,
        am.gcif,
        am.ucif,
        am.wrkf_id,
        am.cust_id,
        am.rview_prd,
        am.acct_num,
        am.anl_sal,
        MAX(am.stdnt_ind) AS stdnt_ind, 
        MAX(am.housemaker_ind) AS housemaker_ind, 
        MAX(am.unemployed_ind) AS unemployed_ind, 
        MAX(am.stdnt_ovr_26_age_ind) AS stdnt_ovr_26_age_ind, 
        MAX(am.busn_occp_ind) AS busn_occp_ind,
        MAX(am.whitelst_salr_ind) AS whitelst_salr_ind,
        MAX(am.chief_exec_ind) AS chief_exec_ind,
        --MAX(am.bank_init_man_ind) AS bank_init_man_ind,
        --DISCREPANCY EDIT
        MIN(am.bank_init_man_ind) AS bank_init_man_ind, --kelly testing, if not work pls revert back to the above one
        MAX(am.jnt_acct_ind) AS jnt_acct_ind,
        MAX(am.mo_sal_blw_20k_ind) AS mo_sal_blw_20k_ind,
        MAX(am.prft_mrgn) AS prft_mrgn,
        --MAX(am.is_drmt_acct) AS is_drmt_acct,
        SUM(am.tot_mo_cr_amt) AS tot_yrly_cr_amt,
        SUM(am.tot_mo_dr_amt) AS tot_yrly_dr_amt,
        SUM(am.tot_mo_cr_cnt) AS tot_yrly_cr_cnt,
        SUM(am.tot_mo_dr_cnt) AS tot_yrly_dr_cnt,
        SUM(am.mo_clean_cr_amt) AS tot_yrly_clean_cr_amt,
        MAX(am.tot_mo_cr_amt) AS max_mo_cr_amt,
        MAX(am.tot_mo_dr_amt) AS max_mo_dr_amt,
        MAX(am.mo_cr_non_bank_amt) AS max_mo_cr_non_bank_amt,
        MAX(am.mo_dr_non_bank_amt) AS max_mo_dr_non_bank_amt,
        SUM(am.tot_mo_active_cr_cnt) AS tot_yrly_active_cr_cnt,
        SUM(am.tot_mo_active_dr_cnt) AS tot_yrly_active_dr_cnt,
        MIN(am.mo_allowed_cr_ind) AS yrly_allowed_cr_ind,
        MIN(am.mo_allowed_dr_ind) AS yrly_allowed_dr_ind,

        CASE
            WHEN MAX(am.anl_sal) > 0
            THEN SUM(mo_clean_cr_amt) / MAX(am.anl_sal)
            ELSE NULL
        END AS fl_1_clean_cr_ratio,

        CONCAT_WS(
            ', RM',
            COLLECT_LIST(
                CASE
                    WHEN dep_sudden_spike_fl = 1
                    --THEN CAST(mo_non_statutory_cr_amt AS STRING) --check need 2 decimal or not -- 28/10/26
                    THEN CAST(FORMAT_NUMBER(CAST(COALESCE(mo_non_statutory_cr_amt, 0.00) AS DOUBLE), 2) AS STRING)
                END
            )
        ) AS fl_2_spike_cr_amt_list, --collect_list instead of collect_set in case there are multiple similar ratio

        CONCAT_WS(
            ', ',
            COLLECT_LIST(
                CASE
                    WHEN dep_sudden_spike_fl = 1
                    --THEN CAST(dep_spike_ratio AS STRING) -- 28/10/26
                    THEN CAST(FORMAT_NUMBER(CAST(COALESCE(dep_spike_ratio, 0.00) AS DOUBLE), 2) AS STRING)
                END
            )
        ) AS fl_2_spike_cr_ratio, --collect_list instead of collect_set in case there are multiple similar ratio

        CONCAT_WS(
            ', ',
            COLLECT_SET(
                CASE
                    WHEN dep_sudden_spike_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_2_spike_cr_mo_list,

        MAX(dep_sudden_spike_fl) AS fl_2_spike_cr,
        AVG(tot_mo_dr_amt) AS avg_yrly_dr_amt,
        SUM(clean_mo_dep_cnt) AS clean_yrly_dep_cnt,

        SUM(
            CASE
                WHEN me_bal_fluct_fl = 1
                THEN 1
                ELSE 0
            END
        ) AS fl_5_me_jump_cnt,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN me_bal_fluct_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_5_me_jump_mo_list,

        MAX(high_me_bal_vs_incm_ind) AS fl_6_high_me_bal_vs_incm,
        MAX(cash_dep_per_day_gt_30000_fl) AS cash_dep_per_day_gt_30000_fl,
        SUM(cash_cr_txn_tot_amt) AS tot_yrly_cash_cr_amt,
        SUM(cash_cr_txn_cnt) AS tot_yrly_cash_cr_cnt,
        SUM(cash_dr_txn_tot_amt) AS tot_yrly_cash_dr_amt,
        SUM(cash_dr_txn_cnt) AS tot_yrly_cash_dr_cnt,
        SUM(cash_rltd_wdrw_amt) AS tot_cash_rltd_wdrw_amt,
        SUM(cash_dep_in_rng_amt) AS tot_yrly_cash_dep_in_rng_amt,
        SUM(cash_dep_in_rng_cnt) AS tot_yrly_cash_dep_in_rng_cnt,
        SUM(chq_cr_amt) AS tot_chq_dep_amt,
        SUM(chq_cr_cnt) AS tot_chq_dep_cnt, 
        SUM(chq_dr_amt) AS tot_chq_wdrw_amt,
        SUM(chq_dr_cnt) AS tot_chq_wdrw_cnt,
        --BR11 11/3/2026
        SUM(COALESCE(am.unrec_cntpty_cr_amt, 0)) AS tot_yrly_unrec_cp_cr_amt,

        --BR11
        CASE
            WHEN SUM(COALESCE(am.tot_mo_cr_amt, 0)) > 0
            THEN
                CAST(SUM(COALESCE(am.unrec_cntpty_cr_amt, 0)) AS DOUBLE)
                /
                CAST(SUM(COALESCE(am.tot_mo_cr_amt, 0)) AS DOUBLE)
            ELSE NULL
        END AS tot_yrly_unrec_ratio,

        CONCAT_WS(
            ',',
            COLLECT_LIST(
                CASE
                    WHEN cash_dep_in_rng_fl = 1
                    THEN CAST(cash_dep_in_rng_cnt AS STRING)
                END
            )
        ) AS fl_12_cash_dep_cnt_list, --collect_list instead of collect_set in case there are multiple similar count

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN cash_dep_in_rng_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_12_cash_dep_mo_list,

        MAX(cash_dep_in_rng_fl) AS fl_12_yrly_cash_dep_in_rng,
        MAX(immdt_wdrw_fl) AS fl_13_yrly_immdt_wdrw,

        CONCAT_WS(
            ', ',
            COLLECT_LIST(
                CASE
                    WHEN immdt_wdrw_fl = 1
                    THEN immdt_wdrw_amt_list
                END
            )
        ) AS fl_13_immdt_wdrw_amt_list, --collect_list instead of collect_set in case there are multiple similar amount

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN immdt_wdrw_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_13_immdt_wdrw_mo_list,

        MAX(wdrw_affct_me_drop_40_pct_fl) AS fl_14_wdrw_affct_me_drop_40_pct,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN wdrw_affct_me_drop_40_pct_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_14_wdrw_affct_me_drop_40_pct_mo_list,

        MAX(frgn_tt_cr_spike_fl) AS fl_15_frgn_tt_cr_spike,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_cr_spike_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_15_frgn_tt_cr_mo_list,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_cr_spike_fl = 1
                    THEN frgn_tt_cr_kywd_list
                END
            )
        ) AS fl_15_frgn_tt_cr_kywd_list,
        --list deduplication but not keyword, compare to cost of explode this is acceptable

        MAX(frgn_tt_dr_spike_fl) AS fl_16_frgn_tt_dr_spike,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_dr_spike_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_16_frgn_tt_dr_mo_list,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_dr_spike_fl = 1
                    THEN frgn_tt_dr_kywd_list
                END
            )
        ) AS fl_16_frgn_tt_dr_kywd_list, 
        --list deduplication but not keyword, compare to cost of explode this is acceptable

        --DISCREPANCY EDIT
        MAX(
            CASE
                WHEN sens_gmbl_man_ind = 1
                THEN 1
                ELSE 0
            END
        ) AS acct_sens_gmbl_ind,

        SUM(high_days_small_dep_cnt) AS fl_18_high_days_small_dep_cnt,

        CONCAT_WS(
            ',',
            COLLECT_SET(days_small_dep_thrsh_excdd_list)
        ) AS fl_18_high_days_small_dep_list,

        MAX(outdt_cust_info_fl) AS fl_19_outdt_cust_info,

        SUM(ewlt_cr_amt) AS tot_yrly_ewlt_cr_amt,
        SUM(ewlt_cr_cnt) AS tot_yrly_ewlt_cr_cnt,
        MAX(abnml_ewlt_inflw_fl) AS fl_21_abnml_ewlt_inflw,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN abnml_ewlt_inflw_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_21_abnml_ewlt_inflw_mo_list,

        SUM(ewlt_dr_amt) AS tot_yrly_ewlt_dr_amt,
        SUM(ewlt_dr_cnt) AS tot_yrly_ewlt_dr_cnt,
        MAX(abnml_ewlt_outflw_fl) AS fl_22_abnml_ewlt_outflw,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN abnml_ewlt_outflw_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_22_abnml_ewlt_outflw_mo_list

    FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") am
    WHERE am.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
    AND am.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
    AND am.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}' 
	
    GROUP BY
        am.cal_dt,
        am.gcif,
        am.ucif,
        am.wrkf_id,
        am.cust_id,
        am.rview_prd,
        am.acct_num,
        am.anl_sal
) base