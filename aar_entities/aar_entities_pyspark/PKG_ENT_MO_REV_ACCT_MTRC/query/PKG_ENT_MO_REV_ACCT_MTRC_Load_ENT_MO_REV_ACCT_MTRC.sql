
INSERT OVERWRITE TABLE getObjectName("L","ent_mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(acct.gcif AS STRING) gcif,
    CAST(acct.ucif AS BIGINT) ucif,
    CAST(acct.wrkf_id AS STRING) wrkf_id,
    CAST(acct.cust_id AS STRING) cust_id,
    CAST(acct.rview_prd AS STRING) rview_prd,
    CAST(acct.acct_num AS STRING) acct_num,
    CAST(acct.prod_hldng_type AS STRING) prod_hldng_type,
    CAST(acct.rview_mo AS STRING) rview_mo,
    CAST(cust.industry_type AS STRING) industry_type,
    CAST(cust.v_legal_structure AS STRING) v_legal_structure,
    CAST(cust.v_org_size AS STRING) v_org_size,
    CAST(COALESCE(txn.bank_init_amt, 0) AS DECIMAL(20,2)) mo_bank_init_amt,
    CAST(COALESCE(txn.non_bank_init_amt, 0) AS DECIMAL(20,2)) mo_non_bank_init_amt,
    CAST(COALESCE(txn.tot_mo_cr_amt, 0) AS DECIMAL(20,2)) tot_mo_cr_amt,
    CAST(COALESCE(txn.tot_mo_dr_amt, 0) AS DECIMAL(20,2)) tot_mo_dr_amt,
    CAST(COALESCE(txn.tot_amt, 0) AS DECIMAL(20,2)) tot_amt,
    CAST(COALESCE(txn.tot_mo_cr_cnt, 0) AS INT) tot_mo_cr_cnt,
    CAST(COALESCE(txn.tot_mo_dr_cnt, 0) AS INT) tot_mo_dr_cnt,
    CAST(COALESCE(txn.tot_txn_cnt, 0) AS INT) tot_txn_cnt,
    CAST(COALESCE(txn.fl_1_mo_clean_cr_amt, 0) AS DECIMAL(20,2)) fl_1_mo_clean_cr_amt,
    CAST(COALESCE(txn.fl_5_frgn_cr_amt, 0) AS DECIMAL(20,2)) fl_5_frgn_cr_amt,
    CAST(COALESCE(txn.fl_6_mo_passthrough_cr_amt, 0) AS DECIMAL(20,2)) fl_6_mo_passthrough_cr_amt,
    CAST(COALESCE(txn.fl_6_mo_passthrough_dr_amt, 0) AS DECIMAL(20,2)) fl_6_mo_passthrough_dr_amt,
    CAST(COALESCE(txn.fl_7_mo_single_cp_cr_amt, 0) AS DECIMAL(20,2)) fl_7_mo_single_cp_cr_amt,
    CAST(
        CASE
            WHEN cust.industry_type = 'Services & Other Sectors N.E.C'
             AND cust.v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND cust.v_org_size IN ('MC', 'MI')
                THEN 240000
            WHEN cust.industry_type = 'Manufacturing.'
             AND cust.v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND cust.v_org_size IN ('MC', 'MI')
                THEN 1230000
            ELSE NULL
        END AS DECIMAL(20,2)
    ) fl_9_mo_cash_dep_threshold,
    CAST(COALESCE(txn.fl_9_mo_cash_dep_amt, 0) AS DECIMAL(20,2)) fl_9_mo_cash_dep_amt,
    CAST(COALESCE(txn.fl_10_mo_cash_wdrw_cnt, 0) AS INT) fl_10_mo_cash_wdrw_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_MO_REV_ACCT_MTRC'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT *
    FROM getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
) acct
LEFT JOIN
(
    SELECT
        ucif,
        industry_type,
        v_legal_structure,
        v_org_size
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust
    ON acct.ucif = cust.ucif
LEFT JOIN
(
    SELECT
        ucif,
        acct_num,
        rview_mo,
        SUM(CASE WHEN bank_init_man_ind = 1 THEN amt ELSE 0 END) AS bank_init_amt,
        SUM(CASE WHEN bank_init_man_ind = 0 THEN amt ELSE 0 END) AS non_bank_init_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS tot_mo_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS tot_mo_dr_amt,
        SUM(amt) AS tot_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS tot_mo_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS tot_mo_dr_cnt,
        COUNT(*) AS tot_txn_cnt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND excessive_cr_txn_cat_incl_ind = 1
                 AND investment_desc_ind = 0
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS fl_1_mo_clean_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND frgn_txn_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS fl_5_frgn_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND passthrough_txn_cat_incl_ind = 1
                 AND internal_transfers_desc_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS fl_6_mo_passthrough_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND passthrough_txn_cat_incl_ind = 1
                 AND internal_transfers_desc_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS fl_6_mo_passthrough_dr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND investment_desc_ind = 0
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS fl_7_mo_single_cp_cr_amt,
        SUM(CASE WHEN cash_dep_ind = 1 THEN amt ELSE 0 END) AS fl_9_mo_cash_dep_amt,
        SUM(CASE WHEN cash_wdrw_ind = 1 THEN 1 ELSE 0 END) AS fl_10_mo_cash_wdrw_cnt
    FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND monetary_txn_ind = 1
      AND reversal_ind = 0
    GROUP BY
        ucif,
        acct_num,
        rview_mo
) txn
    ON acct.acct_num = txn.acct_num
   AND acct.rview_mo = txn.rview_mo
;
