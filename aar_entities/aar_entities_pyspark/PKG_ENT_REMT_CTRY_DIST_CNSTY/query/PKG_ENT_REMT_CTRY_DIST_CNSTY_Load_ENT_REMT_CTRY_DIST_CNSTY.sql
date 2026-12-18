
INSERT OVERWRITE TABLE getObjectName("L","ent_remt_ctry_dist_cnsty","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH estr_tagging_raw AS (
    SELECT DISTINCT
        wim.v_external_instance_id AS workflow_id,
        LPAD(CAST(cr.v_cust_cif_id AS STRING), 9, '0') AS gcif,
        LPAD(CAST(wim.v_primary_entity_id AS STRING), 16, '0') AS ucif_pad,
        COALESCE(crra.f_estr_download, 'NA') AS raise_estr,
        CAST(wim.d_updated_dtm AS DATE) AS review_date
    FROM getObjectName("L","si553014_trt_party_global","BDC_Hive.sg_eprd_tb_si","D","HIVE") pg
    INNER JOIN getObjectName("L","si553016_trt_party_local","BDC_Hive.sg_eprd_tb_si","D","HIVE") pl
        ON LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(pl.v_ucif_id AS STRING), 16, '0')
       AND pl.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
       AND pl.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
       AND pl.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    INNER JOIN getObjectName("L","si553001_trt_cross_reference","BDC_Hive.sg_eprd_tb_si","D","HIVE") cr
        ON LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(cr.v_ucif_id AS STRING), 16, '0')
       AND cr.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
       AND cr.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
       AND cr.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    INNER JOIN getObjectName("L","si557005_workflow_instance_mgr","BDC_Hive.my_eprd_tb_si","D","HIVE") wim
        ON LPAD(CAST(wim.v_primary_entity_id AS STRING), 16, '0') = LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0')
       AND wim.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
       AND wim.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
       AND wim.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    LEFT JOIN getObjectName("L","si557001_crr_risk_rating_approval","BDC_Hive.my_eprd_tb_si","D","HIVE") crra
        ON LPAD(CAST(crra.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(pg.v_ucif_id AS STRING), 16, '0')
       AND crra.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
       AND crra.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
       AND crra.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    WHERE pg.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND pg.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND pg.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND wim.v_extn_column_1 NOT LIKE 'CSC'
      AND wim.v_status = 'COMPLETED'
      AND CAST(wim.d_updated_dtm AS DATE)
          BETWEEN DATE_SUB(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'), CAST('{FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD}' AS INT))
              AND TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
),

historical_estr_custlvl AS (
    SELECT
        gcif,
        MAX(review_date) AS last_review_date,
        COLLECT_LIST(review_date) AS review_dates_list,
        COLLECT_LIST(raise_estr) AS estr_tagging_list,
        CASE
            WHEN ARRAY_CONTAINS(COLLECT_LIST(raise_estr), 'Y') THEN 1
            ELSE 0
        END AS estr_raised_ind
    FROM estr_tagging_raw
    GROUP BY gcif
),

remt_base AS (
    SELECT *
    FROM getObjectName("L","ent_remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

no_cntry_cd AS (
    SELECT
        acct_num,
        CASE
            WHEN ARRAY_CONTAINS(COLLECT_SET(ctry_cd), 'no_match')
                THEN 1
            ELSE 0
        END AS unidentified_ctry_cd_ind
    FROM remt_base
    GROUP BY acct_num
),

cntry AS (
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
        ctry_cd,
        SUM(CASE WHEN period_label = 'p12m' THEN ttl_txn_amt ELSE 0 END) AS prior_12m_ctry_amt,
        MAX(CASE WHEN period_label = 'p12m' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS prior_12m_ttl_txn_amt,
        MAX(CASE WHEN period_label = 'p12m' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS prior_12m_ctry_dist,
        SUM(CASE WHEN period_label = 'c12m' THEN ttl_txn_amt ELSE 0 END) AS current_12m_ctry_amt,
        MAX(CASE WHEN period_label = 'c12m' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS current_12m_ttl_txn_amt,
        MAX(CASE WHEN period_label = 'c12m' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS current_12m_ctry_dist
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
            ctry_cd,
            period_label,
            ttl_txn_amt,
            SUM(ttl_txn_amt) OVER (PARTITION BY acct_num, period_label, dr_cr_ind) AS ttl_txn_amt_acct_ctry_period_level,
            ROUND(
                ttl_txn_amt / NULLIF(SUM(ttl_txn_amt) OVER (PARTITION BY acct_num, period_label, dr_cr_ind), 0),
                2
            ) * 100 AS ctry_txn_amt_dist_perc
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
                ctry_cd,
                period_label,
                ROUND(SUM(amt), 2) AS ttl_txn_amt
            FROM remt_base
            WHERE dr_cr_ind IN ('C', 'D')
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
                ctry_cd,
                period_label
        ) remt
    ) remt_agg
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
        ctry_cd
),

b AS (
    SELECT
        cntry.cal_dt,
        cntry.wrkf_id,
        cntry.gcif,
        cntry.ucif,
        cntry.acct_num,
        cntry.rview_prd,
        cntry.txn_strt_dt,
        cntry.txn_end_dt,
        cntry.prior_12m_strt_dt,
        cntry.prior_12m_end_dt,
        cntry.acct_opnd_dt,
        cntry.acct_age_days,
        cntry.dr_cr_ind,
        cntry.ctry_cd,
        cntry.prior_12m_ctry_amt,
        cntry.prior_12m_ttl_txn_amt,
        cntry.prior_12m_ctry_dist,
        cntry.current_12m_ctry_amt,
        cntry.current_12m_ttl_txn_amt,
        cntry.current_12m_ctry_dist,
        ROUND(((cntry.current_12m_ctry_dist - cntry.prior_12m_ctry_dist) / (cntry.prior_12m_ctry_dist + 1)) * 100, 2) AS ctry_dist_diff_perc,
        estr.last_review_date,
        estr.review_dates_list,
        estr.estr_tagging_list,
        estr.estr_raised_ind,
        no_cntry_cd.unidentified_ctry_cd_ind
    FROM cntry
    LEFT JOIN historical_estr_custlvl estr
        ON LPAD(CAST(cntry.gcif AS STRING), 9, '0') = estr.gcif
    LEFT JOIN no_cntry_cd
        ON cntry.acct_num = no_cntry_cd.acct_num
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(b.wrkf_id AS STRING) wrkf_id,
    CAST(b.gcif AS STRING) gcif,
    CAST(b.ucif AS BIGINT) ucif,
    CAST(b.acct_num AS STRING) acct_num,
    CAST(b.rview_prd AS STRING) rview_prd,
    (TO_DATE(b.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(b.txn_end_dt)) txn_end_dt,
    (TO_DATE(b.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(b.prior_12m_end_dt)) prior_12m_end_dt,
    (TO_DATE(b.acct_opnd_dt)) acct_opnd_dt,
    CAST(b.acct_age_days AS INT) acct_age_days,
    CAST(b.dr_cr_ind AS STRING) dr_cr_ind,
    CAST(b.ctry_cd AS STRING) ctry_cd,
    CAST(b.prior_12m_ctry_amt AS DOUBLE) prior_12m_ctry_amt,
    CAST(b.prior_12m_ttl_txn_amt AS DOUBLE) prior_12m_ttl_txn_amt,
    CAST(b.prior_12m_ctry_dist AS DOUBLE) prior_12m_ctry_dist,
    CAST(b.current_12m_ctry_amt AS DOUBLE) current_12m_ctry_amt,
    CAST(b.current_12m_ttl_txn_amt AS DOUBLE) current_12m_ttl_txn_amt,
    CAST(b.current_12m_ctry_dist AS DOUBLE) current_12m_ctry_dist,
    CAST(b.ctry_dist_diff_perc AS DOUBLE) ctry_dist_diff_perc,
    CAST(b.review_dates_list AS ARRAY<DATE>) review_dates_list,
    CAST(b.estr_tagging_list AS ARRAY<STRING>) estr_tagging_list,
    CAST(b.estr_raised_ind AS TINYINT) estr_raised_ind,
    CAST(b.unidentified_ctry_cd_ind AS TINYINT) unidentified_ctry_cd_ind,
    CAST(
        CASE
            WHEN ABS(b.ctry_dist_diff_perc) < 25
             AND b.last_review_date IS NOT NULL
             AND b.estr_raised_ind = 0
             AND COALESCE(b.unidentified_ctry_cd_ind, 0) = 0
                THEN 1
            ELSE 0
        END AS TINYINT
    ) whitelist_frgn_ctry_dist_cnsty_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_REMT_CTRY_DIST_CNSTY'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM b
;
