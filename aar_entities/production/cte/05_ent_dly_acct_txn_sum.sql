/*
================================================================================
FILE_NAME:         05_ent_dly_acct_txn_sum.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         3 (Daily Account Transaction Summary)
SOURCE_RECIPES:    14_TXN_Zone/01_compute_ENT_DLY_ACCT_TXN_SUM.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #5, 27 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_dly_acct_txn_sum
PRIMARY_KEY:       (cal_dt, txn_dt, gcif, ucif, wrkf_id, acct_num)
NOTES:
  - Reads my_eprd_tb_fcc_cdd.ent_dv_txn_dtl (B8) using V4 column names.
  - Wraps ratio denominators in NULLIF(..., 0) (B5).
  - Formats sens_gmbl_kywd_list as STRING per V4 Decision 3.
================================================================================
*/

WITH dv_txn AS (
    SELECT
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dly_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)   AS dly_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS dly_dr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)   AS dly_dr_cnt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND small_txn_ind = 1
                 AND sens_gmbl_man_ind = 1
                 AND sens_legal_gmbl_cntpty_man_ind = 0
                 AND txn_cat IN ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C', 'CASH DEPOSIT', 'CDM CASH DEPOSIT')
                    THEN 1
                ELSE 0
            END
        ) AS dly_small_gmbl_cr_cnt,
        NULLIF(CONCAT_WS(', ', SORT_ARRAY(COLLECT_SET(sens_gmbl_man_kywd))), '') AS sens_gmbl_kywd_list,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND intrnl_tfr_desc_ind = 0
                 AND passthrough_txn_cat_incl_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS br6_dly_clean_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND intrnl_tfr_desc_ind = 0
                 AND passthrough_txn_cat_incl_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS br6_dly_clean_dr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND new_acct_cr_txn_cat_incl_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS br8_dly_clean_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                    THEN amt
                ELSE 0
            END
        ) AS br10_dly_clean_cr_amt,
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND statutory_pay_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                 AND util_dr_ind = 0
                 AND br10_dr_txn_cat_incl_ind = 1
                    THEN amt
                ELSE 0
            END
        ) AS br10_dly_clean_dr_amt
    FROM my_eprd_tb_fcc_cdd.ent_dv_txn_dtl
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND reversal_ind = 0
      AND monetary_txn_ind = 1
    GROUP BY
        cal_dt,
        txn_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num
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

enriched AS (
    SELECT
        dv_txn.cal_dt,
        dv_txn.txn_dt,
        dv_txn.gcif,
        dv_txn.ucif,
        dv_txn.wrkf_id,
        dv_txn.acct_num,
        cust.idstry_type,
        cust.legal_strc,
        cust.org_size,
        dv_txn.dly_cr_amt,
        dv_txn.dly_cr_cnt,
        dv_txn.dly_dr_amt,
        dv_txn.dly_dr_cnt,
        dv_txn.dly_small_gmbl_cr_cnt,
        CASE WHEN dv_txn.dly_small_gmbl_cr_cnt > 10 THEN 1 ELSE 0 END AS dly_g10_gmbl_cr_ind,
        dv_txn.sens_gmbl_kywd_list,
        CASE
            WHEN cust.idstry_type = 'Services & Other Sectors N.E.C'
             AND cust.legal_strc IN ('PROF', 'SOLE', 'PTNR')
                THEN 8000
            WHEN cust.idstry_type = 'Manufacturing.'
             AND cust.legal_strc IN ('PROF', 'SOLE', 'PTNR')
                THEN 41000
            ELSE NULL
        END AS br6_dly_clean_cr_thrsh,
        dv_txn.br6_dly_clean_cr_amt,
        dv_txn.br6_dly_clean_dr_amt,
        CASE
            WHEN COALESCE(dv_txn.br6_dly_clean_dr_amt, 0) > 0
             AND COALESCE(dv_txn.br6_dly_clean_cr_amt, 0) > 0
                THEN ROUND(dv_txn.br6_dly_clean_dr_amt / NULLIF(dv_txn.br6_dly_clean_cr_amt, 0), 2)
            ELSE NULL
        END AS br6_dly_clean_dr_cr_ratio,
        dv_txn.br8_dly_clean_cr_amt,
        CASE
            WHEN cust.org_size = 'MC'
             AND cust.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
                THEN 25000
            WHEN cust.org_size = 'MI'
             AND cust.legal_strc IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
                THEN 50000
            ELSE NULL
        END AS br10_dly_clean_cr_thrsh,
        dv_txn.br10_dly_clean_cr_amt,
        dv_txn.br10_dly_clean_dr_amt,
        CASE
            WHEN COALESCE(dv_txn.br10_dly_clean_dr_amt, 0) > 0
             AND COALESCE(dv_txn.br10_dly_clean_cr_amt, 0) > 0
                THEN ROUND(dv_txn.br10_dly_clean_dr_amt / NULLIF(dv_txn.br10_dly_clean_cr_amt, 0), 2)
            ELSE NULL
        END AS br10_dly_clean_dr_cr_ratio
    FROM dv_txn
    LEFT JOIN cust
        ON dv_txn.ucif = cust.ucif
)

SELECT
    CAST(cal_dt AS DATE)                                   AS cal_dt,
    CAST(txn_dt AS DATE)                                   AS txn_dt,
    CAST(gcif AS STRING)                                   AS gcif,
    CAST(ucif AS BIGINT)                                   AS ucif,
    CAST(wrkf_id AS STRING)                                AS wrkf_id,
    CAST(acct_num AS STRING)                               AS acct_num,
    CAST(idstry_type AS STRING)                            AS idstry_type,
    CAST(legal_strc AS STRING)                             AS legal_strc,
    CAST(org_size AS STRING)                               AS org_size,
    CAST(dly_cr_amt AS DECIMAL(18,6))                      AS dly_cr_amt,
    CAST(dly_cr_cnt AS INT)                                AS dly_cr_cnt,
    CAST(dly_dr_amt AS DECIMAL(18,6))                      AS dly_dr_amt,
    CAST(dly_dr_cnt AS INT)                                AS dly_dr_cnt,
    CAST(dly_small_gmbl_cr_cnt AS INT)                     AS dly_small_gmbl_cr_cnt,
    CAST(dly_g10_gmbl_cr_ind AS TINYINT)                   AS dly_g10_gmbl_cr_ind,
    CAST(sens_gmbl_kywd_list AS STRING)                    AS sens_gmbl_kywd_list,
    CAST(br6_dly_clean_cr_thrsh AS DECIMAL(18,6))          AS br6_dly_clean_cr_thrsh,
    CAST(br6_dly_clean_cr_amt AS DECIMAL(18,6))            AS br6_dly_clean_cr_amt,
    CAST(br6_dly_clean_dr_amt AS DECIMAL(18,6))            AS br6_dly_clean_dr_amt,
    CAST(br6_dly_clean_dr_cr_ratio AS DECIMAL(18,6))       AS br6_dly_clean_dr_cr_ratio,
    CAST(
        CASE
            WHEN br6_dly_clean_cr_amt > 0
             AND br6_dly_clean_cr_thrsh > 0
             AND br6_dly_clean_cr_amt > br6_dly_clean_cr_thrsh
             AND br6_dly_clean_dr_cr_ratio > 0.95
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                      AS br6_dly_passthrough_ind,
    CAST(br8_dly_clean_cr_amt AS DECIMAL(18,6))            AS br8_dly_clean_cr_amt,
    CAST(br10_dly_clean_cr_thrsh AS DECIMAL(18,6))         AS br10_dly_clean_cr_thrsh,
    CAST(br10_dly_clean_cr_amt AS DECIMAL(18,6))           AS br10_dly_clean_cr_amt,
    CAST(br10_dly_clean_dr_amt AS DECIMAL(18,6))           AS br10_dly_clean_dr_amt,
    CAST(br10_dly_clean_dr_cr_ratio AS DECIMAL(18,6))      AS br10_dly_clean_dr_cr_ratio,
    CAST(
        CASE
            WHEN br10_dly_clean_cr_thrsh > 0
             AND br10_dly_clean_cr_amt > 0
             AND br10_dly_clean_dr_cr_ratio > 0.9
             AND br10_dly_clean_cr_amt > br10_dly_clean_cr_thrsh
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                      AS br10_passthrough_ind
FROM enriched
;
