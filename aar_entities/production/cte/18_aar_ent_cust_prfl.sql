/*
================================================================================
FILE_NAME:         18_aar_ent_cust_prfl.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         7 (Final PowerBI Entity Customer Profile)
SOURCE_RECIPES:    18_FINAL_OUTPUT/03_compute_AAR_ENT_CUST_PROFILE.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #18, 12 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.aar_ent_cust_prfl
PRIMARY_KEY:       (wrkf_id, ucif, gcif)
NOTES:
  - ast, paidup_cap, and tot_yrly_cr_amt cast to DECIMAL(18,6) per V4.
================================================================================
*/

WITH cust AS (
    SELECT
        wrkf_id,
        ucif,
        gcif,
        nm,
        inc_dt,
        legal_strc,
        idstry_desc,
        ast,
        paidup_cap,
        nob,
        rview_prd
    FROM my_eprd_tb_fcc_cdd.ent_cust_prfl_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

cust_yr_mtrc AS (
    SELECT
        ucif,
        gcif,
        tot_yrly_cr_amt
    FROM my_eprd_tb_fcc_cdd.ent_yr_rev_cust_mtrc
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
)

SELECT
    CAST(cust.wrkf_id AS STRING)                AS wrkf_id,
    CAST(cust.ucif AS STRING)                   AS ucif,
    CAST(cust.gcif AS STRING)                   AS gcif,
    CAST(cust.nm AS STRING)                     AS nm,
    CAST(cust.inc_dt AS STRING)                 AS inc_dt,
    CAST(cust.legal_strc AS STRING)             AS legal_strc,
    CAST(cust.idstry_desc AS STRING)            AS idstry_desc,
    CAST(cust.ast AS DECIMAL(18,6))             AS ast,
    CAST(cust.paidup_cap AS DECIMAL(18,6))      AS paidup_cap,
    CAST(cust.nob AS STRING)                    AS nob,
    CAST(cust.rview_prd AS STRING)              AS rview_prd,
    CAST(m.tot_yrly_cr_amt AS DECIMAL(18,6))    AS tot_yrly_cr_amt
FROM cust
LEFT JOIN cust_yr_mtrc m
    ON cust.gcif = m.gcif
;
