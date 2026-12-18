/*
================================================================================
FILE_NAME:                   01_ent_wl1_bank_init_acct.sql
FOLDER:                      aar_entities/development/cte/whitelist
ORIGINAL_DATAIKU_ZONES:      White list 1 - Bank Initiated
REPLACES_FILES:              16_dataiku_aar_bank_intiated_account_level.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.YR_REV_ACCT_MTRC (WL2 Bank-Init slice)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_WL1_BANK_INIT_ACCT
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
================================================================================
*/

WITH curr_12m_txns AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        txn_strt_dt,
        txn_end_dt,
        bank_init_txn_ind,
        txn_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
),

acct_agg AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        txn_strt_dt,
        txn_end_dt,
        SUM(CASE WHEN bank_init_txn_ind = 1 THEN 1 ELSE 0 END)       AS tot_bank_init_txn_cnt,
        SUM(CASE WHEN bank_init_txn_ind = 0 THEN 1 ELSE 0 END)       AS tot_non_bank_init_txn_cnt,
        SUM(CASE WHEN bank_init_txn_ind = 1 THEN txn_amt ELSE 0 END) AS tot_bank_init_txn_amt,
        SUM(CASE WHEN bank_init_txn_ind = 0 THEN txn_amt ELSE 0 END) AS tot_non_bank_init_txn_amt
    FROM curr_12m_txns
    GROUP BY
        cal_dt, gcif, ucif, wrkf_id, acct_num, txn_strt_dt, txn_end_dt
)

SELECT
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    acct_num,
    tot_bank_init_txn_cnt,
    tot_non_bank_init_txn_cnt,
    CAST(tot_bank_init_txn_amt AS DECIMAL(18,6))     AS tot_bank_init_txn_amt,
    CAST(tot_non_bank_init_txn_amt AS DECIMAL(18,6)) AS tot_non_bank_init_txn_amt,
    CAST(
        CASE
            WHEN tot_bank_init_txn_amt > 0 AND tot_non_bank_init_txn_cnt = 0 THEN 1
            ELSE 0
        END AS TINYINT
    ) AS fl_wl1_bnk_init_only,
    CAST(
        CASE
            WHEN tot_bank_init_txn_amt = 0 AND tot_non_bank_init_txn_cnt = 0 THEN 1
            ELSE 0
        END AS TINYINT
    ) AS acct_no_txn_ind
FROM acct_agg
;
