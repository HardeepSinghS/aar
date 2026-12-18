WITH cust_acct AS (
    SELECT
        -- CUST
        c.cal_dt,
        c.gcif,
        c.ucif,
        c.wrkf_id,
        c.cust_id,
        c.rview_prd,
        `tot_rview_mo`,
        c.prod_hldng_type AS prod_hldng,
        nm,
        dob,
        age,
        incm_rng_desc,
        occp,
        occp_sectr,
        emplr,
        `mm2h_ind`,
        `drmt_cust_ind`,
        sal_src,
        sal_mtch_by,
        ltst_txn_dt,
        tot_sal_txn_cnt,
        sal_ern_ind,
        `cust_whitelst_ind`,
    	
        -- ACCT
        acct_num,
        frm_acct_num,
        a.prod_hldng_type,
        rview_mo,
        mo_sal,
        anl_sal,
        
        -- BR
        tot_yrly_cr_amt,
    	tot_yrly_clean_cr_amt,
    	clean_yrly_dep_cnt,
    	max_yrly_cntpty_dr_cnt,
    	cntpty_dr_cnt_rank_list,
    	tot_yrly_cash_cr_amt,
    	tot_cash_rltd_wdrw_amt,
    	tot_chq_dep_amt,
    	tot_chq_wdrw_amt,
    	unrec_ratio,
    	tot_yrly_cash_dep_in_rng_amt,
    	tot_yrly_cash_dep_in_rng_cnt,
    	uniq_cntpty_cr_cnt,
    	cntpty_cr_cnt_rank_list,
    	tot_yrly_ewlt_cr_amt,
    	tot_yrly_ewlt_cr_cnt,
    	tot_yrly_ewlt_dr_amt,
    	tot_yrly_ewlt_dr_cnt,
    	incm_recency_ind,
    	whitelst_salr_ind,
    	sens_gmbl_man_ind,
    	sens_mony_lend_ind,
    	sens_tf_ind,
    	max_mo_cr_amt,
    	max_mo_dr_amt,
    	hr_ctry_ind,
    	hr_ctry_list,
    	active_acct_txn_cnt,
    	acct_txn_cnt,
    	drmt_acct_ind,
    	bank_init_man_drmt_ind,
    	tot_mo_cust_cr_cnt,
    	tot_mo_cust_dr_cnt,
    	tot_mo_cust_salr_cr_cnt,
    	tot_mo_cust_rcur_dr_cnt,
    	jnt_acct_ind,
    	fl_1_clean_cr_ratio,
    	fl_1_top_clean_dep,
    	fl_2_spike_cr_amt_list,
    	fl_2_spike_cr_ratio,
    	fl_2_spike_cr_mo_list,
    	fl_3_spike_dr_mo_list,
    	fl_5_me_jump_mo_list,
    	fl_6_high_me_bal_vs_incm_mo,
    	fl_6_me_bal_vs_incm_ratio,
    	fl_6_high_me_bal_vs_incm_prev_mo,
    	fl_7_cash_vs_sal_ratio,
    	fl_8_cash_wdrw_vs_dep_ratio,
    	fl_9_chq_vs_sal_ratio,
    	fl_10_chq_wdrw_vs_dep_ratio,
    	fl_12_cash_dep_cnt_list,
    	fl_12_cash_dep_mo_list,
    	fl_13_immdt_wdrw_amt_list,
    	fl_13_immdt_wdrw_mo_list,
    	fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    	fl_15_frgn_tt_cr_mo_list,
    	fl_15_frgn_tt_cr_kywd_list,
    	fl_16_frgn_tt_dr_mo_list,
    	fl_16_frgn_tt_dr_kywd_list,
    	fl_18_high_days_small_dep_cnt,
    	fl_18_high_days_small_dep_list,
    	fl_21_abnml_ewlt_inflw_mo_list,
    	fl_22_abnml_ewlt_outflw_mo_list,
    
    	-- BR
    	fl_busn_rule_acct_1_yes,
    	fl_busn_rule_acct_1_no,
    	fl_busn_rule_acct_2_yes,
    	fl_busn_rule_acct_2_no,
    	fl_busn_rule_acct_3_yes,
    	fl_busn_rule_acct_3_no,
    	fl_busn_rule_acct_4_yes,
    	fl_busn_rule_acct_4_no,
    	fl_busn_rule_acct_4a_yes,
    	fl_busn_rule_acct_4b_yes,
    	fl_busn_rule_acct_4c_yes,
    	fl_busn_rule_acct_4d_yes,
    	fl_busn_rule_acct_4e_yes,
    	fl_busn_rule_acct_4f_yes,
    	fl_busn_rule_acct_5_yes,
    	fl_busn_rule_acct_5_no,
    	fl_busn_rule_acct_6_yes,
    	fl_busn_rule_acct_6_no,
    	fl_busn_rule_acct_7_yes,
    	fl_busn_rule_acct_7_no,
    	fl_busn_rule_acct_8_yes,
    	fl_busn_rule_acct_8_no,
    	fl_busn_rule_acct_9_yes,
    	fl_busn_rule_acct_9_no,
    	fl_busn_rule_acct_10_yes,
    	fl_busn_rule_acct_10_no,
    	fl_busn_rule_acct_11_yes,
    	fl_busn_rule_acct_11_no,
    	fl_busn_rule_acct_12_yes,
    	fl_busn_rule_acct_12_no,
    	fl_busn_rule_acct_13_yes,
    	fl_busn_rule_acct_13_no,
    	fl_busn_rule_acct_14_yes,
    	fl_busn_rule_acct_14_no,
    	fl_busn_rule_acct_15_yes,
    	fl_busn_rule_acct_15_no,
    	fl_busn_rule_acct_16_yes,
    	fl_busn_rule_acct_16_no,
    	fl_busn_rule_acct_17_yes,
    	fl_busn_rule_acct_17_no,
    	fl_busn_rule_acct_18_yes,
    	fl_busn_rule_acct_18_no,
    	fl_busn_rule_acct_19_yes,
    	fl_busn_rule_acct_19_no,
    	fl_busn_rule_acct_20_yes,
    	fl_busn_rule_acct_20_no,
    	fl_busn_rule_acct_21_yes,
    	fl_busn_rule_acct_21_no,
    	fl_busn_rule_acct_22_yes,
    	fl_busn_rule_acct_22_no,
    	
    	--WL
    	fl_whitelst_1_low_rsk_cust,
    	fl_whitelst_2_bnk_init_txn,
    	fl_whitelst_3_min_actv,
    	fl_whitelst_4_rcur_util,
    	fl_whitelst_5_jnt_acct,
    
    	-- OOS
    	fl_oos_suspc_cc_yes,
    	fl_oos_suspc_cc_no,
    	fl_oos_fd_yes,
    	fl_oos_fd_no,
    	fl_oos_suspc_ln_yes,
    	fl_oos_suspc_ln_no,
    	fl_oos_suspc_hp_yes,
    	fl_oos_suspc_hp_no,
    	fl_oos_cr_lmt_amt,
    	fl_oos_curr_bal_amt,
    	fl_oos_pct_bal_chg
    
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
    		tot_yrly_cr_amt,
    		tot_yrly_clean_cr_amt,
    		clean_yrly_dep_cnt,
    		max_yrly_cntpty_dr_cnt,
    		cntpty_dr_cnt_rank_list,
    		tot_yrly_cash_cr_amt,
    		tot_cash_rltd_wdrw_amt,
    		tot_chq_dep_amt,
    		tot_chq_wdrw_amt,
    		unrec_ratio,
    		tot_yrly_cash_dep_in_rng_amt,
    		tot_yrly_cash_dep_in_rng_cnt,
    		uniq_cntpty_cr_cnt,
    		cntpty_cr_cnt_rank_list,
    		tot_yrly_ewlt_cr_amt,
    		tot_yrly_ewlt_cr_cnt,
    		tot_yrly_ewlt_dr_amt,
    		tot_yrly_ewlt_dr_cnt,
    		incm_recency_ind,
    		whitelst_salr_ind,
    		sens_gmbl_man_ind,
    		sens_mony_lend_ind,
    		sens_tf_ind,
    		max_mo_cr_amt,
    		max_mo_dr_amt,
    		hr_ctry_ind,
    		hr_ctry_list,
    		active_acct_txn_cnt,
    		acct_txn_cnt,
    		drmt_acct_ind,
    		bank_init_man_drmt_ind,
    		tot_mo_cust_cr_cnt,
    		tot_mo_cust_dr_cnt,
    		tot_mo_cust_salr_cr_cnt,
    		tot_mo_cust_rcur_dr_cnt,
    		jnt_acct_ind,
    		tot_rview_mo,
    		fl_1_clean_cr_ratio,
    		fl_1_top_clean_dep,
    		fl_2_spike_cr_amt_list,
    		fl_2_spike_cr_ratio,
    		fl_2_spike_cr_mo_list,
    		fl_3_spike_dr_mo_list,
    		fl_5_me_jump_mo_list,
    		fl_6_high_me_bal_vs_incm_mo,
    		fl_6_me_bal_vs_incm_ratio,
    		fl_6_high_me_bal_vs_incm_prev_mo,
    		fl_7_cash_vs_sal_ratio,
    		fl_8_cash_wdrw_vs_dep_ratio,
    		fl_9_chq_vs_sal_ratio,
    		fl_10_chq_wdrw_vs_dep_ratio,
    		fl_12_cash_dep_cnt_list,
    		fl_12_cash_dep_mo_list,
    		fl_13_immdt_wdrw_amt_list,
    		fl_13_immdt_wdrw_mo_list,
    		fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    		fl_15_frgn_tt_cr_mo_list,
    		fl_15_frgn_tt_cr_kywd_list,
    		fl_16_frgn_tt_dr_mo_list,
    		fl_16_frgn_tt_dr_kywd_list,
    		fl_18_high_days_small_dep_cnt,
    		fl_18_high_days_small_dep_list,
    		fl_21_abnml_ewlt_inflw_mo_list,
    		fl_22_abnml_ewlt_outflw_mo_list,
    		fl_busn_rule_acct_1_yes,
    		fl_busn_rule_acct_1_no,
    		fl_busn_rule_acct_2_yes,
    		fl_busn_rule_acct_2_no,
    		fl_busn_rule_acct_3_yes,
    		fl_busn_rule_acct_3_no,
    		fl_busn_rule_acct_4_yes,
    		fl_busn_rule_acct_4_no,
    		fl_busn_rule_acct_4a_yes,
    		fl_busn_rule_acct_4b_yes,
    		fl_busn_rule_acct_4c_yes,
    		fl_busn_rule_acct_4d_yes,
    		fl_busn_rule_acct_4e_yes,
    		fl_busn_rule_acct_4f_yes,
    		fl_busn_rule_acct_5_yes,
    		fl_busn_rule_acct_5_no,
    		fl_busn_rule_acct_6_yes,
    		fl_busn_rule_acct_6_no,
    		fl_busn_rule_acct_7_yes,
    		fl_busn_rule_acct_7_no,
    		fl_busn_rule_acct_8_yes,
    		fl_busn_rule_acct_8_no,
    		fl_busn_rule_acct_9_yes,
    		fl_busn_rule_acct_9_no,
    		fl_busn_rule_acct_10_yes,
    		fl_busn_rule_acct_10_no,
    		fl_busn_rule_acct_11_yes,
    		fl_busn_rule_acct_11_no,
    		fl_busn_rule_acct_12_yes,
    		fl_busn_rule_acct_12_no,
    		fl_busn_rule_acct_13_yes,
    		fl_busn_rule_acct_13_no,
    		fl_busn_rule_acct_14_yes,
    		fl_busn_rule_acct_14_no,
    		fl_busn_rule_acct_15_yes,
    		fl_busn_rule_acct_15_no,
    		fl_busn_rule_acct_16_yes,
    		fl_busn_rule_acct_16_no,
    		fl_busn_rule_acct_17_yes,
    		fl_busn_rule_acct_17_no,
    		fl_busn_rule_acct_18_yes,
    		fl_busn_rule_acct_18_no,
    		fl_busn_rule_acct_19_yes,
    		fl_busn_rule_acct_19_no,
    		fl_busn_rule_acct_20_yes,
    		fl_busn_rule_acct_20_no,
    		fl_busn_rule_acct_21_yes,
    		fl_busn_rule_acct_21_no,
    		fl_busn_rule_acct_22_yes,
    		fl_busn_rule_acct_22_no,
    
    		fl_oos_suspc_cc_yes,
    		fl_oos_suspc_cc_no,
    		fl_oos_fd_yes,
    		fl_oos_fd_no,
    		fl_oos_suspc_ln_yes,
    		fl_oos_suspc_ln_no,
    		fl_oos_suspc_hp_yes,
    		fl_oos_suspc_hp_no,
    		fl_oos_cr_lmt_amt,
    		fl_oos_curr_bal_amt,
    		fl_oos_pct_bal_chg
        FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        AND `rview_mo` = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}-{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
    ) a
    INNER JOIN
    (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            rview_prd,
            prod_hldng_type,
            nm,
            dob,
            age,
            incm_rng_desc,
            occp,
            occp_sectr,
            emplr,
            `mm2h_ind`,
            drmt_cust_ind,
            `cust_whitelst_ind`,
            sal_src,
            sal_mtch_by,
            ltst_txn_dt,
            tot_sal_txn_cnt,
            sal_ern_ind,
            fl_whitelst_1_low_rsk_cust,
    		fl_whitelst_2_bnk_init_txn,
    		fl_whitelst_3_min_actv,
    		fl_whitelst_4_rcur_util,
    		fl_whitelst_5_jnt_acct
        FROM getObjectName("L","cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) c
    ON a.gcif = c.gcif
),
wrtup AS (
    SELECT
        id,
        `cat`,
        `grnlt`,
        param_no,
        `param_nm`,
        fl,
        sub_fl,
        `br_strong_prdct`,
        `trigr_col`,
        `trigr_val`,
        `sts`,
        `scrp`,
        `dec_place`,
        `fl_wrtup`,
        gos,
        `oos_cncld`
    FROM getObjectName("L","s943015_aar_ref_writeup","BDC_Hive.my_eprd_tb_stg","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),
gen_rl AS (
    SELECT
    	generated_rule.gcif,
        MAX(generated_rule.ucif) AS ucif,
    	MAX(generated_rule.`wrkf_id`) AS `wrkf_id`,
        MAX(generated_rule.`nm`) AS nm,
        MAX(generated_rule.`dob`) AS `dob`,
        MAX(generated_rule.`age`) AS `age`,
        MAX(generated_rule.`incm_rng_desc`) AS `incm_rng_desc`,
        MAX(generated_rule.`occp`) AS `occp`,
        MAX(generated_rule.`occp_sectr`) AS `occp_sectr`,
        MAX(generated_rule.`emplr`) AS `emplr`,
        MAX(generated_rule.`mm2h_ind`) AS `mm2h`,
        MAX(generated_rule.`drmt_cust_ind`) AS `is_drmt_cust`,
        MAX(generated_rule.`cust_whitelst_ind`) AS `is_cust_wl`,
    	MAX(generated_rule.`prod_hldng`) AS `prod_hldng`,
    	MAX(generated_rule.`drmt_acct_ind`) AS is_drmt_acct,
    	generated_rule.acct_num,
    	MAX(generated_rule.`frm_acct_num`) AS formatted_acct_num,
        MAX(generated_rule.`prod_hldng_type`) AS `prod_hldng_type`,
    	MAX(generated_rule.sal_mtch_by) AS sal_mtch_by,
    	MAX(generated_rule.sal_src) AS sal_src,
    	MAX(generated_rule.sal_ern_ind) AS sal_ern_ind,
        MAX(generated_rule.`rview_mo`) AS `rview_mo`,
    	MAX(generated_rule.rview_prd) AS rview_prd, 
        MAX(generated_rule.`tot_rview_mo`) AS `tot_rview_mo`,
    	MAX(generated_rule.`tot_sal_txn_cnt`) AS tot_sal_tran_cnt,
    	MAX(generated_rule.`ltst_txn_dt`) AS ltst_tran_dt,
    	generated_rule.`cat`,
    	generated_rule.`sts`,
    	generated_rule.flag,
    	generated_rule.sub_flag,
    	generated_rule.flag_writeup,
        generated_rule.`br_strong_prdct`,
    	generated_rule.gos,
    	generated_rule.`oos_cncld`,
    
    	MIN(generated_rule.id) AS piece_sort_id,
    
    	CASE
    		WHEN generated_rule.`cat` = 'WL'
    			 AND generated_rule.`sts` = 'flagged'
    			THEN '[WHITELIST]'
    
    		WHEN generated_rule.`cat` = 'DM'
    			THEN ''
    
    		WHEN generated_rule.`sts` = 'flagged'
    			THEN '[RED FLAG]'
    
    		WHEN generated_rule.`sts` = 'neutral'
    			THEN '[NORMAL]'
    
    		ELSE '[NORMAL]'
    	END AS comment_tag,
    
    	CASE
    		WHEN generated_rule.`cat` = 'WL'
    			 AND generated_rule.`sts` = 'flagged'
    			THEN 1
    		
    		WHEN generated_rule.`cat` = 'DM'
    			THEN 2
    
    		WHEN generated_rule.`sts` = 'flagged'
    			THEN 3
    
    		WHEN generated_rule.`sts` = 'neutral'
    			THEN 4
    
    		ELSE 9
    	END AS tag_priority,
    
    	CASE
    		WHEN generated_rule.`cat` = 'OOS'
    			THEN CONCAT
    			(
    				'(',
    				MAX(generated_rule.`prod_hldng_type`),
    				'): ',
    				REGEXP_REPLACE
    				(
    					CONCAT_WS
    					(
    						' ',
    						SORT_ARRAY
    						(
    							COLLECT_LIST
    							(
    								CONCAT
    								(
    									LPAD(CAST(generated_rule.id AS STRING), 5, '0'),
    									'#@#',
    									generated_rule.generated_script
    								)
    							)
    						)
    					),
    					'(^| )[0-9]{{5}}#@#',
    					'$1'
    				)
    			)
    
    		ELSE REGEXP_REPLACE
    		(
    			CONCAT_WS
    			(
    				' ',
    				SORT_ARRAY
    				(
    					COLLECT_LIST
    					(
    						CONCAT
    						(
    							LPAD(CAST(generated_rule.id AS STRING), 5, '0'),
    							'#@#',
    							generated_rule.generated_script
    						)
    					)
    				)
    			),
    			'(^| )[0-9]{{5}}#@#',
    			'$1'
    		)
    	END AS piece_text
    FROM
    	(
    		SELECT
                --CUST info
    			s.`gcif`,
                s.`ucif`,
                s.`nm`,
                s.`age`,
                s.`dob`,
                s.`incm_rng_desc`,
                s.`occp`,
                s.`occp_sectr`,
                s.`emplr`,
                s.`mm2h_ind`,
                s.`prod_hldng`,
                s.`drmt_cust_ind`,
                s.`cust_whitelst_ind`,
                s.`sal_mtch_by`,
                s.`sal_src`,
                s.`sal_ern_ind`,
                s.`tot_sal_txn_cnt`,
                s.`rview_mo`,
                s.`rview_prd`,
                s.`tot_rview_mo`,
                s.`ltst_txn_dt`,
            
                -- ACCT info
                --s.`cal_dt`,
                s.`wrkf_id`,
                s.`prod_hldng_type`,
                s.`drmt_acct_ind`,
                s.`acct_num`,
                s.`frm_acct_num`,
                
                -- RULE info
    			w.id,
    			w.`cat`,
    			w.`grnlt`,
    			w.param_no,
    			w.`param_nm`,
    			w.fl AS flag,
    			w.sub_fl AS sub_flag,
                w.`br_strong_prdct`,
    			w.`trigr_col`,
    			w.`trigr_val`,
    			w.`sts`,
    			w.`scrp`,
    			w.`dec_place` AS dec_places,
    			w.`fl_wrtup` AS flag_writeup,
    			w.gos,
    			w.`oos_cncld`,
    
    			CASE
    				WHEN w.param_nm IS NULL
    					 OR TRIM(w.param_nm) = ''
    					 OR w.scrp NOT LIKE '%<<%'
    					THEN w.scrp
    
    				ELSE REGEXP_REPLACE
    				(
    					w.scrp,
						CONCAT('\\<\\<', w.param_nm, '\\>\\>'),
    					CASE
    						WHEN p.param_value IS NULL
    							 OR TRIM(p.param_value) = ''
    							THEN ''
    
    						WHEN w.`dec_place` = 'AMOUNT_2DP'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.00) AS DOUBLE), 2)
    
    						WHEN w.`dec_place` = 'PERCENT_2DP'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.00) AS DOUBLE) * 100, 2)
    
    						WHEN w.`dec_place` = 'RATIO'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.00) AS DOUBLE), 2)
    
    						WHEN w.`dec_place` = 'RATIO_1DP'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.0) AS DOUBLE), 1)
    
    						ELSE CAST(p.param_value AS STRING)
    					END
    				)
    			END AS generated_script
    		--FROM `dataiku_db`.`aar_individual_account_fs` s
            FROM 
            (
                SELECT
                    --CUST info
                    a.`gcif`,
                    a.`ucif`,
                    a.`nm`,
                    a.`age`,
                    a.`dob`,
                    a.`incm_rng_desc`,
                    a.`occp`,
                    a.`occp_sectr`,
                    a.`emplr`,
                    a.`mm2h_ind`,
                    a.`prod_hldng`,
                    a.drmt_cust_ind,
                    a.`cust_whitelst_ind`,
                    a.`sal_mtch_by`,
                    a.`sal_src`,
                    a.`sal_ern_ind`,
                    a.`tot_sal_txn_cnt`,
                    a.`rview_mo`,
                    a.`rview_prd`,
                    a.`tot_rview_mo`,
                    a.`ltst_txn_dt`,
    
                    -- ACCT info
                    --a.`cal_dt`,
                    a.`wrkf_id`,
                    a.`prod_hldng_type`,
                    a.drmt_acct_ind,
                    a.`acct_num`,
                    a.`frm_acct_num`
                
                FROM cust_acct a    
            ) s
    
    		INNER JOIN
    		(
    			SELECT
    				t_base.gcif,
    				t_base.acct_num,
    				t_base.frm_acct_num,
    				t.trigger_col_name,
    				t.trigger_col_value
                FROM 
                (
                    SELECT
                        a.gcif,
                        a.acct_num,
                        a.frm_acct_num,
                    
                        a.drmt_acct_ind,
                    
                        a.fl_busn_rule_acct_1_yes,
                        a.fl_busn_rule_acct_2_yes,
                        a.fl_busn_rule_acct_3_yes,
                        a.fl_busn_rule_acct_4a_yes,
                        a.fl_busn_rule_acct_4b_yes,
                        a.fl_busn_rule_acct_4c_yes,
                        a.fl_busn_rule_acct_4d_yes,
                        a.fl_busn_rule_acct_4e_yes,
                        a.fl_busn_rule_acct_4f_yes,
                        a.fl_busn_rule_acct_5_yes,
                        a.fl_busn_rule_acct_6_yes,
                        a.fl_busn_rule_acct_7_yes,
                        a.fl_busn_rule_acct_8_yes,
                        a.fl_busn_rule_acct_9_yes,
                        a.fl_busn_rule_acct_10_yes,
                        a.fl_busn_rule_acct_11_yes,
                        a.fl_busn_rule_acct_12_yes,
                        a.fl_busn_rule_acct_13_yes,
                        a.fl_busn_rule_acct_14_yes,
                        a.fl_busn_rule_acct_15_yes,
                        a.fl_busn_rule_acct_16_yes,
                        a.fl_busn_rule_acct_17_yes,
                        a.fl_busn_rule_acct_18_yes,
                        a.fl_busn_rule_acct_19_yes,
                        a.fl_busn_rule_acct_20_yes,
                        a.fl_busn_rule_acct_21_yes,
                        a.fl_busn_rule_acct_22_yes,
    
                        a.fl_busn_rule_acct_1_no,
                        a.fl_busn_rule_acct_2_no,
                        a.fl_busn_rule_acct_3_no,
                        a.fl_busn_rule_acct_4_no,
                        a.fl_busn_rule_acct_5_no,
                        a.fl_busn_rule_acct_6_no,
                        a.fl_busn_rule_acct_7_no,
                        a.fl_busn_rule_acct_8_no,
                        a.fl_busn_rule_acct_9_no,
                        a.fl_busn_rule_acct_10_no,
                        a.fl_busn_rule_acct_11_no,
                        a.fl_busn_rule_acct_12_no,
                        a.fl_busn_rule_acct_13_no,
                        a.fl_busn_rule_acct_14_no,
                        a.fl_busn_rule_acct_15_no,
                        a.fl_busn_rule_acct_16_no,
                        a.fl_busn_rule_acct_17_no,
                        a.fl_busn_rule_acct_18_no,
                        a.fl_busn_rule_acct_19_no,
                        a.fl_busn_rule_acct_20_no,
                        a.fl_busn_rule_acct_21_no,
                        a.fl_busn_rule_acct_22_no,
    
                        a.fl_whitelst_1_low_rsk_cust,
                        a.fl_whitelst_2_bnk_init_txn,
                        a.fl_whitelst_3_min_actv,
                        a.fl_whitelst_4_rcur_util,
                        a.fl_whitelst_5_jnt_acct,
    
                        a.fl_oos_suspc_hp_yes,
                        a.fl_oos_suspc_ln_yes,
                        a.fl_oos_suspc_cc_yes,
                        a.fl_oos_fd_yes,
                        a.fl_oos_suspc_hp_no,
                        a.fl_oos_suspc_ln_no,
                        a.fl_oos_suspc_cc_no,
                        a.fl_oos_fd_no
    
                    FROM cust_acct a    
                ) t_base
    
    			LATERAL VIEW STACK
    			(
    				63,
    				
    				-- dormant 
    				'drmt_acct_ind', CAST(drmt_acct_ind AS STRING),
    				
    				-- BR 
    				'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes AS STRING),
                    'fl_busn_rule_acct_2_yes', CAST(fl_busn_rule_acct_2_yes AS STRING),
                    'fl_busn_rule_acct_3_yes', CAST(fl_busn_rule_acct_3_yes AS STRING),
                    'fl_busn_rule_acct_4a_yes', CAST(fl_busn_rule_acct_4a_yes AS STRING),
                    'fl_busn_rule_acct_4b_yes', CAST(fl_busn_rule_acct_4b_yes AS STRING),
                    'fl_busn_rule_acct_4c_yes', CAST(fl_busn_rule_acct_4c_yes AS STRING),
                    'fl_busn_rule_acct_4d_yes', CAST(fl_busn_rule_acct_4d_yes AS STRING),
                    'fl_busn_rule_acct_4e_yes', CAST(fl_busn_rule_acct_4e_yes AS STRING),
                    'fl_busn_rule_acct_4f_yes', CAST(fl_busn_rule_acct_4f_yes AS STRING),
                    'fl_busn_rule_acct_5_yes', CAST(fl_busn_rule_acct_5_yes AS STRING),
                    'fl_busn_rule_acct_6_yes', CAST(fl_busn_rule_acct_6_yes AS STRING),
                    'fl_busn_rule_acct_7_yes', CAST(fl_busn_rule_acct_7_yes AS STRING),
                    'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes AS STRING),
                    'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes AS STRING),
                    'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes AS STRING),
                    'fl_busn_rule_acct_11_yes', CAST(fl_busn_rule_acct_11_yes AS STRING),
                    'fl_busn_rule_acct_12_yes', CAST(fl_busn_rule_acct_12_yes AS STRING),
                    'fl_busn_rule_acct_13_yes', CAST(fl_busn_rule_acct_13_yes AS STRING),
                    'fl_busn_rule_acct_14_yes', CAST(fl_busn_rule_acct_14_yes AS STRING),
                    'fl_busn_rule_acct_15_yes', CAST(fl_busn_rule_acct_15_yes AS STRING),
                    'fl_busn_rule_acct_16_yes', CAST(fl_busn_rule_acct_16_yes AS STRING),
                    'fl_busn_rule_acct_17_yes', CAST(fl_busn_rule_acct_17_yes AS STRING),
                    'fl_busn_rule_acct_18_yes', CAST(fl_busn_rule_acct_18_yes AS STRING),
                    'fl_busn_rule_acct_19_yes', CAST(fl_busn_rule_acct_19_yes AS STRING),
                    'fl_busn_rule_acct_20_yes', CAST(fl_busn_rule_acct_20_yes AS STRING),
                    'fl_busn_rule_acct_21_yes', CAST(fl_busn_rule_acct_21_yes AS STRING),
                    'fl_busn_rule_acct_22_yes', CAST(fl_busn_rule_acct_22_yes AS STRING),
    
    				'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no AS STRING),
                    'fl_busn_rule_acct_2_no', CAST(fl_busn_rule_acct_2_no AS STRING),
                    'fl_busn_rule_acct_3_no', CAST(fl_busn_rule_acct_3_no AS STRING),
                    'fl_busn_rule_acct_4_no', CAST(fl_busn_rule_acct_4_no AS STRING),
                    'fl_busn_rule_acct_5_no', CAST(fl_busn_rule_acct_5_no AS STRING),
                    'fl_busn_rule_acct_6_no', CAST(fl_busn_rule_acct_6_no AS STRING),
                    'fl_busn_rule_acct_7_no', CAST(fl_busn_rule_acct_7_no AS STRING),
                    'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no AS STRING),
                    'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no AS STRING),
                    'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no AS STRING),
                    'fl_busn_rule_acct_11_no', CAST(fl_busn_rule_acct_11_no AS STRING),
                    'fl_busn_rule_acct_12_no', CAST(fl_busn_rule_acct_12_no AS STRING),
                    'fl_busn_rule_acct_13_no', CAST(fl_busn_rule_acct_13_no AS STRING),
                    'fl_busn_rule_acct_14_no', CAST(fl_busn_rule_acct_14_no AS STRING),
                    'fl_busn_rule_acct_15_no', CAST(fl_busn_rule_acct_15_no AS STRING),
                    'fl_busn_rule_acct_16_no', CAST(fl_busn_rule_acct_16_no AS STRING),
                    'fl_busn_rule_acct_17_no', CAST(fl_busn_rule_acct_17_no AS STRING),
                    'fl_busn_rule_acct_18_no', CAST(fl_busn_rule_acct_18_no AS STRING),
                    'fl_busn_rule_acct_19_no', CAST(fl_busn_rule_acct_19_no AS STRING),
                    'fl_busn_rule_acct_20_no', CAST(fl_busn_rule_acct_20_no AS STRING),
                    'fl_busn_rule_acct_21_no', CAST(fl_busn_rule_acct_21_no AS STRING),
                    'fl_busn_rule_acct_22_no', CAST(fl_busn_rule_acct_22_no AS STRING),
    				
    				-- WL
    				'fl_whitelst_1_low_rsk_cust', CAST(fl_whitelst_1_low_rsk_cust AS STRING),
                    'fl_whitelst_2_bnk_init_txn', CAST(fl_whitelst_2_bnk_init_txn AS STRING),
                    'fl_whitelst_3_min_actv', CAST(fl_whitelst_3_min_actv AS STRING),
                    'fl_whitelst_4_rcur_util', CAST(fl_whitelst_4_rcur_util AS STRING),
                    'fl_whitelst_5_jnt_acct', CAST(fl_whitelst_5_jnt_acct AS STRING),
    				
    				-- OOS
    				'fl_oos_suspc_hp_yes', CAST(fl_oos_suspc_hp_yes AS STRING),
                    'fl_oos_suspc_ln_yes', CAST(fl_oos_suspc_ln_yes AS STRING),
                    'fl_oos_suspc_cc_yes', CAST(fl_oos_suspc_cc_yes AS STRING),
                    'fl_oos_fd_yes', CAST(fl_oos_fd_yes AS STRING),
                    'fl_oos_suspc_hp_no', CAST(fl_oos_suspc_hp_no AS STRING),
                    'fl_oos_suspc_ln_no', CAST(fl_oos_suspc_ln_no AS STRING),
                    'fl_oos_suspc_cc_no', CAST(fl_oos_suspc_cc_no AS STRING),
                    'fl_oos_fd_no', CAST(fl_oos_fd_no AS STRING)
    
    			) t AS trigger_col_name, trigger_col_value
    		) t
    			ON s.gcif = t.gcif
    		   AND s.acct_num = t.acct_num
    
    		INNER JOIN wrtup w
    			ON w.`trigr_col` = t.trigger_col_name
    		   AND CAST(w.`trigr_val` AS STRING) = t.trigger_col_value
    		LEFT JOIN
    		(
    			SELECT
    				p_base.gcif,
    				p_base.acct_num,
    				p_base.frm_acct_num,
    				p.param_name,
    				p.param_value
                FROM
                ( 
                    SELECT
                        a.gcif,
                        a.acct_num,
                        a.frm_acct_num,
                        a.tot_yrly_cr_amt,
                        a.tot_yrly_clean_cr_amt,
                        a.fl_1_clean_cr_ratio,
                        a.fl_1_top_clean_dep,
                        a.fl_2_spike_cr_mo_list,
                        a.fl_2_spike_cr_amt_list,
                        a.fl_2_spike_cr_ratio,
                        a.fl_3_spike_dr_mo_list,
                        a.clean_yrly_dep_cnt,
                        a.occp,
                        a.cntpty_dr_cnt_rank_list,
                        a.fl_5_me_jump_mo_list,
                        a.fl_6_high_me_bal_vs_incm_prev_mo,
                        a.fl_6_me_bal_vs_incm_ratio,
                        a.fl_6_high_me_bal_vs_incm_mo,
                        a.tot_yrly_cash_cr_amt,
                        a.fl_7_cash_vs_sal_ratio,
                        a.tot_cash_rltd_wdrw_amt,
                        a.fl_8_cash_wdrw_vs_dep_ratio,
                        a.tot_chq_dep_amt,
                        a.fl_9_chq_vs_sal_ratio,
                        a.tot_chq_wdrw_amt,
                        a.fl_10_chq_wdrw_vs_dep_ratio,
                        a.unrec_ratio,
                        a.tot_yrly_cash_dep_in_rng_cnt,
                        a.tot_yrly_cash_dep_in_rng_amt,
                        a.fl_13_immdt_wdrw_amt_list,
                        a.fl_13_immdt_wdrw_mo_list,
                        a.fl_14_wdrw_affct_me_drop_40_pct_mo_list,
                        a.fl_15_frgn_tt_cr_mo_list,
                        a.fl_15_frgn_tt_cr_kywd_list,
                        a.fl_16_frgn_tt_dr_mo_list,
                        a.fl_16_frgn_tt_dr_kywd_list,
                        a.uniq_cntpty_cr_cnt,
                        a.cntpty_cr_cnt_rank_list,
                        a.fl_18_high_days_small_dep_cnt,
                        a.fl_18_high_days_small_dep_list,
                        a.age,
                        a.fl_21_abnml_ewlt_inflw_mo_list,
                        a.tot_yrly_ewlt_cr_amt,
                        a.tot_yrly_ewlt_cr_cnt,
                        a.fl_22_abnml_ewlt_outflw_mo_list,
                        a.tot_yrly_ewlt_dr_amt,
                        a.tot_yrly_ewlt_dr_cnt,
                        a.fl_oos_pct_bal_chg,
                        a.fl_oos_cr_lmt_amt,
                        a.fl_oos_curr_bal_amt
    
                    FROM cust_acct a                    
                ) p_base
    
    			LATERAL VIEW STACK
    			(
    				47,
    				
    				-- BR1
    				'tot_yrly_clean_cr_amt', CAST(tot_yrly_clean_cr_amt AS STRING),
    				-- BR1, BR19
    				'tot_yrly_cr_amt', CAST(tot_yrly_cr_amt AS STRING),
    				'fl_1_clean_cr_ratio', CAST(fl_1_clean_cr_ratio AS STRING),
                    'fl_1_top_clean_dep', CAST(fl_1_top_clean_dep AS STRING),
    				
    				-- BR2
    				'fl_2_spike_cr_mo_list', CAST(fl_2_spike_cr_mo_list AS STRING),
                    'fl_2_spike_cr_amt_list', CAST(fl_2_spike_cr_amt_list AS STRING),
                    'fl_2_spike_cr_ratio', CAST(fl_2_spike_cr_ratio AS STRING),
    				
    				-- BR3
    				'fl_3_spike_dr_mo_list', CAST(fl_3_spike_dr_mo_list AS STRING),
    				
    				-- BR4
    				'cntpty_dr_cnt_rank_list', CAST(cntpty_dr_cnt_rank_list AS STRING),
    				'clean_yrly_dep_cnt', CAST(clean_yrly_dep_cnt AS STRING),
    				
    				-- BR4, BR17, BR19
    				'occp', CAST(occp AS STRING),
    				
    				-- BR5
    				'fl_5_me_jump_mo_list', CAST(fl_5_me_jump_mo_list AS STRING),
    				
    				-- BR6
    				'fl_6_high_me_bal_vs_incm_prev_mo', CAST(fl_6_high_me_bal_vs_incm_prev_mo AS STRING),
                    'fl_6_me_bal_vs_incm_ratio', CAST(fl_6_me_bal_vs_incm_ratio AS STRING),
                    'fl_6_high_me_bal_vs_incm_mo', CAST(fl_6_high_me_bal_vs_incm_mo AS STRING),
    				
    				-- BR7
    				'tot_yrly_cash_cr_amt', CAST(tot_yrly_cash_cr_amt AS STRING),
                    'fl_7_cash_vs_sal_ratio', CAST(fl_7_cash_vs_sal_ratio AS STRING),
    
    				-- BR8
    				'tot_cash_rltd_wdrw_amt', CAST(tot_cash_rltd_wdrw_amt AS STRING),
                    'fl_8_cash_wdrw_vs_dep_ratio', CAST(fl_8_cash_wdrw_vs_dep_ratio AS STRING),
    				
    				-- BR9
    				'tot_chq_dep_amt', CAST(tot_chq_dep_amt AS STRING),
                    'fl_9_chq_vs_sal_ratio', CAST(fl_9_chq_vs_sal_ratio AS STRING),
    				
    				-- BR10
    				'tot_chq_wdrw_amt', CAST(tot_chq_wdrw_amt AS STRING),
                    'fl_10_chq_wdrw_vs_dep_ratio', CAST(fl_10_chq_wdrw_vs_dep_ratio AS STRING),
    				
    				-- BR11
    				'unrec_ratio', CAST(unrec_ratio AS STRING),
    				
    				-- BR12
    				'tot_yrly_cash_dep_in_rng_cnt', CAST(tot_yrly_cash_dep_in_rng_cnt AS STRING),
                    'tot_yrly_cash_dep_in_rng_amt', CAST(tot_yrly_cash_dep_in_rng_amt AS STRING),
    				
    				-- BR13
    				'fl_13_immdt_wdrw_amt_list', CAST(fl_13_immdt_wdrw_amt_list AS STRING),
                    'fl_13_immdt_wdrw_mo_list', CAST(fl_13_immdt_wdrw_mo_list AS STRING),
    				
    				-- BR14
    				'fl_14_wdrw_affct_me_drop_40_pct_mo_list', CAST(fl_14_wdrw_affct_me_drop_40_pct_mo_list AS STRING),
    				
    				-- BR15
    				'fl_15_frgn_tt_cr_mo_list', CAST(fl_15_frgn_tt_cr_mo_list AS STRING),
                    'fl_15_frgn_tt_cr_kywd_list', CAST(fl_15_frgn_tt_cr_kywd_list AS STRING),
    				
    				-- BR16
    				'fl_16_frgn_tt_dr_mo_list', CAST(fl_16_frgn_tt_dr_mo_list AS STRING),
                    'fl_16_frgn_tt_dr_kywd_list', CAST(fl_16_frgn_tt_dr_kywd_list AS STRING),
    			
    				-- BR17
    				'uniq_cntpty_cr_cnt', CAST(uniq_cntpty_cr_cnt AS STRING),
                    'cntpty_cr_cnt_rank_list', CAST(cntpty_cr_cnt_rank_list AS STRING),
    				
    				-- BR18
    				'fl_18_high_days_small_dep_cnt', CAST(fl_18_high_days_small_dep_cnt AS STRING),
                    'fl_18_high_days_small_dep_list', CAST(fl_18_high_days_small_dep_list AS STRING),
    				
    				-- BR19
    				'age', CAST(age AS STRING),
    				
    				'fl_21_abnml_ewlt_inflw_mo_list', CAST(fl_21_abnml_ewlt_inflw_mo_list AS STRING),
                    'tot_yrly_ewlt_cr_amt', CAST(tot_yrly_ewlt_cr_amt AS STRING),
                    'tot_yrly_ewlt_cr_cnt', CAST(tot_yrly_ewlt_cr_cnt AS STRING),
    				
    				-- BR22
    				'fl_22_abnml_ewlt_outflw_mo_list', CAST(fl_22_abnml_ewlt_outflw_mo_list AS STRING),
                    'tot_yrly_ewlt_dr_amt', CAST(tot_yrly_ewlt_dr_amt AS STRING),
                    'tot_yrly_ewlt_dr_cnt', CAST(tot_yrly_ewlt_dr_cnt AS STRING),
    				
    				-- OOS_SUS_LOAN , OOS_SUS_HP
    				'fl_oos_pct_bal_chg', CAST(fl_oos_pct_bal_chg AS STRING),
                    'fl_oos_cr_lmt_amt', CAST(fl_oos_cr_lmt_amt AS STRING),
                    'fl_oos_curr_bal_amt', CAST(fl_oos_curr_bal_amt AS STRING)
    
    
    			) p AS param_name, param_value
    		) p
    			ON s.gcif = p.gcif
    		   AND s.acct_num = p.acct_num
    		   AND w.`param_nm` = p.param_name
    
    		WHERE w.`scrp` IS NOT NULL
    		  AND TRIM(w.`scrp`) <> ''
    		  AND w.`cat` IN ('DM', 'BR', 'WL', 'OOS')
    	) generated_rule
    GROUP BY
    	generated_rule.gcif,
    	generated_rule.acct_num,
    	generated_rule.`cat`,
    	generated_rule.`sts`,
    	generated_rule.`flag`,
    	generated_rule.`sub_flag`,
    	generated_rule.`flag_writeup`,
        generated_rule.`br_strong_prdct`,
    	generated_rule.gos,
    	generated_rule.`oos_cncld`
),
rl_pce AS (
    SELECT
        -- ============================================================
        -- CUST LEVEL DEMO
        -- ============================================================
        rule_piece.gcif,
    
        MAX(rule_piece.ucif) AS ucif,
        MAX(rule_piece.wrkf_id) AS wrkf_id,
        MAX(rule_piece.nm) AS nm,
        MAX(rule_piece.dob) AS dob,
        MAX(rule_piece.age) AS age,
        MAX(rule_piece.incm_rng_desc) AS incm_rng_desc,
        MAX(rule_piece.occp) AS occp,
        MAX(rule_piece.occp_sectr) AS occp_sectr,
        MAX(rule_piece.emplr) AS emplr,
        MAX(rule_piece.mm2h) AS mm2h,
        MAX(rule_piece.is_drmt_cust) AS is_drmt_cust,
        MAX(rule_piece.is_cust_wl) AS is_cust_wl,
        MAX(rule_piece.prod_hldng) AS prod_hldng,
        MAX(rule_piece.rview_prd) AS rview_prd,
        MAX(rule_piece.rview_mo) AS rview_mo,
        MAX(rule_piece.`tot_rview_mo`) AS `tot_rview_mo`,
    
        -- ============================================================
        -- CUST LEVEL SALARY
        -- ============================================================
        MAX(rule_piece.tot_sal_tran_cnt) AS tot_sal_tran_cnt,
        MAX(rule_piece.ltst_tran_dt) AS ltst_tran_dt,
        MAX(rule_piece.sal_mtch_by) AS sal_mtch_by,
        MAX(rule_piece.sal_src) AS sal_src,
        MAX(rule_piece.sal_ern_ind) AS sal_ern_ind,
    
        -- ============================================================
        -- ACCT LEVEL
        -- ============================================================
        MAX(rule_piece.is_drmt_acct) AS is_drmt_acct,
        rule_piece.acct_num,
        MAX(rule_piece.formatted_acct_num) AS formatted_acct_num,
        MAX(rule_piece.prod_hldng_type) AS prod_hldng_type,
    
        rule_piece.comment_tag,
        rule_piece.tag_priority,
    
        -- ============================================================
        -- SECTION TEXT
        -- ============================================================
        CONCAT
        (
            CASE
                WHEN rule_piece.comment_tag = '[DORMANT]'
                    THEN ''
                ELSE CONCAT
                (
                    rule_piece.comment_tag,
                    '\n- '
                )
            END,
    
            REGEXP_REPLACE
            (
                CONCAT_WS
                (
                    '\n- ',
    
                    SORT_ARRAY
                    (
                        COLLECT_LIST
                        (
                            CONCAT
                            (
                                LPAD
                                (
                                    CAST(rule_piece.piece_sort_id AS STRING),
                                    5,
                                    '0'
                                ),
                                '#@#',
                                rule_piece.piece_text
                            )
                        )
                    )
                ),
    
                '(^|\n- )[0-9]{{5}}#@#',
                '$1'
            )
        ) AS section_text,
    
        -- ============================================================
        -- BR FLAG
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'BR'
                     AND rule_piece.sts = 'flagged'
                    THEN 1
                ELSE 0
            END
        ) AS has_br_flagged,
        
        -- ============================================================
        -- STRONG PREDICTOR BR FLAG
        -- ============================================================
        
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'BR'
                     AND rule_piece.sts = 'flagged'
                     AND rule_piece.`br_strong_prdct` = '1' 
                    THEN 1
                ELSE 0
            END
        ) AS has_str_br_flagged,
        
    
        -- ============================================================
        -- OOS FLAG
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'OOS'
                     AND rule_piece.sts = 'flagged'
                    THEN 1
                ELSE 0
            END
        ) AS has_oos_flagged,
    
        -- ============================================================
        -- WHITELIST FLAG
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'WL'
                     AND rule_piece.sts = 'flagged'
                    THEN 1
                ELSE 0
            END
        ) AS has_wl_flagged,
    
        -- ============================================================
        -- MOST FREQUENT FLAGGED GOS
        --
        -- Account number is intentionally not concatenated here.
        -- It will be concatenated in the SS stage.
        -- ============================================================
        MAX(
            CASE 
                WHEN rule_piece.`prod_hldng_type` = 'CASA'
                    THEN
                        COALESCE
                        (
                            most_frequent_gos.gos_reason,
                            'No ground of suspicion'
                        )
                 ELSE NULL
            END
        ) AS gos_reason,
        
        
        -- ============================================================
        -- FLAG WRITE-UP
        -- ============================================================
        REGEXP_REPLACE
        (
            CONCAT_WS
            (
                '\n',
    
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN rule_piece.cat = 'BR'
                                 AND rule_piece.sts = 'flagged'
                                 AND rule_piece.flag_writeup IS NOT NULL
                                 AND TRIM(rule_piece.flag_writeup) <> ''
                            THEN CONCAT
                            (
                                LPAD
                                (
                                    REGEXP_EXTRACT
                                    (
                                        rule_piece.flag_writeup,
                                        'Rule-([0-9]+)',
                                        1
                                    ),
                                    5,
                                    '0'
                                ),
                                '|',
                                rule_piece.flag_writeup
                            )
                        END
                    )
                )
            ),
    
            '[0-9]{{5}}\\|',
            ''
        ) AS flag_writeup,
    
        -- ============================================================
        -- OOS FURTHER REVIEW
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'OOS'
                     AND rule_piece.oos_cncld = 'Further Review'
                    THEN 1
                ELSE 0
            END
        ) AS has_oos_further_review,
    
        -- ============================================================
        -- HAS ANY OOS
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'OOS'
                    THEN 1
                ELSE 0
            END
        ) AS has_oos_any,
    
        -- ============================================================
        -- FIXED DEPOSIT
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.prod_hldng_type = 'Fixed Deposit'
                    THEN 1
                ELSE 0
            END
        ) AS has_fd
    
    FROM
        gen_rl rule_piece
    
    -- =================================================================
    -- SELECT MOST FREQUENT FLAGGED GOS PER GCIF + ACCOUNT
    -- =================================================================
    LEFT JOIN
    (
        SELECT
            gos_ranked.gcif,
            gos_ranked.acct_num,
            gos_ranked.gos AS gos_reason
    
        FROM
        (
            SELECT
                gos_count.gcif,
                gos_count.acct_num,
                gos_count.gos,
                gos_count.gos_count,
    
                ROW_NUMBER() OVER
                (
                    PARTITION BY
                        gos_count.gcif,
                        gos_count.acct_num
    
                    ORDER BY
                        gos_count.gos_count DESC,
                        gos_count.gos ASC
                ) AS gos_rank
    
            FROM
            (
                SELECT
                    generated_rule.gcif,
                    generated_rule.acct_num,
                    TRIM(generated_rule.gos) AS gos,
                    COUNT(*) AS gos_count
    
                FROM
                    gen_rl generated_rule
    
                  -- Only count flagged BR rows
                  WHERE generated_rule.cat = 'BR'
                  AND generated_rule.sts = 'flagged'
    
                  -- Exclude empty GOS values
                  AND generated_rule.gos IS NOT NULL
                  AND TRIM(generated_rule.gos) <> ''
    
                GROUP BY
                    generated_rule.gcif,
                    generated_rule.acct_num,
                    TRIM(generated_rule.gos)
            ) gos_count
        ) gos_ranked
    
        WHERE gos_ranked.gos_rank = 1
    ) most_frequent_gos
    
        ON  rule_piece.gcif = most_frequent_gos.gcif
        AND rule_piece.acct_num = most_frequent_gos.acct_num
    
    GROUP BY
        rule_piece.gcif,
        rule_piece.acct_num,
        rule_piece.comment_tag,
        rule_piece.tag_priority
),
sts_sec AS (
    SELECT
        -- ============================================================
        -- CUST DEMO LEVEL
        -- ============================================================
        status_section.gcif,
        status_section.wrkf_id,
        status_section.ucif,
        status_section.nm,
        status_section.dob,
        status_section.age,
        status_section.incm_rng_desc,
        status_section.occp,
        status_section.occp_sectr,
        status_section.emplr,
        status_section.mm2h,
        status_section.is_drmt_cust,
        status_section.is_cust_wl,
        status_section.prod_hldng,
    
        -- ============================================================
        -- CUST SAL LEVEL
        -- ============================================================
        status_section.sal_mtch_by,
        status_section.sal_src,
        status_section.sal_ern_ind,
        status_section.rview_prd,
        status_section.rview_mo,
        status_section.tot_rview_mo,
        status_section.tot_sal_tran_cnt,
        status_section.ltst_tran_dt,
    
        -- ============================================================
        -- ACCT LEVEL
        -- ============================================================
        status_section.acct_num,
        status_section.formatted_acct_num,
        status_section.is_drmt_acct,
    
        -- ============================================================
        -- ACCOUNT COMMENT BLOCK
        --
        -- Dormant + no flagged BR:
        --     Show dormant section only.
        --
        -- All other cases:
        --     Exclude dormant section.
        --     Include customer whitelist and normal account sections.
        -- ============================================================
        CONCAT
        (
            status_section.formatted_acct_num,
            ':',
            '\n',
    
            CASE
                WHEN status_section.dormant_only_flag = 1
                THEN
                    COALESCE
                    (
                        NULLIF
                        (
                            TRIM(status_section.dormant_section_text),
                            ''
                        ),
                        '- This account is dormant, no further investigation needed.'
                    )
    
                ELSE
                    CONCAT_WS
                    (
                        '\n\n',
    
                        CASE
                            WHEN customer_whitelist.customer_whitelist_block
                                     IS NOT NULL
                                 AND TRIM
                                     (
                                         customer_whitelist.customer_whitelist_block
                                     ) <> ''
                            THEN customer_whitelist.customer_whitelist_block
                        END,
    
                        CASE
                            WHEN status_section.account_section_text IS NOT NULL
                                 AND TRIM
                                     (
                                         status_section.account_section_text
                                     ) <> ''
                            THEN status_section.account_section_text
                        END
                    )
            END
        ) AS acct_comment_block,
    
        -- ============================================================
        -- ACCOUNT FLAGS
        -- ============================================================
        status_section.has_br_flagged,
        status_section.has_str_br_flagged,
        status_section.has_oos_flagged,
    
        CASE
            WHEN customer_whitelist.customer_has_wl_flagged = 1
            THEN 1
            ELSE 0
        END AS has_wl_flagged,
    
        -- ============================================================
        -- GOS REASON
        --
        -- Dormant + no flagged BR:
        --     No ground of suspicion.
        --
        -- All other cases:
        --     Existing account-level GOS with account prefix.
        -- ============================================================
        CASE
            WHEN status_section.dormant_only_flag = 1
            THEN 
                CONCAT(
                        status_section.formatted_acct_num,
                        ' : ',
                        'No ground of suspicion'
                      )
    
            ELSE status_section.gos_reason
        END AS gos_reason,
    
        status_section.flag_writeup,
        status_section.has_oos_further_review,
        status_section.has_oos_any,
        status_section.has_fd
    
    FROM
    (
        -- ============================================================
        -- ACCOUNT-LEVEL AGGREGATION
        -- ============================================================
        SELECT
            -- ========================================================
            -- CUST DEMO LEVEL
            -- ========================================================
            rule_piece.gcif,
            rule_piece.wrkf_id,
    
            MAX(rule_piece.ucif) AS ucif,
            MAX(rule_piece.nm) AS nm,
            MAX(rule_piece.dob) AS dob,
            MAX(rule_piece.age) AS age,
            MAX(rule_piece.incm_rng_desc) AS incm_rng_desc,
            MAX(rule_piece.occp) AS occp,
            MAX(rule_piece.occp_sectr) AS occp_sectr,
            MAX(rule_piece.emplr) AS emplr,
            MAX(rule_piece.mm2h) AS mm2h,
            MAX(rule_piece.is_drmt_cust) AS is_drmt_cust,
            MAX(rule_piece.is_cust_wl) AS is_cust_wl,
            MAX(rule_piece.prod_hldng) AS prod_hldng,
    
            -- ========================================================
            -- CUST SAL LEVEL
            -- ========================================================
            MAX(rule_piece.sal_mtch_by) AS sal_mtch_by,
            MAX(rule_piece.sal_src) AS sal_src,
            MAX(rule_piece.sal_ern_ind) AS sal_ern_ind,
    
            rule_piece.rview_prd,
            rule_piece.rview_mo,
    
            MAX(rule_piece.tot_rview_mo) AS tot_rview_mo,
            MAX(rule_piece.tot_sal_tran_cnt) AS tot_sal_tran_cnt,
            MAX(rule_piece.ltst_tran_dt) AS ltst_tran_dt,
    
            -- ========================================================
            -- ACCT LEVEL
            -- ========================================================
            rule_piece.acct_num,
    
            MAX(rule_piece.formatted_acct_num)
                AS formatted_acct_num,
    
            -- Normalize dormant indicator to numeric 1/0.
            MAX
            (
                CASE
                    WHEN TRIM
                         (
                             CAST(rule_piece.is_drmt_acct AS STRING)
                         ) IN
                         (
                             '1',
                             '1.0'
                         )
                    THEN 1
                    ELSE 0
                END
            ) AS is_drmt_acct,
    
            -- ========================================================
            -- DORMANT-ONLY FLAG
            --
            -- Account qualifies only when:
            --     1. At least one RP row shows dormant account = 1.
            --     2. No RP row has has_br_flagged = 1.
            -- ========================================================
            CASE
                WHEN MAX
                     (
                         CASE
                             WHEN TRIM
                                  (
                                      CAST
                                      (
                                          rule_piece.is_drmt_acct AS STRING
                                      )
                                  ) IN
                                  (
                                      '1',
                                      '1.0'
                                  )
                             THEN 1
                             ELSE 0
                         END
                     ) = 1
    
                     AND MAX
                     (
                         CASE
                             WHEN COALESCE
                                  (
                                      rule_piece.has_br_flagged,
                                      0
                                  ) = 1
                             THEN 1
                             ELSE 0
                         END
                     ) = 0
    
                THEN 1
                ELSE 0
            END AS dormant_only_flag,
    
            -- ========================================================
            -- DORMANT SECTION TEXT
            --
            -- RP currently represents the dormant section with:
            --     comment_tag = NULL/blank
            --
            -- The narrative check is included as a safeguard.
            -- ========================================================
            REGEXP_REPLACE
            (
                CONCAT_WS
                (
                    '\n\n',
    
                    SORT_ARRAY
                    (
                        COLLECT_SET
                        (
                            CASE
                                WHEN
                                (
                                    COALESCE
                                    (
                                        TRIM(rule_piece.comment_tag),
                                        ''
                                    ) = ''
    
                                    OR LOWER
                                       (
                                           TRIM(rule_piece.section_text)
                                       ) LIKE
                                       '%this account is dormant%'
                                )
    
                                AND rule_piece.section_text IS NOT NULL
                                AND TRIM(rule_piece.section_text) <> ''
    
                                THEN CONCAT
                                (
                                    LPAD
                                    (
                                        CAST
                                        (
                                            COALESCE
                                            (
                                                rule_piece.tag_priority,
                                                0
                                            ) AS STRING
                                        ),
                                        2,
                                        '0'
                                    ),
                                    '#@#',
                                    TRIM(rule_piece.section_text)
                                )
                            END
                        )
                    )
                ),
    
                '(^|\n)[0-9]{{2}}#@#',
                '$1'
            ) AS dormant_section_text,
    
            -- ========================================================
            -- NORMAL ACCOUNT SECTION TEXT
            --
            -- This explicitly excludes:
            --
            --     1. NULL or blank comment_tag rows.
            --     2. [WHITELIST] rows.
            --     3. Any section containing the dormant narrative.
            --
            -- This prevents the dormant sentence from leaking into
            -- RED FLAG, NORMAL or OOS processing.
            -- ========================================================
            REGEXP_REPLACE
            (
                CONCAT_WS
                (
                    '\n\n',
    
                    SORT_ARRAY
                    (
                        COLLECT_LIST
                        (
                            CASE
                                WHEN
                                    -- Exclude NULL, blank and whitespace tags.
                                    COALESCE
                                    (
                                        TRIM(rule_piece.comment_tag),
                                        ''
                                    ) <> ''
    
                                    -- Exclude customer-level whitelist.
                                    AND UPPER
                                        (
                                            TRIM(rule_piece.comment_tag)
                                        ) <> '[WHITELIST]'
    
                                    -- Require usable section text.
                                    AND rule_piece.section_text IS NOT NULL
    
                                    AND TRIM
                                        (
                                            rule_piece.section_text
                                        ) <> ''
    
                                    -- Additional safeguard against dormant text.
                                    AND LOWER
                                        (
                                            TRIM(rule_piece.section_text)
                                        ) NOT LIKE
                                        '%this account is dormant%'
    
                                THEN CONCAT
                                (
                                    LPAD
                                    (
                                        CAST
                                        (
                                            COALESCE
                                            (
                                                rule_piece.tag_priority,
                                                0
                                            ) AS STRING
                                        ),
                                        2,
                                        '0'
                                    ),
                                    '#@#',
                                    TRIM(rule_piece.section_text)
                                )
                            END
                        )
                    )
                ),
    
                '(^|\n)[0-9]{{2}}#@#',
                '$1'
            ) AS account_section_text,
    
            -- ========================================================
            -- BR FLAG
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_br_flagged,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_br_flagged,
    
     
            -- ========================================================
            -- STRONG BR FLAG
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.`has_str_br_flagged`,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS `has_str_br_flagged`, 
        
    
            -- ========================================================
            -- OOS FLAG
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_oos_flagged,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_oos_flagged,
    
            -- ========================================================
            -- GOS REASON
            --
            -- Existing account-level processing is retained.
            -- The dormant-only override is applied in the outer SELECT.
            -- ========================================================
            CONCAT_WS
            (
                ', ',
    
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN rule_piece.gos_reason IS NOT NULL
                                 AND TRIM(rule_piece.gos_reason) <> ''
                            THEN CONCAT
                            (
                                rule_piece.formatted_acct_num,
                                ' : ',
                                rule_piece.gos_reason
                            )
                        END
                    )
                )
            ) AS gos_reason,
    
            -- ========================================================
            -- FLAG WRITE-UP
            -- ========================================================
            CONCAT_WS
            (
                '\n',
    
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN rule_piece.flag_writeup IS NOT NULL
                                 AND TRIM(rule_piece.flag_writeup) <> ''
                            THEN rule_piece.flag_writeup
                        END
                    )
                )
            ) AS flag_writeup,
    
            -- ========================================================
            -- OOS FURTHER REVIEW
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_oos_further_review,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_oos_further_review,
    
            -- ========================================================
            -- HAS ANY OOS
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_oos_any,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_oos_any,
    
            -- ========================================================
            -- FIXED DEPOSIT
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_fd,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_fd
    
        FROM
        (
            SELECT
                gcif,
                ucif,
                wrkf_id,
                nm,
                dob,
                age,
                incm_rng_desc,
                occp,
                occp_sectr,
                emplr,
                mm2h,
                is_drmt_cust,
                is_cust_wl,
                prod_hldng,
                is_drmt_acct,
                acct_num,
                formatted_acct_num,
                rview_prd,
                rview_mo,
                tot_rview_mo,
                tot_sal_tran_cnt,
                ltst_tran_dt,
                sal_mtch_by,
                sal_src,
                sal_ern_ind,
                comment_tag,
                tag_priority,
                section_text,
                has_br_flagged,
                has_str_br_flagged,
                has_oos_flagged,
                has_wl_flagged,
                gos_reason,
                flag_writeup,
                has_oos_further_review,
                has_oos_any,
                has_fd
    
            FROM rl_pce
        ) rule_piece
    
        GROUP BY
            rule_piece.gcif,
            rule_piece.wrkf_id,
            rule_piece.rview_prd,
            rule_piece.rview_mo,
            rule_piece.acct_num
    
    ) status_section
    
    LEFT JOIN
    (
        -- ============================================================
        -- CUSTOMER-LEVEL WHITELIST AGGREGATION
        --
        -- Whitelist descriptions are consolidated across all accounts
        -- belonging to the same customer, workflow and review period.
        -- ============================================================
        SELECT
            rule_piece.gcif,
            rule_piece.wrkf_id,
            rule_piece.rview_prd,
            rule_piece.rview_mo,
    
            CONCAT
            (
                '[WHITELIST]',
                '\n- ',
    
                REGEXP_REPLACE
                (
                    CONCAT_WS
                    (
                        '\n- ',
    
                        SORT_ARRAY
                        (
                            COLLECT_SET
                            (
                                CONCAT
                                (
                                    LPAD
                                    (
                                        CAST
                                        (
                                            COALESCE
                                            (
                                                rule_piece.tag_priority,
                                                0
                                            ) AS STRING
                                        ),
                                        2,
                                        '0'
                                    ),
                                    '#@#',
    
                                    REGEXP_REPLACE
                                    (
                                        rule_piece.section_text,
                                        '^\\[WHITELIST\\]\\n- ',
                                        ''
                                    )
                                )
                            )
                        )
                    ),
    
                    '(^|\n- )[0-9]{{2}}#@#',
                    '$1'
                )
            ) AS customer_whitelist_block,
    
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_wl_flagged,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS customer_has_wl_flagged
    
        FROM
        (
            SELECT
                gcif,
                ucif,
                wrkf_id,
                nm,
                dob,
                age,
                incm_rng_desc,
                occp,
                occp_sectr,
                emplr,
                mm2h,
                is_drmt_cust,
                is_cust_wl,
                prod_hldng,
                is_drmt_acct,
                acct_num,
                formatted_acct_num,
                rview_prd,
                rview_mo,
                tot_rview_mo,
                tot_sal_tran_cnt,
                ltst_tran_dt,
                sal_mtch_by,
                sal_src,
                sal_ern_ind,
                comment_tag,
                tag_priority,
                section_text,
                has_br_flagged,
                has_oos_flagged,
                has_wl_flagged,
                gos_reason,
                flag_writeup,
                has_oos_further_review,
                has_oos_any,
                has_fd
    
            FROM rl_pce
        ) rule_piece
    
        WHERE UPPER
              (
                  TRIM(rule_piece.comment_tag)
              ) = '[WHITELIST]'
    
          AND rule_piece.section_text IS NOT NULL
          AND TRIM(rule_piece.section_text) <> ''
    
        GROUP BY
            rule_piece.gcif,
            rule_piece.wrkf_id,
            rule_piece.rview_prd,
            rule_piece.rview_mo
    
    ) customer_whitelist
    
        ON  status_section.gcif
                = customer_whitelist.gcif
    
        AND status_section.wrkf_id
                = customer_whitelist.wrkf_id
    
        AND status_section.rview_prd
                = customer_whitelist.rview_prd
    
        AND status_section.rview_mo
                = customer_whitelist.rview_mo

),
cmt_rview AS 
(

    SELECT
        CAST(cmt.wrkf_id AS STRING) AS wrkf_id,
        CAST(cmt.ucif AS STRING) AS ucif, 
        CAST(cmt.cust_info AS STRING) AS cust_info,
        CAST(cmt.ta_comment_combined AS STRING) AS ta_comt_cmbn,
        CAST(cmt.gos_reason_combined AS STRING) AS gos_rsn_cmbn,
        CAST(cmt.conclusion AS STRING) AS cncld,
        CAST(cmt.flag_writeup AS STRING) AS fl_writeup,
    
        -- =========================================================
        -- FINAL STATUS
        -- Derived from the customer-level conclusion
        -- =========================================================
        CASE
            -- Whitelisted
            WHEN cmt.conclusion = 'CASA only: Whitelisted'
            THEN 'Whitelisted'
    
            -- Non-suspicious
            WHEN cmt.conclusion IN
            (
                'CASA only: Non-Suspicious',
                'CASA + other product holding: Non-Suspicious',
                'Other product holding only: Non-Suspicious',
                'No product holding'
            )
            THEN 'Non-Suspicious'
    
            -- Suspicious
            WHEN cmt.conclusion IN
            (
                'CASA only: Suspicious CASA/Profile',
    
                'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS',
                'CASA + other product holding: Suspicious OOS',
                'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD',
                'CASA + other product holding: Suspicious OOS - Further Review Required for FD',
                'CASA + other product holding: Suspicious CASA/Profile',
                'CASA + other product holding: Suspicious CASA/Profile - Further Review Required for FD',
                'CASA + other product holding: Further Review Required for FD',
    
                'Other product holding only: Suspicious CASA/Profile - Suspicious OOS',
                'Other product holding only: Suspicious OOS',
                'Other product holding only: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD',
                'Other product holding only: Suspicious OOS - Further Review Required for FD',
                'Other product holding only: Suspicious CASA/Profile',
                'Other product holding only: Suspicious CASA/Profile - Further Review Required for FD',
                'Other product holding only: Further Review Required for FD'
            )
            THEN 'Suspicious'
    
            -- Unexpected or newly introduced conclusion
            ELSE NULL
        END AS fnl_sts,
    
        cmt.v_institutional_code AS v_inst_cd
    
    FROM
    (
        SELECT
            ss.wrkf_id,
            ss.ucif,
            ss.gcif,
    
            -- =========================================================
            -- CUSTOMER INFORMATION
            -- =========================================================
            CONCAT
            (
                -- Base customer information text
                CASE
                    WHEN COALESCE(ss.prod_hldng, '0') = '0'
                         OR ss.prod_hldng =
                            'No CASA but have other product holding'
                    THEN CONCAT
                    (
                        'Subject is ',
                        COALESCE(CAST(ss.age AS STRING), 'N/A'),
                        ' years old, occupation declared as ',
                        COALESCE(ss.occp, 'N/A'),
                        ', with income range ',
                        COALESCE(ss.incm_rng_desc, 'N/A'),
                        '. '
                    )
    
                    ELSE CONCAT
                    (
                        'Subject is ',
                        COALESCE(CAST(ss.age AS STRING), 'N/A'),
                        ' years old, occupation declared as ',
                        COALESCE(ss.occp, 'N/A'),
                        ', with income range ',
                        COALESCE(ss.incm_rng_desc, 'N/A'),
                        '. Review period ending ',
                        COALESCE(CAST(ss.rview_mo AS STRING), 'N/A'),
                        ' is active covering ',
                        COALESCE
                        (
                            CAST(MAX(ss.tot_rview_mo) AS STRING),
                            'N/A'
                        ),
                        ' months. '
                    )
                END,
    
                -- Salary and employer narrative
                CASE
                    WHEN ss.sal_mtch_by = 'employer'
                    THEN CONCAT
                    (
                        'Subject received monthly payrolls from ',
                        COALESCE(ss.emplr, 'N/A'),
                        '.'
                    )
    
                    WHEN ss.sal_mtch_by = 'self-employed'
                    THEN
                        'Subject is a "SELF-EMPLOYED", receiving multiple deposits from own account deemed as salary.'
    
                    WHEN ss.sal_mtch_by = 'keyword'
                    THEN CONCAT
                    (
                        CASE
                            WHEN ss.emplr IS NULL
                                 OR TRIM(ss.emplr) = ''
                                 OR ss.emplr =
                                    'Current Employer Information is INSUFFICIENT'
                            THEN
                                'Current Employer Information is INSUFFICIENT. '
    
                            ELSE CONCAT
                            (
                                'Current Employer is ',
                                ss.emplr,
                                '. '
                            )
                        END,
    
                        COALESCE
                        (
                            CAST(MAX(ss.tot_sal_tran_cnt) AS STRING),
                            'N/A'
                        ),
                        ' salary credits in the past 6 months, observed from ',
                        COALESCE
                        (
                            CAST(MAX(ss.ltst_tran_dt) AS STRING),
                            'N/A'
                        ),
                        ', based on narrative keyword "',
                        UPPER
                        (
                            COALESCE(ss.sal_src, 'N/A')
                        ),
                        '".'
                    )
    
                    ELSE
                        CASE
                            WHEN ss.emplr IS NULL
                                 OR TRIM(ss.emplr) = ''
                                 OR ss.emplr = 'UNEMPLOYED'
                            THEN
                                'Subject has INSUFFICIENT EMPLOYER INFORMATION and has not received any salary credit from any party.'
    
                            ELSE CONCAT
                            (
                                'Subject has NOT received any salary credit in the past 6 months from the declared employer (',
                                ss.emplr,
                                ') or any other party.'
                            )
                        END
                END,
    
                -- MM2H narrative
                CASE
                    WHEN COALESCE(ss.mm2h, 0) = 1
                    THEN ' Subject is MM2H.'
                    ELSE ''
                END
            ) AS cust_info,
    
            -- =========================================================
            -- COMBINED ACCOUNT DESCRIPTIONS
            --
            -- Each acct_comment_block already contains:
            -- 1. The customer-level whitelist description.
            -- 2. The account-specific descriptions.
            --
            -- COLLECT_LIST is retained because each account must preserve
            -- its complete comment block, including the duplicated
            -- customer-level whitelist text.
            -- =========================================================
            CONCAT_WS
            (
                '\n\n',
                SORT_ARRAY
                (
                    COLLECT_LIST
                    (
                        CASE
                            WHEN ss.acct_comment_block IS NOT NULL
                                 AND TRIM(ss.acct_comment_block) <> ''
                            THEN ss.acct_comment_block
                        END
                    )
                )
            ) AS ta_comment_combined,
    
            -- =========================================================
            -- COMBINED GOS REASONS
            -- =========================================================
            CONCAT_WS
            (
                ', ',
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN ss.gos_reason IS NOT NULL
                                 AND TRIM(ss.gos_reason) <> ''
                            THEN ss.gos_reason
                        END
                    )
                )
            ) AS gos_reason_combined,
    
            -- =========================================================
            -- CUSTOMER CONCLUSION
            -- Python conditions and choices converted to Hive SQL
            -- =========================================================
            CASE
                -- =====================================================
                -- 1. CASA ONLY
                -- =====================================================
    
                -- CASA only, customer whitelisted and no irregularities
                WHEN MAX(ss.prod_hldng) = 'CASA only'
                     AND MAX(COALESCE(ss.is_cust_wl, 0)) = 1
                     --AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA only: Whitelisted'
    
                -- CASA only and irregularities detected
                WHEN MAX(ss.prod_hldng) = 'CASA only'
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA only: Suspicious CASA/Profile'
    
                -- CASA only and no irregularities detected
                WHEN MAX(ss.prod_hldng) = 'CASA only'
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                     AND MAX(COALESCE(ss.has_br_flagged, 0)) = 1   
                THEN
                    'CASA only: Non-Suspicious'
    
                -- =====================================================
                -- 2. CASA AND OTHER PRODUCT HOLDING
                -- OOS further review and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Suspicious OOS'
    
                -- =====================================================
                -- 3. CASA AND OTHER PRODUCT HOLDING
                -- OOS further review and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Suspicious OOS - Further Review Required for FD'
    
                -- =====================================================
                -- 4. CASA AND OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Non-Suspicious'
    
                -- =====================================================
                -- 5. CASA AND OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Further Review Required for FD'
    
                -- =====================================================
                -- 6. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS further review and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile - Suspicious OOS'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Suspicious OOS'
    
                -- =====================================================
                -- 7. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS further review and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Suspicious OOS - Further Review Required for FD'
    
                -- =====================================================
                -- 8. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Non-Suspicious'
    
                -- =====================================================
                -- 9. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Further Review Required for FD'
    
                -- =====================================================
                -- 10. NO PRODUCT HOLDING
                -- No product holding cases
                -- =====================================================
                WHEN MAX(ss.prod_hldng) =
                         'No product holding'
                THEN
                    MAX(ss.prod_hldng)
                
            END AS conclusion,
    
            -- =========================================================
            -- FLAG WRITEUP
            -- Remove the three-digit sorting prefix after sorting
            -- =========================================================
            REGEXP_REPLACE
            (
                MAX(gr_flag.flag_writeup),
                '([0-9]{{3}})\\|\\|\\|',
                ''
            ) AS flag_writeup,
    
            NULL AS v_institutional_code
    
        FROM
        (
            -- =========================================================
            -- ACCOUNT SOURCE: SECTION_STATUS OUTPUT
            -- =========================================================
            SELECT
                section_status.wrkf_id,
                section_status.gcif,
                section_status.ucif,
                section_status.nm,
                section_status.dob,
                section_status.age,
                section_status.incm_rng_desc,
                section_status.occp,
                section_status.occp_sectr,
                section_status.emplr,
                section_status.mm2h,
                section_status.is_drmt_cust,
                section_status.is_cust_wl,
                section_status.prod_hldng,
                section_status.sal_mtch_by,
                section_status.sal_src,
                section_status.sal_ern_ind,
                section_status.rview_prd,
                section_status.rview_mo,
                section_status.tot_rview_mo,
                section_status.tot_sal_tran_cnt,
                section_status.ltst_tran_dt,
    
                section_status.acct_num,
                section_status.formatted_acct_num,
    
                section_status.acct_comment_block,
                section_status.has_br_flagged,
                section_status.has_str_br_flagged,
                section_status.has_oos_flagged,
                section_status.has_wl_flagged,
                section_status.gos_reason,
                section_status.flag_writeup,
                section_status.has_oos_further_review,
                section_status.has_oos_any,
                section_status.has_fd
    
            FROM sts_sec section_status
        ) ss
    
        LEFT JOIN
        (
            -- =========================================================
            -- CUSTOMER-LEVEL FLAG WRITEUP
            -- Sort numerically by rule number using a padded prefix
            -- =========================================================
            SELECT
                gr.gcif,
    
                CONCAT_WS
                (
                    '\n',
                    SORT_ARRAY
                    (
                        COLLECT_SET
                        (
                            CONCAT
                            (
                                LPAD
                                (
                                    CAST
                                    (
                                        REGEXP_EXTRACT
                                        (
                                            gr.flag_writeup,
                                            'Rule-([0-9]+)',
                                            1
                                        ) AS STRING
                                    ),
                                    3,
                                    '0'
                                ),
                                '|||',
                                TRIM(gr.flag_writeup)
                            )
                        )
                    )
                ) AS flag_writeup
    
            FROM gen_rl gr
    
            WHERE gr.flag_writeup IS NOT NULL
              AND TRIM(gr.flag_writeup) <> ''
    
            GROUP BY
                gr.gcif
        ) gr_flag
            ON ss.gcif = gr_flag.gcif
    
        GROUP BY
            ss.wrkf_id,
            ss.ucif,
            ss.gcif,
            ss.age,
            ss.occp,
            ss.incm_rng_desc,
            ss.sal_mtch_by,
            ss.emplr,
            ss.sal_src,
            ss.mm2h,
            ss.prod_hldng,
            ss.rview_mo
    
    ) cmt
)

INSERT OVERWRITE TABLE getObjectName("L","aar_cust_review_summary","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT 
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(ucif AS STRING) ucif, 
    CAST(cust_info AS STRING) cust_info,
    CAST(ta_comt_cmbn AS STRING) ta_comt_cmbn,
    CAST(gos_rsn_cmbn AS STRING) gos_rsn_cmbn,
    CAST(cncld AS STRING) cncld,
    CAST(fl_writeup AS STRING) fl_writeup,
    CAST(fnl_sts AS STRING) fnl_sts,
    CAST(v_inst_cd AS STRING) v_inst_cd,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM cmt_rview