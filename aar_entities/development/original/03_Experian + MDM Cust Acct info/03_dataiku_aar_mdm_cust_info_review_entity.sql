/*
Annotations:
file_name: "03_dataiku_aar_mdm_cust_info_review_entity.sql"
file_type: "sql"
dataiku_zone: "Experian + MDM Cust Acct info"
inputs:
  - "sg_eprd_vr_si.si553001_trt_cross_reference MAPS TO sg_eprd_tb_si.si553001_trt_cross_reference"
  - "sg_eprd_vr_si.si553004_trt_party_corp_profile MAPS TO sg_eprd_tb_si.si553004_trt_party_corp_profile"
  - "sg_eprd_vr_si.si553009_trt_party_documents MAPS TO sg_eprd_tb_si.si553009_trt_party_documents" -- [PROD] Unused in this query; dropped from 01_ent_cust_prfl_dly_snap.sql.
  - "sg_eprd_vr_si.si553013_trt_party_financials MAPS TO sg_eprd_tb_si.si553013_trt_party_financials"
  - "sg_eprd_vr_si.si553014_trt_party_global MAPS TO sg_eprd_tb_si.si553014_trt_party_global"
  - "sg_eprd_vr_si.si553016_trt_party_local MAPS TO sg_eprd_tb_si.si553016_trt_party_local"
  - "sg_eprd_vr_si.si553017_trt_party_party_relationship MAPS TO sg_eprd_tb_si.si553017_trt_party_party_relationship"
  - "sg_eprd_vr_si.si553048_trt_industry MAPS TO sg_eprd_tb_si.si553048_trt_industry"
  - "industry_type_mapping_cleaned MAPS TO my_eprd_tb_si.si943013_ref_cddc_industry_type"
  - "cust_mo_snap_hive MAPS TO my_edev_td_hdp_transit.cust_mo_snap"
  - "dataiku_db.cddc_aar_entities_experian_info"
  - "dataiku_db.cddc_aar_entities_experian_summary_cleaned (To update: No mapping yet from pipeline.)"
outputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/01_ent_cust_prfl_dly_snap.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
  (Mirrors my_eprd_tb_fcc_cdd.CUST_PRFL_DLY_SNAP in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- New CTE added in prod (not in dev):
    * CTE business_dt (L32-35): SELECT MAX(business_date) AS cal_dt FROM my_eprd_hdp_tb_utl.business_date_control
      (CROSS JOINed in final SELECT to populate cal_dt per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
      CUST_PRFL_DLY_SNAP, Col 1 CAL_DT, L10).
- Subquery-to-CTE mapping in 01_ent_cust_prfl_dly_snap.sql:
    * subquery a -> CTE review_cases (L37-53)
    * subquery b -> CTE experian_info (L119-145, built inline from 02_dataiku_aar_experian_info.sql CTEs)
    * subquery c -> CTE trt_cross_ref (L147-153)
    * subquery d -> CTE cust_snap (L155-162)
    * subquery e -> CTE trt_party_local (L164-171)
    * subquery f -> CTE trt_party_global (L173-181)
    * subquery g -> CTE trt_industry (L183-189)
    * subquery h -> Direct LEFT JOIN my_eprd_tb_si.si943013_ref_cddc_industry_type imap (L323-324)
    * subquery i -> CTE trt_corp_profile (L191-197)
    * subquery j -> CTE trt_financials (L199-206)
    * subquery k -> CTEs redw_rel_base (L208-215), redw_directors (L217-225),
                    redw_positions (L227-234), redw_single_cp (L236-250)
- Key standardization across all CTEs (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP):
    * UCIF join key: LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str (L2-3);
                     output UCIF cast to BIGINT (L17).
    * GCIF join/output key: LPAD(CAST(... AS STRING), 9, '0') AS gcif (L2, L5, L16).
*/

-- [PROD -> Final SELECT (01_ent_cust_prfl_dly_snap.sql L252-331)]
-- [PROD] New columns added to mirror AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP):
--        * bd.cal_dt        (Col 1, L10: my_eprd_hdp_tb_utl.business_date_control.business_date)
--        * rc.rview_prd     (Col 2, L11-15: CONCAT_WS(' - ', tran_start_dt, tran_end_dt))
--        * rc.v_prty_clas   (Col 9, L26: si943002_cddc_aar_case_gcif.v_party_class)
--        * rc.v_wrkf_type   (Col 11, L28: si943002_cddc_aar_case_gcif.v_workflow_type)
--        * rc.wrkf_crt_dt   (Col 12, L29: CAST(si943002_cddc_aar_case_gcif.workflow_create_dt AS DATE))
--        * single_cp_ind    (TINYINT: 1 if experian_single_cp_ind = 1 OR redw_single_cp_ind = 1, else 0)
SELECT
    a.v_ucif_id                                                             -- [PROD] rc.ucif (CAST(v_ucif_id AS BIGINT) per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 UCIF, L17)
    , a.workflow_id                                                         -- [PROD] Renamed to rc.wrkf_id (per CUST_PRFL_DLY_SNAP Col 10 WRKF_ID, L27)
    , a.review_period_start_dt                                              -- [PROD] rc.txn_strt_dt = CAST(tran_start_dt AS DATE) (per CUST_PRFL_DLY_SNAP Col 13 TXN_STRT_DT, L30)
    , a.review_period_end_dt                                                -- [PROD] rc.txn_end_dt  = CAST(tran_end_dt AS DATE)   (per CUST_PRFL_DLY_SNAP Col 14 TXN_END_DT, L31)
    , date_sub(a.review_period_start_dt, 1) AS previous_12months_end_dt     -- [PROD] Computed in CTE review_cases as rc.p12m_end_dt (DATE)
    , cast(add_months(a.review_period_start_dt, -12) AS string) AS previous_12months_start_dt -- [PROD] Computed in CTE review_cases as rc.p12m_strt_dt (kept as DATE, not STRING)
    , b.date_incorporated AS incorp_dt                                      -- [PROD] Dropped as standalone column; consolidated with pg.d_incorporation_date into COALESCE(ex.incorp_dt, pg.d_incorporation_date) AS incorp_dt
    , b.expiry_date AS id_expiry_dt                                         -- [PROD] Renamed to ex.expiry_dt AS expiry_dt
    , b.update_date AS business_last_updated_dt                             -- [PROD] Renamed to ex.update_dt AS update_dt
    , b.status
    , b.nature_of_business
    , b.n_directors                                                         -- [PROD] Consolidated with redw_n_directors -> CAST(COALESCE(ex.n_directors, rcp.redw_n_directors) AS INT) AS n_directors
    , b.sole_director_name
    , b.sole_director_id_consolidated
    , b.director_shareholder_name AS shareholder_name
    , b.director_shareholder_id_consolidated AS shareholder_id_consolidated
    , b.director_shareholder_perc_of_shares  AS shareholder_shares_perc
    , b.financial_year_end
    , b.revenue  AS financial_revenue                                       -- [PROD] Dropped as standalone column; consolidated into annual_sales_turnover
    , b.paidup_capital AS financial_paidup_capital                          -- [PROD] Dropped as standalone column; consolidated into paidup_capital
    , b.single_cp_ind                                                       -- [PROD] Renamed & null-safe: COALESCE(ex.experian_single_cp_ind, CAST(0 AS TINYINT)) AS experian_single_cp_ind
    , k.redw_single_cp_ind                                                  -- [PROD] Null-safe: COALESCE(rcp.redw_single_cp_ind, CAST(0 AS TINYINT)) AS redw_single_cp_ind
    , k.n_directors as redw_n_directors                                     -- [PROD] Dropped as standalone column; folded into COALESCE(ex.n_directors, rcp.redw_n_directors) AS n_directors
    , c.gcif                                                                -- [PROD] COALESCE(rc.gcif, xr.gcif) AS gcif (9-char LPAD STRING; prioritizes si943002_cddc_aar_case_gcif.v_cust_cif_id per CUST_PRFL_DLY_SNAP Col 3, L16)
    , d.CUST_ID                                                             -- [PROD] cs.cust_id
    , d.ACTIVE_IND                                                          -- [PROD] cs.active_ind
    , e.v_industry_code                                                     -- [PROD] Renamed to pl.v_industry_code AS v_industr_cd
    , e.v_final_al
    , f.v_regd_party_name                                                   -- [PROD] Renamed to pg.nm AS nm (per CUST_PRFL_DLY_SNAP Col 6 NM, L19)
    , f.d_incorporation_date                                                -- [PROD] Dropped as standalone column; folded into COALESCE(ex.incorp_dt, pg.d_incorporation_date) AS incorp_dt
    , f.v_legal_structure
    , g.v_industry_desc
    , h.industry_type AS industry_type_mapped                               -- [PROD] Renamed to imap.industry_type AS industry_type
    , i.v_org_size
    , j.n_annual_sales_turnover                                             -- [PROD] Dropped as standalone column; folded into annual_sales_turnover
    , j.n_paid_up_capital                                                   -- [PROD] Dropped as standalone column; folded into paidup_capital
    , COALESCE(b.date_incorporated, f.d_incorporation_date) AS incorp_dt_consolidated -- [PROD] Renamed to incorp_dt
    , COALESCE(b.revenue, j.n_annual_sales_turnover) AS consolidated_ast    -- [PROD] Cast & renamed: CAST(COALESCE(ex.revenue, fn.n_annual_sales_turnover) AS DECIMAL(20,2)) AS annual_sales_turnover
    , CASE
        WHEN b.revenue IS NOT NULL
            THEN 'EXPERIAN'
        WHEN b.revenue IS NULL AND j.n_annual_sales_turnover IS NOT NULL    -- [PROD] Simplified to WHEN fn.n_annual_sales_turnover IS NOT NULL
            THEN 'MDM'
        ELSE NULL END AS ast_source                                         -- [PROD] Renamed to ast_src
    , CASE
        WHEN b.revenue >=1 OR j.n_annual_sales_turnover >=1
            THEN 1
        ELSE 0 END AS ast_data_available_ind                                -- [PROD] Cast to TINYINT & renamed to ast_data_avail_ind
    , COALESCE( b.paidup_capital, j.n_paid_up_capital ) AS consolidated_paidup_capital -- [PROD] Cast & renamed: CAST(COALESCE(ex.paidup_capital, fn.n_paid_up_capital) AS DECIMAL(20,2)) AS paidup_capital
    , CASE
        WHEN b.paidup_capital IS NOT NULL
            THEN 'EXPERIAN'
        WHEN b.paidup_capital IS NULL AND j.n_paid_up_capital IS NOT NULL   -- [PROD] Simplified to WHEN fn.n_paid_up_capital IS NOT NULL
            THEN 'MDM'
        ELSE NULL END AS paidup_capital_source                              -- [PROD] Renamed to paidup_cap_src
    , CASE
        WHEN  b.paidup_capital>=1 OR j.n_paid_up_capital>=1
            THEN 1
        ELSE 0 END AS paid_up_capital_data_available_ind                    -- [PROD] Cast to TINYINT & renamed to paidup_cap_avail_ind
FROM
(
    -- [PROD -> CTE: review_cases (01_ent_cust_prfl_dly_snap.sql L37-53)]
    -- [PROD] Replaced unmapped dev table with my_eprd_tb_si.si943002_cddc_aar_case_gcif (SELECT DISTINCT),
    --        filtered by WHERE UPPER(TRIM(v_party_class)) = 'O' (O = Organization).
    --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2 base source & L26 V_PRTY_CLAS).
    SELECT
        -- [PROD] Projected twice:
        --        1) LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str (for joins; AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2)
        --        2) CAST(v_ucif_id AS BIGINT) AS ucif (for output; AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, Col 4 UCIF, L17)
        -- [PROD] Also selects LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS gcif
        --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2:
        --         my_eprd_tb_si.si943002_cddc_aar_case_gcif.v_cust_cif_id -> GCIF = LPAD(CAST(v_cust_cif_id AS STRING), 9, '0')).
        -- [PROD] Also selects v_party_class AS v_prty_clas, v_workflow_type AS v_wrkf_type, CAST(workflow_create_dt AS DATE) AS wrkf_crt_dt.
        v_ucif_id
        , workflow_id                                                       -- [PROD] Aliased AS wrkf_id
        , review_period_start_dt                                            -- [PROD] Mapped from si943002_cddc_aar_case_gcif.tran_start_dt -> CAST(tran_start_dt AS DATE) AS txn_strt_dt (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L30)
        , review_period_end_dt                                              -- [PROD] Mapped from si943002_cddc_aar_case_gcif.tran_end_dt   -> CAST(tran_end_dt AS DATE)   AS txn_end_dt  (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L31)
    FROM dataiku_db.${projectKey}_experian_summary_cleaned                  -- [PROD] Replaced with my_eprd_tb_si.si943002_cddc_aar_case_gcif
    WHERE year = '${pipeline_run_year}'                                     -- [PROD] Pipeline run partition filter removed; replaced with WHERE UPPER(TRIM(v_party_class)) = 'O'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD -> CTE: experian_info (01_ent_cust_prfl_dly_snap.sql L119-145)]
    -- [PROD] Instead of reading materialized dataiku_db.${projectKey}_experian_info with pipeline_run partition filters,
    --        prod computes experian_info inline via CTEs from 02_dataiku_aar_experian_info.sql
    --        (experian_entity_base, experian_directors, experian_shareholders, experian_latest_financials).
    SELECT
        v_ucif_id                                                           -- [PROD] ucif_str (16-char LPAD)
        , date_incorporated                                                 -- [PROD] incorp_dt
        , expiry_date                                                       -- [PROD] expiry_dt
        , update_date                                                       -- [PROD] update_dt
        , status
        , nature_of_business
        , n_directors
        , sole_director_name
        , sole_director_id_consolidated
        , director_shareholder_name
        , director_shareholder_id_consolidated
        , director_shareholder_perc_of_shares
        , financial_year_end
        , revenue
        , paidup_capital
        , single_cp_ind                                                     -- [PROD] experian_single_cp_ind (TINYINT)
    FROM dataiku_db.${projectKey}_experian_info
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) b
ON a.v_ucif_id = b.v_ucif_id                                                -- [PROD] ON rc.ucif_str = ex.ucif_str
LEFT JOIN
(
    -- [PROD -> CTE: trt_cross_ref (01_ent_cust_prfl_dly_snap.sql L147-153)]
    SELECT
        -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-3, UCIF 16-char LPAD join key).
        v_ucif_id
        -- [PROD] LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS gcif
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2: my_eprd_tb_si.si943002_cddc_aar_case_gcif.v_cust_cif_id
        --        & L5: my_eprd_td_hdp_transit.cust_mo_snap.gcif -> 9-char LPAD STRING).
        , v_cust_cif_id as gcif
    FROM sg_eprd_vr_si.si553001_trt_cross_reference                         -- [PROD] View schema sg_eprd_vr_si -> table schema sg_eprd_tb_si.si553001_trt_cross_reference
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]               -- [PROD] Simplified to WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) c
ON a.v_ucif_id = c.v_ucif_id                                                -- [PROD] ON rc.ucif_str = xr.ucif_str
LEFT JOIN
(
    -- [PROD -> CTE: cust_snap (01_ent_cust_prfl_dly_snap.sql L155-162)]
    SELECT
        -- [PROD] LPAD(CAST(gcif AS STRING), 9, '0') AS gcif
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L5:
        --        my_eprd_td_hdp_transit.cust_mo_snap.gcif -> gcif = LPAD(gcif, 9, '0');
        --        CAST(... AS STRING) added to match L2 my_eprd_tb_si.si943002_cddc_aar_case_gcif.v_cust_cif_id).
        gcif
        , cust_id
        , active_ind
    -- [PROD] Replaced dev Dataiku sync table with my_eprd_td_hdp_transit.cust_mo_snap
    --        and added partition filter WHERE me_dt = '${base_mo_table_refresh_dates}'.
    --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L5: my_eprd_td_hdp_transit.cust_mo_snap, partition me_dt).
    FROM dataiku_db.${projectKey}_cust_mo_snap_hive
) d
-- [PROD] Replaced INT cast join with direct string join on 9-char LPAD keys:
--        ON COALESCE(rc.gcif, xr.gcif) = cs.gcif
--        (Prioritizes review_cases.gcif from si943002_cddc_aar_case_gcif over trt_cross_ref.gcif,
--         mirroring AAR_INDIVIDUAL_FULL_2.0-reviewed.csv CUST_PRFL_DLY_SNAP L5: manual_gcif.gcif = cust.gcif.)
ON CAST(c.gcif as int) = CAST(d.gcif as int)
LEFT JOIN
(
    -- [PROD -> CTE: trt_party_local (01_ent_cust_prfl_dly_snap.sql L164-171)]
    SELECT
        v_ucif_id                                                           -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L2-4)
        , v_industry_code
        , v_final_al
    FROM sg_eprd_vr_si.si553016_trt_party_local                             -- [PROD] sg_eprd_tb_si.si553016_trt_party_local
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]               -- [PROD] WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) e
ON a.v_ucif_id = e.v_ucif_id                                                -- [PROD] ON rc.ucif_str = pl.ucif_str
LEFT JOIN
(
    -- [PROD -> CTE: trt_party_global (01_ent_cust_prfl_dly_snap.sql L173-181)]
    SELECT
        -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L3:
        --        sg_eprd_tb_si.si553014_trt_party_global.v_ucif_id -> LPAD(CAST(v_ucif_id AS STRING), 16, '0')).
        v_ucif_id
        , v_regd_party_name                                                 -- [PROD] Aliased AS nm (per CUST_PRFL_DLY_SNAP Col 6 NM, L19)
        , d_incorporation_date                                              -- [PROD] Explicitly cast: CAST(d_incorporation_date AS DATE) AS d_incorporation_date
        , v_legal_structure
    FROM sg_eprd_vr_si.si553014_trt_party_global                            -- [PROD] sg_eprd_tb_si.si553014_trt_party_global
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]               -- [PROD] WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) f
ON a.v_ucif_id = f.v_ucif_id                                                -- [PROD] ON rc.ucif_str = pg.ucif_str
LEFT JOIN
(
    -- [PROD -> CTE: trt_industry (01_ent_cust_prfl_dly_snap.sql L183-189)]
    SELECT
        v_industry_desc
        , v_industry_code
    FROM sg_eprd_vr_si.si553048_trt_industry                                -- [PROD] sg_eprd_tb_si.si553048_trt_industry
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]               -- [PROD] WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) g
ON e.v_industry_code = g.v_industry_code                                    -- [PROD] ON pl.v_industry_code = ind.v_industry_code
LEFT JOIN
(
    -- [PROD -> Direct LEFT JOIN my_eprd_tb_si.si943013_ref_cddc_industry_type imap (01_ent_cust_prfl_dly_snap.sql L323-324)]
    -- [PROD] Wrapper subquery removed; dev upload replaced with my_eprd_tb_si.si943013_ref_cddc_industry_type
    --        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L115-117, SI943013_REF_CDDC_INDUSTRY_TYPE).
    SELECT
        V_INDUSTRY_CODE
        , industry_type
    FROM dataiku_db.${projectKey}_industry_type_mapping_cleaned
) h
ON e.v_industry_code = h.V_INDUSTRY_CODE                                    -- [PROD] ON pl.v_industry_code = imap.v_industry_code
LEFT JOIN
(
    -- [PROD -> CTE: trt_corp_profile (01_ent_cust_prfl_dly_snap.sql L191-197)]
    SELECT
        v_ucif_id                                                           -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        , v_org_size
    fROM sg_eprd_vr_si.si553004_trt_party_corp_profile                      -- [PROD] sg_eprd_tb_si.si553004_trt_party_corp_profile
     WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]              -- [PROD] WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) i
ON a.v_ucif_id = i.v_ucif_id                                                -- [PROD] ON rc.ucif_str = cp.ucif_str
LEFT JOIN
(
    -- [PROD -> CTE: trt_financials (01_ent_cust_prfl_dly_snap.sql L199-206)]
    SELECT
        v_ucif_id                                                           -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        , n_annual_sales_turnover
        , n_paid_up_capital
    fROM sg_eprd_vr_si.si553013_trt_party_financials                        -- [PROD] sg_eprd_tb_si.si553013_trt_party_financials
     WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]              -- [PROD] WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) j
ON a.v_ucif_id = j.v_ucif_id                                                -- [PROD] ON rc.ucif_str = fn.ucif_str
LEFT JOIN
(
    -- [PROD -> Split into 4 CTEs (01_ent_cust_prfl_dly_snap.sql L208-250):
    --          1. CTE redw_rel_base  (L208-215): single scan of sg_eprd_tb_si.si553017_trt_party_party_relationship
    --                                            with LPAD(CAST(v_prim_pty_ucif_id AS STRING), 16, '0') AS ucif_str
    --                                            and WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
    --          2. CTE redw_directors (L217-225): replaces inner subquery a below
    --          3. CTE redw_positions (L227-234): replaces inner subquery b below
    --          4. CTE redw_single_cp (L236-250): replaces this outer subquery k]
    SELECT
        a.v_prim_pty_ucif_id as v_ucif_id                                   -- [PROD] d.ucif_str (16-char LPAD)
        , a.n_directors                                                     -- [PROD] d.redw_n_directors
        , a.sole_director_ucif_id                                           -- [PROD] Used for join inside redw_single_cp only; dropped from final output
        , b.all_positions as sole_director_positions                        -- [PROD] Used for ARRAY check only; dropped from final output
        , CASE
             WHEN sort_array(all_positions) = array('AUSG', 'EXDR', 'UBOS')
                 THEN 1
             ELSE 0
          END AS redw_single_cp_ind                                         -- [PROD] Explicitly cast to TINYINT inside CTE redw_single_cp
    FROM
    (
        -- [PROD -> CTE: redw_directors (01_ent_cust_prfl_dly_snap.sql L217-225), reading from CTE redw_rel_base]
        SELECT
            v_prim_pty_ucif_id                                              -- [PROD] ucif_str (from redw_rel_base)
            , count(*) as n_directors                                       -- [PROD] Bugfix: COUNT(DISTINCT v_sec_pty_ucif_id) AS redw_n_directors (avoids overcounting duplicate EXDR rows)
            , CASE
                 WHEN count(*) = 1                                          -- [PROD] Bugfix: WHEN COUNT(DISTINCT v_sec_pty_ucif_id) = 1
                     THEN MAX(v_sec_pty_ucif_id)
                 ELSE null
              END as sole_director_ucif_id
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a          -- [PROD] Consolidated into single scan in CTE redw_rel_base (sg_eprd_tb_si.si553017_trt_party_party_relationship)
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]            -- [PROD] Moved to CTE redw_rel_base: concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        AND v_relation_type_cd = 'EXDR'
        GROUP BY v_prim_pty_ucif_id                                         -- [PROD] GROUP BY ucif_str
    ) a
    LEFT JOIN
    (
        -- [PROD -> CTE: redw_positions (01_ent_cust_prfl_dly_snap.sql L227-234), reading from CTE redw_rel_base]
        SELECT
            v_prim_pty_ucif_id                                              -- [PROD] ucif_str (from redw_rel_base)
            , v_sec_pty_ucif_id
            , COLLECT_LIST(v_relation_type_cd) as all_positions             -- [PROD] Bugfix: COLLECT_SET(v_relation_type_cd) (deduplicates roles before exact ARRAY('AUSG','EXDR','UBOS') match)
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a          -- [PROD] Reads from CTE redw_rel_base (avoids scanning table twice)
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        GROUP BY v_prim_pty_ucif_id, v_sec_pty_ucif_id                      -- [PROD] GROUP BY ucif_str, v_sec_pty_ucif_id
    ) b
    ON a.v_prim_pty_ucif_id = b.v_prim_pty_ucif_id                          -- [PROD] ON d.ucif_str = p.ucif_str
    AND a.sole_director_ucif_id = b.v_sec_pty_ucif_id
) k
ON a.v_ucif_id = k.v_ucif_id                                                -- [PROD] ON rc.ucif_str = rcp.ucif_str
