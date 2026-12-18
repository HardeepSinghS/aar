WITH salary_earner_cte AS (
	SELECT
		lvl3.gcif,
		lvl3.sal_src,
		lvl3.sal_mtch_by,
		lvl3.latest_txn_date,
		lvl3.total_payroll_txn_count,
		1 AS salary_earner_ind
	FROM (
		SELECT
			lvl2.*,
			ROW_NUMBER() OVER (
				PARTITION BY lvl2.gcif
				ORDER BY
					lvl2.selection_priority,
					CASE
						WHEN lvl2.selection_priority = 2
						THEN lvl2.latest_txn_date
					END DESC,
					CASE
						WHEN lvl2.selection_priority = 2
						THEN lvl2.total_payroll_txn_count
					END DESC
			) AS rn
		FROM (
			SELECT
				lvl1.*,
				CASE
					WHEN MAX(
						CASE
							WHEN lvl1.sal_mtch_by IN ('self-employed', 'employer')
							THEN 1
							ELSE 0
						END
					) OVER (
						PARTITION BY lvl1.gcif
					) = 1
					THEN
						CASE
							WHEN lvl1.sal_mtch_by IN ('self-employed', 'employer')
							THEN 1
							ELSE 3
						END
					ELSE 2
				END AS selection_priority
			FROM (
				SELECT
					base.gcif,
					base.sal_src,
					CASE
						WHEN MAX(
							CASE
								WHEN base.sal_mtch_by = 'self-employed'
								THEN 1
								ELSE 0
							END
						) = 1
						THEN 'self-employed'
						WHEN MAX(
							CASE
								WHEN base.sal_mtch_by = 'employer'
								THEN 1
								ELSE 0
							END
						) = 1
						THEN 'employer'
						ELSE 'keyword'
					END AS sal_mtch_by,
					MAX(base.latest_txn_date) AS latest_txn_date,
					SUM(
						CASE
							WHEN base.txn_dt >= ADD_MONTHS(base.latest_txn_date, -6)
							 AND base.txn_dt <= base.latest_txn_date
							THEN 1
							ELSE 0
						END
					) AS total_payroll_txn_count
				FROM (
					SELECT
						gcif,
						sal_src,
						sal_mtch_by,
						txn_dt,
						MAX(txn_dt) OVER (
							PARTITION BY
								gcif,
								sal_src
						) AS latest_txn_date 
					--not sure use tran_dt or transaction_datetime cause end outcome only want date but transaction_datetime is more detailled
					FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
					WHERE sal_src IS NOT NULL
					  AND dr_cr_ind = 'C'
					  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
				) base
				GROUP BY
					base.gcif,
					base.sal_src
			) lvl1
			WHERE lvl1.total_payroll_txn_count >= 3
		) lvl2
	) lvl3
	WHERE lvl3.rn = 1
)

INSERT OVERWRITE TABLE getObjectName("L","cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE

SELECT
    -- ACCT FS --
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(acct_fs.gcif AS STRING) gcif,
    CAST(acct_fs.ucif AS BIGINT) ucif,
    CAST(acct_fs.wrkf_id AS STRING) wrkf_id,
    CAST(acct_fs.cust_id AS STRING) cust_id,
    CAST(acct_fs.rview_prd AS STRING) rview_prd,
    CAST(acct_fs.prod_hldng_type AS STRING) prod_hldng_type,

    -- CUST INFO --
    CAST(cust_if.nm AS STRING) nm,
    (TO_DATE(cust_if.dob)) dob,
    CAST(cust_if.age AS INT) age,
    CAST(cust_if.incm_rng_desc AS STRING) incm_rng_desc,
    CAST(cust_if.occp AS STRING) occp,
    CAST(cust_if.occp_sectr AS STRING) occp_sectr,
    CAST(cust_if.emplr AS STRING) emplr,
    CAST(cust_if.mm2h_ind AS STRING) mm2h_ind,
    CAST(acct_fs.drmt_cust_ind AS TINYINT) drmt_cust_ind,

    -- CUST WL --
    CAST(cust_wl.cust_whitelst_ind AS TINYINT) cust_whitelst_ind,

    -- SALARY CTE--
    CAST(sal.sal_src AS STRING) sal_src,
    CAST(sal.sal_mtch_by AS STRING) sal_mtch_by,
    CAST(sal.latest_txn_date AS DATE) ltst_txn_dt,
    CAST(sal.total_payroll_txn_count AS BIGINT) tot_sal_txn_cnt,
    CAST(sal.salary_earner_ind AS TINYINT) sal_ern_ind,

    -- ACCT FS --
    CAST(acct_fs.fl_1_dep_incm_msmch AS TINYINT) fl_1_dep_incm_msmch,
    CAST(acct_fs.fl_2_dep_spike_drop AS TINYINT) fl_2_dep_spike_drop,
    CAST(acct_fs.fl_3_wdrw_spike_drop AS TINYINT) fl_3_wdrw_spike_drop,
    CAST(acct_fs.fl_4_excs_txn_cnt AS TINYINT) fl_4_excs_txn_cnt,
    CAST(acct_fs.fl_5_bal_fluc AS TINYINT) fl_5_bal_fluc,
    CAST(acct_fs.fl_6_bal_prfl_msmch AS TINYINT) fl_6_bal_prfl_msmch,
    CAST(acct_fs.fl_7_abnml_csh_dep AS TINYINT) fl_7_abnml_csh_dep,
    CAST(acct_fs.fl_8_abnml_csh_wdrw AS TINYINT) fl_8_abnml_csh_wdrw,
    CAST(acct_fs.fl_9_abnml_chq_dep AS TINYINT) fl_9_abnml_chq_dep,
    CAST(acct_fs.fl_10_abnml_chq_wdrw AS TINYINT) fl_10_abnml_chq_wdrw,
    CAST(acct_fs.fl_11_suspc_cntpty AS TINYINT) fl_11_suspc_cntpty,
    CAST(acct_fs.fl_12_strct_txn AS TINYINT) fl_12_strct_txn,
    CAST(acct_fs.fl_13_immdt_wdrw AS TINYINT) fl_13_immdt_wdrw,
    CAST(acct_fs.fl_14_wdrw_affct_bal AS TINYINT) fl_14_wdrw_affct_bal,
    CAST(acct_fs.fl_15_irreg_inwrd_rmt AS TINYINT) fl_15_irreg_inwrd_rmt,
    CAST(acct_fs.fl_16_irreg_outwrd_rmt AS TINYINT) fl_16_irreg_outwrd_rmt,
    CAST(acct_fs.fl_17_many_dep AS TINYINT) fl_17_many_dep,
    CAST(acct_fs.fl_18_onln_gmbl AS TINYINT) fl_18_onln_gmbl,
    CAST(acct_fs.fl_19_outdt_cust_info AS TINYINT) fl_19_outdt_cust_info,
    CAST(acct_fs.fl_20_busn_to_own_acct AS TINYINT) fl_20_busn_to_own_acct,
    CAST(acct_fs.fl_21_abnml_wlt_inflw AS TINYINT) fl_21_abnml_wlt_inflw,
    CAST(acct_fs.fl_22_abnml_wlt_outflw AS TINYINT) fl_22_abnml_wlt_outflw,

    CAST(cust_wl.fl_whitelst_1_low_rsk_cust AS TINYINT) fl_whitelst_1_low_rsk_cust,
    CAST(cust_wl.fl_whitelst_2_bnk_init_txn AS TINYINT) fl_whitelst_2_bnk_init_txn,
    CAST(cust_wl.fl_whitelst_3_min_actv AS TINYINT) fl_whitelst_3_min_actv,
    CAST(cust_wl.fl_whitelst_4_rcur_util AS TINYINT) fl_whitelst_4_rcur_util,
    CAST(cust_wl.fl_whitelst_5_jnt_acct AS TINYINT) fl_whitelst_5_jnt_acct,

    CAST(acct_fs.fl_oos_suspc_cr_crd AS TINYINT) fl_oos_suspc_cr_crd,
    CAST(acct_fs.fl_oos_fd AS TINYINT) fl_oos_fd,
    CAST(acct_fs.fl_oos_suspc_ln AS TINYINT) fl_oos_suspc_ln,
    CAST(acct_fs.fl_oos_suspc_hp AS TINYINT) fl_oos_suspc_hp,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_RISK_PRFL'  process_name ,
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

        MIN(drmt_acct_ind) AS drmt_cust_ind,

        CASE
            WHEN MAX(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) = 1
             AND MAX(CASE WHEN prod_hldng_type IN ('Credit Card',
                                                   'Hire Purchase',
                                                   'Fixed Deposit',
                                                   'Loan')
                          THEN 1 ELSE 0 END) = 0
                THEN 'CASA only'

            WHEN MAX(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) = 0
             AND MAX(CASE WHEN prod_hldng_type IN ('Credit Card',
                                                   'Hire Purchase',
                                                   'Fixed Deposit',
                                                   'Loan')
                          THEN 1 ELSE 0 END) = 1
                THEN 'No CASA but have other product holding'

            WHEN MAX(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) = 1
             AND MAX(CASE WHEN prod_hldng_type IN ('Credit Card',
                                                   'Hire Purchase',
                                                   'Fixed Deposit',
                                                   'Loan')
                          THEN 1 ELSE 0 END) = 1
                THEN 'CASA and other product holding'

            ELSE 'No product holding'
        END AS prod_hldng_type,

        MAX(fl_busn_rule_acct_1_yes) AS fl_1_dep_incm_msmch,
        MAX(fl_busn_rule_acct_2_yes) AS fl_2_dep_spike_drop,
        MAX(fl_busn_rule_acct_3_yes) AS fl_3_wdrw_spike_drop,
        MAX(fl_busn_rule_acct_4_yes) AS fl_4_excs_txn_cnt,
        MAX(fl_busn_rule_acct_5_yes) AS fl_5_bal_fluc,
        MAX(fl_busn_rule_acct_6_yes) AS fl_6_bal_prfl_msmch,
        MAX(fl_busn_rule_acct_7_yes) AS fl_7_abnml_csh_dep,
        MAX(fl_busn_rule_acct_8_yes) AS fl_8_abnml_csh_wdrw,
        MAX(fl_busn_rule_acct_9_yes) AS fl_9_abnml_chq_dep,
        MAX(fl_busn_rule_acct_10_yes) AS fl_10_abnml_chq_wdrw,
        MAX(fl_busn_rule_acct_11_yes) AS fl_11_suspc_cntpty,
        MAX(fl_busn_rule_acct_12_yes) AS fl_12_strct_txn,
        MAX(fl_busn_rule_acct_13_yes) AS fl_13_immdt_wdrw,
        MAX(fl_busn_rule_acct_14_yes) AS fl_14_wdrw_affct_bal,
        MAX(fl_busn_rule_acct_15_yes) AS fl_15_irreg_inwrd_rmt,
        MAX(fl_busn_rule_acct_16_yes) AS fl_16_irreg_outwrd_rmt,
        MAX(fl_busn_rule_acct_17_yes) AS fl_17_many_dep,
        MAX(fl_busn_rule_acct_18_yes) AS fl_18_onln_gmbl,
        MAX(fl_busn_rule_acct_19_yes) AS fl_19_outdt_cust_info,
        MAX(fl_busn_rule_acct_20_yes) AS fl_20_busn_to_own_acct,
        MAX(fl_busn_rule_acct_21_yes) AS fl_21_abnml_wlt_inflw,
        MAX(fl_busn_rule_acct_22_yes) AS fl_22_abnml_wlt_outflw,

        MAX(fl_oos_suspc_cc_yes) AS fl_oos_suspc_cr_crd,
        MAX(fl_oos_fd_yes) AS fl_oos_fd,
        MAX(fl_oos_suspc_ln_yes) AS fl_oos_suspc_ln,
        MAX(fl_oos_suspc_hp_yes) AS fl_oos_suspc_hp

    FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd
) acct_fs

LEFT JOIN (
    SELECT
        acct_wl.gcif,

        MIN(acct_wl.flag_whitelst_1_low_rsk_cust) AS fl_whitelst_1_low_rsk_cust,
        MIN(acct_wl.flag_whitelst_2_bnk_init_tran) AS fl_whitelst_2_bnk_init_txn,
        MIN(acct_wl.flag_whitelst_3_min_actv) AS fl_whitelst_3_min_actv,
        MIN(acct_wl.flag_whitelst_4_rcur_util) AS fl_whitelst_4_rcur_util,
        MIN(acct_wl.flag_whitelst_5_jnt_acct) AS fl_whitelst_5_jnt_acct,

        MIN(acct_wl.acct_wl_ind) AS cust_whitelst_ind

    FROM (
        SELECT
            rule_wl.gcif,
            rule_wl.acct_num,
            rule_wl.flag_whitelst_1_low_rsk_cust,
            rule_wl.flag_whitelst_2_bnk_init_tran,
            rule_wl.flag_whitelst_3_min_actv,
            rule_wl.flag_whitelst_4_rcur_util,
            rule_wl.flag_whitelst_5_jnt_acct,

            CASE
                WHEN rule_wl.flag_whitelst_1_low_rsk_cust = 1
                  OR rule_wl.flag_whitelst_2_bnk_init_tran = 1
                  OR rule_wl.flag_whitelst_3_min_actv = 1
                  OR rule_wl.flag_whitelst_4_rcur_util = 1
                  OR rule_wl.flag_whitelst_5_jnt_acct = 1
                THEN 1
                ELSE 0
            END AS acct_wl_ind

        FROM ( 
            SELECT
                awl.gcif,
                awl.acct_num,
                awl.bank_init_man_drmt_ind,
                awl.flag_whitelst_1_low_rsk_cust,
                awl.flag_whitelst_5_jnt_acct,

                cwl.active_cust_txn_cnt,
                cwl.cust_txn_cnt,
                cwl.drmt_cust_ind,
                cwl.flag_whitelst_3_min_actv,
                cwl.flag_whitelst_4_rcur_util,

                CASE
                    WHEN cwl.cust_txn_cnt > 0
                     AND cwl.drmt_cust_ind = 0
                     AND awl.bank_init_man_drmt_ind = 1
                    THEN 1
                    ELSE 0
                END AS flag_whitelst_2_bnk_init_tran

            FROM (
                SELECT
                    gcif,
                    acct_num,

                    MAX(bank_init_man_drmt_ind) AS bank_init_man_drmt_ind,
                    MAX(fl_whitelst_1_low_rsk_cust_acct) AS flag_whitelst_1_low_rsk_cust,
                    MAX(fl_whitelst_5_jnt_acct) AS flag_whitelst_5_jnt_acct 

                FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                GROUP BY gcif, acct_num

            ) awl

            LEFT JOIN (
                SELECT
                    drmt.gcif,

                    drmt.active_cust_txn_cnt,
                    drmt.cust_txn_cnt,
                    drmt.drmt_cust_ind,

                    MAX(
                        CASE
                            WHEN drmt.minimal_activity_cust = 1
                              OR (
                                  drmt.active_cust_txn_cnt = 0
                                  AND drmt.cust_txn_cnt = 0
                                  AND drmt.drmt_cust_ind = 0
                              )
                            THEN 1
                            ELSE 0
                        END
                    ) AS flag_whitelst_3_min_actv,

                    MIN(rcur.recurring_utilities) AS flag_whitelst_4_rcur_util

                FROM (
                    SELECT
                        gcif,

                        SUM(active_acct_txn_cnt) AS active_cust_txn_cnt,
                        SUM(acct_txn_cnt) AS cust_txn_cnt,
                        MIN(drmt_acct_ind) AS drmt_cust_ind,

                        MIN(
                            CASE
                                WHEN COALESCE(max_mo_cr_amt, 0) < 1000
                                 AND COALESCE(max_mo_dr_amt, 0) < 1000
                                THEN 1
                                ELSE 0
                            END
                        ) AS minimal_activity_cust

                    FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
					WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                    GROUP BY gcif
                ) drmt

                LEFT JOIN (
                    SELECT
                        gcif,
                        rview_mo,

                        CASE
                            WHEN SUM(tot_mo_cust_cr_cnt) = SUM(tot_mo_cust_salr_cr_cnt)
                             AND SUM(tot_mo_cust_dr_cnt) = SUM(tot_mo_cust_rcur_dr_cnt)
                             AND SUM(tot_mo_cust_salr_cr_cnt) = 1 
                            THEN 1
                            ELSE 0
                        END AS recurring_utilities

                    FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
					WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                    GROUP BY gcif, rview_mo
                ) rcur
                ON drmt.gcif = rcur.gcif
                GROUP BY
                    drmt.gcif,
                    drmt.active_cust_txn_cnt,
                    drmt.cust_txn_cnt,
                    drmt.drmt_cust_ind

            ) cwl
            ON awl.gcif = cwl.gcif
            WHERE LENGTH(awl.acct_num) = 12

        ) rule_wl

    ) acct_wl
    GROUP BY gcif

) cust_wl
ON acct_fs.gcif = cust_wl.gcif

LEFT JOIN 
(
    SELECT
        gcif,
        nm,
        dob,
        age,
        incm_rng_desc,
        occp,
        occp_sectr,
        emplr,
        mm2h_ind
    FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust_if 
    ON acct_fs.gcif = cust_if.gcif

LEFT JOIN salary_earner_cte sal
    ON acct_fs.gcif = sal.gcif