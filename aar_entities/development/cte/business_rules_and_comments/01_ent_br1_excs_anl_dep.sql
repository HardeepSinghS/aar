/*
================================================================================
FILE_NAME:                   01_ent_br1_excs_anl_dep.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 1 - Annual Deposit
REPLACES_FILES:              31_dataiku_aar_excissive_credit_ind.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (FL_1_DEP_INCM_MSMCH)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR1_EXCS_ANL_DEP
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
================================================================================
*/

WITH qualified_credits AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        CONCAT_WS(', ', COLLECT_SET(txn_desc)) AS deposit_mode,
        SUM(txn_amt)                           AS tot_qual_cr_amt,
        COUNT(*)                               AS tot_qual_cr_cnt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
      AND dr_cr_ind = 'C'
      AND txn_desc IN (
          'CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
          'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP',
          'HOUSE CHQ DEP', 'CMS - CR PYMT MARS'
      )
      AND UPPER(CONCAT_WS(' ', COALESCE(txn_rmrk_1, 'NA'), COALESCE(txn_rmrk_2, 'NA'), COALESCE(txn_rmrk_3, 'NA')))
          NOT RLIKE '\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\b'
      AND UPPER(CONCAT_WS(' ', COALESCE(txn_rmrk_1, 'NA'), COALESCE(txn_rmrk_2, 'NA'), COALESCE(txn_rmrk_3, 'NA'), COALESCE(cntpty, 'NA')))
          NOT RLIKE '\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\b'
    GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num
),

cust_prfl AS (
    SELECT
        gcif,
        ucif,
        v_legal_structure,
        annual_sales_turnover,
        ast_src,
        ast_data_avail_ind
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND TRIM(v_legal_structure) IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
)

SELECT
    q.cal_dt,
    q.gcif,
    c.ucif,
    q.wrkf_id,
    q.acct_num,
    c.v_legal_structure,
    CAST(q.tot_qual_cr_amt AS DECIMAL(20,2))                                   AS tot_qual_cr_amt,
    q.tot_qual_cr_cnt,
    q.deposit_mode,
    c.annual_sales_turnover,
    c.ast_src,
    c.ast_data_avail_ind,
    (COALESCE(q.tot_qual_cr_amt, 1) + 1) / (COALESCE(c.annual_sales_turnover, 1) + 1) AS anl_cr_ast_ratio,
    CAST(
        CASE
            WHEN COALESCE(c.annual_sales_turnover, 0) = 0 THEN 0
            WHEN ((COALESCE(q.tot_qual_cr_amt, 1) + 1) / (COALESCE(c.annual_sales_turnover, 1) + 1)) > 2
                 AND c.ast_data_avail_ind = 1
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                                          AS fl_br1_excs_anl_dep
FROM qualified_credits q
INNER JOIN cust_prfl c
    ON q.ucif = c.ucif
;
