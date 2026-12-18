/*
================================================================================
FILE_NAME:                   11_ent_non_casa_oos_ases.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule - Non CASA
REPLACES_FILES:              77_dataiku_aar_creditcard_txn_limit_info.sql,
                             78_dataiku_aar_chargecard_txn_limit_info.sql,
                             79_dataiku_aar_active_fd_accounts.sql,
                             80_dataiku_aar_active_hp_mortgage_accounts.sql,
                             81_dataiku_aar_creditcard_final_rf_ind.sql,
                             82_dataiku_aar_chargecard_final_rf_ind.sql,
                             83_dataiku_aar_compute_rf_cards_gcif.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.MO_SUSPC_CC_ASES + MO_SUSPC_LN_HP_ASES
GRANULARITY:                 ACCOUNT (FD, Loan/HP/Mortgage, Credit/Charge Cards)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_td_hdp_transit.mo_acct_lmt
  - my_eprd_td_hdp_transit.cust_mo_snap
  - my_eprd_tb_si.si640012_d_cpdstmt
  - my_eprd_tb_si.si640006_d_cpdcrd
================================================================================
*/

WITH non_casa_accts AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_id,
        acct_num,
        acct_sub_type,
        acct_opnd_dt,
        prod_level4_desc,
        prod_level5_desc,
        bal_oust_amt,
        bal_me_dt
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'Non CASA'
),

-- 1. Active Loan / HP / Floor Stocking early redemption check
acct_lmt AS (
    SELECT
        acct_id,
        cr_lmt_utilised_globl_amt AS cr_lmt_amt
    FROM my_eprd_td_hdp_transit.mo_acct_lmt
    WHERE record_deleted_flag = 0
      AND me_dt = '${base_mo_table_refresh_dates}'
),

-- 2. Unified Credit Card & Charge Card red-flag GCIFs (>= 4 distinct months >= RM50k)
card_stmt_mo AS (
    SELECT
        col_cardno,
        DATE_FORMAT(col_tran_jdate, 'yyyyMM') AS txn_mo,
        SUM(CASE WHEN col_trn_code IN ('19','20','21','22','23','30','35','40','65','67') THEN col_trn_amount / 100.0 ELSE 0 END) AS cc_mo_amt,
        SUM(CASE WHEN col_trn_code IN ('19','20','21','22','23','67') THEN col_trn_amount / 100.0 ELSE 0 END)                     AS chg_mo_amt
    FROM my_eprd_tb_si.si640012_d_cpdstmt
    WHERE concat_ws('-', year, month, day) BETWEEN '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
      AND col_tran_jdate BETWEEN '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
      AND col_trn_code IN ('19','20','21','22','23','30','35','40','65','67')
    GROUP BY col_cardno, DATE_FORMAT(col_tran_jdate, 'yyyyMM')
),

card_master AS (
    SELECT
        LPAD(CAST(i_gcif AS STRING), 9, '0') AS gcif,
        CAST(i_cardholder AS BIGINT)         AS cardno,
        i_type,
        i_crlimit,
        CASE
            WHEN i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099') THEN 'CREDIT'
            WHEN i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','403','404','501','502','601','602','603','604') THEN 'CHARGE'
            ELSE NULL
        END AS card_cat
    FROM my_eprd_tb_si.si640006_d_cpdcrd
    WHERE concat_ws('-', year, month, day) = '${max_review_period_end_dt}'
),

non_ind_cust AS (
    SELECT DISTINCT LPAD(CAST(gcif AS STRING), 9, '0') AS gcif
    FROM my_eprd_td_hdp_transit.cust_mo_snap
    WHERE me_dt = '${base_mo_table_refresh_dates}'
      AND sub_mkt_segmt <> 'CFS - INDIVIDUAL'
),

rf_card_gcifs AS (
    SELECT cm.gcif
    FROM card_master cm
    INNER JOIN card_stmt_mo sm
        ON cm.cardno = sm.col_cardno
    INNER JOIN non_ind_cust c
        ON cm.gcif = c.gcif
    WHERE (cm.card_cat = 'CREDIT' AND cm.i_crlimit >= 50000 AND sm.cc_mo_amt >= 50000)
       OR (cm.card_cat = 'CHARGE' AND sm.chg_mo_amt >= 50000)
    GROUP BY cm.gcif, cm.card_cat
    HAVING COUNT(DISTINCT sm.txn_mo) >= 4
)

SELECT
    a.cal_dt,
    a.gcif,
    a.ucif,
    a.wrkf_id,
    a.cust_id,
    a.rview_prd,
    a.acct_num,
    a.acct_sub_type,
    a.prod_level4_desc,
    a.prod_level5_desc,
    a.acct_opnd_dt,
    DATEDIFF(a.bal_me_dt, a.acct_opnd_dt)                                                      AS days_since_acct_opnd,
    CAST(a.bal_oust_amt AS DECIMAL(20,2))                                                      AS curr_bal_amt,
    CAST(l.cr_lmt_amt AS DECIMAL(20,2))                                                        AS cr_lmt_amt,
    ROUND((a.bal_oust_amt + 1) / (l.cr_lmt_amt + 1), 2)                                        AS outst_bal_cr_lmt_ratio,
    CAST(
        CASE WHEN a.prod_level4_desc = 'Term Deposits' AND a.bal_oust_amt > 0 THEN 1 ELSE 0 END AS TINYINT
    )                                                                                          AS fl_oos_fd_dep,
    CAST(
        CASE
            WHEN TRIM(a.prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')
                 AND a.bal_oust_amt IS NOT NULL AND l.cr_lmt_amt IS NOT NULL
            THEN 1 ELSE 0
        END AS TINYINT
    )                                                                                          AS oos_active_ln_hp_ind,
    CAST(
        CASE
            WHEN TRIM(a.prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')
                 AND a.bal_oust_amt IS NOT NULL AND l.cr_lmt_amt IS NOT NULL
                 AND DATEDIFF(a.bal_me_dt, a.acct_opnd_dt) < 730
                 AND ROUND((a.bal_oust_amt + 1) / (l.cr_lmt_amt + 1), 2) <= 0.5
            THEN 1 ELSE 0
        END AS TINYINT
    )                                                                                          AS fl_oos_suspc_ln_hp,
    CAST(
        CASE
            WHEN TRIM(a.prod_level5_desc) IN ('Credit Cards', 'Charge Cards')
                 AND rc.gcif IS NOT NULL
            THEN 1 ELSE 0
        END AS TINYINT
    )                                                                                          AS fl_oos_suspc_cc
FROM non_casa_accts a
LEFT JOIN acct_lmt l
    ON a.acct_id = l.acct_id
LEFT JOIN (SELECT DISTINCT gcif FROM rf_card_gcifs) rc
    ON a.gcif = rc.gcif
;
