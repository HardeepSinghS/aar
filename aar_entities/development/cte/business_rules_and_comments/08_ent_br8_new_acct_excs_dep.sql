/*
================================================================================
FILE_NAME:                   08_ent_br8_new_acct_excs_dep.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 8 - New Account Excess Deposit
REPLACES_FILES:              56_dataiku_aar_new_incorp_accounts.sql,
                             57_dataiku_aar_new_incorp_acct_deposits_sa.sql,
                             58_dataiku_aar_new_incorp_acct_deposits.sql,
                             59_dataiku_aar_new_incorp_act_deposit_casa.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
================================================================================
*/

WITH new_incorp_accts AS (
    SELECT
        cal_dt,
        ucif,
        gcif,
        wrkf_id,
        acct_num,
        v_legal_structure,
        v_org_size,
        acct_opnd_dt,
        DATE_ADD(acct_opnd_dt, 30) AS chk_prd_end_dt
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'CASA'
      AND incorp_dt >= txn_strt_dt
      AND acct_opnd_dt >= txn_strt_dt
      AND v_org_size IN ('MC', 'MI')
      AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
)

SELECT
    a.cal_dt,
    a.acct_num,
    a.ucif,
    a.gcif,
    a.wrkf_id,
    a.v_legal_structure,
    a.v_org_size,
    a.acct_opnd_dt,
    a.chk_prd_end_dt,
    CAST(SUM(t.txn_amt) AS DECIMAL(20,2)) AS tot_dep_amt,
    CAST(CASE WHEN SUM(t.txn_amt) > 25000 THEN 1 ELSE 0 END AS TINYINT) AS fl_br8_new_acct_excs_dep
FROM new_incorp_accts a
INNER JOIN my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    ON a.acct_num = t.acct_num
    AND t.cal_dt = '${business_date_key}'
    AND t.valid_txn_ind = 1
    AND t.dr_cr_ind = 'C'
    AND t.txn_dt BETWEEN a.acct_opnd_dt AND a.chk_prd_end_dt
    AND TRIM(UPPER(t.txn_desc)) IN (
        'ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
        'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT',
        'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP',
        'CMS CR-PYMT MARS'
    )
GROUP BY
    a.cal_dt, a.acct_num, a.ucif, a.gcif, a.wrkf_id,
    a.v_legal_structure, a.v_org_size, a.acct_opnd_dt, a.chk_prd_end_dt
;
