/*
Annotations:
file_name: "52_dataiku_aar_br7_eligible_cust_filtered.sql"
file_type: "sql"
dataiku_zone: "Business Rule 7 - Minimum Paid Up Capital single CP txn"
inputs:
  - "dataiku_db.cddc_aar_entities_compute_br7_eligible_cust_filtered"
outputs:
  - "dataiku_db.cddc_aar_entities_br7_eligible_cust_filtered"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/07_ent_br7_min_paidup_single_cp.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP
  (ACCOUNT and CUSTOMER granularity, distinguished by GRNLT column; mirrors
  my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL / CUST_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_br7_eligible_cust_filtered is retired;
  this entire query is folded into CTE elig_cust (L19-43) of 07_ent_br7_min_paidup_single_cp.sql
  (consolidating files 52, 54, and 55; file 53 is a retired dead duplicate).
- Key refactors:
    * Source table replaced: dataiku_db.${projectKey}_mdm_cust_info_review_entity ->
      my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP filtered on cal_dt = '${business_date_key}'
      (Note: dev header Annotations L7 listed stale recipe name compute_br7_eligible_cust_filtered).
    * Adds cal_dt, wrkf_id, and pre-combined single_cp_ind (computed in 01_ent_cust_prfl_dly_snap.sql
      from experian_single_cp_ind OR redw_single_cp_ind), simplifying the single-CP filter to `single_cp_ind = 1`.
    * Standardizes column names to match ENT_CUST_PRFL_DLY_SNAP / AAR_INDIVIDUAL_FULL_2.0-reviewed.csv
      (CUST_PRFL_DLY_SNAP: ucif L17, gcif L2/L16, nm L19, wrkf_id L27, txn_strt_dt L30, txn_end_dt L31).
*/

-- [PROD -> CTE: elig_cust (07_ent_br7_min_paidup_single_cp.sql L19-43)]
-- [PROD] Adds cal_dt (L21), wrkf_id (L24), and combined single_cp_ind (L31).
SELECT
    v_ucif_id                                       -- [PROD] Renamed to ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 L17)
    , gcif                                          -- [PROD] gcif (9-char LPAD STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2 & Col 3 L16)
    , v_regd_party_name                             -- [PROD] Renamed to nm (per CUST_PRFL_DLY_SNAP Col 6 L19)
    , v_legal_structure
    , review_period_start_dt                        -- [PROD] Renamed to txn_strt_dt (per CUST_PRFL_DLY_SNAP Col 13 L30)
    , review_period_end_dt                          -- [PROD] Renamed to txn_end_dt  (per CUST_PRFL_DLY_SNAP Col 14 L31)
    , single_cp_ind as experian_single_cp_ind       -- [PROD] Already named experian_single_cp_ind on ENT_CUST_PRFL_DLY_SNAP (L29); single_cp_ind is now the combined Experian+REDW flag
    , redw_single_cp_ind                            -- [PROD] redw_single_cp_ind (L30; combined with experian_single_cp_ind into single_cp_ind on L31)
    , incorp_dt_consolidated                        -- [PROD] Renamed to incorp_dt (L32)
    , consolidated_paidup_capital                   -- [PROD] Renamed to paidup_capital (L33; DECIMAL(20,2))
    , paidup_capital_source                         -- [PROD] Renamed to paidup_cap_src (L34)
    , paid_up_capital_data_available_ind            -- [PROD] Renamed to paidup_cap_avail_ind (L35; TINYINT)
    , DATEDIFF(review_period_end_dt, incorp_dt_consolidated) as date_diff -- [PROD] DATEDIFF(txn_end_dt, incorp_dt) AS days_since_incorp (L36)
-- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP (L37)
FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity a
-- [PROD] Replaced year/month/day partition filters with cal_dt = '${business_date_key}' (L38)
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
AND (single_cp_ind = 1 OR redw_single_cp_ind = 1)   -- [PROD] Simplified to AND single_cp_ind = 1 (L39; pre-combined in 01_ent_cust_prfl_dly_snap.sql)
AND DATEDIFF(review_period_end_dt, incorp_dt_consolidated) <= 365 -- [PROD] AND DATEDIFF(txn_end_dt, incorp_dt) <= 365 (L40)
AND consolidated_paidup_capital <=100               -- [PROD] AND paidup_capital <= 100 (L41)
AND v_legal_structure = 'PVLT'
;
