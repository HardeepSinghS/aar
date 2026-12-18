
INSERT OVERWRITE TABLE getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(txn.gcif AS STRING) gcif,
    CAST(ca.ucif AS BIGINT) ucif,
    CAST(ca.wrkf_id AS STRING) wrkf_id,
    CAST(ca.cust_id AS STRING) cust_id,
    CAST(ca.rview_prd AS STRING) rview_prd,
    CAST(txn.acct_num AS STRING) acct_num,
    CAST(txn.rview_mo AS STRING) rview_mo,
    CAST(txn.cntpty AS STRING) cntpty,
    CAST(txn.fx_incm_cat AS STRING) fx_incm_cat,
    CAST(txn.txn_cnt AS BIGINT) txn_cnt,
    CAST(txn.cntpty_dr_amt AS DECIMAL(18,6)) cntpty_dr_amt,
    CAST(txn.cntpty_dr_cnt AS BIGINT) cntpty_dr_cnt,
    CAST(txn.cntpty_cr_amt AS DECIMAL(18,6)) cntpty_cr_amt,
    CAST(txn.cntpty_cr_cnt AS BIGINT) cntpty_cr_cnt,
    CAST(txn.cntpty_incm_cr_amt AS DECIMAL(18,6)) cntpty_incm_cr_amt,
    CAST(txn.cntpty_incm_cr_cnt AS BIGINT) cntpty_incm_cr_cnt,
    CAST(txn.cntpty_rcur_cr_amt AS DECIMAL(18,6)) cntpty_rcur_cr_amt,
    CAST(txn.cntpty_rcur_cr_cnt AS BIGINT) cntpty_rcur_cr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_REV_CNTPTY_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE	
FROM (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num
    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) ca

INNER JOIN (
    SELECT
        gcif,
        acct_num,
        rview_mo,
        cntpty,
        fx_incm_cat,

        COUNT(*) AS txn_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_dr_amt,

        COUNT(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN 1
            END
        ) AS cntpty_dr_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_cr_amt,

        COUNT(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN 1
            END
        ) AS cntpty_cr_cnt,

        -- SUM(
            -- CASE
                -- WHEN dr_cr_ind = 'C'
                 -- AND incm_rltd_ind = 1
                -- THEN COALESCE(amt, 0)
                -- ELSE 0
            -- END
        -- ) AS cntpty_incm_cr_amt,

        -- COUNT(
            -- CASE
                -- WHEN dr_cr_ind = 'C'
                 -- AND incm_rltd_ind = 1
                -- THEN 1
            -- END
        -- ) AS cntpty_incm_cr_cnt

        --DISCREPANCY EDIT
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_desc_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_incm_cr_amt,

        --DISCREPANCY EDIT
        COUNT(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_desc_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                THEN 1
            END
        ) AS cntpty_incm_cr_cnt,

        --DISCREPANCY EDIT
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_cntpty_ind = 0
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_rcur_cr_amt,

        --DISCREPANCY EDIT
        COUNT(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_cntpty_ind = 0
                THEN 1
            END
        ) AS cntpty_rcur_cr_cnt

	FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

    GROUP BY
        gcif,
        acct_num ,
        rview_mo,
        cntpty,
        fx_incm_cat
) txn
    ON ca.acct_num = txn.acct_num;