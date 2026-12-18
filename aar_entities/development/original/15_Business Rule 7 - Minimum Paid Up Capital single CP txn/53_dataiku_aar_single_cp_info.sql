/*
Annotations:
file_name: "53_dataiku_aar_single_cp_info.sql"
file_type: "sql"
dataiku_zone: "Business Rule 7 - Minimum Paid Up Capital single CP txn"
inputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
  - "sg_eprd_vr_si.si553017_trt_party_party_relationship MAPS TO sg_eprd_tb_si.si553017_trt_party_party_relationship"
outputs:
  - "dataiku_db.cddc_aar_entities_single_cp_info"
*/

/*
[PROD REFACTOR OVERVIEW -> RETIRED (DEAD DUPLICATE), superseded by development/cte/base_data/01_ent_cust_prfl_dly_snap.sql]
- Output table dataiku_db.cddc_aar_entities_single_cp_info is never referenced by any downstream file in sql/development.
- All required single-CP logic is already computed inside my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
  (01_ent_cust_prfl_dly_snap.sql), which consolidates 02_dataiku_aar_experian_info.sql and
  03_dataiku_aar_mdm_cust_info_review_entity.sql:
    * Subquery a -> Already represented by 01_ent_cust_prfl_dly_snap.sql
                    (experian_single_cp_ind computed in CTE experian_info, L136; combined with
                     redw_single_cp_ind into single_cp_ind in final SELECT, L300-308).
    * Subquery b -> Duplicates subquery k in 03_dataiku_aar_mdm_cust_info_review_entity.sql;
                    replaced by 4 CTEs in 01_ent_cust_prfl_dly_snap.sql:
                    redw_rel_base (L208-215), redw_directors (L217-225),
                    redw_positions (L227-234), and redw_single_cp (L236-250).
*/

-- [PROD] Entire standalone query retired; surviving columns live on my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
SELECT
    a.v_ucif_id                                     -- [PROD] ucif (BIGINT; joins use 16-char LPAD ucif_str per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2 & L17)
    , a.gcif                                        -- [PROD] gcif (9-char LPAD STRING via COALESCE(rc.gcif, xr.gcif) per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2, L5, L16)
    , a.v_regd_party_name                           -- [PROD] Renamed to nm (per CUST_PRFL_DLY_SNAP Col 6 NM, L19)
    , a.v_legal_structure
    , a.review_period_start_dt                      -- [PROD] txn_strt_dt (from my_eprd_tb_si.si943002_cddc_aar_case_gcif.tran_start_dt per CUST_PRFL_DLY_SNAP Col 13, L30)
    , a.review_period_end_dt                        -- [PROD] txn_end_dt  (from my_eprd_tb_si.si943002_cddc_aar_case_gcif.tran_end_dt   per CUST_PRFL_DLY_SNAP Col 14, L31)
    , a.n_directors as experian_n_directors         -- [PROD] Merged with redw_n_directors -> CAST(COALESCE(ex.n_directors, rcp.redw_n_directors) AS INT) AS n_directors
    , a.sole_director_name
    , a.sole_director_id_consolidated
    , a.shareholder_name
    , a.shareholder_id_consolidated
    , a.shareholder_shares_perc
    , a.experian_single_cp_ind                      -- [PROD] COALESCE(ex.experian_single_cp_ind, CAST(0 AS TINYINT)) AS experian_single_cp_ind
    , b.n_directors as redw_n_directors             -- [PROD] Folded into n_directors via COALESCE(ex.n_directors, rcp.redw_n_directors)
    , b.sole_director_ucif_id                       -- [PROD] Dropped from output (internal join key in CTE redw_single_cp only)
    , b.sole_director_positions                     -- [PROD] Dropped from output (internal array check in CTE redw_single_cp only)
    , b.redw_single_cp_ind                          -- [PROD] COALESCE(rcp.redw_single_cp_ind, CAST(0 AS TINYINT)) AS redw_single_cp_ind (also combined into single_cp_ind)
    , a.incorp_dt_consolidated                      -- [PROD] Renamed to incorp_dt
    , a.consolidated_paidup_capital                 -- [PROD] Renamed to paidup_capital (DECIMAL(20,2))
    , a.paidup_capital_source                       -- [PROD] Renamed to paidup_cap_src
    , a.paid_up_capital_data_available_ind          -- [PROD] Renamed to paidup_cap_avail_ind (TINYINT)
FROM
(
    -- [PROD] Superseded by 01_ent_cust_prfl_dly_snap.sql (which already aliases single_cp_ind -> experian_single_cp_ind in CTE experian_info, L136)
    SELECT
        *
        , single_cp_ind as experian_single_cp_ind
    FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity a
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD -> Duplicate of subquery k in 03_dataiku_aar_mdm_cust_info_review_entity.sql;
    --          consolidated into 4 CTEs in 01_ent_cust_prfl_dly_snap.sql (L208-250):
    --          redw_rel_base, redw_directors, redw_positions, redw_single_cp]
    SELECT
        a.v_prim_pty_ucif_id                        -- [PROD] d.ucif_str = LPAD(CAST(v_prim_pty_ucif_id AS STRING), 16, '0')
        , a.n_directors                             -- [PROD] d.redw_n_directors
        , a.sole_director_ucif_id                   -- [PROD] Dropped from final output
        , b.all_positions as sole_director_positions -- [PROD] Dropped from final output
        , CASE
             WHEN sort_array(all_positions) = array('AUSG', 'EXDR', 'UBOS')
                 THEN 1
             ELSE 0
          END AS redw_single_cp_ind                 -- [PROD] Explicitly cast to TINYINT in CTE redw_single_cp (L240-245)
    FROM
    (
        -- [PROD -> CTE: redw_directors (01_ent_cust_prfl_dly_snap.sql L217-225), reading from CTE redw_rel_base]
        SELECT
            v_prim_pty_ucif_id                      -- [PROD] ucif_str (16-char LPAD from CTE redw_rel_base)
            , count(*) as n_directors               -- [PROD] Bugfix: COUNT(DISTINCT v_sec_pty_ucif_id) AS redw_n_directors
            , CASE
                 WHEN count(*) = 1                  -- [PROD] Bugfix: WHEN COUNT(DISTINCT v_sec_pty_ucif_id) = 1
                     THEN MAX(v_sec_pty_ucif_id)
                 ELSE null
              END as sole_director_ucif_id
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a -- [PROD] Single scan in CTE redw_rel_base (sg_eprd_tb_si.si553017_trt_party_party_relationship)
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]   -- [PROD] Moved to CTE redw_rel_base: concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        AND v_relation_type_cd = 'EXDR'
        GROUP BY v_prim_pty_ucif_id                 -- [PROD] GROUP BY ucif_str
    ) a
    LEFT JOIN
    (
        -- [PROD -> CTE: redw_positions (01_ent_cust_prfl_dly_snap.sql L227-234), reading from CTE redw_rel_base]
        SELECT
            v_prim_pty_ucif_id                      -- [PROD] ucif_str (16-char LPAD from CTE redw_rel_base)
            , v_sec_pty_ucif_id
            , COLLECT_LIST(v_relation_type_cd) as all_positions -- [PROD] Bugfix: COLLECT_SET(v_relation_type_cd) (deduplicates roles)
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a -- [PROD] Reads from CTE redw_rel_base
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        GROUP BY v_prim_pty_ucif_id, v_sec_pty_ucif_id -- [PROD] GROUP BY ucif_str, v_sec_pty_ucif_id
    ) b
    ON a.v_prim_pty_ucif_id = b.v_prim_pty_ucif_id  -- [PROD] ON d.ucif_str = p.ucif_str
    AND a.sole_director_ucif_id = b.v_sec_pty_ucif_id
) b
ON a.v_ucif_id = b.v_prim_pty_ucif_id               -- [PROD] ON rc.ucif_str = rcp.ucif_str
