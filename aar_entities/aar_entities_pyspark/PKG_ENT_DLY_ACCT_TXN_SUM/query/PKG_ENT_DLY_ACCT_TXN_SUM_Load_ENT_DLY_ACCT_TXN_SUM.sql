
INSERT OVERWRITE TABLE getObjectName("L","ent_dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(a.rview_prd AS STRING) rview_prd,
    CAST(a.rview_mo AS STRING) rview_mo,
    (TO_DATE(a.txn_dt)) txn_dt,
    CAST(a.chnl AS STRING) chnl,
    CAST(a.gcif AS STRING) gcif,
    CAST(a.ucif AS BIGINT) ucif,
    CAST(a.cust_id AS STRING) cust_id,
    CAST(a.wrkf_id AS STRING) wrkf_id,
    CAST(a.acct_id AS BIGINT) acct_id,
    CAST(a.acct_num AS STRING) acct_num,
    CAST(a.industry_type AS STRING) industry_type,
    CAST(a.v_legal_structure AS STRING) v_legal_structure,
    CAST(a.v_org_size AS STRING) v_org_size,
    CAST(a.dly_cr_amt AS DECIMAL(20,2)) dly_cr_amt,
    CAST(a.dly_cr_cnt AS BIGINT) dly_cr_cnt,
    CAST(a.dly_dr_amt AS DECIMAL(20,2)) dly_dr_amt,
    CAST(a.dly_dr_cnt AS BIGINT) dly_dr_cnt,
    CAST(a.dly_small_gmbl_cr_cnt AS BIGINT) dly_small_gmbl_cr_cnt,
    CAST(a.dly_g10_gmbl_cr_ind AS TINYINT) dly_g10_gmbl_cr_ind,
    CAST(a.sens_gmbl_kywd_list AS ARRAY<STRING>) sens_gmbl_kywd_list,
    CAST(a.br6_dly_clean_cr_threshold AS DECIMAL(20,2)) br6_dly_clean_cr_threshold,
    CAST(a.br6_dly_clean_cr_amt AS DECIMAL(20,2)) br6_dly_clean_cr_amt,
    CAST(a.br6_dly_clean_dr_amt AS DECIMAL(20,2)) br6_dly_clean_dr_amt,
    CAST(a.br6_dly_clean_dr_cr_ratio AS DECIMAL(7,2)) br6_dly_clean_dr_cr_ratio,
    CAST(
        CASE
            WHEN a.br6_dly_clean_cr_amt > 0
             AND a.br6_dly_clean_cr_threshold > 1
             AND a.br6_dly_clean_cr_amt > a.br6_dly_clean_cr_threshold
             AND a.br6_dly_clean_dr_amt > 0
             AND (a.br6_dly_clean_dr_amt / a.br6_dly_clean_cr_amt) > 0.95
                THEN 1
            ELSE 0
        END AS TINYINT
    ) br6_dly_passthrough_ind,
    CAST(a.br8_dly_clean_cr_amt AS DECIMAL(20,2)) br8_dly_clean_cr_amt,
    CAST(a.br10_dly_clean_cr_threshold AS DECIMAL(20,2)) br10_dly_clean_cr_threshold,
    CAST(a.br10_dly_clean_cr_amt AS DECIMAL(20,2)) br10_dly_clean_cr_amt,
    CAST(a.br10_dly_clean_dr_amt AS DECIMAL(20,2)) br10_dly_clean_dr_amt,
    CAST(a.br10_dly_clean_dr_cr_ratio AS DECIMAL(7,2)) br10_dly_clean_dr_cr_ratio,
    CAST(
        CASE
            WHEN a.br10_dly_clean_cr_threshold > 0
             AND a.br10_dly_clean_cr_amt > 0
             AND a.br10_dly_clean_cr_amt >= a.br10_dly_clean_cr_threshold
             AND (a.br10_dly_clean_dr_amt / a.br10_dly_clean_cr_amt) >= 0.9
                THEN 1
            ELSE 0
        END AS TINYINT
    ) br10_passthrough_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_DLY_ACCT_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        cust_acct.cal_dt,
        cust_acct.rview_prd,
        dv_txn.rview_mo,
        dv_txn.txn_dt,
        dv_txn.chnl,
        cust_acct.gcif,
        cust_acct.ucif,
        cust_acct.cust_id,
        cust_acct.wrkf_id,
        cust_acct.acct_id,
        cust_acct.acct_num,
        cust.industry_type,
        cust.v_legal_structure,
        cust.v_org_size,
        dv_txn.dly_cr_amt,
        dv_txn.dly_cr_cnt,
        dv_txn.dly_dr_amt,
        dv_txn.dly_dr_cnt,
        dv_txn.dly_small_gmbl_cr_cnt,
        CASE WHEN dv_txn.dly_small_gmbl_cr_cnt >= 10 THEN 1 ELSE 0 END AS dly_g10_gmbl_cr_ind,
        dv_txn.sens_gmbl_kywd_list,
        CASE
            WHEN cust.industry_type = 'Services & Other Sectors N.E.C'
             AND cust.v_legal_structure IN ('PROF', 'SOLE', 'PTNR')
                THEN 8000
            WHEN cust.industry_type = 'Manufacturing.'
             AND cust.v_legal_structure IN ('PROF', 'SOLE', 'PTNR')
                THEN 41000
            ELSE NULL
        END AS br6_dly_clean_cr_threshold,
        dv_txn.br6_dly_clean_cr_amt,
        dv_txn.br6_dly_clean_dr_amt,
        CASE
            WHEN COALESCE(dv_txn.br6_dly_clean_dr_amt, 0) > 0
             AND COALESCE(dv_txn.br6_dly_clean_cr_amt, 0) > 0
                THEN ROUND(dv_txn.br6_dly_clean_dr_amt / dv_txn.br6_dly_clean_cr_amt, 2)
            ELSE NULL
        END AS br6_dly_clean_dr_cr_ratio,
        dv_txn.br8_dly_clean_cr_amt,
        CASE
            WHEN cust.v_org_size = 'MC'
             AND cust.v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
                THEN 25000
            WHEN cust.v_org_size = 'MI'
             AND cust.v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
                THEN 50000
            ELSE NULL
        END AS br10_dly_clean_cr_threshold,
        dv_txn.br10_dly_clean_cr_amt,
        dv_txn.br10_dly_clean_dr_amt,
        CASE
            WHEN COALESCE(dv_txn.br10_dly_clean_dr_amt, 0) > 0
             AND COALESCE(dv_txn.br10_dly_clean_cr_amt, 0) > 0
                THEN ROUND(dv_txn.br10_dly_clean_dr_amt / dv_txn.br10_dly_clean_cr_amt, 2)
            ELSE NULL
        END AS br10_dly_clean_dr_cr_ratio
    FROM
    (
        SELECT
            cal_dt,
            rview_prd,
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
            acct_age_days
        FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND prod_hldng_type = 'CASA'
          AND acct_incl_ind = 1
    ) cust_acct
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
        ON cust_acct.ucif = cust.ucif
    LEFT JOIN
    (
        SELECT
            chnl,
            acct_num,
            txn_dt,
            rview_mo,
            SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dly_cr_amt,
            SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS dly_cr_cnt,
            SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS dly_dr_amt,
            SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS dly_dr_cnt,
            SUM(
                CASE
                    WHEN dr_cr_ind = 'C'
                     AND small_txn_ind = 1
                     AND sens_gmbl_man_ind = 1
                     AND sens_legal_gmbl_man_cntpty_ind = 0
                     AND TRIM(UPPER(txn_cat)) IN ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C', 'CASH DEPOSIT', 'CDM CASH DEPOSIT')
                        THEN 1
                    ELSE 0
                END
            ) AS dly_small_gmbl_cr_cnt,
            COLLECT_SET(
                CASE
                    WHEN dr_cr_ind = 'C'
                     AND small_txn_ind = 1
                     AND sens_gmbl_man_ind = 1
                     AND sens_legal_gmbl_man_cntpty_ind = 0
                     AND TRIM(UPPER(txn_cat)) IN ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C', 'CASH DEPOSIT', 'CDM CASH DEPOSIT')
                        THEN sens_gmbl_kywd
                    ELSE NULL
                END
            ) AS sens_gmbl_kywd_list,
            SUM(
                CASE
                    WHEN dr_cr_ind = 'C'
                     AND internal_transfers_desc_ind = 0
                     AND passthrough_txn_cat_incl_ind = 1
                        THEN amt
                    ELSE 0
                END
            ) AS br6_dly_clean_cr_amt,
            SUM(
                CASE
                    WHEN dr_cr_ind = 'D'
                     AND internal_transfers_desc_ind = 0
                     AND passthrough_txn_cat_incl_ind = 1
                        THEN amt
                    ELSE 0
                END
            ) AS br6_dly_clean_dr_amt,
            SUM(
                CASE
                    WHEN dr_cr_ind = 'C'
                     AND new_acct_cr_txn_cat_incl_ind = 1
                        THEN amt
                    ELSE 0
                END
            ) AS br8_dly_clean_cr_amt,
            SUM(
                CASE
                    WHEN dr_cr_ind = 'C'
                     AND statutory_pay_ind = 0
                     AND qr_cash_ind = 0
                     AND amanah_saham_ind = 0
                        THEN amt
                    ELSE 0
                END
            ) AS br10_dly_clean_cr_amt,
            SUM(
                CASE
                    WHEN dr_cr_ind = 'D'
                     AND statutory_pay_ind = 0
                     AND qr_cash_ind = 0
                     AND amanah_saham_ind = 0
                     AND util_dr_ind = 0
                     AND br10_dr_txn_cat_incl_ind = 1
                        THEN amt
                    ELSE 0
                END
            ) AS br10_dly_clean_dr_amt
        FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND reversal_ind = 0
          AND monetary_txn_ind = 1
        GROUP BY
            txn_dt,
            chnl,
            acct_num,
            rview_mo
    ) dv_txn
        ON cust_acct.acct_num = dv_txn.acct_num
) a
;
