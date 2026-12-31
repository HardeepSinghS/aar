/*
================================================================================
FILE_NAME:         08_ent_yr_rev_acct_mtrc.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         4 (Yearly Review Account Metrics)
SOURCE_RECIPES:    14_TXN_Zone/04_compute_ENT_YR_REV_ACCT_MTRC.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #8, 24 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_yr_rev_acct_mtrc
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_num)
NOTES:
  - Uses V4 column names: fl_6_yrly_clean_cr_amt, fl_6_yrly_clean_dr_amt,
    fl_6_yrly_clean_cr_dr_ratio, fl_7_yrly_clean_cr_amt (Decision 2).
  - Wraps ratio denominator in NULLIF(..., 0) (B5).
================================================================================
*/

WITH yr_agg AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        idstry_type,
        legal_strc,
        org_size,
        SUM(tot_mo_cr_amt)              AS tot_yrly_cr_amt,
        SUM(tot_mo_dr_amt)              AS tot_yrly_dr_amt,
        SUM(tot_mo_cr_cnt)              AS tot_yrly_cr_cnt,
        SUM(tot_mo_dr_cnt)              AS tot_yrly_dr_cnt,
        MAX(tot_mo_cr_amt)              AS max_mo_cr_amt,
        MAX(tot_mo_dr_amt)              AS max_mo_dr_amt,
        SUM(mo_bank_init_amt)           AS yrly_bank_init_amt,
        SUM(mo_non_bank_init_amt)       AS yrly_non_bank_init_amt,
        SUM(fl_1_mo_clean_cr_amt)       AS fl_1_yrly_clean_cr_amt,
        SUM(fl_5_mo_frgn_cr_amt)        AS fl_5_yrly_frgn_cr_amt,
        SUM(fl_6_mo_passthrough_cr_amt) AS fl_6_yrly_clean_cr_amt,
        SUM(fl_6_mo_passthrough_dr_amt) AS fl_6_yrly_clean_dr_amt,
        SUM(fl_7_mo_sngl_cp_cr_amt)     AS fl_7_yrly_clean_cr_amt,
        SUM(mo_cash_wdrw_cnt)           AS fl_10_yrly_cash_wdrw_cnt
    FROM my_eprd_tb_fcc_cdd.ent_mo_rev_acct_mtrc
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        idstry_type,
        legal_strc,
        org_size
)

SELECT
    CAST(cal_dt AS DATE)                             AS cal_dt,
    CAST(gcif AS STRING)                             AS gcif,
    CAST(ucif AS BIGINT)                             AS ucif,
    CAST(wrkf_id AS STRING)                          AS wrkf_id,
    CAST(acct_num AS STRING)                         AS acct_num,
    CAST(idstry_type AS STRING)                      AS idstry_type,
    CAST(legal_strc AS STRING)                       AS legal_strc,
    CAST(org_size AS STRING)                         AS org_size,
    CAST(tot_yrly_cr_amt AS DECIMAL(18,6))           AS tot_yrly_cr_amt,
    CAST(tot_yrly_dr_amt AS DECIMAL(18,6))           AS tot_yrly_dr_amt,
    CAST(tot_yrly_cr_cnt AS INT)                     AS tot_yrly_cr_cnt,
    CAST(tot_yrly_dr_cnt AS INT)                     AS tot_yrly_dr_cnt,
    CAST(max_mo_cr_amt AS DECIMAL(18,6))             AS max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(18,6))             AS max_mo_dr_amt,
    CAST(yrly_bank_init_amt AS DECIMAL(18,6))        AS yrly_bank_init_amt,
    CAST(yrly_non_bank_init_amt AS DECIMAL(18,6))    AS yrly_non_bank_init_amt,
    CAST(fl_1_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_1_yrly_clean_cr_amt,
    CAST(fl_5_yrly_frgn_cr_amt AS DECIMAL(18,6))     AS fl_5_yrly_frgn_cr_amt,
    CAST(
        CASE
            WHEN idstry_type = 'Services & Other Sectors N.E.C'
             AND legal_strc IN ('PROF', 'SOLE', 'PTNR')
                THEN 2880000
            WHEN idstry_type = 'Manufacturing.'
             AND legal_strc IN ('PROF', 'SOLE', 'PTNR')
                THEN 14760000
            ELSE NULL
        END AS DECIMAL(18,6)
    )                                                AS fl_6_yrly_cr_thrsh,
    CAST(fl_6_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_6_yrly_clean_cr_amt,
    CAST(fl_6_yrly_clean_dr_amt AS DECIMAL(18,6))    AS fl_6_yrly_clean_dr_amt,
    CAST(
        CASE
            WHEN COALESCE(fl_6_yrly_clean_cr_amt, 0) > 0
             AND COALESCE(fl_6_yrly_clean_dr_amt, 0) > 0
                THEN ROUND(fl_6_yrly_clean_dr_amt / NULLIF(fl_6_yrly_clean_cr_amt, 0), 2)
            ELSE NULL
        END AS DECIMAL(18,6)
    )                                                AS fl_6_yrly_clean_cr_dr_ratio,
    CAST(fl_7_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_7_yrly_clean_cr_amt,
    CAST(fl_10_yrly_cash_wdrw_cnt AS INT)            AS fl_10_yrly_cash_wdrw_cnt
FROM yr_agg
;
