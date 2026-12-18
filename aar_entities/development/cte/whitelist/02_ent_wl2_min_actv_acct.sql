/*
================================================================================
FILE_NAME:                   02_ent_wl2_min_actv_acct.sql
FOLDER:                      aar_entities/development/cte/whitelist
ORIGINAL_DATAIKU_ZONES:      White list 2 - Minimal Activity
REPLACES_FILES:              17_dataiku_aar_monthly_total_credit_debit_amt.sql,
                             18_dataiku_aar_minimal_activity_ind_acct_level.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.YR_REV_ACCT_MTRC (WL3 Minimal Activity slice)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_WL2_MIN_ACTV_ACCT
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
================================================================================
*/

WITH monthly_totals AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        txn_mo,
        ROUND(SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END), 2) AS mo_cr_amt,
        ROUND(SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END), 2) AS mo_dr_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
    GROUP BY
        cal_dt, gcif, ucif, wrkf_id, acct_num, txn_mo
),

acct_max_monthly AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        MAX(mo_cr_amt) AS max_mo_cr_amt,
        MAX(mo_dr_amt) AS max_mo_dr_amt
    FROM monthly_totals
    GROUP BY
        cal_dt, gcif, ucif, wrkf_id, acct_num
)

SELECT
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    acct_num,
    CAST(max_mo_cr_amt AS DECIMAL(18,6)) AS max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(18,6)) AS max_mo_dr_amt,
    CAST(
        CASE
            WHEN max_mo_cr_amt < CAST('${minimal_activity_threshold}' AS INT)
             AND max_mo_dr_amt < CAST('${minimal_activity_threshold}' AS INT)
            THEN 1
            ELSE 0
        END AS TINYINT
    ) AS fl_wl2_min_actv
FROM acct_max_monthly
;
