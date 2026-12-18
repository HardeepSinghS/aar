
INSERT OVERWRITE TABLE getObjectName("L","ent_remt_ctry_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
-- =====================================================================
-- NON-DOMESTIC CONSISTENCY RULE 1
-- 1 = No new country in current 12 months
-- 0 = New country detected
-- =====================================================================
WITH remt_base AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_prd,
        txn_strt_dt,
        txn_end_dt,
        prior_12m_strt_dt,
        prior_12m_end_dt,
        acct_opnd_dt,
        acct_age_days,
        dr_cr_ind,
        period_label,
        ctry_cd
    FROM getObjectName("L","ent_remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

acct_ctry_sets AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_prd,
        txn_strt_dt,
        txn_end_dt,
        prior_12m_strt_dt,
        prior_12m_end_dt,
        acct_opnd_dt,
        acct_age_days,
        MAX(CASE WHEN period_label = 'p12m' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12m_cr_ctry,
        MAX(CASE WHEN period_label = 'c12m' AND dr_cr_ind = 'C' THEN country_array END) AS current_12m_cr_ctry,
        MAX(CASE WHEN period_label = 'p12m' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12m_dr_ctry,
        MAX(CASE WHEN period_label = 'c12m' AND dr_cr_ind = 'D' THEN country_array END) AS current_12m_dr_ctry
    FROM (
        SELECT
            cal_dt,
            wrkf_id,
            gcif,
            ucif,
            acct_num,
            rview_prd,
            txn_strt_dt,
            txn_end_dt,
            prior_12m_strt_dt,
            prior_12m_end_dt,
            acct_opnd_dt,
            acct_age_days,
            dr_cr_ind,
            period_label,
            COLLECT_SET(ctry_cd) AS country_array
        FROM remt_base
        GROUP BY
            cal_dt,
            wrkf_id,
            gcif,
            ucif,
            acct_num,
            rview_prd,
            txn_strt_dt,
            txn_end_dt,
            prior_12m_strt_dt,
            prior_12m_end_dt,
            acct_opnd_dt,
            acct_age_days,
            dr_cr_ind,
            period_label
    ) x
    GROUP BY
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_prd,
        txn_strt_dt,
        txn_end_dt,
        prior_12m_strt_dt,
        prior_12m_end_dt,
        acct_opnd_dt,
        acct_age_days
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(a.wrkf_id AS STRING) wrkf_id,
    CAST(a.gcif AS STRING) gcif,
    CAST(a.ucif AS BIGINT) ucif,
    CAST(a.acct_num AS STRING) acct_num,
    CAST(a.rview_prd AS STRING) rview_prd,
    (TO_DATE(a.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(a.txn_end_dt)) txn_end_dt,
    (TO_DATE(a.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(a.prior_12m_end_dt)) prior_12m_end_dt,
    (TO_DATE(a.acct_opnd_dt)) acct_opnd_dt,
    CAST(a.acct_age_days AS INT) acct_age_days,
    CAST(a.prior_12m_cr_ctry AS ARRAY<STRING>) prior_12m_cr_ctry,
    CAST(a.current_12m_cr_ctry AS ARRAY<STRING>) current_12m_cr_ctry,
    CAST(a.prior_12m_dr_ctry AS ARRAY<STRING>) prior_12m_dr_ctry,
    CAST(a.current_12m_dr_ctry AS ARRAY<STRING>) current_12m_dr_ctry,
    CAST(
        CASE
            WHEN SIZE(ARRAY_EXCEPT(COALESCE(a.current_12m_cr_ctry, ARRAY()), COALESCE(a.prior_12m_cr_ctry, ARRAY()))) = 0
                THEN 1
            ELSE 0
        END AS TINYINT
    ) cr_ctry_cnsty_ind,
    CAST(
        CASE
            WHEN SIZE(ARRAY_EXCEPT(COALESCE(a.current_12m_dr_ctry, ARRAY()), COALESCE(a.prior_12m_dr_ctry, ARRAY()))) = 0
                THEN 1
            ELSE 0
        END AS TINYINT
    ) dr_ctry_cnsty_ind,
    CAST(
        CASE
            WHEN SIZE(ARRAY_EXCEPT(COALESCE(a.current_12m_cr_ctry, ARRAY()), COALESCE(a.prior_12m_cr_ctry, ARRAY()))) = 0
             AND SIZE(ARRAY_EXCEPT(COALESCE(a.current_12m_dr_ctry, ARRAY()), COALESCE(a.prior_12m_dr_ctry, ARRAY()))) = 0
                THEN 1
            ELSE 0
        END AS TINYINT
    ) whitelist_frgn_ctry_cnsty_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_REMT_CTRY_CNSTY'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM acct_ctry_sets a
;
