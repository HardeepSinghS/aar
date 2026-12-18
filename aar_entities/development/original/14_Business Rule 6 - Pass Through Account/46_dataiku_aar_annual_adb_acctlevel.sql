/*
Annotations:
file_name: "46_dataiku_aar_annual_adb_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 6 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "mo_acct_bal MAPS TO my_edev_td_hdp_transit.mo_acct_bal"
outputs:
  - "dataiku_db.cddc_aar_entities_annual_adb_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/02_ent_cust_acct_rel_dly_snap.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  (Mirrors my_eprd_tb_fcc_cdd.CUST_ACCT_REL_DLY_SNAP in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, Col 50 ANL_ADB, L287).
- Originally isolated in Zone 14 (Business Rule 6), this standalone intermediate table is retired
  and folded directly into base_data/02_ent_cust_acct_rel_dly_snap.sql:
    * Entire query -> CTE annual_adb (L61-76), LEFT JOINed in CTE acct_categorized (L161-163)
      on c.ucif = adb.ucif AND a.acct_id = adb.acct_id, exposing `anl_adb` (DECIMAL(20,2), L139)
      and `n_months_adb_data` (L140) alongside `bal_oust_amt` / `bal_me_dt` (CTE latest_bal, L51-59).
    * Feeds downstream business_rules_and_comments/06_ent_br6_pass_thru_indstry.sql (reads anl_adb
      for low_anl_adb_ind: anl_adb <= 100) and centralizes account balance enrichment on
      ENT_CUST_ACCT_REL_DLY_SNAP (which also feeds 11_ent_non_casa_oos_ases.sql via bal_oust_amt / bal_me_dt).
- Critical bugfixes:
    1. Fixed `_copy_test` table bug: replaced stale test table
       `MY_EPRD_TB_DATAIKU_DB.CDDC_AAR_ENTITIES_cust_acct_info_review_entity_copy_test`
       with live CTEs `cust_prfl` (ENT_CUST_PRFL_DLY_SNAP) INNER JOIN `acct_prod` (acct_mo_snap).
    2. Fixed source schema & soft-delete bug: replaced `MY_EPRD2_VR_CDM.MO_ACCT_BAL` with
       `my_eprd_td_hdp_transit.mo_acct_bal` AND added `AND b.record_deleted_flag = 0` (missing in dev).
    3. Cleaned GROUP BY from 7 redundant columns to `(c.ucif, a.acct_id)`.
*/

-- [PROD -> CTE: annual_adb (02_ent_cust_acct_rel_dly_snap.sql L61-76)]
SELECT
     b.review_period_start_dt                                               -- [PROD] Dropped from CTE projection (already on cust_prfl as txn_strt_dt)
    , b.review_period_end_dt                                                -- [PROD] Dropped from CTE projection (already on cust_prfl as txn_end_dt)
    , b.acct_num                                                            -- [PROD] Dropped from CTE projection (already on acct_prod)
    , b.acct_id                                                             -- [PROD] a.acct_id (alongside c.ucif as composite join key)
    , a.acct_id as acct_id_acct_bal                                         -- [PROD] Dropped redundant duplicate key column
    , AVG(a.AVG_BAL_OUT_GLOBL_AMT) as avg_annual_adb                        -- [PROD] Renamed AS anl_adb; cast to DECIMAL(20,2) in acct_categorized (L139; mirrors CUST_ACCT_REL_DLY_SNAP Col 50 ANL_ADB, L287)
    , COUNT(*) as n_months_data                                             -- [PROD] Renamed AS n_months_adb_data (L66)
    , b.acct_opnd_dt                                                        -- [PROD] Dropped from CTE projection (already on acct_prod)
    , b.acct_clsd_dt                                                        -- [PROD] Dropped from CTE projection (already on acct_prod)
-- [PROD] Replaced MY_EPRD2_VR_CDM.MO_ACCT_BAL with my_eprd_td_hdp_transit.mo_acct_bal b
--        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP Col 50, L287)
--        and added missing soft-delete filter AND b.record_deleted_flag = 0 (L72).
FROM MY_EPRD2_VR_CDM.MO_ACCT_BAL a
-- [PROD] CRITICAL BUGFIX: Replaced stale `_copy_test` table with live CTEs:
--        FROM cust_prfl c INNER JOIN acct_prod a ON c.cust_id = CAST(a.prmry_cust_id AS STRING)
--        INNER JOIN my_eprd_td_hdp_transit.mo_acct_bal b ON a.acct_id = b.acct_id
--        AND b.record_deleted_flag = 0 AND b.me_dt BETWEEN c.txn_strt_dt AND c.txn_end_dt (L67-73).
INNER JOIN MY_EPRD_TB_DATAIKU_DB.CDDC_AAR_ENTITIES_cust_acct_info_review_entity_copy_test b
    ON a.acct_id = b.acct_id
    AND a.me_dt BETWEEN b.review_period_start_dt AND b.review_period_end_dt
WHERE a.me_dt BETWEEN '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
GROUP BY

    b.review_period_start_dt                                                -- [PROD] Simplified to GROUP BY c.ucif, a.acct_id (L75)
    , b.review_period_end_dt
    , b.acct_num
    , b.acct_id
    , a.acct_id
    , b.acct_opnd_dt
    , b.acct_clsd_dt
;
