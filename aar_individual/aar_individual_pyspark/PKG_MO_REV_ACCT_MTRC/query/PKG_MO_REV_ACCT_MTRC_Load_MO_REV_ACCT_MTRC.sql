
INSERT OVERWRITE TABLE getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd , 
    CAST(mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(acct_num AS STRING) acct_num,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(stdnt_ind AS TINYINT) stdnt_ind,
    CAST(housemaker_ind AS TINYINT) housemaker_ind,
    CAST(unemployed_ind AS TINYINT) unemployed_ind,
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(bank_init_key_ind AS TINYINT) bank_init_key_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(tot_mo_cr_amt AS DECIMAL(20,2)) tot_mo_cr_amt,
    CAST(tot_mo_dr_amt AS DECIMAL(20,2)) tot_mo_dr_amt,
    CAST(tot_amt AS DECIMAL(20,2)) tot_amt,
    CAST(tot_mo_cr_cnt AS BIGINT) tot_mo_cr_cnt,
    CAST(tot_mo_dr_cnt AS BIGINT) tot_mo_dr_cnt,
    CAST(tot_txn_cnt AS BIGINT) tot_txn_cnt,
    CAST(mo_clean_cr_amt AS DECIMAL(20,2)) mo_clean_cr_amt,
    CAST(mo_non_statutory_cr_amt AS DECIMAL(20,2)) mo_non_statutory_cr_amt,
    CAST(avg_non_statutory_cr_prev_3mo AS DECIMAL(20,2)) avg_non_statutory_cr_prev_3mo,
    CAST(dep_spike_ratio AS DECIMAL(20,2)) dep_spike_ratio,
    CAST(
		CASE
			WHEN mo_non_statutory_cr_amt >= 30000
			AND dep_spike_ratio > 3 
			THEN 1
			WHEN mo_non_statutory_cr_amt < 30000
			THEN 0
			ELSE 0
		END AS TINYINT
	) dep_sudden_spike_fl,
    CAST(clean_mo_dep_cnt AS BIGINT) clean_mo_dep_cnt, 
    CAST(adj_me_bal AS DECIMAL(20,2)) adj_me_bal,
    CAST(prev_me_bal AS DECIMAL(20,2)) prev_me_bal,
    CAST(curr_me_bal AS DECIMAL(20,2)) curr_me_bal,
    CAST(
		CASE
			WHEN lvl2.curr_me_bal <> 0
			THEN (lvl2.next_me_bal - lvl2.curr_me_bal)
				 / ABS(lvl2.curr_me_bal)
			ELSE NULL
		END AS DECIMAL(20,2)
	) pct_me_chg,
    CAST(
		CASE
			WHEN lvl2.prev_me_bal <> 0
			THEN (lvl2.curr_me_bal - lvl2.prev_me_bal) / ABS(lvl2.prev_me_bal)
			ELSE NULL
		END AS DECIMAL(20,2)
	) pct_prev_me_chg,
    CAST(
		CASE
			WHEN lvl2.curr_me_bal <> 0
				 AND ABS(
					 (lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal) --pct_me_chg
				 ) > 0.5
			THEN 1
			ELSE 0
		END AS TINYINT
	) me_bal_fluct_fl,
    CAST(
		CASE
			WHEN lvl2.curr_me_bal > 6 * lvl2.mo_sal
				 OR (lvl2.curr_me_bal <> 0 AND ((lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal)) < -0.6)
			THEN 1
			ELSE 0
		END AS TINYINT
	) high_me_bal_vs_incm_ind,
    CAST( 
		CASE
			WHEN lvl2.curr_me_bal > 6 * lvl2.mo_sal
				 OR (lvl2.curr_me_bal <> 0 AND ((lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal)) < -0.6)
			THEN rview_mo
			ELSE NULL
		END AS STRING
	) high_me_bal_vs_incm_mo,
    CAST( 
		CASE
			WHEN lvl2.curr_me_bal > 6 * lvl2.mo_sal
				 OR (lvl2.curr_me_bal <> 0 AND ((lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal)) < -0.6)
			THEN prev_mo
			ELSE NULL
		END AS STRING
	) high_me_bal_vs_incm_prev_mo,
	CAST(
		COALESCE(
			CASE
				WHEN mo_sal > 0
				THEN curr_me_bal / mo_sal
				ELSE NULL
			END,
			0.00) 
		AS DECIMAL(20,2)
    ) me_bal_vs_incm_ratio,
    CAST(cash_rltd_wdrw_amt AS DECIMAL(20,2)) cash_rltd_wdrw_amt, 
    CAST(max_cash_dr_txn_amt AS DECIMAL(20,2)) max_cash_dr_txn_amt,
    CAST(cash_dr_txn_cnt AS BIGINT) cash_dr_txn_cnt,
    CAST(cash_dr_txn_tot_amt AS DECIMAL(20,2)) cash_dr_txn_tot_amt,
    CAST(max_cash_cr_txn_amt AS DECIMAL(20,2)) max_cash_cr_txn_amt,
    CAST(cash_cr_txn_cnt AS BIGINT) cash_cr_txn_cnt,
    CAST(cash_cr_txn_tot_amt AS DECIMAL(20,2)) cash_cr_txn_tot_amt,
    CAST(cash_dep_per_day_gt_30000_fl AS TINYINT) cash_dep_per_day_gt_30000_fl,
    CAST(rec_cntpty_amt AS DECIMAL(20,2)) rec_cntpty_amt, 
    CAST(unrec_cntpty_cr_amt AS DECIMAL(20,2)) unrec_cntpty_cr_amt, 
    CAST(COALESCE(unrec_ratio, 0.00) AS DECIMAL(20,2)) unrec_ratio,
    CAST(cash_dep_in_rng_amt AS DECIMAL(20,2)) cash_dep_in_rng_amt, 
    CAST(cash_dep_in_rng_cnt AS BIGINT) cash_dep_in_rng_cnt,
    CAST(cash_dep_in_rng_fl AS TINYINT) cash_dep_in_rng_fl,
    CAST(immdt_wdrw_amt AS DECIMAL(20,2)) immdt_wdrw_amt,
    CAST(immdt_wdrw_amt_list AS STRING) immdt_wdrw_amt_list, 
    CAST(immdt_wdrw_cnt AS BIGINT) immdt_wdrw_cnt, 
    CAST(immdt_wdrw_fl AS TINYINT) immdt_wdrw_fl,  
    CAST( 
		CASE
			WHEN lvl2.prev_me_bal <> 0
				 AND ((lvl2.curr_me_bal - lvl2.prev_me_bal)
					  / ABS(lvl2.prev_me_bal)) < -0.4 --pct_prev_me_chg
				 AND avg_dep_prev_mo > 0
				 AND tot_mo_cr_amt < avg_dep_prev_mo * 0.5
			THEN 1
			ELSE 0
		END AS TINYINT
	) wdrw_affct_me_drop_40_pct_fl,
    CAST(avg_dep_prev_mo AS DECIMAL(20,2)) avg_dep_prev_mo,
    CAST(mo_tt_cr_amt AS DECIMAL(20,2)) mo_tt_cr_amt,
    CAST(frgn_tt_cr_spike_fl AS TINYINT) frgn_tt_cr_spike_fl,
    CAST(frgn_tt_cr_kywd_list AS STRING) frgn_tt_cr_kywd_list,
    CAST(mo_tt_dr_amt AS DECIMAL(20,2)) mo_tt_dr_amt,
    CAST(frgn_tt_dr_spike_fl AS TINYINT) frgn_tt_dr_spike_fl,
    CAST(frgn_tt_dr_kywd_list AS STRING) frgn_tt_dr_kywd_list,
    CAST(high_days_small_dep_cnt AS BIGINT) high_days_small_dep_cnt,
    CAST(days_small_dep_thrsh_excdd_list AS STRING) days_small_dep_thrsh_excdd_list,
    CAST( 
		CASE
			WHEN monthly_dep_10k_ind = 1
			AND prev_monthly_dep_10k_ind = 1
			THEN 1
			ELSE 0
		END AS TINYINT
	) mo_dep_10k_consec_2mo_ind, 
    CAST( 
		CASE
			WHEN(
				stdnt_ind = 1
				OR housemaker_ind = 1
				OR unemployed_ind = 1
				)
				AND monthly_dep_10k_ind = 1
				AND prev_monthly_dep_10k_ind = 1 
			THEN 1
			WHEN stdnt_ovr_26_age_ind = 1
			THEN 1
			ELSE 0
		END AS TINYINT
	) outdt_cust_info_fl,
    CAST(ewlt_cr_amt AS DECIMAL(20,2)) ewlt_cr_amt,
    CAST(ewlt_cr_cnt AS BIGINT) ewlt_cr_cnt,
    CAST(abnml_ewlt_inflw_fl AS TINYINT) abnml_ewlt_inflw_fl,
    CAST(ewlt_dr_amt AS DECIMAL(20,2)) ewlt_dr_amt,
    CAST(ewlt_dr_cnt AS BIGINT) ewlt_dr_cnt,
    CAST(abnml_ewlt_outflw_fl AS TINYINT) abnml_ewlt_outflw_fl,
    CAST(tot_mo_active_cr_cnt AS BIGINT) tot_mo_active_cr_cnt,
    CAST(tot_mo_active_dr_cnt AS BIGINT) tot_mo_active_dr_cnt,
    CAST(tot_mo_salr_cr_cnt AS BIGINT) tot_mo_salr_cr_cnt,
    CAST(tot_mo_rcur_dr_cnt AS BIGINT) tot_mo_rcur_dr_cnt,
    CAST(mo_allowed_cr_ind AS TINYINT) mo_allowed_cr_ind,
    CAST(mo_allowed_dr_ind AS TINYINT) mo_allowed_dr_ind,
    CAST(chq_cr_amt AS DECIMAL(20,2)) chq_cr_amt,
    CAST(chq_cr_cnt AS BIGINT) chq_cr_cnt,
    CAST(chq_dr_amt AS DECIMAL(20,2)) chq_dr_amt,
    CAST(chq_dr_cnt AS BIGINT) chq_dr_cnt,
    CAST(max_acct_mo_dr_amt AS DECIMAL(20,2)) max_acct_mo_dr_amt,
    CAST(max_acct_mo_cr_amt AS DECIMAL(20,2)) max_acct_mo_cr_amt,
    CAST(mo_dr_non_bank_amt AS DECIMAL(20,2)) mo_dr_non_bank_amt,
    CAST(mo_cr_non_bank_amt AS DECIMAL(20,2)) mo_cr_non_bank_amt,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_mony_lend_ind AS TINYINT) sens_mony_lend_ind,
    CAST(sens_tf_ind AS TINYINT) sens_tf_ind,
    CAST(casa_acct_ind AS TINYINT) casa_acct_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_REV_ACCT_MTRC'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        lvl1.cal_dt,
        lvl1.gcif,
        lvl1.ucif,
        lvl1.wrkf_id,
        lvl1.cust_id,
        lvl1.rview_prd,
        lvl1.mo_sal,
        lvl1.anl_sal,
        lvl1.acct_num,
        lvl1.prod_hldng_type,
        lvl1.rview_mo,
        lvl1.stdnt_ind,
        lvl1.housemaker_ind,
        lvl1.unemployed_ind,
        lvl1.stdnt_ovr_26_age_ind,
        lvl1.busn_occp_ind,
        lvl1.whitelst_salr_ind,    
        lvl1.mo_sal_blw_20k_ind,
        lvl1.chief_exec_ind,
        lvl1.prft_mrgn,
        lvl1.incm_recency_ind,
        lvl1.bank_init_key_ind,
        lvl1.bank_init_man_ind,
        lvl1.jnt_acct_ind,
        lvl1.tot_mo_cr_amt,
        lvl1.tot_mo_dr_amt,
        lvl1.tot_amt,
        --NULL AS tran_type,
        lvl1.tot_mo_cr_cnt,
        lvl1.tot_mo_dr_cnt,
        lvl1.tot_txn_cnt,
        lvl1.mo_clean_cr_amt,
        lvl1.mo_non_statutory_cr_amt,
        lvl1.avg_non_statutory_cr_prev_3mo,

        --DISCREPANCY EDIT
        CASE
            WHEN mo_non_statutory_cr_amt > 0 AND avg_non_statutory_cr_prev_3mo = 0
            THEN 999999999 
            --python can return inf and dep_sudden_spike_fl would be true later, hive would likely throw error, to be similar to python this is the closest approach
            WHEN mo_non_statutory_cr_amt > 0 AND avg_non_statutory_cr_prev_3mo > 0
            THEN
                GREATEST(
                    mo_non_statutory_cr_amt,
                    avg_non_statutory_cr_prev_3mo
                )
                /
                LEAST(
                    mo_non_statutory_cr_amt,
                    avg_non_statutory_cr_prev_3mo
                )
            ELSE NULL
        END AS dep_spike_ratio,

        -- CASE
            -- WHEN avg_non_statutory_cr_prev_3mo > 0
            -- THEN mo_non_statutory_cr_amt / avg_non_statutory_cr_prev_3mo
            -- ELSE NULL
        -- END AS dep_spike_ratio,

        lvl1.clean_mo_dep_cnt,
        lvl1.adj_me_bal,

        LAG(lvl1.adj_me_bal) OVER (
            PARTITION BY acct_num
            ORDER BY rview_mo
        ) AS prev_me_bal,

        lvl1.adj_me_bal AS curr_me_bal, --need?

        --DISCREPANCY EDIT
        LEAD(lvl1.adj_me_bal) OVER (
            PARTITION BY acct_num
            ORDER BY rview_mo
        ) AS next_me_bal,

        lvl1.prev_mo,
        lvl1.cash_rltd_wdrw_amt,
        lvl1.max_cash_dr_txn_amt,
        lvl1.cash_dr_txn_cnt,
        lvl1.cash_dr_txn_tot_amt,
        lvl1.max_cash_cr_txn_amt,
        lvl1.cash_cr_txn_cnt,
        lvl1.cash_cr_txn_tot_amt,
        lvl1.cash_dep_per_day_gt_30000_fl,
        lvl1.rec_cntpty_amt,
        lvl1.unrec_cntpty_cr_amt,
        lvl1.unrec_ratio, 
        lvl1.cash_dep_in_rng_amt,
        lvl1.cash_dep_in_rng_cnt, 
        lvl1.cash_dep_in_rng_fl,
        lvl1.immdt_wdrw_amt,
        lvl1.immdt_wdrw_amt_list,
        lvl1.immdt_wdrw_cnt, 
        lvl1.immdt_wdrw_fl,

        CASE
            WHEN prev_mo_cnt > 0
            THEN prev_cr_amt_sum / prev_mo_cnt
            ELSE NULL
        END AS avg_dep_prev_mo, 

        lvl1.mo_tt_cr_amt,
        lvl1.frgn_tt_cr_kywd_list,

        --DISCREPANCY EDIT
        CASE
            WHEN mo_tt_cr_amt > 0
            AND (
                    (prev_1_monthly_tt_cr > 0 AND mo_tt_cr_amt >= 1.5 * prev_1_monthly_tt_cr)
                 OR (prev_2_monthly_tt_cr > 0 AND mo_tt_cr_amt >= 1.5 * prev_2_monthly_tt_cr)
                 OR (prev_3_monthly_tt_cr > 0 AND mo_tt_cr_amt >= 1.5 * prev_3_monthly_tt_cr)
                 )
            THEN 1
            ELSE 0
        END AS frgn_tt_cr_spike_fl,

        -- CASE
            -- WHEN mo_tt_cr_amt >= 1.5 * prev_1_monthly_tt_cr
              -- OR mo_tt_cr_amt >= 1.5 * prev_2_monthly_tt_cr
              -- OR mo_tt_cr_amt >= 1.5 * prev_3_monthly_tt_cr
            -- THEN 1
            -- ELSE 0
        -- END AS frgn_tt_cr_spike_fl,

        lvl1.mo_tt_dr_amt,
        lvl1.frgn_tt_dr_kywd_list,

        -- CASE
            -- WHEN mo_tt_dr_amt >= 1.5 * prev_1_monthly_tt_dr
              -- OR mo_tt_dr_amt >= 1.5 * prev_2_monthly_tt_dr
              -- OR mo_tt_dr_amt >= 1.5 * prev_3_monthly_tt_dr
            -- THEN 1
            -- ELSE 0
        -- END AS frgn_tt_dr_spike_fl,

        --DISCREPANCY EDIT
        CASE
            WHEN mo_tt_dr_amt > 0
            AND (
                    (prev_1_monthly_tt_dr > 0 AND mo_tt_dr_amt >= 1.5 * prev_1_monthly_tt_dr)
                 OR (prev_2_monthly_tt_dr > 0 AND mo_tt_dr_amt >= 1.5 * prev_2_monthly_tt_dr)
                 OR (prev_3_monthly_tt_dr > 0 AND mo_tt_dr_amt >= 1.5 * prev_3_monthly_tt_dr)
                 )
            THEN 1
            ELSE 0
        END AS frgn_tt_dr_spike_fl,

        lvl1.high_days_small_dep_cnt,
        lvl1.days_small_dep_thrsh_excdd_list,
        lvl1.monthly_dep_10k_ind,

        LAG(lvl1.monthly_dep_10k_ind) OVER (
            PARTITION BY acct_num
            ORDER BY rview_mo
        ) AS prev_monthly_dep_10k_ind, --move to outer layer, additional column needed for BR19, but no need expose to select

        lvl1.ewlt_cr_amt,
        lvl1.ewlt_cr_cnt,
        lvl1.abnml_ewlt_inflw_fl,
        lvl1.ewlt_dr_amt,
        lvl1.ewlt_dr_cnt,
        lvl1.abnml_ewlt_outflw_fl,
        --lvl1.is_drmt_acct,
        lvl1.tot_mo_active_cr_cnt,
        lvl1.tot_mo_active_dr_cnt,
        lvl1.tot_mo_salr_cr_cnt,
        lvl1.tot_mo_rcur_dr_cnt,
        lvl1.mo_allowed_cr_ind,
        lvl1.mo_allowed_dr_ind,
        lvl1.chq_cr_amt,
        lvl1.chq_cr_cnt,
        lvl1.chq_dr_amt,
        lvl1.chq_dr_cnt,
        --lvl1.credit_limit,
        --lvl1.acct_age_days,
        lvl1.max_acct_mo_dr_amt,
        lvl1.max_acct_mo_cr_amt,
        lvl1.mo_dr_non_bank_amt,
        lvl1.mo_cr_non_bank_amt,
        lvl1.sens_gmbl_man_ind,
        --lvl1.is_sensitive_gambling_manual_cnt,
        lvl1.sens_mony_lend_ind,
        --lvl1.is_sensitive_money_lending_cnt,
        lvl1.sens_tf_ind,
        --lvl1.is_sensitive_tf_cnt,
        lvl1.casa_acct_ind
        --lvl1.is_fd_acct
    FROM
    (
        SELECT
            mth.cal_dt,
            mth.gcif,
            mth.ucif,
            mth.wrkf_id,
            mth.cust_id,
            mth.rview_prd,
            mth.mo_sal,
            mth.anl_sal,
            mth.acct_id,
            mth.acct_num,
            base.prod_hldng_type,
            mth.rview_mo,
            mth.stdnt_ind,
            mth.housemaker_ind,
            mth.unemployed_ind,
            mth.stdnt_ovr_26_age_ind,
            mth.busn_occp_ind,
            mth.whitelst_salr_ind,    
            mth.mo_sal_blw_20k_ind,
            mth.chief_exec_ind,
            mth.prft_mrgn,
            mth.incm_recency_ind,
            base.bank_init_key_ind,
            base.bank_init_man_ind,
            base.jnt_acct_ind,
            base.tot_mo_cr_amt,
            base.tot_mo_dr_amt,
            base.tot_amt,
            --base.tran_type,
            base.tot_mo_cr_cnt,
            base.tot_mo_dr_cnt,
            base.tot_txn_cnt,
            base.mo_clean_cr_amt,
            base.mo_non_statutory_cr_amt,

            --DISCREPANCY EDIT
            CASE
                WHEN COUNT(mth.rview_mo) OVER (
                        PARTITION BY mth.acct_num
                        ORDER BY mth.rview_mo
                        ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
                     ) > 0
                THEN
                    SUM(COALESCE(mo_non_statutory_cr_amt,0)) OVER (
                        PARTITION BY mth.acct_num
                        ORDER BY mth.rview_mo
                        ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
                    )
                    /
                    COUNT(mth.rview_mo) OVER (
                        PARTITION BY mth.acct_num
                        ORDER BY mth.rview_mo
                        ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
                    )
            END AS avg_non_statutory_cr_prev_3mo,

            -- SUM(mo_non_statutory_cr_amt) OVER (
                -- PARTITION BY mth.acct_num
                -- ORDER BY mth.rview_mo
                -- ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
            -- ) / 3 AS avg_non_statutory_cr_prev_3mo,

            base.clean_mo_dep_cnt,

            CASE
                WHEN coalesce(lmt.cr_lmt_utilised_globl_amt, 0) > 0
                    AND lmt.cr_lmt_utilised_globl_amt = bal.bal_outst_globl_amt
                THEN -bal.bal_outst_globl_amt
                ELSE bal.bal_outst_globl_amt
            END AS adj_me_bal,

            LAG(mth.rview_mo) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_mo, --additional column needed for BR6, but no need expose to select

            base.cash_rltd_wdrw_amt,
            base.max_cash_dr_txn_amt,
            base.cash_dr_txn_cnt,
            base.cash_dr_txn_tot_amt,
            base.max_cash_cr_txn_amt,
            base.cash_cr_txn_cnt,
            base.cash_cr_txn_tot_amt,
            base.cash_dep_per_day_gt_30000_fl,
            base.rec_cntpty_amt,
            base.unrec_cntpty_cr_amt,

            CASE
                WHEN base.tot_mo_cr_amt > 0
                THEN base.unrec_cntpty_cr_amt / base.tot_mo_cr_amt
                ELSE NULL
            END AS unrec_ratio,

            base.cash_dep_in_rng_amt,
            base.cash_dep_in_rng_cnt,

            CASE
                WHEN base.cash_dep_in_rng_cnt > 2
                THEN 1
                ELSE 0
            END AS cash_dep_in_rng_fl,

            base.immdt_wdrw_amt,
            base.immdt_wdrw_amt_list,
            base.immdt_wdrw_cnt,

            CASE
                WHEN base.immdt_wdrw_cnt > 3
                THEN 1
                ELSE 0
            END AS immdt_wdrw_fl,

            SUM(base.tot_mo_cr_amt) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
                ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
            ) AS prev_cr_amt_sum, --additional column needed for BR14, but no need expose to select

            COUNT(*) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
                ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
            ) AS prev_mo_cnt, --additional column needed for BR14, but no need expose to select

            base.mo_tt_cr_amt,
            base.frgn_tt_cr_kywd_list,

            LAG(base.mo_tt_cr_amt, 1) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_1_monthly_tt_cr, --additional column needed for BR15, but no need expose to select

            LAG(base.mo_tt_cr_amt, 2) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_2_monthly_tt_cr, --additional column needed for BR15, but no need expose to select

            LAG(base.mo_tt_cr_amt, 3) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_3_monthly_tt_cr, --additional column needed for BR15, but no need expose to select

            base.mo_tt_dr_amt,
            base.frgn_tt_dr_kywd_list,

            LAG(base.mo_tt_dr_amt, 1) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_1_monthly_tt_dr, --additional column needed for BR16, but no need expose to select

            LAG(base.mo_tt_dr_amt, 2) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_2_monthly_tt_dr, --additional column needed for BR16, but no need expose to select

            LAG(base.mo_tt_dr_amt, 3) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_3_monthly_tt_dr, --additional column needed for BR16, but no need expose to select

            base.high_days_small_dep_cnt,
            base.days_small_dep_thrsh_excdd_list,

            CASE
                WHEN tot_mo_cr_amt > 10000
                THEN 1
                ELSE 0
            END AS monthly_dep_10k_ind, --additional column needed for BR19, but no need expose to select

            ewlt_cr_amt,
            ewlt_cr_cnt,

            CASE
                WHEN ewlt_cr_amt > 5000
                OR ewlt_cr_cnt > 30
                THEN 1
                ELSE 0
            END AS abnml_ewlt_inflw_fl,

            ewlt_dr_amt,
            ewlt_dr_cnt,

            CASE
                WHEN ewlt_dr_amt > 5000
                OR ewlt_dr_cnt > 30
                THEN 1
                ELSE 0
            END AS abnml_ewlt_outflw_fl,

            --base.is_drmt_acct,
            base.tot_mo_active_cr_cnt,
            base.tot_mo_active_dr_cnt,
            base.tot_mo_salr_cr_cnt,
            base.tot_mo_rcur_dr_cnt,
            base.mo_allowed_cr_ind,
            base.mo_allowed_dr_ind,
            base.chq_cr_amt,
            base.chq_cr_cnt,
            base.chq_dr_amt,
            base.chq_dr_cnt,
            --base.credit_limit,
            --base.acct_age_days,
            base.max_acct_mo_dr_amt,
            base.max_acct_mo_cr_amt,
            base.mo_dr_non_bank_amt,
            base.mo_cr_non_bank_amt,
            base.sens_gmbl_man_ind,
            --base.is_sensitive_gambling_manual_cnt,
            base.sens_mony_lend_ind,
            --base.is_sensitive_money_lending_cnt,
            --base.is_sensitive_tf_cnt,
            base.sens_tf_ind,
            base.casa_acct_ind
           -- base.is_fd_acct SHOULD NOT BE HERE
        FROM (
            SELECT * 
            FROM getObjectName("L","acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE acct_num IS NOT NULL
            AND acct_type = 'DEPOSIT ACCOUNT' --filter maybe can change to product_holding_type = 'CASA'
			AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) mth

        LEFT JOIN
        (
            SELECT
                txn.cal_dt,
                txn.gcif,
                txn.ucif,
                txn.wrkf_id,
                txn.cust_id,
                txn.rview_prd,
                txn.acct_id,
                txn.acct_num,
                acc.prod_hldng_type,
                txn.rview_mo,
                MAX(txn.mo_sal) AS mo_sal,
                MAX(txn.anl_sal) AS anl_sal,
                MAX(txn.stdnt_ind) AS stdnt_ind,
                MAX(txn.housemaker_ind) AS housemaker_ind,
                MAX(txn.unemployed_ind) AS unemployed_ind,
                MAX(txn.stdnt_ovr_26_age_ind) AS stdnt_ovr_26_age_ind,
                MAX(txn.busn_occp_ind) AS busn_occp_ind,
                MAX(txn.whitelst_salr_ind) AS whitelst_salr_ind,    
                MAX(txn.mo_sal_blw_20k_ind) AS mo_sal_blw_20k_ind,
                MAX(txn.chief_exec_ind) AS chief_exec_ind,
                MAX(txn.prft_mrgn) AS prft_mrgn,
                MAX(txn.incm_recency_ind) AS incm_recency_ind,
                MAX(txn.bank_init_key_ind) AS bank_init_key_ind,
                --MAX(txn.bank_init_man_ind) AS bank_init_man_ind,
                --DISCREPANCY EDIT
                MIN(txn.bank_init_man_ind) AS bank_init_man_ind, --kelly testing, if not work pls revert back to the above one
               MAX(acc.jnt_acct_ind) AS jnt_acct_ind,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS tot_mo_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS tot_mo_dr_amt,

                SUM(txn.amt) AS tot_amt,

                --tran_type, --logic is account_type? kiv

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_dr_cnt,

                COUNT(*) AS tot_txn_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C' 
                        AND txn.statutory_pay_desc_ind = 0
                        AND txn.amanah_saham_ind = 0
                        AND txn.qr_cash_ind = 0    
                        AND txn.cashback_ind = 0
                        AND txn.preauth_ind = 0
                        AND txn.txn_expt_ind = 0
                        THEN txn.amt
                        ELSE 0 
                    END
                ) AS mo_clean_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.statutory_pay_desc_ind = 0
                        AND txn.amanah_saham_ind = 0
                        THEN txn.amt
                        ELSE 0
                    END
                )AS mo_non_statutory_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cashback_ind = 0
                        AND txn.preauth_ind = 0
                        AND txn.qr_cash_ind = 0
                        AND txn.prft_ind = 0
                        AND txn.int_ind = 0
                        AND txn.dvd_ind = 0
                        AND txn.amanah_saham_ind = 0
                        AND txn.bank_init_man_ind = 0
                        THEN 1
                        ELSE 0
                    END
                )AS clean_mo_dep_cnt,

                SUM(
                    CASE
                        WHEN txn.bank_init_key_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS bank_initiated_key_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_rltd_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_rltd_wdrw_amt,

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_wdrw_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS max_cash_dr_txn_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_wdrw_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS cash_dr_txn_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_wdrw_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_dr_txn_tot_amt,

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS max_cash_cr_txn_amt, --change logic in mapping

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS cash_cr_txn_cnt, --change logic in mapping

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_cr_txn_tot_amt, --change logic in mapping

                MAX(txn_mtrc.cash_dep_per_day_gt_30000_ind) AS cash_dep_per_day_gt_30000_fl,

                SUM(
                    CASE
                        WHEN txn.statutory_pay_cntpty_ind = 1
                        OR txn.emplr_mtch_ind = 1
                        OR txn.preauth_ind = 1
                        OR txn.qr_cash_ind = 1
                        OR txn.rntal_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                )AS rec_cntpty_amt, --not use, kiv

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.statutory_pay_cntpty_ind = 0
                        AND txn.emplr_mtch_ind = 0
                        AND txn.preauth_ind = 0
                        AND txn.qr_cash_ind = 0
                        AND txn.rntal_ind = 0
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS unrec_cntpty_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_in_rng_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_dep_in_rng_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_in_rng_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS cash_dep_in_rng_cnt, 

                SUM(
                    CASE
                        WHEN txn.immdt_wdrw_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS immdt_wdrw_amt,

                CONCAT_WS(
                    ', RM',
                    COLLECT_LIST(
                        CASE
                            WHEN txn.immdt_wdrw_ind = 1
                            THEN CAST(CAST(ROUND(txn.amt, 2) AS DECIMAL(18,2))AS STRING)
                        END
                    )
                ) AS immdt_wdrw_amt_list,

                SUM(
                    CASE
                        WHEN txn.immdt_wdrw_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS immdt_wdrw_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.frgn_txn_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS mo_tt_cr_amt,

                CONCAT_WS(
                    ',',
                    COLLECT_SET(
                        CASE
                            WHEN txn.dr_cr_ind = 'C'
                                 AND txn.frgn_txn_ind = 1
                            THEN txn.frgn_kywd
                        END
                    )
                ) AS frgn_tt_cr_kywd_list,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.frgn_txn_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS mo_tt_dr_amt,

                CONCAT_WS(
                    ',',
                    COLLECT_SET(
                        CASE
                            WHEN txn.dr_cr_ind = 'D'
                                 AND txn.frgn_txn_ind = 1
                            THEN txn.frgn_kywd
                        END
                    )
                ) AS frgn_tt_dr_kywd_list,

                -- SUM(
                    -- CASE
                        -- WHEN txn_mtrc.day_gt_10_dep_ind = 1
                        -- THEN 1
                        -- ELSE 0
                    -- END
                -- ) AS high_days_small_dep_cnt,

                --DISCREPANCY EDIT
                COUNT(
                    DISTINCT CASE
                        WHEN txn_mtrc.day_gt_10_dep_ind = 1
                        THEN txn_mtrc.txn_dt
                    END
                ) AS high_days_small_dep_cnt,

                CONCAT_WS(
                    ',',
                    COLLECT_SET(
                        CASE
                            WHEN txn_mtrc.day_gt_10_dep_ind = 1
                            THEN CAST(txn_mtrc.txn_dt AS STRING)
                        END
                    )
                ) AS days_small_dep_thrsh_excdd_list,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.ewlt_amt_txn_ind = 1 
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS ewlt_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.ewlt_cnt_txn_ind = 1
                    THEN 1
                    ELSE 0
                    END
                ) AS ewlt_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.ewlt_amt_txn_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS ewlt_dr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.ewlt_cnt_txn_ind = 1
                    THEN 1
                    ELSE 0
                    END
                ) AS ewlt_dr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                         AND txn.bank_init_key_ind = 0
                         --AND txn.bank_init_man_ind = 0  -- idk if using this or not
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_active_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                         AND txn.bank_init_key_ind = 0
                         --AND txn.bank_init_man_ind = 0  -- idk if using this or not
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_active_dr_cnt,

                --MIN(
                    --CASE
                        --WHEN txn.bank_init_man_ind = 1
                          --OR txn.bank_init_key_ind = 1
                        --THEN 1
                        --ELSE 0
                    --END
                --) AS is_drmt_acct, --if acct consists of only bank initiated activities (changed from acct_bank_initiated_only_ind)

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                            AND txn.sal_whitelst_ind = 1 
                        THEN 1
                        ELSE 0
                    END
                )AS tot_mo_salr_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                            AND txn.util_dr_ind = 1 
                        THEN 1
                        ELSE 0
                    END
                )AS tot_mo_rcur_dr_cnt,

                --SUM(
                    --CASE
                        --WHEN txn.prty_clas = 'RELATED_PARTY'
                        --THEN 1
                        --ELSE 0
                    --END
                --)AS rltd_prty_txn_cnt,  -- need or not?

                --SUM(
                    --CASE
                        --WHEN txn.prty_clas = 'EXTERNAL_PARTY'
                        --THEN 1
                        --ELSE 0
                    --END
                --)AS extr_prty_txn_cnt,

                MIN(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN txn.allowed_cr_ind
                    END
                ) AS mo_allowed_cr_ind,

                MIN(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN txn.allowed_dr_ind
                    END
                ) AS mo_allowed_dr_ind,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.chq_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS chq_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.chq_ind = 1
                        THEN 1
                        ELSE 0
                    END
                )AS chq_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.chq_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS chq_dr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.chq_ind = 1
                        THEN 1
                        ELSE 0
                    END
                )AS chq_dr_cnt,

                --MAX(lmt.cr_lmt_utilised_globl_amt) AS credit_limit, --require max as the lmt would be the same for each transaction row
                --dly_bal.bal_outst_amt AS curr_bal, --not having dly_acct_bal anymore tho?

                --account_age_days,
                --DATEDIFF(acct.aa_aprvd_dt, acct.acct_opnd_dt) AS account_age_days, --kiv

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN txn.amt
                        ELSE NULL
                    END
                ) AS max_acct_mo_dr_amt,

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN txn.amt
                        ELSE NULL
                    END
                ) AS max_acct_mo_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.bank_init_key_ind = 0
                        THEN txn.amt
                        ELSE 0
                    END
                )AS mo_dr_non_bank_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.bank_init_key_ind = 0
                        THEN txn.amt
                        ELSE 0
                    END
                )AS mo_cr_non_bank_amt,

                MAX(txn.sens_gmbl_man_ind) AS sens_gmbl_man_ind,
                --SUM(COALESCE(txn.is_sensitive_gambling_manual_ind, 0)) AS is_sensitive_gambling_manual_cnt,

                MAX(txn.sens_mony_lend_ind) AS sens_mony_lend_ind,
                --SUM(COALESCE(txn.is_sensitive_money_lending_ind, 0)) AS is_sensitive_money_lending_cnt,

                MAX(txn.sens_tf_ind) AS sens_tf_ind,
                --SUM(COALESCE(txn.is_sensitive_tf_ind, 0)) AS is_sensitive_tf_cnt,

                CASE
                    WHEN SUBSTR(txn.acct_num, 1, 1) IN ('0', '1', '5')
                         AND LENGTH(TRIM(txn.acct_num)) = 12
                    THEN 1
                    ELSE 0
                END AS casa_acct_ind

               -- CASE 
                 --   WHEN SUBSTR(txn.acct_num,1,1)='2'
                 --   THEN 1 
                  --  ELSE 0 
             --   END AS is_fd_acct
            FROM (
                SELECT *
                FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            )txn

            LEFT JOIN(
				SELECT
					`acct_num`,
					`jnt_acct_ind`,
					`prod_hldng_type`
				FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) acc
            on txn.acct_num = acc.acct_num


            LEFT JOIN (
                SELECT
                    txn_dt,
                    acct_num,
                    cash_dep_per_day_gt_30000_ind,
                    day_gt_10_dep_ind,
                    year,
                    month,
                    day
                FROM getObjectName("L","dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) txn_mtrc
            ON txn.acct_num = txn_mtrc.acct_num
            AND txn.txn_dt = txn_mtrc.txn_dt
            AND txn.year = txn_mtrc.year
            AND txn.month = txn_mtrc.month
            AND txn.day = txn_mtrc.day

            GROUP BY
                txn.cal_dt,
                txn.gcif,
                txn.ucif,
                txn.wrkf_id,
                txn.cust_id,
                txn.rview_prd,
                txn.acct_id,
                txn.acct_num,
				acc.prod_hldng_type,
                txn.rview_mo
        ) base
        ON mth.acct_num = base.acct_num
        AND mth.rview_mo = base.rview_mo

        LEFT JOIN (
            SELECT
                acct_id,
                me_dt,
                bal_outst_globl_amt,
                year,
                month,
                day
            FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE 
			(
				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
					AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
					AND (
						month
							> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
							AND day
								>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
						)
					)

					AND (
						month
							< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
							AND day
								<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
						)
					)
				)

				OR

				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
						< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
					AND (
						(
							year
								= '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND (
								month
									> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
									AND day
										>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
								)
							)
						)

						OR

						(
							year
								> '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND year
								< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
						)

						OR

						(
							year
								= '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
							AND (
								month
									< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
									AND day
										<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
								)
							)
						)
					)
				)
			)
        ) bal
        ON mth.acct_id = bal.acct_id
        AND mth.txn_yr = bal.year
        AND mth.txn_mo = bal.month --joining on month partition as need outstanding balance for each month

        LEFT JOIN (
            SELECT
                acct_id,
                cal_dt,
                cr_lmt_utilised_globl_amt,
                year,
                month,
                day
            FROM getObjectName("L","cdd_mo_acct_lmt","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE
			(
				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
					AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
					AND (
						month
							> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
							AND day
								>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
						)
					)

					AND (
						month
							< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
							AND day
								<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
						)
					)
				)

				OR

				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
						< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

					AND (
						(
							year
								= '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND (
								month
									> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
									AND day
										>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
								)
							)
						)

						OR

						(
							year
								> '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND year
								< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
						)

						OR

						(
							year
								= '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
							AND (
								month
									< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
									AND day
										<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
								)
							)
						)
					)
				)
			)
        ) lmt
        ON mth.acct_id = lmt.acct_id
        AND mth.txn_yr = lmt.year
        AND mth.txn_mo = lmt.month --joining on month partition as need outstanding balance for each month
    ) lvl1
) lvl2;