
INSERT OVERWRITE TABLE getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(rview_prd AS STRING) rview_prd ,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(txn_id AS BIGINT) txn_id,
    (TO_DATE(txn_dt)) txn_dt,
    CAST(txn_dttm AS TIMESTAMP) txn_dttm,
    CAST(chnl AS STRING) chnl,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(cust_id AS STRING) cust_id,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(acct_id AS BIGINT) acct_id, 
    CAST(acct_num AS STRING) acct_num,
    CAST(mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(stdnt_ind AS TINYINT) stdnt_ind,
    CAST(housemaker_ind AS TINYINT) housemaker_ind,
    CAST(unemployed_ind AS TINYINT) unemployed_ind,
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(acct_age_days AS INT) acct_age_days,
    CAST(acct_sub_type AS STRING) acct_sub_type,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(jnt_hld AS ARRAY<STRING>) jnt_hld,
    CAST(cntpty AS STRING) cntpty,
    CAST(prty_clas AS STRING) prty_clas,
    CAST(dr_cr_ind AS STRING) dr_cr_ind,
    CAST(emplr_nm AS STRING) emplr_nm,
    CAST(emplr_mtch_ind AS TINYINT) emplr_mtch_ind,
    CAST(txn_cat AS STRING) txn_cat,
    CAST(txn_desc AS STRING) txn_desc,
    CAST(amt AS DECIMAL(18,6)) amt,
    CAST(sal_whitelst_ind AS TINYINT) sal_whitelst_ind,
    CAST(sal_mtch_by AS STRING) sal_mtch_by,
    CAST(slf_empld_ind AS TINYINT) slf_empld_ind,
    CAST(empd_ind AS TINYINT) empd_ind,
    CAST(sal_kywd AS STRING) sal_kywd,
    CAST(sal_src AS STRING) sal_src,
    CAST(incm_rltd_ind AS TINYINT) incm_rltd_ind,
    CAST(fx_incm_cat AS STRING) fx_incm_cat,
    CAST(statutory_pay_desc_ind AS TINYINT) statutory_pay_desc_ind,
    CAST(statutory_pay_cntpty_ind AS TINYINT) statutory_pay_cntpty_ind,
    CAST(preauth_ind AS TINYINT) preauth_ind,
    CAST(qr_cash_ind AS TINYINT) qr_cash_ind,
    CAST(txn_expt_ind AS TINYINT) txn_expt_ind,
    CAST(rntal_ind AS TINYINT) rntal_ind,
    CAST(cash_rltd_ind AS TINYINT) cash_rltd_ind,
    CAST(cash_dep_ind AS TINYINT) cash_dep_ind,
    CAST(cash_wdrw_ind AS TINYINT) cash_wdrw_ind,
    CAST(cash_dep_in_rng_ind AS TINYINT) cash_dep_in_rng_ind, 
    CAST(cash_dep_amt AS DECIMAL(18,6)) cash_dep_amt,
    CAST(frgn_txn_ind AS TINYINT) frgn_txn_ind,
    CAST(frgn_kywd AS STRING) frgn_kywd,
    CAST(sens_word_ind AS TINYINT) sens_word_ind,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_mony_lend_ind AS TINYINT) sens_mony_lend_ind,
    CAST(sens_tf_ind AS TINYINT) sens_tf_ind,
    CAST(ewlt_amt_txn_ind AS TINYINT) ewlt_amt_txn_ind,
    CAST(ewlt_cnt_txn_ind AS TINYINT) ewlt_cnt_txn_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(bank_init_key_ind AS TINYINT) bank_init_key_ind,
    CAST(util_dr_ind AS TINYINT) util_dr_ind,
    CAST(intrabnk_ind AS TINYINT) intrabnk_ind,
    CAST(allowed_cr_ind AS TINYINT) allowed_cr_ind,
    CAST(allowed_dr_ind AS TINYINT) allowed_dr_ind,
    CAST(cashback_ind AS TINYINT) cashback_ind,
    CAST(small_txn_ind AS TINYINT) small_txn_ind,
    CAST(lrg_dep_ind AS TINYINT) lrg_dep_ind,
    CAST(prft_ind AS TINYINT) prft_ind,
    CAST(int_ind AS TINYINT) int_ind,
    CAST(dvd_ind AS TINYINT) dvd_ind,
    CAST(amanah_saham_ind AS TINYINT) amanah_saham_ind,
    CAST(chq_ind AS TINYINT) chq_ind,
    CAST(immdt_wdrw_ind AS TINYINT) immdt_wdrw_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_DV_TXN_DTL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        lvl2.cal_dt,
        lvl2.rview_prd,
        lvl2.RVIEW_MO,
        lvl2.txn_id,
        lvl2.txn_dt,
        lvl2.txn_dttm,
        lvl2.chnl,
        lvl2.gcif,
        lvl2.ucif,
        lvl2.cust_id,
        lvl2.wrkf_id,
        lvl2.mo_sal,
        lvl2.anl_sal,
        lvl2.mo_sal_blw_20k_ind,
        lvl2.busn_occp_ind,
        lvl2.chief_exec_ind,
        lvl2.whitelst_salr_ind,
        lvl2.stdnt_ind,
        lvl2.housemaker_ind,
        lvl2.unemployed_ind,
        lvl2.stdnt_ovr_26_age_ind,
        lvl2.prft_mrgn,
        lvl2.incm_recency_ind,
        lvl2.acct_id,
        lvl2.acct_num,
        lvl2.acct_age_days,
        lvl2.acct_sub_type,
        lvl2.jnt_acct_ind,
        lvl2.jnt_hld,
        lvl2.cntpty,
        lvl2.prty_clas,
        lvl2.dr_cr_ind,
        lvl2.emplr_nm,
        lvl2.emplr_mtch_ind,
        lvl2.txn_cat,
        lvl2.txn_desc,
        lvl2.amt,
        lvl2.sal_whitelst_ind,
        lvl2.sal_mtch_by,
        lvl2.slf_empld_ind,
        lvl2.empd_ind,
        lvl2.sal_kywd,
        lvl2.sal_src,
        lvl2.incm_rltd_ind,
        lvl2.fx_incm_cat,
        lvl2.statutory_pay_desc_ind,
        lvl2.statutory_pay_cntpty_ind,
        lvl2.preauth_ind,
        lvl2.qr_cash_ind,
        lvl2.txn_expt_ind,
        lvl2.rntal_ind,
        lvl2.cash_rltd_ind,
        lvl2.cash_dep_ind,
        lvl2.cash_wdrw_ind,
        lvl2.cash_dep_in_rng_ind,
        lvl2.cash_dep_amt,
        lvl2.frgn_txn_ind,
        lvl2.frgn_kywd,
        lvl2.sens_word_ind,
        lvl2.sens_gmbl_man_ind,
        lvl2.sens_mony_lend_ind,
        lvl2.sens_tf_ind,
        lvl2.ewlt_amt_txn_ind,
        lvl2.ewlt_cnt_txn_ind,
        lvl2.bank_init_man_ind,
        lvl2.bank_init_key_ind,
        lvl2.util_dr_ind,
        lvl2.intrabnk_ind,
        lvl2.allowed_cr_ind,
        lvl2.allowed_dr_ind,
        lvl2.cashback_ind,
        lvl2.small_txn_ind,
        lvl2.lrg_dep_ind,
        lvl2.prft_ind,
        lvl2.int_ind,
        lvl2.dvd_ind,
        lvl2.amanah_saham_ind,
        lvl2.chq_ind,

        CASE
            WHEN lvl2.lrg_dep_ind = 1
             AND lvl2.cash_wd_within_3d_ind = 1
            THEN 1
            ELSE 0
        END AS immdt_wdrw_ind

    FROM (
        SELECT
            lvl1.cal_dt,
            lvl1.rview_prd,
            DATE_FORMAT(lvl1.txn_dt, 'yyyy-MM') AS RVIEW_MO,
            lvl1.txn_id,
            lvl1.txn_dt,
            lvl1.txn_dttm,
            lvl1.chnl,
            lvl1.gcif,
            lvl1.ucif,
            lvl1.cust_id,
            lvl1.wrkf_id,
            lvl1.mo_sal,
            lvl1.anl_sal,
            lvl1.mo_sal_blw_20k_ind,
            lvl1.busn_occp_ind,
            lvl1.chief_exec_ind,
            lvl1.whitelst_salr_ind,
            lvl1.stdnt_ind,
            lvl1.housemaker_ind,
            lvl1.unemployed_ind,
            lvl1.stdnt_ovr_26_age_ind,
            lvl1.prft_mrgn,
            lvl1.incm_recency_ind,
            lvl1.acct_id,
            lvl1.acct_num,
            lvl1.acct_sub_type,
            lvl1.acct_age_days,
            lvl1.jnt_acct_ind,
            lvl1.jnt_hld,
            lvl1.cntpty,

            CASE
                WHEN lvl1.intrabnk_ind = 1
                 AND TRIM(COALESCE(lvl1.counterparty_prefix, '')) <> ''
                 AND COALESCE(
                        ARRAY_CONTAINS(
                            lvl1.jnt_hld,
                            lvl1.counterparty_prefix
                        ),
                        FALSE
                     )
                THEN 'RELATED_PARTY'
                ELSE 'EXTERNAL_PARTY'
            END AS prty_clas,

            lvl1.dr_cr_ind,
            lvl1.emplr_nm,
            lvl1.emplr_mtch_ind,
            lvl1.txn_cat,
            lvl1.txn_desc,
            lvl1.amt,
            lvl1.sal_whitelst_ind,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN 'self-employed'
                WHEN lvl1.empd_ind = 1 THEN 'employer'
                WHEN lvl1.sal_kywd IS NOT NULL THEN 'keyword'
                ELSE NULL
            END AS sal_mtch_by,

            lvl1.slf_empld_ind,
            lvl1.empd_ind,
            lvl1.sal_kywd,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN lvl1.nm
                WHEN lvl1.empd_ind = 1 THEN lvl1.emplr_nm
                WHEN lvl1.sal_kywd IS NOT NULL THEN lvl1.sal_kywd
                ELSE NULL
            END AS sal_src,

            lvl1.incm_rltd_ind,
            lvl1.fx_incm_cat,
            lvl1.statutory_pay_desc_ind,
            lvl1.statutory_pay_cntpty_ind,
            lvl1.preauth_ind,
            lvl1.qr_cash_ind,
            lvl1.txn_expt_ind,
            lvl1.rntal_ind,
            lvl1.cash_rltd_ind,
            lvl1.cash_dep_ind,
            lvl1.cash_wdrw_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt BETWEEN 20000 AND 25000
                THEN 1
                ELSE 0
            END AS cash_dep_in_rng_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                THEN lvl1.amt
                ELSE 0
            END AS cash_dep_amt,

            CASE
                WHEN lvl1.amt > 0
                 AND lvl1.frgn_kywd IS NOT NULL
                THEN 1
                ELSE 0
            END AS frgn_txn_ind,

            lvl1.frgn_kywd,

            CASE
                WHEN sk_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.pattern
                THEN 1
                ELSE 0
            END AS sens_word_ind,

            CASE
                WHEN sk_p.gambling_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.gambling_pattern
                THEN 1
                ELSE 0
            END AS sens_gmbl_man_ind,

            CASE
                WHEN sk_p.lending_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.lending_pattern
                THEN 1
                ELSE 0
            END AS sens_mony_lend_ind,

            CASE
                WHEN sk_p.terrorism_financing_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.terrorism_financing_pattern
                THEN 1
                ELSE 0
            END AS sens_tf_ind,

            lvl1.ewlt_amt_txn_ind,
            lvl1.ewlt_cnt_txn_ind,

            CASE
                WHEN bt_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE bt_p.pattern
                THEN 1
                ELSE 0
            END AS bank_init_man_ind,

            lvl1.bank_init_key_ind,
            lvl1.util_dr_ind,
            lvl1.intrabnk_ind,
            lvl1.allowed_cr_ind,
            lvl1.allowed_dr_ind,
            lvl1.cashback_ind,
            lvl1.small_txn_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt > 20000
                THEN 1
                ELSE 0
            END AS lrg_dep_ind,

            lvl1.prft_ind,
            lvl1.int_ind,
            lvl1.dvd_ind,
            lvl1.amanah_saham_ind,
            lvl1.chq_ind,

            CASE
                WHEN LEAD(lvl1.cash_wdrw_ind) OVER (
                     PARTITION BY lvl1.wrkf_id,
                                  lvl1.acct_num
                         ORDER BY lvl1.txn_dttm
                     ) = 1
                 AND DATEDIFF(
                     TO_DATE(
                         LEAD(lvl1.txn_dttm) OVER (
                             PARTITION BY lvl1.wrkf_id,
                                          lvl1.acct_num
                                 ORDER BY lvl1.txn_dttm
                         )
                     ),
                     TO_DATE(lvl1.txn_dttm)
                ) <= 3
                THEN 1
                ELSE 0
            END AS cash_wd_within_3d_ind

        FROM (
            SELECT
                base.cal_dt,
                base.gcif,
                base.ucif,
                base.cust_id,
                base.nm,
                base.wrkf_id,
                base.rview_prd,
                base.mo_sal,
                base.anl_sal,
                base.mo_sal_blw_20k_ind,
                base.busn_occp_ind,
                base.chief_exec_ind,
                base.whitelst_salr_ind,
                base.stdnt_ind,
                base.housemaker_ind,
                base.unemployed_ind,
                base.stdnt_ovr_26_age_ind,
                base.prft_mrgn,
                base.incm_recency_ind,
                base.txn_id,

                CAST(
                    FROM_UNIXTIME(
                        UNIX_TIMESTAMP(
                            base.jdate,
                            'ddMMyy'
                        )
                    ) AS DATE
                ) AS txn_dt,

                CAST(
                    FROM_UNIXTIME(
                        UNIX_TIMESTAMP(
                            CONCAT(
                                base.jdate,
                                ' ',
                                base.jtime
                            ),
                            'ddMMyy HHmmss'
                        )
                    ) AS TIMESTAMP
                ) AS txn_dttm,

                'SAVING' AS chnl,
                base.acct_id,
                base.jacct AS acct_num,
                base.acct_sub_type,
                base.acct_age_days,
                base.jnt_acct_ind,
                base.jnt_hld_list AS jnt_hld,
                base.amt,
                base.cntpty,
                base.counterparty_prefix,
                base.emplr_nm,
                base.txn_cat,
                base.txn_desc,
                base.jcid AS dr_cr_ind,

                CASE
                    WHEN base.employer_prefix NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND base.counterparty_prefix = base.employer_prefix
                    THEN 1
                    ELSE 0
                END AS emplr_mtch_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(GAJI|SALARY|ALLOWANCES|PAYROLL|CLAIM|COMMISSION|KOMISYEN|WAGES|WAGE|REMUNERATION|DIRECTOR FEE)'
                    THEN 1
                    ELSE 0
                END AS sal_whitelst_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer = base.up_name
                    THEN 1
                    ELSE 0
                END AS slf_empld_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer <> base.up_name
                    THEN 1
                    ELSE 0
                END AS empd_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'GAJI') > 0
                        THEN 'GAJI'
                    WHEN INSTR(base.txn_desc, 'SALARY') > 0
                        THEN 'SALARY'
                    WHEN INSTR(base.txn_desc, 'ALLOWANCES') > 0
                        THEN 'ALLOWANCES'
                    WHEN INSTR(base.txn_desc, 'PAYROLL') > 0
                        THEN 'PAYROLL'
                    WHEN INSTR(base.txn_desc, 'CLAIM') > 0
                        THEN 'CLAIM'
                    WHEN INSTR(base.txn_desc, 'COMMISSION') > 0
                        THEN 'COMMISSION'
                    WHEN INSTR(base.txn_desc, 'KOMISYEN') > 0
                        THEN 'KOMISYEN'
                    WHEN INSTR(base.txn_desc, 'WAGES') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'WAGE') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'REMUNERATION') > 0
                        THEN 'REMUNERATION'
                    WHEN INSTR(base.txn_desc, 'DIRECTOR FEE') > 0
                        THEN 'DIRECTOR FEE'
                    ELSE NULL
                END AS sal_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(SALARY|GAJI|RENTAL|SEWA|ALLOWANCE|PENSION)'
                    THEN 1
                    ELSE 0
                END AS incm_rltd_ind,

                CASE
                    WHEN base.txn_desc RLIKE '(SALARY|GAJI)'
                        THEN 'SALARY'
                    WHEN base.txn_desc RLIKE '(RENTAL|SEWA)'
                        THEN 'RENTAL'
                    WHEN base.txn_desc RLIKE '(ALLOWANCE)'
                        THEN 'ALLOWANCE'
                    WHEN base.txn_desc RLIKE '(PENSION)'
                        THEN 'PENSION'
                    ELSE NULL
                END AS fx_incm_cat,

                --CASE
                --    WHEN base.txn_desc RLIKE
                --        '(KWSP|LHDN|TABUNG HAJI|ASB|CARSOME)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_desc_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.txn_desc RLIKE
                        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_desc_ind,

                --CASE
                --    WHEN base.counterparty_clean RLIKE
                --        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_cntpty_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.counterparty_clean RLIKE
                        '(KWSP|EPF|LHDN|KWSP CONTRIBUTION|EPF CONTRIBUTION|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_cntpty_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'REV PREAUTH MYDEBIT'
                         ) > 0
                      OR INSTR(
                            base.txn_desc,
                            'PRE-AUTH REFUND'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS preauth_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'QR CASH REWARDS'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS qr_cash_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(PROFIT PAID|INTEREST PAID|DEBIT ADVICE|INTEREST PAYMENT|PROFIT EARNED|DIVIDEND PAID)'
                    THEN 1
                    ELSE 0
                END AS txn_expt_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'RENTAL'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS rntal_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'CASH'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS cash_rltd_ind,

                CASE
                    WHEN base.jcid = 'C'
                     AND (
                            INSTR(base.txn_desc, 'CASH DEPOSIT') > 0
                         OR INSTR(base.txn_desc, 'CDM CASH DEPOSIT') > 0
                     )
                    THEN 1
                    ELSE 0
                END AS cash_dep_ind,

                CASE
                    WHEN base.jcid = 'D'
                     AND base.txn_desc RLIKE
                        '(CASH WITHDRAWAL|ATM CASH[-]?OUT|ATM WITHDRAWAL|WITHDRAWAL AT MEPS|WITHDRAWAL/?FASTCASH|CARDLESS WITHDRAWAL)'
                    THEN 1
                    ELSE 0
                END AS cash_wdrw_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'TT IN') > 0
                        THEN 'TT IN'
                    WHEN INSTR(base.txn_desc, 'TT CREDIT') > 0
                        THEN 'TT CREDIT'
                    WHEN INSTR(base.txn_desc, 'INWARD TT') > 0
                        THEN 'INWARD TT'
                    WHEN INSTR(base.txn_desc, 'FOREIGN TT') > 0
                        THEN 'FOREIGN TT'
                    WHEN INSTR(base.txn_desc, 'SWIFT TRANSFER') > 0
                        THEN 'SWIFT TRANSFER'
                    WHEN INSTR(base.txn_desc, 'WESTERN UNION') > 0
                        THEN 'WESTERN UNION'
                    WHEN INSTR(base.txn_desc, 'MONEYGRAM') > 0
                        THEN 'MONEYGRAM'
                    WHEN INSTR(base.txn_desc, 'MERCHANTRADE') > 0
                        THEN 'MERCHANTRADE'
                    WHEN INSTR(base.txn_desc, 'REMIT') > 0
                        THEN 'REMIT'
                    WHEN INSTR(base.txn_desc, 'WISE') > 0
                        THEN 'WISE'
                    ELSE NULL
                END AS frgn_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET TOP-UP|BOOST RELOAD|TOUCH.?N GO ADD FUNDS|SHOPEEPAY RELOAD)'
                    THEN 1
                    ELSE 0
                END AS ewlt_amt_txn_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET PAYMENT|BOOST PAYMENT|TNG EWALLET|GRABPAY)'
                    THEN 1
                    ELSE 0
                END AS ewlt_cnt_txn_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(INTEREST|PROFIT|DIVIDEND PAID|CASHBACK|WELCOME TO MAYBANK|DEBIT ADVICE|ADMINISTRATIVE FEE|ADMIN FEE)'
                    THEN 1
                    ELSE 0
                END AS bank_init_key_ind,

                CASE
                    WHEN base.jcid = 'D'
                     AND base.txn_desc RLIKE
                        '(ESI PAYMENT DEBIT|DEBIT ACCOUNT\\s*-\\s*SI|CMS DIRECT DEBIT)'
                    THEN 1
                    ELSE 0
                END AS util_dr_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(TRANSFER\\s+FROM\\s+A/C|FUND\\s+TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS intrabnk_ind,

                CASE
                    WHEN base.jcid = 'C'
                     AND base.txn_desc RLIKE
                        '(FUND\\s+TRANSFER\\s+TO\\s+A/C|TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_cr_ind,

                CASE
                    WHEN base.jcid = 'D'
                     AND base.txn_desc RLIKE
                        '(TRANSFER\\s+FROM\\s+A/C|TRANSFER\\s+FR\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_dr_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'TTW CAMPAIGN CASHBACK'
                         ) > 0
                      OR INSTR(
                            base.txn_desc,
                            'CPG'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS cashback_ind,

                CASE
                    WHEN base.jcid = 'C'
                     AND base.amt > 0
                     AND base.amt < 100
                    THEN 1
                    ELSE 0
                END AS small_txn_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'PROFIT'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS prft_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'INTEREST'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS int_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'DIVIDEND'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS dvd_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'AMANAH SAHAM'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS amanah_saham_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'CHQ'
                         ) > 0
                      OR INSTR(
                            base.txn_desc,
                            'CHEQUE'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS chq_ind

            FROM (
                SELECT
                    cust_acct.gcif,
                    cust_acct.cust_id,
                    cust_acct.ucif,
                    cust_acct.wrkf_id,
                    cust_acct.nm,
                    cust_acct.cal_dt,

                    UPPER(
                        COALESCE(
                            cust_acct.nm,
                            ''
                        )
                    ) AS up_name,

                    cust_acct.acct_id,
                    cust_acct.acct_num,
                    cust_acct.acct_sub_type,
                    cust_acct.txn_strt_dt,
                    cust_acct.txn_end_dt,
                    cust_acct.rview_prd,
                    cust_acct.acct_age_days,
                    cust_acct.mo_sal,
                    cust_acct.anl_sal,
                    cust_acct.mo_sal_blw_20k_ind,
                    cust_acct.busn_occp_ind,
                    cust_acct.chief_exec_ind,
                    cust_acct.whitelst_salr_ind,
                    cust_acct.stdnt_ind,
                    cust_acct.housemaker_ind,
                    cust_acct.unemployed_ind,
                    cust_acct.stdnt_ovr_26_age_ind,
                    cust_acct.prft_mrgn,
                    cust_acct.incm_recency_ind,
                    cust_acct.emplr AS emplr_nm,

                    UPPER(
                        COALESCE(
                            cust_acct.emplr,
                            ''
                        )
                    ) AS up_employer,

                    TRIM(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(
                                UPPER(
                                    COALESCE(
                                        SUBSTR(
                                            TRIM(cust_acct.emplr),
                                            1,
                                            20
                                        ),
                                        ''
                                    )
                                ),
                                '[^A-Z0-9 ]',
                                ' '
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS employer_prefix,

                    cust_acct.jnt_acct_ind,
                    cust_acct.jnt_hld_list,
                    svg.tran_src_cd_id AS txn_id,
                    svg.jacct,
                    svg.jdate,
                    svg.jtime,
                    svg.jtamt AS amt,
                    --svg.jsdrname AS cntpty, -- 27/10/26
                    TRIM(
                        REGEXP_REPLACE(
                            REPLACE(
                                UPPER(COALESCE(svg.jsdrname, '')),
                                '*',
                                ''
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS cntpty,

                    TRIM(
                        REGEXP_REPLACE(
                            UPPER(
                                COALESCE(
                                    svg.jsdrname,
                                    ''
                                )
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS counterparty_clean,

                    SUBSTR(
                        TRIM(
                            REGEXP_REPLACE(
                                REGEXP_REPLACE(
                                    UPPER(
                                        COALESCE(
                                            svg.jsdrname,
                                            ''
                                        )
                                    ),
                                    '[^A-Z0-9\\-\\/ ]',
                                    ''
                                ),
                                '\\s+',
                                ' '
                            )
                        ),
                        1,
                        20
                    ) AS counterparty_prefix,

                    svg.jcid,

                    UPPER(
                        CONCAT_WS(
                            ' ',
                            svg.jtcdesc,
                            CAST(svg.jtamt AS STRING),
                            svg.jsdrname,
                            svg.jpymtdtl,
                            svg.jcustref
                        )
                    ) AS txn_desc,

                    svg.jtcdesc as txn_cat

                FROM (
                    SELECT
                        cal_dt,
                        gcif,
                        ucif,
                        cust_id,
                        nm,
                        wrkf_id,
                        acct_id,
                        acct_num,
                        acct_sub_type,
                        txn_strt_dt,
                        txn_end_dt,
                        rview_prd,
                        acct_age_days,
                        mo_sal,
                        anl_sal,
                        mo_sal_blw_20k_ind,
                        busn_occp_ind,
                        chief_exec_ind,
                        whitelst_salr_ind,
                        stdnt_ind,
                        housemaker_ind,
                        unemployed_ind,
                        stdnt_ovr_26_age_ind,
                        prft_mrgn,
                        incm_recency_ind,
                        emplr,
                        jnt_acct_ind,
                        jnt_hld_list

                    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")

                    WHERE LENGTH(acct_num)=12 
                      AND SUBSTR(acct_num,1,1) IN ('0','1','5')
                      AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) cust_acct

                inner JOIN (
                    SELECT
                        tran_src_cd_id,
                        jacct,
                        jdate,
                        jtime,
                        jtamt,
                        jsdrname,
                        jcid,
                        jtcdesc,
                        jpymtdtl,
                        jcustref

                    FROM getObjectName("L","si106006_svg_safjrn","BDC_Hive.my_eprd_tb_si","D","HIVE")
                    WHERE jcid <> 'I'
                    AND (
                        (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                            AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'

                            AND (
                                month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                    AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                )
                            )

                            AND (
                                month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                    AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                )
                            )
                        )

                        OR (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                            AND (
                                (
                                    year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'

                                    AND (
                                        month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                            AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                        )
                                    )
                                )

                                OR (
                                    year > '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                                    AND year < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                                )

                                OR (
                                    year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                                    AND (
                                        month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                            AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                        )
                                    )
                                )
                            )
                        )
                    )
                ) svg
                    ON cust_acct.acct_num = svg.jacct

            ) base

        ) lvl1

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Gambling'
                                     AND TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS gambling_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Money Lending'
                             AND TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Money Lending'
                                     AND TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS lending_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Terrorism Financing'
                             AND TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Terrorism Financing'
                                     AND TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS terrorism_financing_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern

            FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE") a

            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) sk_p

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(
                                    COALESCE(
                                        tran_desc,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(
                                            COALESCE(
                                                tran_desc,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(tran_desc)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern

            FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") a

            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) bt_p

    ) lvl2

    UNION ALL

    SELECT
        lvl2.cal_dt,
        lvl2.rview_prd,
        lvl2.RVIEW_MO,
        lvl2.txn_id,
        lvl2.txn_dt,
        lvl2.txn_dttm,
        lvl2.chnl,
        lvl2.gcif,
        lvl2.ucif,
        lvl2.cust_id,
        lvl2.wrkf_id,
        lvl2.mo_sal,
        lvl2.anl_sal,
        lvl2.mo_sal_blw_20k_ind,
        lvl2.busn_occp_ind,
        lvl2.chief_exec_ind,
        lvl2.whitelst_salr_ind,
        lvl2.stdnt_ind,
        lvl2.housemaker_ind,
        lvl2.unemployed_ind,
        lvl2.stdnt_ovr_26_age_ind,
        lvl2.prft_mrgn,
        lvl2.incm_recency_ind,
        lvl2.acct_id,
        lvl2.acct_num,
        lvl2.acct_age_days,
        lvl2.acct_sub_type,
        lvl2.jnt_acct_ind,
        lvl2.jnt_hld,
        lvl2.cntpty,
        lvl2.prty_clas,
        lvl2.dr_cr_ind,
        lvl2.emplr_nm,
        lvl2.emplr_mtch_ind,
        lvl2.txn_cat,
        lvl2.txn_desc,
        lvl2.amt,
        lvl2.sal_whitelst_ind,
        lvl2.sal_mtch_by,
        lvl2.slf_empld_ind,
        lvl2.empd_ind,
        lvl2.sal_kywd,
        lvl2.sal_src,
        lvl2.incm_rltd_ind,
        lvl2.fx_incm_cat,
        lvl2.statutory_pay_desc_ind,
        lvl2.statutory_pay_cntpty_ind,
        lvl2.preauth_ind,
        lvl2.qr_cash_ind,
        lvl2.txn_expt_ind,
        lvl2.rntal_ind,
        lvl2.cash_rltd_ind,
        lvl2.cash_dep_ind,
        lvl2.cash_wdrw_ind,
        lvl2.cash_dep_in_rng_ind,
        lvl2.cash_dep_amt,
        lvl2.frgn_txn_ind,
        lvl2.frgn_kywd,
        lvl2.sens_word_ind,
        lvl2.sens_gmbl_man_ind,
        lvl2.sens_mony_lend_ind,
        lvl2.sens_tf_ind,
        lvl2.ewlt_amt_txn_ind,
        lvl2.ewlt_cnt_txn_ind,
        lvl2.bank_init_man_ind,
        lvl2.bank_init_key_ind,
        lvl2.util_dr_ind,
        lvl2.intrabnk_ind,
        lvl2.allowed_cr_ind,
        lvl2.allowed_dr_ind,
        lvl2.cashback_ind,
        lvl2.small_txn_ind,
        lvl2.lrg_dep_ind,
        lvl2.prft_ind,
        lvl2.int_ind,
        lvl2.dvd_ind,
        lvl2.amanah_saham_ind,
        lvl2.chq_ind,

        CASE
            WHEN lvl2.lrg_dep_ind = 1
             AND lvl2.cash_wd_within_3d_ind = 1
            THEN 1
            ELSE 0
        END AS immdt_wdrw_ind

    FROM (
        SELECT
            lvl1.cal_dt,
            lvl1.rview_prd,
            lvl1.RVIEW_MO,
            lvl1.txn_id,
            lvl1.txn_dt,
            lvl1.txn_dttm,
            lvl1.chnl,
            lvl1.gcif,
            lvl1.ucif,
            lvl1.cust_id,
            lvl1.nm,
            lvl1.wrkf_id,
            lvl1.mo_sal,
            lvl1.anl_sal,
            lvl1.mo_sal_blw_20k_ind,
            lvl1.busn_occp_ind,
            lvl1.chief_exec_ind,
            lvl1.whitelst_salr_ind,
            lvl1.stdnt_ind,
            lvl1.housemaker_ind,
            lvl1.unemployed_ind,
            lvl1.stdnt_ovr_26_age_ind,
            lvl1.prft_mrgn,
            lvl1.incm_recency_ind,
            lvl1.acct_id,
            lvl1.acct_num,
            lvl1.acct_sub_type,
            lvl1.acct_age_days,
            lvl1.jnt_acct_ind,
            lvl1.jnt_hld,
            lvl1.cntpty,

            CASE
                WHEN lvl1.intrabnk_ind = 1
                 AND TRIM(COALESCE(lvl1.counterparty_prefix, '')) <> ''
                 AND COALESCE(
                        ARRAY_CONTAINS(
                            lvl1.jnt_hld,
                            lvl1.counterparty_prefix
                        ),
                        FALSE
                     )
                THEN 'RELATED_PARTY'
                ELSE 'EXTERNAL_PARTY'
            END AS prty_clas,

            lvl1.dr_cr_ind,
            lvl1.emplr_nm,
            lvl1.emplr_mtch_ind,
            lvl1.txn_cat,
            lvl1.txn_desc,
            lvl1.amt,
            lvl1.sal_whitelst_ind,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN 'self-employed'
                WHEN lvl1.empd_ind = 1 THEN 'employer'
                WHEN lvl1.sal_kywd IS NOT NULL THEN 'keyword'
                ELSE NULL
            END AS sal_mtch_by,

            lvl1.slf_empld_ind,
            lvl1.empd_ind,
            lvl1.sal_kywd,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN lvl1.nm
                WHEN lvl1.empd_ind = 1 THEN lvl1.emplr_nm
                WHEN lvl1.sal_kywd IS NOT NULL THEN lvl1.sal_kywd
                ELSE NULL
            END AS sal_src,

            lvl1.incm_rltd_ind,
            lvl1.fx_incm_cat,
            lvl1.statutory_pay_desc_ind,
            lvl1.statutory_pay_cntpty_ind,
            lvl1.preauth_ind,
            lvl1.qr_cash_ind,
            lvl1.txn_expt_ind,
            lvl1.rntal_ind,
            lvl1.cash_rltd_ind,
            lvl1.cash_dep_ind,
            lvl1.cash_wdrw_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt BETWEEN 20000 AND 25000
                THEN 1
                ELSE 0
            END AS cash_dep_in_rng_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                THEN lvl1.amt
                ELSE 0
            END AS cash_dep_amt,

            CASE
                WHEN lvl1.amt > 0
                 AND lvl1.frgn_kywd IS NOT NULL
                THEN 1
                ELSE 0
            END AS frgn_txn_ind,

            lvl1.frgn_kywd,

            CASE
                WHEN sk_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.pattern
                THEN 1
                ELSE 0
            END AS sens_word_ind,

            CASE
                WHEN sk_p.gambling_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.gambling_pattern
                THEN 1
                ELSE 0
            END AS sens_gmbl_man_ind,

            CASE
                WHEN sk_p.lending_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.lending_pattern
                THEN 1
                ELSE 0
            END AS sens_mony_lend_ind,

            CASE
                WHEN sk_p.terrorism_financing_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.terrorism_financing_pattern
                THEN 1
                ELSE 0
            END AS sens_tf_ind,

            lvl1.ewlt_amt_txn_ind,
            lvl1.ewlt_cnt_txn_ind,

            CASE
                WHEN bt_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE bt_p.pattern
                THEN 1
                ELSE 0
            END AS bank_init_man_ind,

            lvl1.bank_init_key_ind,
            lvl1.util_dr_ind,
            lvl1.intrabnk_ind,
            lvl1.allowed_cr_ind,
            lvl1.allowed_dr_ind,
            lvl1.cashback_ind,
            lvl1.small_txn_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt > 20000
                THEN 1
                ELSE 0
            END AS lrg_dep_ind,

            lvl1.prft_ind,
            lvl1.int_ind,
            lvl1.dvd_ind,
            lvl1.amanah_saham_ind,
            lvl1.chq_ind,

            CASE
                WHEN LEAD(lvl1.cash_wdrw_ind) OVER (
                     PARTITION BY lvl1.wrkf_id,
                                  lvl1.acct_num
                         ORDER BY lvl1.txn_dttm
                     ) = 1
                 AND DATEDIFF(
                     TO_DATE(
                         LEAD(lvl1.txn_dttm) OVER (
                             PARTITION BY lvl1.wrkf_id,
                                          lvl1.acct_num
                                 ORDER BY lvl1.txn_dttm
                         )
                     ),
                     TO_DATE(lvl1.txn_dttm)
                ) <= 3
                THEN 1
                ELSE 0
            END AS cash_wd_within_3d_ind

        FROM (
            SELECT
                base.cal_dt,
                base.gcif,
                base.ucif,
                base.cust_id,
                base.nm,
                base.wrkf_id,
                base.rview_prd,
                base.mo_sal,
                base.anl_sal,
                base.mo_sal_blw_20k_ind,
                base.busn_occp_ind,
                base.chief_exec_ind,
                base.whitelst_salr_ind,
                base.stdnt_ind,
                base.housemaker_ind,
                base.unemployed_ind,
                base.stdnt_ovr_26_age_ind,
                base.prft_mrgn,
                base.incm_recency_ind,
                base.txn_id,
                base.process_date AS txn_dt,

                CAST(
                    FROM_UNIXTIME(
                        UNIX_TIMESTAMP(
                            CONCAT_WS(
                                ' ',
                                CAST(base.process_date AS STRING),
                                LPAD(
                                    CAST(base.process_time AS STRING),
                                    6,
                                    '0'
                                )
                            ),
                            'yyyy-MM-dd HHmmss'
                        ),
                        'yyyy-MM-dd HH:mm:ss'
                    ) AS TIMESTAMP
                ) AS txn_dttm,

                'CURRENT' AS chnl,
                base.acct_id,
                --CAST(base.acct_number AS STRING) AS acct_num, 
                --leading zero would disappear as acct_number come from medtl, change to below to source from acct_3
                base.acct_num,
                base.acct_sub_type,
                base.acct_age_days,
                base.jnt_acct_ind,
                base.jnt_hld_list AS jnt_hld,
                DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
                base.amt,
                base.cntpty,
                base.counterparty_prefix,
                base.emplr_nm,
                base.txn_cat,
                base.txn_desc,

                CASE
                    WHEN base.trans_type_code IN (1, 2) THEN 'D'
                    WHEN base.trans_type_code IN (3, 4) THEN 'C'
                    ELSE NULL
                END AS dr_cr_ind,

                CASE
                    WHEN base.employer_prefix NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND 
                            base.counterparty_prefix = base.employer_prefix

                    THEN 1
                    ELSE 0
                END AS emplr_mtch_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(GAJI|SALARY|ALLOWANCES|PAYROLL|CLAIM|COMMISSION|KOMISYEN|WAGES|WAGE|REMUNERATION|DIRECTOR FEE)'
                    THEN 1
                    ELSE 0
                END AS sal_whitelst_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer = base.up_name
                    THEN 1
                    ELSE 0
                END AS slf_empld_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer <> base.up_name
                    THEN 1
                    ELSE 0
                END AS empd_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'GAJI') > 0
                        THEN 'GAJI'
                    WHEN INSTR(base.txn_desc, 'SALARY') > 0
                        THEN 'SALARY'
                    WHEN INSTR(base.txn_desc, 'ALLOWANCES') > 0
                        THEN 'ALLOWANCES'
                    WHEN INSTR(base.txn_desc, 'PAYROLL') > 0
                        THEN 'PAYROLL'
                    WHEN INSTR(base.txn_desc, 'CLAIM') > 0
                        THEN 'CLAIM'
                    WHEN INSTR(base.txn_desc, 'COMMISSION') > 0
                        THEN 'COMMISSION'
                    WHEN INSTR(base.txn_desc, 'KOMISYEN') > 0
                        THEN 'KOMISYEN'
                    WHEN INSTR(base.txn_desc, 'WAGES') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'WAGE') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'REMUNERATION') > 0
                        THEN 'REMUNERATION'
                    WHEN INSTR(base.txn_desc, 'DIRECTOR FEE') > 0
                        THEN 'DIRECTOR FEE'
                    ELSE NULL
                END AS sal_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(SALARY|GAJI|RENTAL|SEWA|ALLOWANCE|PENSION)'
                    THEN 1
                    ELSE 0
                END AS incm_rltd_ind,

                CASE
                    WHEN base.txn_desc RLIKE '(SALARY|GAJI)'
                        THEN 'SALARY'
                    WHEN base.txn_desc RLIKE '(RENTAL|SEWA)'
                        THEN 'RENTAL'
                    WHEN base.txn_desc RLIKE '(ALLOWANCE)'
                        THEN 'ALLOWANCE'
                    WHEN base.txn_desc RLIKE '(PENSION)'
                        THEN 'PENSION'
                    ELSE NULL
                END AS fx_incm_cat,

                --CASE
                --    WHEN base.txn_desc RLIKE
                --        '(KWSP|LHDN|TABUNG HAJI|ASB|CARSOME)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_desc_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.txn_desc RLIKE
                        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_desc_ind,

                --CASE
                --    WHEN base.counterparty_clean RLIKE
                --        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_cntpty_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.counterparty_clean RLIKE
                        '(KWSP|EPF|LHDN|KWSP CONTRIBUTION|EPF CONTRIBUTION|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_cntpty_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'REV PREAUTH MYDEBIT') > 0
                      OR INSTR(base.txn_desc, 'PRE-AUTH REFUND') > 0
                    THEN 1
                    ELSE 0
                END AS preauth_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'QR CASH REWARDS') > 0
                    THEN 1
                    ELSE 0
                END AS qr_cash_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(PROFIT PAID|INTEREST PAID|DEBIT ADVICE|INTEREST PAYMENT|PROFIT EARNED|DIVIDEND PAID)'
                    THEN 1
                    ELSE 0
                END AS txn_expt_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'RENTAL') > 0
                    THEN 1
                    ELSE 0
                END AS rntal_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'CASH') > 0
                    THEN 1
                    ELSE 0
                END AS cash_rltd_ind,

                CASE
                    WHEN base.trans_type_code IN (3, 4)
                     AND (
                            INSTR(base.txn_desc, 'CASH DEPOSIT') > 0
                         OR INSTR(base.txn_desc, 'CDM CASH DEPOSIT') > 0
                     )
                    THEN 1
                    ELSE 0
                END AS cash_dep_ind,

                CASE
                    WHEN base.trans_type_code IN (1, 2)
                     AND base.txn_desc RLIKE
                        '(CASH WITHDRAWAL|ATM CASH[-]?OUT|ATM WITHDRAWAL|WITHDRAWAL AT MEPS|WITHDRAWAL/?FASTCASH|CARDLESS WITHDRAWAL)'
                    THEN 1
                    ELSE 0
                END AS cash_wdrw_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'TT IN') > 0
                        THEN 'TT IN'
                    WHEN INSTR(base.txn_desc, 'TT CREDIT') > 0
                        THEN 'TT CREDIT'
                    WHEN INSTR(base.txn_desc, 'INWARD TT') > 0
                        THEN 'INWARD TT'
                    WHEN INSTR(base.txn_desc, 'FOREIGN TT') > 0
                        THEN 'FOREIGN TT'
                    WHEN INSTR(base.txn_desc, 'SWIFT TRANSFER') > 0
                        THEN 'SWIFT TRANSFER'
                    WHEN INSTR(base.txn_desc, 'WESTERN UNION') > 0
                        THEN 'WESTERN UNION'
                    WHEN INSTR(base.txn_desc, 'MONEYGRAM') > 0
                        THEN 'MONEYGRAM'
                    WHEN INSTR(base.txn_desc, 'MERCHANTRADE') > 0
                        THEN 'MERCHANTRADE'
                    WHEN INSTR(base.txn_desc, 'REMIT') > 0
                        THEN 'REMIT'
                    WHEN INSTR(base.txn_desc, 'WISE') > 0
                        THEN 'WISE'
                    ELSE NULL
                END AS frgn_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET TOP-UP|BOOST RELOAD|TOUCH.?N GO ADD FUNDS|SHOPEEPAY RELOAD)'
                    THEN 1
                    ELSE 0
                END AS ewlt_amt_txn_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET PAYMENT|BOOST PAYMENT|TNG EWALLET|GRABPAY)'
                    THEN 1
                    ELSE 0
                END AS ewlt_cnt_txn_ind,

                --CASE
                    --WHEN base.txn_desc RLIKE
                    --    '(INTEREST|PROFIT|DIVIDEND PAID|CASHBACK|WELCOME TO MAYBANK|DEBIT ADVICE|ADMINISTRATIVE FEE|ADMIN FEE)'
                    --THEN 1
                    --ELSE 0
                --END AS bank_init_key_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.txn_desc RLIKE
                        '(INTEREST|PROFIT|DIVIDEND\s+PAID|CASHBACK|WELCOME\s+TO\s+MAYBANK|DEBIT\s+ADVICE|ADMINISTRATIVE\s+FEE)'
                    THEN 1
                    ELSE 0
                END AS bank_init_key_ind,

                CASE
                    WHEN base.trans_type_code IN (1, 2)
                     AND base.txn_desc RLIKE
                        '(ESI PAYMENT DEBIT|DEBIT ACCOUNT\\s*-\\s*SI|CMS DIRECT DEBIT)'
                    THEN 1
                    ELSE 0
                END AS util_dr_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(TRANSFER\\s+FR\\s+A/C|TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS intrabnk_ind,

                CASE
                    WHEN base.trans_type_code IN (3, 4) --base.dr_cr_ind = 'C'
                     AND base.txn_desc RLIKE
                        '(FUND\\s+TRANSFER\\s+TO\\s+A/C|TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_cr_ind,

                CASE
                    WHEN base.trans_type_code IN (1, 2)--base.dr_cr_ind = 'D'
                     AND base.txn_desc RLIKE
                        '(TRANSFER\\s+FROM\\s+A/C|TRANSFER\\s+FR\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_dr_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'TTW CAMPAIGN CASHBACK'
                         ) > 0
                      OR INSTR(base.txn_desc, 'CPG') > 0
                    THEN 1
                    ELSE 0
                END AS cashback_ind,

                CASE
                    WHEN base.trans_type_code IN (3, 4)
                     AND base.amt > 0
                     AND base.amt < 100
                    THEN 1
                    ELSE 0
                END AS small_txn_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'PROFIT') > 0
                    THEN 1
                    ELSE 0
                END AS prft_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'INTEREST') > 0
                    THEN 1
                    ELSE 0
                END AS int_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'DIVIDEND') > 0
                    THEN 1
                    ELSE 0
                END AS dvd_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'AMANAH SAHAM') > 0
                    THEN 1
                    ELSE 0
                END AS amanah_saham_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'CHQ') > 0
                      OR INSTR(base.txn_desc, 'CHEQUE') > 0
                    THEN 1
                    ELSE 0
                END AS chq_ind

            FROM (
                SELECT
                    cust_acct.gcif,
                    cust_acct.cust_id,
                    cust_acct.ucif,
                    cust_acct.wrkf_id,
                    cust_acct.nm,
                    cust_acct.cal_dt,
                    UPPER(COALESCE(cust_acct.nm, '')) AS up_name,
                    cust_acct.acct_id,
                    cust_acct.acct_num,
                    cust_acct.acct_sub_type,
                    cust_acct.acct_age_days,
                    cust_acct.txn_strt_dt,
                    cust_acct.txn_end_dt,
                    cust_acct.rview_prd,
                    cust_acct.mo_sal,
                    cust_acct.anl_sal,
                    cust_acct.mo_sal_blw_20k_ind,
                    cust_acct.busn_occp_ind,
                    cust_acct.chief_exec_ind,
                    cust_acct.whitelst_salr_ind,
                    cust_acct.stdnt_ind,
                    cust_acct.housemaker_ind,
                    cust_acct.unemployed_ind,
                    cust_acct.stdnt_ovr_26_age_ind,
                    cust_acct.prft_mrgn,
                    cust_acct.incm_recency_ind,
                    cust_acct.emplr AS emplr_nm,
                    UPPER(COALESCE(cust_acct.emplr, '')) AS up_employer,

                    TRIM(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(
                                UPPER(
                                    COALESCE(
                                        SUBSTR(
                                            TRIM(cust_acct.emplr),
                                            1,
                                            20
                                        ),
                                        ''
                                    )
                                ),
                                '[^A-Z0-9 ]',
                                ' '
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS employer_prefix,

                    cust_acct.jnt_acct_ind,
                    cust_acct.jnt_hld_list,
                    medtl.tran_src_cd_id AS txn_id,
                    medtl.customer_number,
                    medtl.acct_number,
                    medtl.process_date,
                    medtl.process_time,
                    medtl.amount AS amt,
                    --medtl.counterparty_name AS cntpty, -- 27/10/26
                    TRIM(
                        REGEXP_REPLACE(
                            REPLACE(
                                UPPER(COALESCE(medtl.counterparty_name, '')),
                                '*',
                                ''
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS cntpty,

                    TRIM(
                        REGEXP_REPLACE(
                            UPPER(
                                COALESCE(
                                    medtl.counterparty_name,
                                    ''
                                )
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS counterparty_clean,

                    SUBSTR(
                        TRIM(
                            REGEXP_REPLACE(
                                REGEXP_REPLACE(
                                    UPPER(
                                        COALESCE(
                                            medtl.counterparty_name,
                                            ''
                                        )
                                    ),
                                    '[^A-Z0-9\\-\\/ ]',
                                    ''
                                ),
                                '\\s+',
                                ' '
                            )
                        ),
                        1,
                        20
                    ) AS counterparty_prefix,

                    medtl.trans_type_code,

                    --UPPER(
                    --    CONCAT_WS(
                    --        ' ',
                    --        CONCAT_WS(
                    --            '\t\t\t',
                    --            tran_ref.tran_desc,
                    --            CAST(medtl.amount AS STRING)
                    --        ),
                    --        medtl.desc_1
                    --    )
                    --) AS txn_desc,

                    --DISCREPANCY EDIT
                    UPPER(
                        CONCAT_WS(
                            ' ',
                            CONCAT_WS(
                                '\t\t\t',
                                tran_ref.tran_desc,
                                CAST(medtl.amount AS STRING)
                            ),
                            medtl.counterparty_name,
                            medtl.oth_pymt_dtls,
                            medtl.recipient_ref,
                            medtl.serial_number
                        ) 
                    ) AS txn_desc,
                    tran_ref.tran_desc as txn_cat,

                    medtl.trans_source_code,
                    medtl.external_trans_code,
                    medtl.product

                FROM (
                    SELECT
                        gcif,
                        ucif,
                        cust_id,
                        nm,
                        cal_dt,
                        wrkf_id,
                        acct_id,
                        acct_num,
                        CAST(acct_num AS BIGINT) AS acct_num_bigint,
                        acct_sub_type,
                        txn_strt_dt,
                        txn_end_dt,
                        rview_prd,
                        acct_age_days,
                        mo_sal,
                        anl_sal,
                        mo_sal_blw_20k_ind,
                        busn_occp_ind,
                        chief_exec_ind,
                        whitelst_salr_ind,
                        stdnt_ind,
                        housemaker_ind,
                        unemployed_ind,
                        stdnt_ovr_26_age_ind,
                        prft_mrgn,
                        incm_recency_ind,
                        emplr,
                        jnt_acct_ind,
                        jnt_hld_list

                    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")

                    WHERE LENGTH(acct_num)=12 
                      AND SUBSTR(acct_num,1,1) IN ('0','1','5')
                      AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) cust_acct

                INNER JOIN (
                    SELECT
                        tran_src_cd_id,
                        customer_number,
                        acct_number,
                        process_date,
                        process_time,
                        amount,
                        counterparty_name,
                        trans_type_code,
                        desc_1,
                        oth_pymt_dtls,
                        recipient_ref,
                        serial_number,
                        trans_source_code,
                        external_trans_code,
                        product,
                        year,
                        month,
                        day

                    FROM getObjectName("L","si100001_cbs_medtl","BDC_Hive.my_eprd_tb_si","D","HIVE")

                    WHERE trans_type_code <> 5
                    AND (
                        (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                            AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                            AND (
                                month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                    AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                )
                            )

                            AND (
                                month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                    AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                )
                            )
                        )

                        OR (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                            AND (
                                (
                                    year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' 
                                    AND (
                                        month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                            AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                        )
                                    )
                                )

                                OR (
                                    year > '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                                    AND year < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                                )

                                OR (
                                    year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                                    AND (
                                        month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                            AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                        )
                                    )
                                )
                            )
                        )
                    )
                ) medtl
                    ON cust_acct.acct_num_bigint = medtl.acct_number
					--cust_acct.acct_num = medtl.acct_number
            --medtl acct_number is bigint so we need to cast the smaller dataset 
            --which is cust_acct to the same datatype then only it can join
            --or else leading zero account would be excluded

                LEFT JOIN (
                    SELECT DISTINCT
                        src_chnl_cd,
                        tran_cd,
                        prod_type,
                        tran_desc
                    FROM getObjectName("L","tran_ref_core","BDC_Hive.my_eprd_tb_utl","D","HIVE")
                ) tran_ref
                    ON medtl.trans_source_code = tran_ref.src_chnl_cd
                   AND medtl.external_trans_code = tran_ref.tran_cd
                   AND medtl.product = tran_ref.prod_type

            ) base

        ) lvl1

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Gambling'
                                     AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS gambling_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Money Lending'
                             AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Money Lending'
                                     AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS lending_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Terrorism Financing'
                             AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Terrorism Financing'
                                     AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS terrorism_financing_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern
            FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE") a
					
            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) sk_p

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(COALESCE(tran_desc,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(COALESCE(tran_desc,'')) <> ''
                                    THEN UPPER(TRIM(tran_desc))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern

            FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") a

            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) bt_p

    ) lvl2

) combined_txn;