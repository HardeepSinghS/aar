/*
================================================================================
FILE_NAME:                   04_ent_br4_outdt_cust_info.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 4 - Outdated Customer Information
REPLACES_FILES:              44_dataiku_aar_outdated_cust_info_ind_custlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.CUST_RISK_PRFL (FL_19_OUTDT_CUST_INFO)
GRANULARITY:                 CUSTOMER
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR4_OUTDT_CUST_INFO
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
================================================================================
*/

WITH elig_entities AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        v_legal_structure,
        status,
        update_dt,
        expiry_dt,
        DATEDIFF(update_dt, expiry_dt) AS updt_exp_dt_diff
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
)

SELECT
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    v_legal_structure,
    status,
    update_dt,
    expiry_dt,
    updt_exp_dt_diff,
    CAST(
        CASE
            WHEN UPPER(TRIM(status)) IN ('DISSOLVED', 'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED') THEN 1
            ELSE 0
        END AS TINYINT
    ) AS fl_br4_status,
    CAST(
        CASE
            WHEN updt_exp_dt_diff > 365 THEN 1
            ELSE 0
        END AS TINYINT
    ) AS fl_br4_id_expiry,
    CAST(
        CASE
            WHEN UPPER(TRIM(status)) IN ('DISSOLVED', 'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED')
              OR updt_exp_dt_diff > 365
            THEN 1 ELSE 0
        END AS TINYINT
    ) AS fl_br4_outdt_cust_info
FROM elig_entities
;
