/*
================================================================================
FILE_NAME:         07_ent_mo_rev_acct_mtrc.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         3 (Monthly Review Account Metrics)
SOURCE_RECIPES:    14_TXN_Zone/02_compute_ENT_MO_REV_ACCT_MTRC.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #7, 25 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_mo_rev_acct_mtrc
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_num, rview_mo)
NOTES:
  - Fixes Dataiku typos in acct subquery (call_dt -> cal_dt; adds missing acct_num).
  - Reads my_eprd_tb_fcc_cdd.ent_dv_txn_dtl (B8).
================================================================================
*/

WITH acct AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        rview_mo
    FROM my_eprd_tb_fcc_cdd.ent_acct_rev_ref
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

cust AS (
    SELECT
        ucif,
        idstry_type,
        legal_strc,
        org_size
    FROM my_eprd_tb_fcc_cdd.ent_cust_prfl_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

txn AS (
    SELECT
        ucif,
        acct_num,
        rview_mo,
        SUM(CASE WHEN bank_init_man_ind = 1 THEN amt ELSE 0 END) AS bank_init_amt,
        SUM(CASE WHEN bank_init_man_ind = 0 THEN amt ELSE 0 END) AS non_bank_init_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END)       AS tot_mo_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END)       AS tot_mo_dr_amt,
        SUM(amt)                                                 AS tot_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)         AS tot_mo_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)         AS tot_mo_dr_cnt,
        COUNT(*)                                                 AS tot_txn_cnt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND abnml_cr_txn_cat_incl_ind = 1
                 AND inv_desc_ind = 0
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_excessive_dep_clean_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND frgn_txn_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS mo_frgn_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND passthrough_txn_cat_incl_ind = 1
                 AND intrnl_tfr_desc_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_passthrough_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND passthrough_txn_cat_incl_ind = 1
                 AND intrnl_tfr_desc_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_passthrough_dr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND inv_desc_ind = 0
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS mo_single_cp_cr_amt,
        SUM(CASE WHEN cash_dep_ind = 1 THEN amt ELSE 0 END)      AS mo_cash_dep_amt,
        SUM(CASE WHEN cash_wdrw_ind = 1 THEN 1 ELSE 0 END)       AS mo_cash_wdrw_cnt
    FROM my_eprd_tb_fcc_cdd.ent_dv_txn_dtl
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND monetary_txn_ind = 1
      AND reversal_ind = 0
    GROUP BY
        ucif,
        acct_num,
        rview_mo
)

SELECT
    CAST(acct.cal_dt AS DATE)                                           AS cal_dt,
    CAST(acct.gcif AS STRING)                                           AS gcif,
    CAST(acct.ucif AS BIGINT)                                           AS ucif,
    CAST(acct.wrkf_id AS STRING)                                        AS wrkf_id,
    CAST(acct.acct_num AS STRING)                                       AS acct_num,
    CAST(acct.rview_mo AS STRING)                                       AS rview_mo,
    CAST(cust.idstry_type AS STRING)                                    AS idstry_type,
    CAST(cust.legal_strc AS STRING)                                     AS legal_strc,
    CAST(cust.org_size AS STRING)                                       AS org_size,
    CAST(COALESCE(txn.bank_init_amt, 0) AS DECIMAL(18,6))               AS mo_bank_init_amt,
    CAST(COALESCE(txn.non_bank_init_amt, 0) AS DECIMAL(18,6))           AS mo_non_bank_init_amt,
    CAST(COALESCE(txn.tot_mo_cr_amt, 0) AS DECIMAL(18,6))               AS tot_mo_cr_amt,
    CAST(COALESCE(txn.tot_mo_dr_amt, 0) AS DECIMAL(18,6))               AS tot_mo_dr_amt,
    CAST(COALESCE(txn.tot_amt, 0) AS DECIMAL(18,6))                     AS tot_amt,
    CAST(COALESCE(txn.tot_mo_cr_cnt, 0) AS INT)                         AS tot_mo_cr_cnt,
    CAST(COALESCE(txn.tot_mo_dr_cnt, 0) AS INT)                         AS tot_mo_dr_cnt,
    CAST(COALESCE(txn.tot_txn_cnt, 0) AS INT)                           AS tot_txn_cnt,
    CAST(COALESCE(txn.mo_excessive_dep_clean_cr_amt, 0) AS DECIMAL(18,6)) AS fl_1_mo_clean_cr_amt,
    CAST(COALESCE(txn.mo_frgn_cr_amt, 0) AS DECIMAL(18,6))              AS fl_5_mo_frgn_cr_amt,
    CAST(COALESCE(txn.mo_passthrough_cr_amt, 0) AS DECIMAL(18,6))       AS fl_6_mo_passthrough_cr_amt,
    CAST(COALESCE(txn.mo_passthrough_dr_amt, 0) AS DECIMAL(18,6))       AS fl_6_mo_passthrough_dr_amt,
    CAST(COALESCE(txn.mo_single_cp_cr_amt, 0) AS DECIMAL(18,6))         AS fl_7_mo_sngl_cp_cr_amt,
    CAST(
        CASE
            WHEN cust.idstry_type = 'Services & Other Sectors N.E.C'
             AND cust.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND cust.org_size IN ('MC', 'MI')
                THEN 240000
            WHEN cust.idstry_type = 'Manufacturing.'
             AND cust.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
             AND cust.org_size IN ('MC', 'MI')
                THEN 1230000
            ELSE NULL
        END AS DECIMAL(18,6)
    )                                                                   AS fl_9_mo_cash_dep_thrsh,
    CAST(COALESCE(txn.mo_cash_dep_amt, 0) AS DECIMAL(18,6))             AS mo_cash_dep_amt,
    CAST(COALESCE(txn.mo_cash_wdrw_cnt, 0) AS INT)                      AS mo_cash_wdrw_cnt
FROM acct
LEFT JOIN cust
    ON acct.ucif = cust.ucif
LEFT JOIN txn
    ON acct.acct_num = txn.acct_num
   AND acct.rview_mo = txn.rview_mo
;
