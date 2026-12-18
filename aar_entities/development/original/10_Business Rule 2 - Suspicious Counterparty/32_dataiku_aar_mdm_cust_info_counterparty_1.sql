/*
Annotations:
file_name: "32_dataiku_aar_mdm_cust_info_counterparty_1.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "sg_eprd_vr_si.si553048_trt_industry MAPS TO sg_eprd_tb_si.si553048_trt_industry"
  - "sg_eprd_vr_si.si553001_trt_cross_reference MAPS TO sg_eprd_tb_si.si553001_trt_cross_reference"
  - "sg_eprd_vr_si.si553016_trt_party_local MAPS TO sg_eprd_tb_si.si553016_trt_party_local"
  - "cust_mo_snap_hive MAPS TO my_edev_td_hdp_transit.cust_mo_snap"
outputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_counterparty_1"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_mdm_cust_info_counterparty_1 is retired;
  this entire query is folded into a single CTE in 02_ent_br2_suspc_cntpty.sql:
    * Entire SELECT + 3 subqueries (b, c, d) -> CTE mdm_cntpty_ref (L28-47)
- Key & schema refactors:
    * Replaces dataiku_db.${projectKey}_cust_mo_snap_hive with my_eprd_td_hdp_transit.cust_mo_snap
      filtered by WHERE c.me_dt = '${base_mo_table_refresh_dates}' (dev lacked me_dt filter).
    * Replaces sg_eprd_vr_si.* views with sg_eprd_tb_si.* tables and collapses the 3 subqueries
      into direct LEFT JOINs using concat_ws('-', year, month, day) = '${trt_party_table_day_key}'.
    * Standardizes GCIF to 9-char LPAD STRING and UCIF to 16-char LPAD STRING
      (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2-5), removing CAST(... AS INT).
    * Pre-computes cust_nm_cleaned = SUBSTR(TRIM(UPPER(REGEXP_REPLACE(c.cust_nm, '[^a-zA-Z0-9 ]', ''))), 1, 19)
      inside CTE mdm_cntpty_ref (previously deferred to files 33 and 34).
*/

-- [PROD -> CTE: mdm_cntpty_ref (02_ent_br2_suspc_cntpty.sql L28-47)]
-- [PROD] Also pre-computes SUBSTR(TRIM(UPPER(REGEXP_REPLACE(c.cust_nm, '[^a-zA-Z0-9 ]', ''))), 1, 19) AS cust_nm_cleaned (L33).
SELECT
    a.gcif                                    -- [PROD] LPAD(CAST(c.gcif AS STRING), 9, '0') AS cntpty_gcif (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2, L5)
    , b.v_ucif_id                             -- [PROD] LPAD(CAST(xr.v_ucif_id AS STRING), 16, '0') AS cntpty_ucif (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2-3)
    , a.cust_nm                               -- [PROD] c.cust_nm
    , d.v_industry_desc as industry_desc      -- [PROD] Renamed to ind.v_industry_desc AS cntpty_industry_desc (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L146)
    , c.v_final_al as party_local_v_final_al  -- [PROD] Renamed to pl.v_final_al AS cntpty_v_final_al
-- [PROD] Replaced dev Hive copy with my_eprd_td_hdp_transit.cust_mo_snap c + WHERE c.me_dt = '${base_mo_table_refresh_dates}' (L36, L46)
FROM dataiku_db.${projectKey}_cust_mo_snap_hive a
LEFT JOIN
(
    -- [PROD] Subquery b flattened into direct LEFT JOIN sg_eprd_tb_si.si553001_trt_cross_reference xr (L37-39)
    SELECT
        v_ucif_id
        , v_cust_cif_id as gcif
    FROM sg_eprd_vr_si.si553001_trt_cross_reference                 -- [PROD] Schema sg_eprd_vr_si -> sg_eprd_tb_si
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]       -- [PROD] Collapsed into AND concat_ws('-', xr.year, xr.month, xr.day) = '${trt_party_table_day_key}' in ON clause
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) b
-- [PROD] Removed CAST(... as int); standardized to 9-char LPAD STRING join:
--        ON LPAD(CAST(c.gcif AS STRING), 9, '0') = LPAD(CAST(xr.v_cust_cif_id AS STRING), 9, '0')
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2, L5).
ON CAST(a.gcif as int) = CAST(b.gcif as int)
LEFT JOIN
(
    -- [PROD] Subquery c flattened into direct LEFT JOIN sg_eprd_tb_si.si553016_trt_party_local pl (L40-42)
    SELECT
        v_ucif_id
        , v_industry_code
        , v_final_al
    FROM sg_eprd_vr_si.si553016_trt_party_local                     -- [PROD] Schema sg_eprd_vr_si -> sg_eprd_tb_si
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]       -- [PROD] Collapsed into AND concat_ws('-', pl.year, pl.month, pl.day) = '${trt_party_table_day_key}' in ON clause
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) c
-- [PROD] Standardized to 16-char LPAD STRING join:
--        ON LPAD(CAST(xr.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(pl.v_ucif_id AS STRING), 16, '0')
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-4).
ON b.v_ucif_id = c.v_ucif_id

LEFT JOIN
(
    -- [PROD] Subquery d flattened into direct LEFT JOIN sg_eprd_tb_si.si553048_trt_industry ind (L43-45)
    SELECT
        v_industry_desc
        , v_industry_code
    FROM sg_eprd_vr_si.si553048_trt_industry                        -- [PROD] Schema sg_eprd_vr_si -> sg_eprd_tb_si
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]       -- [PROD] Collapsed into AND concat_ws('-', ind.year, ind.month, ind.day) = '${trt_party_table_day_key}' in ON clause
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) d
ON c.v_industry_code = d.v_industry_code                            -- [PROD] ON pl.v_industry_code = ind.v_industry_code
;
