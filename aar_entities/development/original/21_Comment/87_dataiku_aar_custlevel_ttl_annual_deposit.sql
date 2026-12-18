/*
Annotations:
file_name: "87_dataiku_aar_custlevel_ttl_annual_deposit.sql"
file_type: "sql"
dataiku_zone: "Comment"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_custlevel_ttl_annual_deposit"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/13_ent_cust_risk_prfl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
  (Mirrors my_eprd_tb_fcc_cdd.CUST_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1269-1336).
- Standalone intermediate table dataiku_db.cddc_aar_entities_custlevel_ttl_annual_deposit is retired;
  this query is folded into CTE cust_anl_dep (13_ent_cust_risk_prfl.sql L69-79), LEFT JOINed into
  CTE cust_rules_joined on a.ucif = dep.ucif (L129-130) with COALESCE(dep.tot_anl_dep_amt, 0.0) AS tot_anl_dep_amt (L84).
- Key changes & bugfixes:
    1. Bugfix (L68, L76): Added AND valid_txn_ind = 1 (reversal / valid trans_type filter) which was
       missing in dev file 87, preventing reversed/excluded transactions from inflating total annual deposit.
    2. Numeric type preserved: Removed early FORMAT_NUMBER(..., 2) STRING conversion; prod keeps numeric
       SUM(txn_amt) AS tot_anl_dep_amt in ENT_CUST_RISK_PRFL and defers FORMAT_NUMBER(..., 2) to
       14_ent_aar_cust_review_summary.sql (L41, L44).
    3. Key & source standardization: Replaced dataiku_db.${projectKey}_current_12m_casa_txn with
       my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (filtered by cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months')
       and grouped by BIGINT ucif only (dropping gcif from GROUP BY).
*/

-- [PROD -> CTE: cust_anl_dep (13_ent_cust_risk_prfl.sql L69-79)]
SELECT
    gcif                                                                          -- [PROD] Dropped from SELECT & GROUP BY; joined on BIGINT ucif in cust_rules_joined (L129-130)
    , V_UCIF_ID                                                                   -- [PROD] Renamed to ucif (BIGINT, L71)
    -- [PROD] Kept numeric as SUM(txn_amt) AS tot_anl_dep_amt (L72; COALESCEd to 0.0 at L84);
    --        FORMAT_NUMBER(..., 2) deferred to presentation layer in 14_ent_aar_cust_review_summary.sql (L41, L44).
    , FORMAT_NUMBER(SUM(ttl_txn_amt), 2) as ttl_annual_deposit
-- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L73)
FROM dataiku_db.${projectKey}_current_12m_casa_txn a
-- [PROD] Replaced Dataiku run partitions (year/month/day) with:
--        WHERE cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months' AND valid_txn_ind = 1 (L74-76)
--        Bugfix: valid_txn_ind = 1 excludes reversal/invalid transactions missing in dev.
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
AND transaction_type = 'C'                                                        -- [PROD] Renamed to AND dr_cr_ind = 'C' (L77)
group by gcif, V_UCIF_ID                                                          -- [PROD] Simplified to GROUP BY ucif (L78)
;
