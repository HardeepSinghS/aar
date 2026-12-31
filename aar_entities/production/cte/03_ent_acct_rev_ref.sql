/*
================================================================================
FILE_NAME:         03_ent_acct_rev_ref.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         2 (12-Month Review Reference Spine)
SOURCE_RECIPES:    10_ENT_ACCT_REV_REF/01_compute_ENT_ACCT_REV_REF.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #3, 10 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_acct_rev_ref
PRIMARY_KEY:       (cal_dt, wrkf_id, gcif, ucif, acct_id, acct_num, rview_mo)
NOTES:
  - Uses Hive-compatible POSEXPLODE(SPLIT(SPACE(...), '')) instead of SEQUENCE (B9).
================================================================================
*/

WITH casa_accts AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        acct_id,
        acct_num,
        txn_strt_dt,
        txn_end_dt
    FROM my_eprd_tb_fcc_cdd.ent_cust_acct_rel_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
),

acct_months AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        rview_prd,
        acct_id,
        acct_num,
        ADD_MONTHS(
            TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
            m.pos
        ) AS me_dt
    FROM casa_accts
    LATERAL VIEW POSEXPLODE(
        SPLIT(
            SPACE(
                CAST(
                    MONTHS_BETWEEN(
                        TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                        TRUNC(CAST(txn_strt_dt AS DATE), 'MM')
                    ) AS INT
                )
            ),
            ''
        )
    ) m AS pos, dummy
)

SELECT
    CAST(cal_dt AS DATE)                    AS cal_dt,
    CAST(wrkf_id AS STRING)                 AS wrkf_id,
    CAST(gcif AS STRING)                    AS gcif,
    CAST(ucif AS BIGINT)                    AS ucif,
    CAST(rview_prd AS STRING)               AS rview_prd,
    CAST(acct_id AS BIGINT)                 AS acct_id,
    CAST(acct_num AS STRING)                AS acct_num,
    CAST(DATE_FORMAT(me_dt, 'yyyy-MM') AS STRING) AS rview_mo,
    CAST(DATE_FORMAT(me_dt, 'yyyy') AS STRING)    AS txn_yr,
    CAST(DATE_FORMAT(me_dt, 'MM') AS STRING)      AS txn_mo
FROM acct_months
;
