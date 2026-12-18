
INSERT OVERWRITE TABLE getObjectName("L","ent_mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(cust.gcif AS STRING) gcif,
    CAST(cust.ucif AS BIGINT) ucif,
    CAST(cust.wrkf_id AS STRING) wrkf_id,
    CAST(cust.cust_id AS STRING) cust_id,
    CAST(cust.rview_prd AS STRING) rview_prd,
    CAST(COALESCE(card_acct.acct_num, CAST(cards.i_cardholder AS STRING)) AS STRING) acct_num,
    CAST(card_acct.acct_sub_type AS STRING) acct_sub_type,
    CAST(cards.txn_month AS STRING) rview_mo,
    CAST(cards.amt AS DECIMAL(20,2)) amt,
    CAST(cards.cr_lmt AS INT) cr_lmt_amt,
    CAST(CASE WHEN cards.card_cat = 'CREDIT' THEN 1 ELSE 0 END AS TINYINT) cc_ind,
    CAST(CASE WHEN cards.card_cat = 'CHARGE' THEN 1 ELSE 0 END AS TINYINT) charge_ind,
    CAST(
        CASE
            WHEN cards.card_cat = 'CREDIT'
             AND cards.cr_lmt >= 50000
             AND cards.amt >= 50000
                THEN 1
            ELSE 0
        END AS TINYINT
    ) fl_oos_suspc_cc_mo_ind,
    CAST(
        CASE
            WHEN cards.card_cat = 'CHARGE'
             AND cards.amt >= 50000
                THEN 1
            ELSE 0
        END AS TINYINT
    ) fl_oos_suspc_charge_mo_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_MO_SUSPC_CC_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT DISTINCT
        cal_dt,
        rview_prd,
        wrkf_id,
        LPAD(CAST(gcif AS STRING), 9, '0') AS gcif,
        ucif,
        cust_id
    FROM getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust
INNER JOIN
(
    SELECT
        LPAD(CAST(gcif AS STRING), 9, '0') AS gcif
    FROM
    (
        SELECT
            gcif,
            sub_mkt_segmt,
            ROW_NUMBER() OVER (
                PARTITION BY LPAD(CAST(gcif AS STRING), 9, '0')
                ORDER BY me_dt DESC
            ) AS rn
        FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
        WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) cm
    WHERE rn = 1
      AND COALESCE(TRIM(sub_mkt_segmt), '') <> 'CFS - INDIVIDUAL'
) ent_seg
    ON cust.gcif = ent_seg.gcif
INNER JOIN
(
    SELECT
        'CREDIT' AS card_cat,
        a.col_cardno,
        a.txn_month,
        a.amt,
        LPAD(CAST(b.i_gcif AS STRING), 9, '0') AS i_gcif_pad,
        b.i_cardholder,
        b.i_type,
        b.cr_lmt
    FROM
    (
        SELECT
            col_cardno,
            DATE_FORMAT(col_tran_jdate, 'yyyyMM') AS txn_month,
            SUM(col_trn_amount / 100.0) AS amt
        FROM getObjectName("L","si640012_d_cpdstmt","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))
              BETWEEN CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_START_DT_MM_STD}', '{FCC_DM.VAR_TRAN_START_DT_DD_STD}')
                  AND CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}')
          AND col_tran_jdate
              BETWEEN TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_START_DT_MM_STD}', '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'))
                  AND TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'))
          AND col_trn_code IN ('19','20','21','22','23','30','35','40','65','67')
        GROUP BY
            col_cardno,
            DATE_FORMAT(col_tran_jdate, 'yyyyMM')
    ) a
    INNER JOIN
    (
        SELECT
            i_gcif,
            i_cardholder,
            i_type,
            i_crlimit AS cr_lmt
        FROM getObjectName("L","si640006_d_cpdcrd","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))
              = CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}')
          AND i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099')
    ) b
        ON a.col_cardno = CAST(b.i_cardholder AS BIGINT)

    UNION ALL

    SELECT
        'CHARGE' AS card_cat,
        a.col_cardno,
        a.txn_month,
        a.amt,
        LPAD(CAST(b.i_gcif AS STRING), 9, '0') AS i_gcif_pad,
        b.i_cardholder,
        b.i_type,
        b.cr_lmt
    FROM
    (
        SELECT
            col_cardno,
            DATE_FORMAT(col_tran_jdate, 'yyyyMM') AS txn_month,
            SUM(col_trn_amount / 100.0) AS amt
        FROM getObjectName("L","si640012_d_cpdstmt","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))
              BETWEEN CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_START_DT_MM_STD}', '{FCC_DM.VAR_TRAN_START_DT_DD_STD}')
                  AND CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}')
          AND col_tran_jdate
              BETWEEN TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_START_DT_MM_STD}', '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'))
                  AND TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'))
          AND col_trn_code IN ('19','20','21','22','23','67')
        GROUP BY
            col_cardno,
            DATE_FORMAT(col_tran_jdate, 'yyyyMM')
    ) a
    INNER JOIN
    (
        SELECT
            i_gcif,
            i_cardholder,
            i_type,
            i_crlimit AS cr_lmt
        FROM getObjectName("L","si640006_d_cpdcrd","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))
              = CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', '{FCC_DM.VAR_TRAN_END_DT_MM_STD}', '{FCC_DM.VAR_TRAN_END_DT_DD_STD}')
          AND i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','403','404','501','502','601','602','603','604')
    ) b
        ON a.col_cardno = CAST(b.i_cardholder AS BIGINT)
) cards
    ON cust.gcif = cards.i_gcif_pad
LEFT JOIN
(
    SELECT
        acct_num,
        MAX(acct_sub_type) AS acct_sub_type
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    GROUP BY acct_num
) card_acct
    ON CAST(cards.i_cardholder AS STRING) = card_acct.acct_num
;
