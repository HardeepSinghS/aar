
INSERT OVERWRITE TABLE getObjectName("L","aar_acct_actv_mo_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH valid_txn AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        dr_cr_ind,
        cntpty,
        txn_cat,
        amt
    FROM getObjectName("L","ent_dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND monetary_txn_ind = 1
      AND reversal_ind = 0
),

acct_ref AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo
    FROM getObjectName("L","ent_acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

acct_summ_txn AS (
    SELECT
        acct_num,
        rview_mo,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dep_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS dep_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS wdrw_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS wdrw_cnt
    FROM valid_txn
    GROUP BY acct_num, rview_mo
),

combined_actv AS (
    -- 1. Debit breakdown by counterparty
    SELECT
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        cntpty,
        CAST(NULL AS STRING) AS desc,
        'debit' AS cat,
        CAST(NULL AS DECIMAL(18,6)) AS dep_amt,
        CAST(NULL AS BIGINT) AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6)) AS wdrw_amt,
        CAST(NULL AS BIGINT) AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6)) AS tot_amt,
        CAST(COUNT(*) AS BIGINT) AS tot_cnt
    FROM valid_txn
    WHERE dr_cr_ind = 'D'
    GROUP BY wrkf_id, gcif, ucif, acct_num, rview_mo, cntpty

    UNION ALL

    -- 2. Credit breakdown by counterparty
    SELECT
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        cntpty,
        CAST(NULL AS STRING) AS desc,
        'credit' AS cat,
        CAST(NULL AS DECIMAL(18,6)) AS dep_amt,
        CAST(NULL AS BIGINT) AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6)) AS wdrw_amt,
        CAST(NULL AS BIGINT) AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6)) AS tot_amt,
        CAST(COUNT(*) AS BIGINT) AS tot_cnt
    FROM valid_txn
    WHERE dr_cr_ind = 'C'
    GROUP BY wrkf_id, gcif, ucif, acct_num, rview_mo, cntpty

    UNION ALL

    -- 3. Withdrawal breakdown by transaction category
    SELECT
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        CAST(NULL AS STRING) AS cntpty,
        txn_cat AS desc,
        'withdrawal' AS cat,
        CAST(NULL AS DECIMAL(18,6)) AS dep_amt,
        CAST(NULL AS BIGINT) AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6)) AS wdrw_amt,
        CAST(NULL AS BIGINT) AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6)) AS tot_amt,
        CAST(COUNT(*) AS BIGINT) AS tot_cnt
    FROM valid_txn
    WHERE dr_cr_ind = 'D'
    GROUP BY wrkf_id, gcif, ucif, acct_num, rview_mo, txn_cat

    UNION ALL

    -- 4. Deposit breakdown by transaction category
    SELECT
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        CAST(NULL AS STRING) AS cntpty,
        txn_cat AS desc,
        'deposit' AS cat,
        CAST(NULL AS DECIMAL(18,6)) AS dep_amt,
        CAST(NULL AS BIGINT) AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6)) AS wdrw_amt,
        CAST(NULL AS BIGINT) AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6)) AS tot_amt,
        CAST(COUNT(*) AS BIGINT) AS tot_cnt
    FROM valid_txn
    WHERE dr_cr_ind = 'C'
    GROUP BY wrkf_id, gcif, ucif, acct_num, rview_mo, txn_cat

    UNION ALL

    -- 5. Monthly account summary spine (strictly 1 row per account + review month)
    SELECT
        r.wrkf_id,
        r.gcif,
        r.ucif,
        r.acct_num,
        r.rview_mo,
        CAST(NULL AS STRING) AS cntpty,
        CAST(NULL AS STRING) AS desc,
        'acct_summ' AS cat,
        CAST(COALESCE(t.dep_amt, 0) AS DECIMAL(18,6)) AS dep_amt,
        CAST(COALESCE(t.dep_cnt, 0) AS BIGINT) AS dep_cnt,
        CAST(COALESCE(t.wdrw_amt, 0) AS DECIMAL(18,6)) AS wdrw_amt,
        CAST(COALESCE(t.wdrw_cnt, 0) AS BIGINT) AS wdrw_cnt,
        CAST(NULL AS DECIMAL(18,6)) AS tot_amt,
        CAST(NULL AS BIGINT) AS tot_cnt
    FROM acct_ref r
    LEFT JOIN acct_summ_txn t
        ON r.acct_num = t.acct_num
       AND r.rview_mo = t.rview_mo
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(cntpty AS STRING) cntpty,
    CAST(desc AS STRING) desc,
    CAST(cat AS STRING) cat,
    CAST(dep_amt AS DECIMAL(18,6)) dep_amt,
    CAST(dep_cnt AS BIGINT) dep_cnt,
    CAST(wdrw_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(wdrw_cnt AS BIGINT) wdrw_cnt,
    CAST(tot_amt AS DECIMAL(18,6)) tot_amt,
    CAST(tot_cnt AS BIGINT) tot_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_AAR_ACCT_ACTV_MO_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM combined_actv
;
