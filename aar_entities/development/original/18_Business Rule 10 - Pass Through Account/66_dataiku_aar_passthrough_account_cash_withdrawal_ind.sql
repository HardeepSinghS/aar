/*
Annotations:
file_name: "66_dataiku_aar_passthrough_account_cash_withdrawal_ind.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_pass_through_account_daily_credit_threshold"
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_passthrough_account_cash_withdrawal_ind"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL / CUST_RISK_PRFL.FL_8_ABNML_CSH_WDRW [tinyint]
   in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1303.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_passthrough_account_cash_withdrawal_ind
  is retired; this logic is folded into 10_ent_br10_pass_thru_dly.sql:
    * subquery a -> CTE elig_accts (L28-62), also used as base table in Final SELECT (L171)
    * subquery b -> CTE phys_cash_wdrw (L127-143) reading transaction-level my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    * outer SELECT / flag -> Final SELECT (L145-176; specifically L161-162, L164, L174-175)
- Key changes:
  * Replaces monthly pre-aggregated current_12m_casa_txn with transaction-level my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    (cal_dt = '${business_date_key}', prd_lbl = 'current_12_months', valid_txn_ind = 1), eliminating month-boundary
    leakage from txn_month BETWEEN review_period_start_dt AND review_period_end_dt.
  * Replaces INNER JOIN (which dropped eligible accounts with 0 physical cash withdrawals) with
    elig_accts LEFT JOIN phys_cash_wdrw in Final SELECT (L171, L174-175).
  * Casts tot_phys_csh_wdrw_amt to DECIMAL(20,2) and fl_excs_phys_csh_wdrw to TINYINT (matching AAR_INDIVIDUAL L1303).
*/

-- [PROD -> Final SELECT (10_ent_br10_pass_thru_dly.sql L145-176; cash withdrawal fields at L161-162, L164)]
SELECT
    v_ucif_id                                                   -- [PROD] a.ucif (L147; BIGINT)
    , gcif                                                      -- [PROD] a.gcif (L148; 9-char LPAD STRING)
    , acct_num                                                  -- [PROD] a.acct_num (L150); also projects a.cal_dt (L146), a.wrkf_id (L149)
    , v_legal_structure                                         -- [PROD] a.v_legal_structure (L151)
    , v_industry_desc                                           -- [PROD] a.v_industry_desc (L152)
    , industry_type_mapped                                      -- [PROD] Renamed to a.industry_type (L153)
    , v_org_size                                                -- [PROD] a.v_org_size (L154)
    , daily_deposit_threshold                                   -- [PROD] Renamed to a.dly_dep_threshold (L155)
    , COALESCE(ttl_physical_cash_txn_cnt, 0) AS ttl_physical_cash_txn_cnt -- [PROD] Renamed to COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) AS tot_phys_csh_wdrw_cnt (L161)
    -- [PROD] Renamed & explicitly cast to DECIMAL(20,2) (L162):
    --        CAST(COALESCE(pc.tot_phys_csh_wdrw_amt, 0) AS DECIMAL(20,2)) AS tot_phys_csh_wdrw_amt
    , COALESCE(ttl_physical_cash_txn_amt, 0) AS ttl_physical_cash_txn_amt
    , CASE
         WHEN COALESCE(ttl_physical_cash_txn_cnt, 0) >=300
             THEN 1
         ELSE 0
      END AS excess_physical_cash_withdrawal_acctlevel_red_flag -- [PROD] Renamed & cast to TINYINT: fl_excs_phys_csh_wdrw (L164; mirrors CUST_RISK_PRFL.FL_8_ABNML_CSH_WDRW, AAR_INDIVIDUAL L1303)
FROM
(
    -- [PROD -> CTE: elig_accts (10_ent_br10_pass_thru_dly.sql L28-62)]
    SELECT
        *
    FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold a
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
-- [PROD] Changed INNER JOIN to LEFT JOIN phys_cash_wdrw pc ON a.acct_num = pc.acct_num in Final SELECT (L171, L174-175)
--        so eligible accounts with 0 physical cash withdrawals are retained with 0 defaults.
INNER JOIN
(
    -- [PROD -> CTE: phys_cash_wdrw (10_ent_br10_pass_thru_dly.sql L127-143)]
    SELECT
        acct_number                                             -- [PROD] t.acct_num (L129)
        , SUM(ttl_txn_count) as ttl_physical_cash_txn_cnt       -- [PROD] COUNT(*) AS tot_phys_csh_wdrw_cnt over txn-level ENT_DV_TXN_DTL (L130)
        , SUM(ttl_txn_amt) as ttl_physical_cash_txn_amt         -- [PROD] SUM(t.txn_amt) AS tot_phys_csh_wdrw_amt (L131)
    -- [PROD] Replaced monthly dev table with txn-level my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    --        INNER JOIN elig_accts a ON t.acct_num = a.acct_num (L132-134)
    FROM dataiku_db.${projectKey}_current_12m_casa_txn a
    WHERE year = '${pipeline_run_year}'                         -- [PROD] Replaced with t.cal_dt = '${business_date_key}' (L135)
    AND month = '${pipeline_run_month}'                         -- [PROD] Replaced with t.prd_lbl = 'current_12_months' (L136)
    AND day = '${pipeline_run_day}'                             -- [PROD] Replaced with t.valid_txn_ind = 1 (L137)

    -- [PROD] transaction_description renamed to t.txn_desc (L138-141); same 5 withdrawal descriptions retained
    AND UPPER(TRIM(transaction_description)) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
    -- [PROD] Exact date-level review window enforced upstream via t.prd_lbl = 'current_12_months' (fixes monthly-grain boundary imprecision)
    AND txn_month between review_period_start_dt and review_period_end_dt
    GROUP BY acct_number                                        -- [PROD] GROUP BY t.acct_num (L142)
) b
ON a.acct_num = b.acct_number                                   -- [PROD] ON a.acct_num = pc.acct_num (L175)
;
