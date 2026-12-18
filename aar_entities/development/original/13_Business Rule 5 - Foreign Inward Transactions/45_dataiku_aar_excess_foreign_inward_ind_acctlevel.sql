/*
Annotations:
file_name: "45_dataiku_aar_excess_foreign_inward_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 5 - Foreign Inward Transactions"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_excess_foreign_inward_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/05_ent_br5_irreg_fgn_inwrd.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR5_IRREG_FGN_INWRD (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_15_IRREG_INWRD_RMT / FL_BUSN_RULE_ACCT_15_YES
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv: CUST_RISK_PRFL Col 37 L1310, ACCT_RISK_PRFL Col 111 L1515,
  YR_REV_ACCT_MTRC Col 75 L1138.)
- Direct 1:1 replacement into 2 CTEs + final SELECT in 05_ent_br5_irreg_fgn_inwrd.sql:
    * subquery a   -> CTE fgn_inward_txns (L16-37)
    * subquery b   -> CTE elig_accts      (L39-56)
    * outer SELECT -> final SELECT        (L58-99)
- Key refactors & bugfixes:
    * Replaces dev tables with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL and my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
      filtered on cal_dt = '${business_date_key}' (instead of year/month/day = '${pipeline_run_*}').
    * Adds standard keys cal_dt and wrkf_id to output, and exposes tot_fgn_inwrd_cr_cnt (computed in dev
      subquery a as ttl_credit_txn_count but omitted from dev outer SELECT).
    * Bugfix (NULL-safe eligibility + explicit INNER JOIN): Dev LEFT JOINed b and then applied WHERE filters on
      b.acct_sub_type and b.nature_of_business without COALESCE, implicitly converting LEFT JOIN to INNER JOIN
      and silently dropping rows with NULL acct_sub_type or NULL nature_of_business. Prod pushes eligibility
      filters into CTE elig_accts with COALESCE(..., '') and uses an explicit INNER JOIN on acct_num.
    * Explicit DECIMAL(20,2) cast on tot_fgn_inwrd_cr_amt and TINYINT cast on fl_br5_irreg_fgn_inwrd.
*/

-- [PROD -> Final SELECT (05_ent_br5_irreg_fgn_inwrd.sql L58-99)]
-- [PROD] Adds t.cal_dt (L59), t.wrkf_id (L64), and t.tot_fgn_inwrd_cr_cnt (L67) to the output schema.
SELECT
    a.acct_number                                   -- [PROD] Renamed to t.acct_num (STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL Col 13 L377-382)
    , b.acct_sub_type                               -- [PROD] a.acct_sub_type (from CTE elig_accts)
    , a.gcif                                        -- [PROD] t.gcif (9-char LPAD STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2 & L16, DV_TXN_DTL Col 8 L352)
    , b.v_ucif_id                                   -- [PROD] Renamed to a.ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 L17, CUST_ACCT_REL_DLY_SNAP Col 4 L177)
    , b.v_legal_structure                           -- [PROD] a.v_legal_structure
    , a.ttl_credit_txn_amt                          -- [PROD] CAST(t.tot_fgn_inwrd_cr_amt AS DECIMAL(20,2)) AS tot_fgn_inwrd_cr_amt (L66); followed by t.tot_fgn_inwrd_cr_cnt (L67)

    , b.consolidated_ast                            -- [PROD] Renamed to a.annual_sales_turnover (L68)
    , b.ast_source                                  -- [PROD] Renamed to a.ast_src (L69)
    , b.ast_data_available_ind                      -- [PROD] Renamed to a.ast_data_avail_ind (L70)
    , b.nature_of_business                          -- [PROD] a.nature_of_business (L71)
    , CASE
         WHEN v_legal_structure in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
             THEN 'profit oriented'
         WHEN v_legal_structure in ('TRUS', 'CLUB', 'COOP')
             THEN 'non profit oriented'
         ELSE NULL
      END AS profit_non_profit_oriented_category    -- [PROD] Renamed to prft_orient_cat (L72-76)
    , CASE
         WHEN v_legal_structure in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') AND consolidated_ast > 0
             THEN consolidated_ast*0.5
         WHEN v_legal_structure in ('TRUS', 'CLUB', 'COOP')
             THEN 25000                             -- [PROD] 25000.0 (consistent numeric precision across CASE branches, L81)
         ELSE null
      END AS annual_foreign_deposit_threshold       -- [PROD] Renamed to anl_fgn_dep_threshold (L77-83; uses a.annual_sales_turnover)


    -- [PROD] Renamed to fl_br5_irreg_fgn_inwrd and wrapped in CAST(... AS TINYINT) (L84-95);
    --        uses a.annual_sales_turnover and t.tot_fgn_inwrd_cr_amt.
    , CASE
         WHEN (v_legal_structure in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') AND consolidated_ast > 0 AND (COALESCE(ttl_credit_txn_amt,0) / consolidated_ast > 0.5))
              THEN 1
         WHEN (v_legal_structure in ('TRUS', 'CLUB', 'COOP') AND ttl_credit_txn_amt > 25000)
              THEN 1
          ELSE 0
     END AS irregular_foreign_inward_acctlevel_red_flag
FROM
(
    -- [PROD -> CTE: fgn_inward_txns (05_ent_br5_irreg_fgn_inwrd.sql L16-37)]
    -- [PROD] Also selects cal_dt, ucif, wrkf_id and groups by (cal_dt, gcif, ucif, wrkf_id, acct_num).
    SELECT
        acct_number                                 -- [PROD] acct_num
        , gcif
        , SUM(ttl_txn_amt) as ttl_credit_txn_amt    -- [PROD] SUM(txn_amt) AS tot_fgn_inwrd_cr_amt (ENT_DV_TXN_DTL is transaction-level, not pre-aggregated)
        , SUM(ttl_txn_count) as ttl_credit_txn_count -- [PROD] COUNT(*) AS tot_fgn_inwrd_cr_cnt (now exposed in final SELECT L67)
    -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L25)
    FROM dataiku_db.${projectKey}_current_12m_casa_txn a
    -- [PROD] Replaced year/month/day with cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months' (L26-27)
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'

    AND transaction_type = 'C'                      -- [PROD] AND dr_cr_ind = 'C' (L29)
    -- [PROD] Replaced reversal_code and trans_type_code filters with single pre-computed flag: AND valid_txn_ind = 1 (L28)
    AND (reversal_code = 0 OR reversal_code IS NULL)
    AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)
    AND
    (
         -- [PROD] Renamed columns: txn_desc, txn_rmrk_1, txn_rmrk_2, txn_rmrk_3 (L31-34); keyword list unchanged
         UPPER(transaction_description) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
         OR  UPPER(transaction_remarks_1) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
         OR UPPER(transaction_remarks_2) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
         OR UPPER(transaction_remarks_3) IN ('TT IN', 'TT CREDIT', 'INWARD TT', 'FOREIGN TT', 'SWIFT TRANSFER', 'WESTERN UNION', 'MONEYGRAM', 'MERCHANTRADE', 'REMIT', 'WISE')
    )
    GROUP BY
        acct_number                                 -- [PROD] GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num (L36)
        , gcif
) a
-- [PROD] Changed from LEFT JOIN to explicit INNER JOIN elig_accts a ON t.acct_num = a.acct_num (L97-98),
--        since outer WHERE filters on b.* already turned this into an inner join.
LEFT JOIN
(
    -- [PROD -> CTE: elig_accts (05_ent_br5_irreg_fgn_inwrd.sql L39-56)]
    SELECT
        gcif
        , v_ucif_id                                 -- [PROD] ucif
        , v_legal_structure
        , v_industry_desc                           -- [PROD] Dropped (unused downstream)
        , nature_of_business
        , consolidated_ast                          -- [PROD] annual_sales_turnover
        , ast_source                                -- [PROD] ast_src
        , ast_data_available_ind                    -- [PROD] ast_data_avail_ind
        , acct_num
        , acct_sub_type
    -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L50)
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
    -- [PROD] Replaced year/month/day with cal_dt = '${business_date_key}' (L51);
    --        eligibility filters from outer WHERE pushed here with NULL-safe COALESCE (L52-55).
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) b
ON a.acct_number = b.acct_num                       -- [PROD] ON t.acct_num = a.acct_num (L98)
-- [PROD] Eligibility filters pushed into CTE elig_accts (L52-55) with NULL-safety bugfix:
--        * COALESCE(acct_sub_type, '') <> 'TRADE FINANCE' (dev dropped rows with NULL acct_sub_type)
--        * UPPER(COALESCE(nature_of_business, '')) NOT LIKE '%EXPORT%' AND NOT LIKE '%IMPORT%'
--          (dev dropped rows with NULL nature_of_business)
WHERE acct_sub_type <> 'TRADE FINANCE'
AND (UPPER(nature_of_business) NOT LIKE '%EXPORT%' AND UPPER(nature_of_business) NOT LIKE '%IMPORT%')
AND v_legal_structure IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
 ;
