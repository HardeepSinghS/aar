/*
Annotations:
file_name: "19_dataiku_aar_domestic_monthly_txn_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_24m_domestic_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_domestic_monthly_txn_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/05_ent_dom_txn_24m_sum.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
  (Mirrors domestic monthly slice of my_eprd_tb_fcc_cdd.MO_REV_ACCT_MTRC in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L961-990).
- Standalone table dataiku_db.cddc_aar_entities_domestic_monthly_txn_acctlevel is retired;
  this monthly credit/debit pivot is now the Final SELECT of 05_ent_dom_txn_24m_sum.sql (L65-88),
  reading directly from CTE dom_txns (L39-63) instead of materialized intermediate table 15:
    * CTE fgn_inward_refs  (05_ent_dom_txn_24m_sum.sql L23-29): distinct inward remittance txn_refs
    * CTE fgn_outward_refs (05_ent_dom_txn_24m_sum.sql L31-37): distinct outward remittance (acct_num, txn_ref)
    * CTE dom_txns         (05_ent_dom_txn_24m_sum.sql L39-63): domestic CASA transactions from ENT_DV_TXN_DTL
    * Final SELECT         (05_ent_dom_txn_24m_sum.sql L65-88): replaces this query directly
- Key additions & improvements vs dev:
    * Added entity & snapshot grain columns: cal_dt, gcif, ucif, wrkf_id, rview_prd
      (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, MO_REV_ACCT_MTRC Cols 1-4, 6, L961-964 & L966).
    * Restored domestic monthly transaction counts (dropped by dev file 19!):
      tot_dom_cr_cnt and tot_dom_dr_cnt alongside tot_dom_cr_amt and tot_dom_dr_amt
      (Mirrors MO_REV_ACCT_MTRC Cols 25-26, 28-29: TOT_MO_CR_AMT, TOT_MO_DR_AMT, TOT_MO_CR_CNT, TOT_MO_DR_CNT, L985-989).
    * Computes directly from transaction-grain dom_txns (t.txn_amt, t.dr_cr_ind) rather than re-aggregating pre-summed ttl_txn_amt.
*/

-- [PROD -> Final SELECT (05_ent_dom_txn_24m_sum.sql L65-88)]
-- [PROD] New columns added to output & GROUP BY:
--        * cal_dt, gcif, ucif, wrkf_id, rview_prd (MO_REV_ACCT_MTRC Cols 1-4, 6, L961-964, L966)
--        * SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS tot_dom_cr_cnt (L76; mirrors MO_REV_ACCT_MTRC Col 28, L988)
--        * SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS tot_dom_dr_cnt (L77; mirrors MO_REV_ACCT_MTRC Col 29, L989)
SELECT
      acct_number                           -- [PROD] Renamed to acct_num (STRING; MO_REV_ACCT_MTRC Col 9, L969)
    , period_label                          -- [PROD] Renamed to prd_lbl ('current_12_months' / 'prior_12_months')
    , txn_month                             -- [PROD] Renamed to txn_mo (DATE)
    -- [PROD] Renamed & sourced from transaction-grain dom_txns:
    --        SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) AS tot_dom_cr_amt (L74; mirrors MO_REV_ACCT_MTRC Col 25, L985)
    , SUM(CASE WHEN transaction_type = 'C' THEN ttl_txn_amt ELSE 0 END) AS ttl_domestic_credit_txn_amt
    -- [PROD] Renamed & sourced from transaction-grain dom_txns:
    --        SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END) AS tot_dom_dr_amt (L75; mirrors MO_REV_ACCT_MTRC Col 26, L986)
    , SUM(CASE WHEN transaction_type = 'D' THEN ttl_txn_amt ELSE 0 END) AS ttl_domestic_debit_txn_amt
-- [PROD] Replaced materialized intermediate table 15 with CTE dom_txns (05_ent_dom_txn_24m_sum.sql L39-63),
--        which reads my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL anti-joined against ENT_REMT_TXN_DTL.
FROM `dataiku_db`.`cddc_aar_entities_24m_domestic_casa_txn` a
WHERE year = '${pipeline_run_year}'         -- [PROD] Pipeline run partition filter replaced by t.cal_dt = '${business_date_key}' in CTE dom_txns (L57)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
GROUP BY
    acct_number                             -- [PROD] Grouped by cal_dt, gcif, ucif, wrkf_id, rview_prd, acct_num, prd_lbl, txn_mo (L79-87)
    , period_label
    , txn_month


;
