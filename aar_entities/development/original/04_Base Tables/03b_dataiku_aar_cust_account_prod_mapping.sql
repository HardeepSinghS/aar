/*
Annotations:
file_name: "03b_dataiku_aar_cust_account_prod_mapping.sql"
file_type: "sql"
dataiku_zone: "Base Tables"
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
- Standalone intermediate table dataiku_db.cddc_aar_entities_cust_account_prod_mapping is retired;
  account-to-product mapping is folded into CTE acct_prod (L27-49) and joined directly to
  my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP (CTE cust_prfl, L21-25) instead of scanning all
  ORGANIZATION customers from cust_mo_snap_hive:
    * subquery a (cust_mo_snap_hive)  -> Retired here; customer population & cust_id come from
                                         CTE cust_prfl (L21-25, my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
                                         WHERE cal_dt = '${business_date_key}'), mirroring
                                         AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_ACCT_REL_DLY_SNAP, L170).
    * subqueries b + c (acct + prod)  -> CTE acct_prod (L27-49): direct LEFT JOIN of
                                         my_eprd_td_hdp_transit.acct_mo_snap a and
                                         my_eprd_td_hdp_transit.prod_mo_snap p filtered by
                                         me_dt = '${base_mo_table_refresh_dates}'.
- Key alignment (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP):
    * Customer-to-account join moved to CTE acct_categorized (L156-158) and CTE annual_adb (L68-69):
      ON c.cust_id = CAST(a.prmry_cust_id AS STRING)
      (Mirrors L171: cust_info.cust_id = acct.prmry_cust_id; explicit CAST reconciles
       CUST_ID STRING at Col 6 L179 vs PRMRY_CUST_ID BIGINT at Col 30 L203).
*/

-- [PROD -> CTE: acct_prod (02_ent_cust_acct_rel_dly_snap.sql L27-49) + join to cust_prfl in CTE acct_categorized (L78-167)]
SELECT
    a.cust_id                                                               -- [PROD] Sourced from ENT_CUST_PRFL_DLY_SNAP (CTE cust_prfl, L21-25)
    , a.gcif                                                                -- [PROD] Sourced from ENT_CUST_PRFL_DLY_SNAP (9-char LPAD STRING; Col 3 GCIF, L176)
    , a.cust_nm                                                             -- [PROD] Dropped here; customer name `nm` comes from ENT_CUST_PRFL_DLY_SNAP (Col 8 NM, L181)
    , a.cust_type                                                           -- [PROD] Dropped; party class `v_prty_clas` ('O') already filtered in ENT_CUST_PRFL_DLY_SNAP (Col 9, L182)
    , a.active_ind                                                          -- [PROD] Sourced from ENT_CUST_PRFL_DLY_SNAP
    , b.acct_id                                                             -- [PROD] Also projects a.me_dt (Col 2 ME_DT, L175) and a.prmry_cust_id in CTE acct_prod
    , b.ACCT_NUM                                                            -- [PROD] a.acct_num
    , b.acct_sts                                                            -- [PROD] a.acct_sts
    , b.acct_clsd_ind                                                       -- [PROD] a.acct_clsd_ind
    , b.ACCT_CLSD_DT                                                        -- [PROD] Explicitly cast: CAST(a.acct_clsd_dt AS DATE) AS acct_clsd_dt (Col 32, L205)
    , b.acct_opnd_dt                                                        -- [PROD] Explicitly cast: CAST(a.acct_opnd_dt AS DATE) AS acct_opnd_dt (Col 34, L207)
    , b.acct_type                                                           -- [PROD] a.acct_type
    , b.acct_sub_type                                                       -- [PROD] a.acct_sub_type
    , c.prod_id                                                             -- [PROD] Sourced from a.prod_id (acct_mo_snap; Col 29 PROD_ID, L202) to avoid NULL when prod_mo_snap has no match
    , c.prod_cd                                                             -- [PROD] p.prod_cd
    , c.prod_desc                                                           -- [PROD] p.prod_desc
    , c.PROD_LEVEL4_DESC                                                    -- [PROD] p.prod_level4_desc (Col 47, L284)
    , c.PROD_Level5_DESC                                                    -- [PROD] p.prod_level5_desc (Col 48, L285)
FROM
(
    -- [PROD] Subquery a retired; review population & cust_id come from CTE cust_prfl (L21-25, ENT_CUST_PRFL_DLY_SNAP).
    --        All unused ID columns below (other_id, new_ic_num, other_id_type, other_id_2, other_id_type_2) dropped.
    SELECT
        cust_id
        , gcif
        , cust_nm
        , cust_type
        , active_ind
        , other_id
        , new_ic_num
        , other_id_type
        , other_id_2
        , other_id_type_2
    FROM `dataiku_db`.`cddc_aar_entities_cust_mo_snap_hive`                 -- [PROD] Replaced upstream in 01_ent_cust_prfl_dly_snap.sql by my_eprd_td_hdp_transit.cust_mo_snap
    WHERE cust_type = 'ORGANIZATION'                                        -- [PROD] Entity scope enforced upstream via UPPER(TRIM(v_party_class)) = 'O' in 01_ent_cust_prfl_dly_snap.sql
) a
LEFT JOIN
(
    -- [PROD -> CTE: acct_prod (02_ent_cust_acct_rel_dly_snap.sql L27-49), base table alias `a`]
    SELECT
        acct_id
        , ACCT_NUM
        , acct_sts
        , acct_clsd_ind
        , ACCT_CLSD_DT                                                      -- [PROD] CAST(a.acct_clsd_dt AS DATE) AS acct_clsd_dt
        , prod_id
        , prmry_cust_id
        , acct_opnd_dt                                                      -- [PROD] CAST(a.acct_opnd_dt AS DATE) AS acct_opnd_dt
        , acct_type
        , acct_sub_type
    -- [PROD] Replaced dev Hive sync table with my_eprd_td_hdp_transit.acct_mo_snap a
    --        and added partition filter WHERE a.me_dt = '${base_mo_table_refresh_dates}'
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP, L171).
    FROM `dataiku_db`.`cddc_aar_entities_acct_mo_snap_hive`
) b
-- [PROD] Join moved to CTE acct_categorized (L157) & CTE annual_adb (L69) with explicit STRING cast:
--        ON c.cust_id = CAST(a.prmry_cust_id AS STRING)
--        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP, L171, L179, L203).
ON a.cust_id = b.`PRMRY_CUST_ID`
LEFT JOIN
(
    -- [PROD -> Direct LEFT JOIN inside CTE acct_prod (02_ent_cust_acct_rel_dly_snap.sql L45-47)]
    SELECT
        prod_id
        , prod_desc
        , prod_cd
        , PROD_LEVEL4_DESC
        , PROD_Level5_DESC
    -- [PROD] Replaced dev Hive sync table with my_eprd_td_hdp_transit.prod_mo_snap p
    --        and added partition filter AND p.me_dt = '${base_mo_table_refresh_dates}' in ON clause
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP, L284-285).
    FROM `dataiku_db`.`cddc_aar_entities_prod_mo_snap_hive`
) c
ON b.prod_id = c.prod_id;
