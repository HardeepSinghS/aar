/*
Annotations:
file_name: "15_dataiku_aar_24m_domestic_casa_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_domestic_sa_txn"
  - "dataiku_db.cddc_aar_entities_current_12m_domestic_ca_txn"
  - "dataiku_db.cddc_aar_entities_p12m_domestic_ca_txn"
  - "dataiku_db.cddc_aar_entities_p12m_domestic_sa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_24m_domestic_casa_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/05_ent_dom_txn_24m_sum.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
  (Mirrors domestic monthly slice of my_eprd_tb_fcc_cdd.MO_REV_ACCT_MTRC in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L961-990).
- Standalone 4-way UNION ALL table dataiku_db.cddc_aar_entities_24m_domestic_casa_txn is retired:
    * CA + SA unioning and 24-month period labeling (current_12_months / prior_12_months) are now performed
      once upstream at transaction grain in 03_ent_dv_txn_dtl.sql (CTE combined_txns L120-124 & Final SELECT L132-136)
      writing my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (mirrors DV_TXN_DTL, AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L295-308).
    * Domestic anti-join + monthly C/D pivot aggregation (replacing files 11-15 & 19) is performed directly in
      05_ent_dom_txn_24m_sum.sql:
        - CTE fgn_inward_refs (L23-29)
        - CTE fgn_outward_refs (L31-37)
        - CTE dom_txns (L39-63)
        - Final SELECT (L65-88)
- Key improvements / bugfixes vs dev:
    * Fixes mixed txn_month types across UNION branches (SA produced STRING 'yyyy-MM-01' while CA produced
      DATE from TRUNC); prod standardizes txn_mo to DATE for both CA and SA in 03_ent_dv_txn_dtl.sql (L61, L98).
    * Drops unused source_tbl ('SA'/'CA') column from monthly domestic summary (preserved as chnl in ENT_DV_TXN_DTL).
    * Adds snapshot & entity keys cal_dt, gcif, ucif, wrkf_id, rview_prd (MO_REV_ACCT_MTRC Cols 1-4, 6, L961-966).
*/

-- [PROD -> Replaced by 05_ent_dom_txn_24m_sum.sql CTE dom_txns (L39-63) + Final SELECT (L65-88)]
-- [PROD] No 4-table UNION ALL needed: ENT_DV_TXN_DTL already contains unified 24m CA+SA rows with prd_lbl.
SELECT
    a.*
FROM
(
-- [PROD] Branch 1 (p12m SA) retired; unified upstream in 03_ent_dv_txn_dtl.sql CTE sa_txns (L94-118) with prd_lbl = 'prior_12_months' (L134).
SELECT
   CAST(acct_number as string) acct_number  -- [PROD] Already CAST(... AS STRING) AS acct_num in 03_ent_dv_txn_dtl.sql (L59, L96)
   , txn_month                              -- [PROD] Standardized to txn_mo (DATE); dev SA branch was STRING vs CA branch DATE
   , transaction_type                       -- [PROD] Renamed to dr_cr_ind; pivoted to tot_dom_cr_* / tot_dom_dr_* in 05_ent_dom_txn_24m_sum.sql (L74-77)
   , ttl_txn_count                          -- [PROD] Split into tot_dom_cr_cnt & tot_dom_dr_cnt (L76-77)
   , ttl_txn_amt                            -- [PROD] Split into tot_dom_cr_amt & tot_dom_dr_amt (L74-75)
   , 'prior_12_months' as period_label      -- [PROD] Renamed to prd_lbl (computed from exact txn_dt in 03_ent_dv_txn_dtl.sql L132-136)
   , 'SA' as source_tbl                     -- [PROD] Dropped from ENT_DOM_TXN_24M_SUM (kept as chnl in ENT_DV_TXN_DTL, 03_ent_dv_txn_dtl.sql L137)
FROM dataiku_db.${projectKey}_p12m_domestic_sa_txn a -- [PROD] Retired intermediate table
WHERE year = '${pipeline_run_year}'         -- [PROD] Replaced by cal_dt = '${business_date_key}' in 05_ent_dom_txn_24m_sum.sql (L57)
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL
-- [PROD] Branch 2 (current 12m SA) retired; unified upstream in 03_ent_dv_txn_dtl.sql CTE sa_txns (L94-118) with prd_lbl = 'current_12_months' (L133).
SELECT
    CAST(acct_number as string) acct_number
    , txn_month
    , transaction_type
    , ttl_txn_count
    , ttl_txn_amt
    , 'current_12_months' as period_label
    , 'SA' as source_tbl
FROM dataiku_db.${projectKey}_current_12m_domestic_sa_txn b -- [PROD] Retired intermediate table
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL
-- [PROD] Branch 3 (current 12m CA) retired; unified upstream in 03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92) with prd_lbl = 'current_12_months' (L133).
SELECT
    CAST(acct_number as string) acct_number
    , txn_month
    , transaction_type
    , ttl_txn_count
    , ttl_txn_amt
    , 'current_12_months' as period_label
    , 'CA' as source_tbl
FROM dataiku_db.${projectKey}_current_12m_domestic_ca_txn c -- [PROD] Retired intermediate table
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL
-- [PROD] Branch 4 (p12m CA) retired; unified upstream in 03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92) with prd_lbl = 'prior_12_months' (L134).
SELECT
    CAST(acct_number as string) acct_number
    , txn_month
    , transaction_type
    , ttl_txn_count
    , ttl_txn_amt
    , 'prior_12_months' as period_label
    , 'CA' as source_tbl
FROM dataiku_db.${projectKey}_p12m_domestic_ca_txn d -- [PROD] Retired intermediate table
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
) a
