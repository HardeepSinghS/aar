/*
================================================================================
FILE_NAME:                   07_ent_br7_min_paidup_single_cp.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 7 - Minimum Paid Up Capital single CP txn
REPLACES_FILES:              52_dataiku_aar_br7_eligible_cust_filtered.sql,
                             53_dataiku_aar_single_cp_info.sql (dead duplicate),
                             54_dataiku_aar_single_cp_excessive_txn_ind_acctlevel.sql,
                             55_dataiku_aar_single_cp_excessive_txn_ind_custlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL / CUST_RISK_PRFL
GRANULARITY:                 ACCOUNT and CUSTOMER (distinguished by GRNLT column)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
================================================================================
*/

WITH elig_cust AS (
    SELECT
        cal_dt,
        ucif,
        gcif,
        wrkf_id,
        nm,
        v_legal_structure,
        txn_strt_dt,
        txn_end_dt,
        experian_single_cp_ind,
        redw_single_cp_ind,
        single_cp_ind,
        incorp_dt,
        paidup_capital,
        paidup_cap_src,
        paidup_cap_avail_ind,
        DATEDIFF(txn_end_dt, incorp_dt) AS days_since_incorp
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND single_cp_ind = 1
      AND DATEDIFF(txn_end_dt, incorp_dt) <= 365
      AND paidup_capital <= 100
      AND v_legal_structure = 'PVLT'
),

-- Fix: Corrected 'DIVIDENT PAID' typo from original file 54 to 'DIVIDEND PAID'
qualified_txns AS (
    SELECT
        t.ucif,
        t.gcif,
        t.acct_num,
        t.dr_cr_ind,
        t.txn_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    INNER JOIN elig_cust c
        ON t.ucif = c.ucif
    WHERE t.cal_dt = '${business_date_key}'
      AND t.prd_lbl = 'current_12_months'
      AND t.valid_txn_ind = 1
      AND (
          t.dr_cr_ind = 'D'
          OR (
              t.dr_cr_ind = 'C'
              AND UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, 'NA'), COALESCE(t.txn_rmrk_2, 'NA'), COALESCE(t.txn_rmrk_3, 'NA')))
                  NOT RLIKE '\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\b'
              AND UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, 'NA'), COALESCE(t.txn_rmrk_2, 'NA'), COALESCE(t.txn_rmrk_3, 'NA'), COALESCE(t.cntpty, 'NA')))
                  NOT RLIKE '\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\b'
          )
      )
),

txn_agg AS (
    SELECT
        'ACCOUNT' AS grnlt,
        ucif,
        acct_num,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) AS tot_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END) AS tot_dr_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)       AS tot_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)       AS tot_dr_cnt
    FROM qualified_txns
    GROUP BY ucif, acct_num

    UNION ALL

    SELECT
        'CUSTOMER' AS grnlt,
        ucif,
        CAST(NULL AS STRING) AS acct_num,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) AS tot_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END) AS tot_dr_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)       AS tot_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)       AS tot_dr_cnt
    FROM qualified_txns
    GROUP BY ucif
)

SELECT
    c.cal_dt,
    COALESCE(t.grnlt, 'CUSTOMER')              AS grnlt,
    c.ucif,
    c.gcif,
    c.wrkf_id,
    t.acct_num,
    c.nm,
    c.v_legal_structure,
    c.txn_strt_dt,
    c.txn_end_dt,
    c.experian_single_cp_ind,
    c.redw_single_cp_ind,
    c.incorp_dt,
    c.paidup_capital,
    c.paidup_cap_src,
    c.paidup_cap_avail_ind,
    c.days_since_incorp,
    CAST(COALESCE(t.tot_cr_amt, 0) AS DECIMAL(20,2)) AS tot_cr_amt,
    CAST(COALESCE(t.tot_dr_amt, 0) AS DECIMAL(20,2)) AS tot_dr_amt,
    COALESCE(t.tot_cr_cnt, 0)                        AS tot_cr_cnt,
    COALESCE(t.tot_dr_cnt, 0)                        AS tot_dr_cnt,
    CAST(
        CASE
            WHEN COALESCE(t.tot_cr_amt, 0) >= 100000 OR COALESCE(t.tot_dr_amt, 0) >= 100000 THEN 1
            ELSE 0
        END AS TINYINT
    ) AS fl_br7_min_paidup_single_cp
FROM elig_cust c
LEFT JOIN txn_agg t
    ON c.ucif = t.ucif
;
