/*
================================================================================
FILE_NAME:                   05_ent_br5_irreg_fgn_inwrd.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 5 - Foreign Inward Transactions
REPLACES_FILES:              45_dataiku_aar_excess_foreign_inward_ind_acctlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (FL_15_IRREG_INWRD_RMT)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR5_IRREG_FGN_INWRD
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
================================================================================
*/

WITH fgn_inward_txns AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        SUM(txn_amt) AS tot_fgn_inwrd_cr_amt,
        COUNT(*)     AS tot_fgn_inwrd_cr_cnt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
      AND dr_cr_ind = 'C'
      AND (
          UPPER(txn_desc)   IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
          OR UPPER(txn_rmrk_1) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
          OR UPPER(txn_rmrk_2) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
          OR UPPER(txn_rmrk_3) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
      )
    GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num
),

elig_accts AS (
    SELECT
        acct_num,
        acct_sub_type,
        gcif,
        ucif,
        v_legal_structure,
        nature_of_business,
        annual_sales_turnover,
        ast_src,
        ast_data_avail_ind
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND COALESCE(acct_sub_type, '') <> 'TRADE FINANCE'
      AND UPPER(COALESCE(nature_of_business, '')) NOT LIKE '%EXPORT%'
      AND UPPER(COALESCE(nature_of_business, '')) NOT LIKE '%IMPORT%'
      AND v_legal_structure IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
)

SELECT
    t.cal_dt,
    t.acct_num,
    a.acct_sub_type,
    t.gcif,
    a.ucif,
    t.wrkf_id,
    a.v_legal_structure,
    CAST(t.tot_fgn_inwrd_cr_amt AS DECIMAL(20,2)) AS tot_fgn_inwrd_cr_amt,
    t.tot_fgn_inwrd_cr_cnt,
    a.annual_sales_turnover,
    a.ast_src,
    a.ast_data_avail_ind,
    a.nature_of_business,
    CASE
        WHEN a.v_legal_structure IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') THEN 'profit oriented'
        WHEN a.v_legal_structure IN ('TRUS', 'CLUB', 'COOP')                 THEN 'non profit oriented'
        ELSE NULL
    END                                           AS prft_orient_cat,
    CASE
        WHEN a.v_legal_structure IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') AND a.annual_sales_turnover > 0
            THEN a.annual_sales_turnover * 0.5
        WHEN a.v_legal_structure IN ('TRUS', 'CLUB', 'COOP')
            THEN 25000.0
        ELSE NULL
    END                                           AS anl_fgn_dep_threshold,
    CAST(
        CASE
            WHEN a.v_legal_structure IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
                 AND a.annual_sales_turnover > 0
                 AND (COALESCE(t.tot_fgn_inwrd_cr_amt, 0) / a.annual_sales_turnover) > 0.5
                THEN 1
            WHEN a.v_legal_structure IN ('TRUS', 'CLUB', 'COOP')
                 AND t.tot_fgn_inwrd_cr_amt > 25000
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                             AS fl_br5_irreg_fgn_inwrd
FROM fgn_inward_txns t
INNER JOIN elig_accts a
    ON t.acct_num = a.acct_num
;
