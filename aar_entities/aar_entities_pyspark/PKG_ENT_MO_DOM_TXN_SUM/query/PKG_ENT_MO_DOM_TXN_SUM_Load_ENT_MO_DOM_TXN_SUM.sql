
INSERT OVERWRITE TABLE getObjectName("L","ent_mo_dom_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH casa_accts AS (
    SELECT
        acct_num,
        CAST(acct_num AS BIGINT) AS acct_num_bigint,
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        txn_strt_dt,
        txn_end_dt,
        prior_12m_strt_dt,
        prior_12m_end_dt,
        acct_opnd_dt,
        acct_age_days
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
      AND MONTHS_BETWEEN(txn_end_dt, acct_opnd_dt) >= 24
),

remt_refs AS (
    SELECT DISTINCT
        acct_num,
        txn_ref
    FROM getObjectName("L","ent_remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),

domestic_ca AS (
    SELECT
        acct.cal_dt,
        acct.wrkf_id,
        acct.gcif,
        acct.ucif,
        acct.acct_num,
        acct.rview_prd,
        acct.txn_strt_dt,
        acct.txn_end_dt,
        acct.prior_12m_strt_dt,
        acct.prior_12m_end_dt,
        acct.acct_opnd_dt,
        acct.acct_age_days,
        'CURRENT' AS chnl,
        txn.rview_mo,
        CASE
            WHEN txn.txn_date BETWEEN acct.prior_12m_strt_dt AND acct.prior_12m_end_dt THEN 'p12m'
            WHEN txn.txn_date BETWEEN acct.txn_strt_dt AND acct.txn_end_dt THEN 'c12m'
            ELSE NULL
        END AS period_label,
        SUM(CASE WHEN txn.transaction_type = 'D' THEN txn.amount ELSE 0 END) AS mo_dr_amt,
        SUM(CASE WHEN txn.transaction_type = 'C' THEN txn.amount ELSE 0 END) AS mo_cr_amt
    FROM (
        SELECT
            m.acct_number,
            CASE
                WHEN CAST(m.trans_type_code AS STRING) IN ('1', '2') THEN 'D'
                WHEN CAST(m.trans_type_code AS STRING) IN ('3', '4') THEN 'C'
                ELSE NULL
            END AS transaction_type,
            m.serial_number,
            m.amount,
            CAST(m.process_date AS DATE) AS txn_date,
            DATE_FORMAT(m.process_date, 'yyyy-MM') AS rview_mo
        FROM getObjectName("L","si100001_cbs_medtl","BDC_Hive.my_eprd_tb_si","D","HIVE") m
        WHERE CAST(m.trans_type_code AS STRING) IN ('1', '3')
          AND m.reversal_code = 0
          AND CONCAT_WS('-', m.year, LPAD(m.month, 2, '0'))
              BETWEEN DATE_FORMAT(
                  ADD_MONTHS(
                      TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'), LPAD('{FCC_DM.VAR_TRAN_START_DT_DD_STD}', 2, '0'))),
                      -12
                  ),
                  'yyyy-MM'
              )
              AND CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'))
    ) txn
    INNER JOIN casa_accts acct
        ON txn.acct_number = acct.acct_num_bigint
       AND txn.txn_date BETWEEN acct.prior_12m_strt_dt AND acct.txn_end_dt
    LEFT JOIN remt_refs a2
        ON acct.acct_num = a2.acct_num
       AND txn.serial_number = a2.txn_ref
    WHERE a2.acct_num IS NULL
    GROUP BY
        acct.cal_dt,
        acct.wrkf_id,
        acct.gcif,
        acct.ucif,
        acct.acct_num,
        acct.rview_prd,
        acct.txn_strt_dt,
        acct.txn_end_dt,
        acct.prior_12m_strt_dt,
        acct.prior_12m_end_dt,
        acct.acct_opnd_dt,
        acct.acct_age_days,
        txn.rview_mo,
        CASE
            WHEN txn.txn_date BETWEEN acct.prior_12m_strt_dt AND acct.prior_12m_end_dt THEN 'p12m'
            WHEN txn.txn_date BETWEEN acct.txn_strt_dt AND acct.txn_end_dt THEN 'c12m'
            ELSE NULL
        END
),

domestic_sa AS (
    SELECT
        b.cal_dt,
        b.wrkf_id,
        b.gcif,
        b.ucif,
        b.acct_num,
        b.rview_prd,
        b.txn_strt_dt,
        b.txn_end_dt,
        b.prior_12m_strt_dt,
        b.prior_12m_end_dt,
        b.acct_opnd_dt,
        b.acct_age_days,
        'SAVING' AS chnl,
        a.rview_mo,
        CASE
            WHEN a.txn_date BETWEEN b.prior_12m_strt_dt AND b.prior_12m_end_dt THEN 'p12m'
            WHEN a.txn_date BETWEEN b.txn_strt_dt AND b.txn_end_dt THEN 'c12m'
            ELSE NULL
        END AS period_label,
        SUM(CASE WHEN a.transaction_type = 'D' THEN a.jtamt ELSE 0 END) AS mo_dr_amt,
        SUM(CASE WHEN a.transaction_type = 'C' THEN a.jtamt ELSE 0 END) AS mo_cr_amt
    FROM (
        SELECT
            s.jacct AS acct_number,
            s.jcid AS transaction_type,
            s.jtamt,
            s.jdesc,
            CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(s.jdate, 'ddMMyy')) AS DATE) AS txn_date,
            FROM_UNIXTIME(UNIX_TIMESTAMP(s.jdate, 'ddMMyy'), 'yyyy-MM') AS rview_mo
        FROM getObjectName("L","si106006_svg_safjrn","BDC_Hive.my_eprd_tb_si","D","HIVE") s
        WHERE s.jcid <> 'I'
          AND CONCAT_WS('-', s.year, LPAD(s.month, 2, '0'))
              BETWEEN DATE_FORMAT(
                  ADD_MONTHS(
                      TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'), LPAD('{FCC_DM.VAR_TRAN_START_DT_DD_STD}', 2, '0'))),
                      -12
                  ),
                  'yyyy-MM'
              )
              AND CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'))
    ) a
    INNER JOIN casa_accts b
        ON TRIM(a.acct_number) = TRIM(b.acct_num)
       AND a.txn_date BETWEEN b.prior_12m_strt_dt AND b.txn_end_dt
    LEFT JOIN remt_refs a2
        ON TRIM(b.acct_num) = TRIM(a2.acct_num)
       AND a.jdesc = a2.txn_ref
    WHERE a2.acct_num IS NULL
    GROUP BY
        b.cal_dt,
        b.wrkf_id,
        b.gcif,
        b.ucif,
        b.acct_num,
        b.rview_prd,
        b.txn_strt_dt,
        b.txn_end_dt,
        b.prior_12m_strt_dt,
        b.prior_12m_end_dt,
        b.acct_opnd_dt,
        b.acct_age_days,
        a.rview_mo,
        CASE
            WHEN a.txn_date BETWEEN b.prior_12m_strt_dt AND b.prior_12m_end_dt THEN 'p12m'
            WHEN a.txn_date BETWEEN b.txn_strt_dt AND b.txn_end_dt THEN 'c12m'
            ELSE NULL
        END
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_prd AS STRING) rview_prd,
    (TO_DATE(txn_strt_dt)) txn_strt_dt,
    (TO_DATE(txn_end_dt)) txn_end_dt,
    (TO_DATE(prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(prior_12m_end_dt)) prior_12m_end_dt,
    (TO_DATE(acct_opnd_dt)) acct_opnd_dt,
    CAST(acct_age_days AS INT) acct_age_days,
    CAST(chnl AS STRING) chnl,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(period_label AS STRING) period_label,
    CAST(mo_dr_amt AS DECIMAL(20,2)) mo_dr_amt,
    CAST(mo_cr_amt AS DECIMAL(20,2)) mo_cr_amt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_MO_DOM_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT * FROM domestic_ca
    UNION ALL
    SELECT * FROM domestic_sa
) combined
;
