/*
Annotations:
file_name: "03a_dataiku_aar_cust_product_holding_info_review_entity.sql"
file_type: "sql"
dataiku_zone: "Experian + MDM Cust Acct info"
inputs:
  - "acct_mo_snap_hive MAPS TO my_edev_td_hdp_transit.acct_mo_snap"
  - "cust_mo_snap_hive MAPS TO my_edev_td_hdp_transit.cust_mo_snap"
  - "prod_mo_snap_hive MAPS TO my_edev_td_hdp_transit.prod_mo_snap"
outputs:
  - "dataiku_db.cddc_aar_entities_cust_account_prod_mapping"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/02_ent_cust_acct_rel_dly_snap.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  (Mirrors my_eprd_tb_fcc_cdd.CUST_ACCT_REL_DLY_SNAP in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L170-294).
- Standalone intermediate dataset is retired (note: dev header annotations above were copy-pasted
  from 03b and misstate inputs/outputs; the query actually reads cust_acct_info_review_entity).
- Query mapping in 02_ent_cust_acct_rel_dly_snap.sql:
    * Entire aggregation query -> CTE cust_product_holding (L169-175), LEFT JOINed back to
      CTE acct_categorized in Final SELECT (L177-190) on ac.ucif = cph.ucif so cust_prod_hldng
      is materialized directly on ENT_CUST_ACCT_REL_DLY_SNAP without a separate downstream table.
- Key & column changes:
    * Grouped by ucif only (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP
      Col 4 UCIF, L177); gcif dropped from GROUP BY.
    * Array column `product_holding` dropped; string summary renamed to `cust_prod_hldng`.
    * Source column `product_casa_category` renamed to `prod_hldng_type` (mirrors CUST_ACCT_REL_DLY_SNAP
      Col 39/51 PROD_HLDNG_TYPE, L235 & L288).
*/

-- [PROD -> CTE: cust_product_holding (02_ent_cust_acct_rel_dly_snap.sql L169-175)]
SELECT
    gcif                                                                    -- [PROD] Dropped from GROUP BY / CTE projection (already present on acct_categorized)
    , v_ucif_id                                                             -- [PROD] Renamed to ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP Col 4 UCIF, L177)
    , SORT_ARRAY(collect_set(product_casa_category)) product_holding        -- [PROD] Dropped unused ARRAY column; only formatted string cust_prod_hldng is retained
    -- [PROD] Source column product_casa_category -> prod_hldng_type; output aliased AS cust_prod_hldng
    , CONCAT_WS(' and ',SORT_ARRAY(collect_set(product_casa_category))) AS customer_product_holding
FROM dataiku_db.${projectKey}_cust_acct_info_review_entity b                -- [PROD] Replaced materialized Dataiku table with inline CTE acct_categorized (02_ent_cust_acct_rel_dly_snap.sql L78-167)
WHERE year = '${pipeline_run_year}'                                         -- [PROD] Pipeline run partition filter removed; CTE acct_categorized inherits cal_dt = '${business_date_key}' from ENT_CUST_PRFL_DLY_SNAP
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
GROUP BY
    gcif                                                                    -- [PROD] Simplified to GROUP BY ucif
    , v_ucif_id
;
