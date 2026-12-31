/*
================================================================================
FILE_NAME:         20_aar_acct_actv_mo_snap.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         3 (Final PowerBI Monthly Account Activity Snapshot)
SOURCE_RECIPES:    18_FINAL_OUTPUT/01_compute_ENT_MO_ACCT_ACTV_SUM.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #20, 15 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.aar_acct_actv_mo_snap
PRIMARY_KEY:       (cal_dt, gcif, ucif, acct_num, rview_mo, cat, cntpty, `desc`)
NOTES:
  - Includes CAL_DT as column #1 matching AAR_ENTITIES_MAPPING_V4.md (15 columns).
  - Reads my_eprd_tb_fcc_cdd.ent_dv_txn_dtl & ent_acct_rev_ref (B8).
  - Rewritten cleanly as 5-branch CTE UNION ALL (debit, credit, withdrawal, deposit, acct_summ)
    in exact Mapping V4 column order.
================================================================================
*/

WITH dv_txn AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        txn_id,
        dr_cr_ind,
        cntpty,
        txn_cat,
        amt
    FROM my_eprd_tb_fcc_cdd.ent_dv_txn_dtl
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

acct_ref AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo
    FROM my_eprd_tb_fcc_cdd.ent_acct_rev_ref
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

cntpty_debit AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(cntpty AS STRING)           AS cntpty,
        CAST(NULL AS STRING)             AS `desc`,
        CAST('debit' AS STRING)          AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'D'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        cntpty
),

cntpty_credit AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(cntpty AS STRING)           AS cntpty,
        CAST(NULL AS STRING)             AS `desc`,
        CAST('credit' AS STRING)         AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'C'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        cntpty
),

txn_desc_withdrawal AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(NULL AS STRING)             AS cntpty,
        CAST(txn_cat AS STRING)          AS `desc`,
        CAST('withdrawal' AS STRING)     AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'D'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        txn_cat
),

txn_desc_deposit AS (
    SELECT
        CAST(cal_dt AS DATE)             AS cal_dt,
        CAST(wrkf_id AS STRING)          AS wrkf_id,
        CAST(gcif AS STRING)             AS gcif,
        CAST(ucif AS BIGINT)             AS ucif,
        CAST(acct_num AS STRING)         AS acct_num,
        CAST(NULL AS STRING)             AS rview_mo,
        CAST(NULL AS STRING)             AS cntpty,
        CAST(txn_cat AS STRING)          AS `desc`,
        CAST('deposit' AS STRING)        AS cat,
        CAST(NULL AS DECIMAL(18,6))      AS dep_amt,
        CAST(NULL AS BIGINT)             AS dep_cnt,
        CAST(NULL AS DECIMAL(18,6))      AS wdrw_amt,
        CAST(NULL AS BIGINT)             AS wdrw_cnt,
        CAST(SUM(amt) AS DECIMAL(18,6))  AS tot_amt,
        CAST(COUNT(txn_id) AS BIGINT)    AS tot_cnt
    FROM dv_txn
    WHERE dr_cr_ind = 'C'
    GROUP BY
        cal_dt,
        wrkf_id,
        ucif,
        gcif,
        acct_num,
        txn_cat
),

mo_txn_agg AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS dep_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)   AS dep_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS wdrw_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)   AS wdrw_cnt,
        cntpty,
        SUM(amt)                                           AS tot_amt,
        COUNT(*)                                           AS tot_cnt,
        txn_cat
    FROM dv_txn
    GROUP BY
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_mo,
        cntpty,
        txn_cat
),

acct_summ AS (
    SELECT
        CAST(acct_ref.cal_dt AS DATE)                     AS cal_dt,
        CAST(acct_ref.wrkf_id AS STRING)                  AS wrkf_id,
        CAST(acct_ref.gcif AS STRING)                     AS gcif,
        CAST(acct_ref.ucif AS BIGINT)                     AS ucif,
        CAST(acct_ref.acct_num AS STRING)                 AS acct_num,
        CAST(acct_ref.rview_mo AS STRING)                 AS rview_mo,
        CAST(txn.cntpty AS STRING)                        AS cntpty,
        CAST(txn.txn_cat AS STRING)                       AS `desc`,
        CAST('acct_summ' AS STRING)                       AS cat,
        CAST(COALESCE(txn.dep_amt, 0) AS DECIMAL(18,6))   AS dep_amt,
        CAST(COALESCE(txn.dep_cnt, 0) AS BIGINT)          AS dep_cnt,
        CAST(COALESCE(txn.wdrw_amt, 0) AS DECIMAL(18,6))  AS wdrw_amt,
        CAST(COALESCE(txn.wdrw_cnt, 0) AS BIGINT)         AS wdrw_cnt,
        CAST(COALESCE(txn.tot_amt, 0) AS DECIMAL(18,6))   AS tot_amt,
        CAST(COALESCE(txn.tot_cnt, 0) AS BIGINT)          AS tot_cnt
    FROM acct_ref
    LEFT JOIN mo_txn_agg txn
        ON acct_ref.acct_num = txn.acct_num
       AND acct_ref.rview_mo = txn.rview_mo
)

SELECT * FROM cntpty_debit
UNION ALL
SELECT * FROM cntpty_credit
UNION ALL
SELECT * FROM txn_desc_withdrawal
UNION ALL
SELECT * FROM txn_desc_deposit
UNION ALL
SELECT * FROM acct_summ
;
