/*
Annotations:
file_name: "61_dataiku_aar_cdm_cash_deposit_txn_monthly.sql"
file_type: "sql"
dataiku_zone: "Business Rule 9 - Cash Deposit Threshold"
inputs:
  - "dataiku_db.cddc_aar_entities_excess_cash_deposit_threshold"
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/09_ent_br9_excs_cdm_csh_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL -> FL_BUSN_RULE_ACCT_7_YES, aggregated to
   CUST_RISK_PRFL.FL_7_ABNML_CSH_DEP per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1302).
- Standalone intermediate table dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel is retired;
  this query is split into two CTEs in 09_ent_br9_excs_cdm_csh_dep.sql:
    1. subquery a (excess_cash_deposit_threshold) -> CTE elig_accts (L19-57, built inline from file 60)
    2. subquery b (monthly CDM cash deposit agg)  -> CTE monthly_cdm (L59-71)
    3. outer SELECT + LEFT JOIN                   -> CTE scored_months (L73-86)
- Key changes:
    * Source table dataiku_db.${projectKey}_current_12m_casa_txn (pre-aggregated summary in dev)
      is replaced by transaction-detail table my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL filtered by
      cal_dt = '${business_date_key}', prd_lbl = 'current_12_months', valid_txn_ind = 1,
      and txn_desc = 'CDM CASH DEPOSIT' (L65-69).
    * Aggregation changed from SUM(ttl_txn_amt)/SUM(ttl_txn_count) to SUM(txn_amt)/COUNT(*) (L63-64).
    * Redundant b.acct_number and unused b.ttl_cdm_cash_deposit_cnt are omitted from CTE scored_months.
    * Monthly flag renamed from excessive_cdm_cash_deposit_acctlevel_red_flag to mo_rf_ind (L78-81).
*/

-- [PROD -> CTE: scored_months (09_ent_br9_excs_cdm_csh_dep.sql L73-86)]
-- [PROD] Uses `a.*` from CTE elig_accts (which also carries cal_dt and wrkf_id, L75).
SELECT
    a.v_ucif_id                                                 -- [PROD] a.ucif (via a.*, L75)
    , a.gcif                                                    -- [PROD] a.gcif (via a.*, L75)
    , a.review_period_start_dt                                  -- [PROD] a.txn_strt_dt (via a.*, L75)
    , a.review_period_end_dt                                    -- [PROD] a.txn_end_dt (via a.*, L75)
    , a.v_regd_party_name                                       -- [PROD] a.nm (via a.*, L75)
    , a.v_legal_structure                                       -- [PROD] a.v_legal_structure (via a.*, L75)
    , a.v_industry_desc                                         -- [PROD] a.v_industry_desc (via a.*, L75)
    , a.industry_type_mapped                                    -- [PROD] a.industry_type (via a.*, L75)
    , a.v_org_size                                              -- [PROD] a.v_org_size (via a.*, L75)
    , a.acct_num                                                -- [PROD] a.acct_num (via a.*, L75)
    , a.acct_sts                                                -- [PROD] a.acct_sts (via a.*, L75)
    , a.monthly_cash_dep_threshold                              -- [PROD] a.mo_csh_dep_threshold (via a.*, L75)
    , b.acct_number                                             -- [PROD] Dropped (redundant with a.acct_num; eliminates NULL right-side key on non-matching rows)
    , b.txn_month                                               -- [PROD] Renamed to m.txn_mo (L76)
    , b.ttl_cdm_cash_deposit_amt                                -- [PROD] Renamed to m.tot_cdm_dep_amt (L77)
    , b.ttl_cdm_cash_deposit_cnt                                -- [PROD] Computed as tot_cdm_dep_cnt in CTE monthly_cdm (L64) but dropped from CTE scored_months (unused downstream)
    , CASE                                                      -- [PROD] Renamed to mo_rf_ind (L78-81)
         WHEN b.ttl_cdm_cash_deposit_amt > a.monthly_cash_dep_threshold -- [PROD] WHEN m.tot_cdm_dep_amt > a.mo_csh_dep_threshold (L79)
             THEN 1
         ELSE 0
      END AS excessive_cdm_cash_deposit_acctlevel_red_flag      -- [PROD] Renamed to mo_rf_ind (L81)
FROM
(
    -- [PROD -> CTE: elig_accts a (09_ent_br9_excs_cdm_csh_dep.sql L19-57, L82)]
    SELECT *
    FROM dataiku_db.${projectKey}_excess_cash_deposit_threshold a -- [PROD] Replaced by inline CTE elig_accts (from file 60)
    WHERE year = '${pipeline_run_year}'                         -- [PROD] Partition filter handled via cal_dt = '${business_date_key}' in CTE elig_accts (L40)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD -> CTE: monthly_cdm m (09_ent_br9_excs_cdm_csh_dep.sql L59-71, L83)]
    SELECT
        acct_number                                             -- [PROD] Renamed to acct_num (L61)
        , txn_month                                             -- [PROD] Renamed to txn_mo (L62)
        , SUM(ttl_txn_amt) as ttl_cdm_cash_deposit_amt          -- [PROD] SUM(txn_amt) AS tot_cdm_dep_amt (from txn-detail ENT_DV_TXN_DTL, L63)
        , SUM(ttl_txn_count) as ttl_cdm_cash_deposit_cnt        -- [PROD] COUNT(*) AS tot_cdm_dep_cnt (from txn-detail ENT_DV_TXN_DTL, L64)
    FROM dataiku_db.${projectKey}_current_12m_casa_txn b        -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L65)
    WHERE year = '${pipeline_run_year}'                         -- [PROD] Replaced with cal_dt = '${business_date_key}' (L66) AND prd_lbl = 'current_12_months' (L67)
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'

        AND transaction_description = 'CDM CASH DEPOSIT'        -- [PROD] Renamed to AND txn_desc = 'CDM CASH DEPOSIT' (L69)
        AND (reversal_code = 0 OR reversal_code IS NULL)        -- [PROD] Consolidated with trans_type_code check into AND valid_txn_ind = 1 (L68)
        AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL) -- [PROD] Consolidated into AND valid_txn_ind = 1 (L68)
    GROUP BY
        acct_number                                             -- [PROD] GROUP BY acct_num, txn_mo (L70)
        , txn_month
) b
ON a.acct_num = b.acct_number                                   -- [PROD] ON a.acct_num = m.acct_num (L84)
AND b.txn_month between a.review_period_start_dt AND a.review_period_end_dt -- [PROD] AND m.txn_mo BETWEEN a.txn_strt_dt AND a.txn_end_dt (L85)
;
