/*
================================================================================
FILE_NAME:         02_ent_cust_acct_rel_dly_snap.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         1 (Customer-Account Spine)
SOURCE_RECIPES:    09_CUST_ACCT_REL_DLY_SNAP/01_compute_CUST_ACCT_REL_DLY_SNAP.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #2, 24 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_cust_acct_rel_dly_snap
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_id, acct_num)
NOTES:
  - Dynamically deduplicates acct_mo_snap, prod_mo_snap, and cdd_mo_acct_bal (B3).
  - RVIEW_PRD (STRING), TXN_STRT_DT (DATE), TXN_END_DT (DATE) explicitly typed (Decision 3).
  - Uses my_eprd_tb_fcc_cdd.cdd_mo_acct_bal with record_deleted_flag = '0'.
================================================================================
*/

WITH cust_info AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        rview_prd,
        txn_strt_dt,
        txn_end_dt
    FROM my_eprd_tb_fcc_cdd.ent_cust_prfl_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
),

acct_latest AS (
    SELECT
        acct_id,
        acct_num,
        acct_type,
        acct_sts,
        acct_clsd_ind,
        acct_opnd_dt,
        acct_clsd_dt,
        acct_sub_type,
        CAST(prmry_cust_id AS STRING) AS prmry_cust_id,
        prod_id,
        me_dt
    FROM (
        SELECT
            acct_id,
            acct_num,
            acct_type,
            acct_sts,
            acct_clsd_ind,
            acct_opnd_dt,
            acct_clsd_dt,
            acct_sub_type,
            prmry_cust_id,
            prod_id,
            me_dt,
            ROW_NUMBER() OVER (
                PARTITION BY prmry_cust_id, acct_id
                ORDER BY
                    CASE WHEN acct_clsd_dt IS NOT NULL THEN 1 ELSE 2 END,
                    acct_clsd_dt DESC,
                    me_dt DESC
            ) AS rn
        FROM my_eprd_td_hdp_transit.acct_mo_snap
        WHERE me_dt <= TO_DATE('${pipeline_run_dt}')
    ) t
    WHERE rn = 1
),

prod_latest AS (
    SELECT
        prod_id,
        prod_level4_desc,
        prod_level5_desc
    FROM (
        SELECT
            prod_id,
            prod_level4_desc,
            prod_level5_desc,
            ROW_NUMBER() OVER (
                PARTITION BY prod_id
                ORDER BY me_dt DESC
            ) AS rn
        FROM my_eprd_td_hdp_transit.prod_mo_snap
        WHERE me_dt <= TO_DATE('${pipeline_run_dt}')
    ) t
    WHERE rn = 1
),

bal_latest AS (
    SELECT
        acct_id,
        bal_outst_globl_amt
    FROM (
        SELECT
            acct_id,
            bal_outst_globl_amt,
            ROW_NUMBER() OVER (
                PARTITION BY acct_id
                ORDER BY me_dt DESC
            ) AS rn
        FROM my_eprd_tb_fcc_cdd.cdd_mo_acct_bal
        WHERE CAST(record_deleted_flag AS STRING) = '0'
          AND me_dt <= TO_DATE('${cdd_mo_bal_latest_partition}')
    ) t
    WHERE rn = 1
),

adb_12m AS (
    SELECT
        c.cust_id,
        c.txn_strt_dt,
        c.txn_end_dt,
        a.acct_id,
        AVG(b.avg_bal_out_globl_amt) AS anl_adb
    FROM (
        SELECT DISTINCT cust_id, txn_strt_dt, txn_end_dt
        FROM cust_info
    ) c
    INNER JOIN (
        SELECT DISTINCT CAST(prmry_cust_id AS STRING) AS prmry_cust_id, acct_id
        FROM my_eprd_td_hdp_transit.acct_mo_snap
        WHERE me_dt <= TO_DATE('${pipeline_run_dt}')
    ) a
        ON c.cust_id = a.prmry_cust_id
    INNER JOIN my_eprd_tb_fcc_cdd.cdd_mo_acct_bal b
        ON a.acct_id = b.acct_id
       AND CAST(b.record_deleted_flag AS STRING) = '0'
       AND b.me_dt BETWEEN c.txn_strt_dt AND c.txn_end_dt
    GROUP BY
        c.cust_id,
        c.txn_strt_dt,
        c.txn_end_dt,
        a.acct_id
)

SELECT
    CAST(cust_info.cal_dt AS DATE)                                  AS cal_dt,
    CAST(acct.me_dt AS DATE)                                        AS me_dt,
    CAST(cust_info.gcif AS STRING)                                  AS gcif,
    CAST(cust_info.ucif AS BIGINT)                                  AS ucif,
    CAST(cust_info.wrkf_id AS STRING)                               AS wrkf_id,
    CAST(cust_info.rview_prd AS STRING)                             AS rview_prd,
    CAST(cust_info.txn_strt_dt AS DATE)                             AS txn_strt_dt,
    CAST(cust_info.txn_end_dt AS DATE)                              AS txn_end_dt,
    CAST(acct.acct_id AS BIGINT)                                    AS acct_id,
    CAST(acct.acct_num AS STRING)                                   AS acct_num,
    CAST(acct.acct_type AS STRING)                                  AS acct_type,
    CAST(acct.acct_sub_type AS STRING)                              AS acct_sub_type,
    CAST(acct.acct_sts AS STRING)                                   AS acct_sts,
    CAST(acct.acct_clsd_ind AS TINYINT)                             AS acct_clsd_ind,
    CAST(acct.acct_clsd_dt AS DATE)                                 AS acct_clsd_dt,
    CAST(acct.acct_opnd_dt AS DATE)                                 AS acct_opnd_dt,
    CAST(DATEDIFF(cust_info.txn_end_dt, acct.acct_opnd_dt) AS INT)  AS acct_age_days,
    CAST(acct.prod_id AS STRING)                                    AS prod_id,
    CAST(prod.prod_level4_desc AS STRING)                           AS prod_lvl4_desc,
    CAST(prod.prod_level5_desc AS STRING)                           AS prod_lvl5_desc,
    CAST(bal.bal_outst_globl_amt AS DECIMAL(18,6))                  AS curr_bal_amt,
    CAST(adb.anl_adb AS DECIMAL(18,6))                              AS anl_adb,
    CAST(
        CASE
            WHEN prod.prod_level4_desc IN ('Savings', 'Current Account', 'OD')
             AND acct.acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT'
                THEN 'CASA'
            WHEN prod.prod_level4_desc = 'Term Deposits'
             AND (bal.bal_outst_globl_amt = 0 OR bal.bal_outst_globl_amt IS NULL)
                THEN 'Term Deposits without balance'
            WHEN TRIM(prod.prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards')
              OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal.bal_outst_globl_amt, 0) > 0)
                THEN 'Non CASA'
            WHEN acct.acct_num IS NULL
                THEN 'No product holding'
            ELSE 'Other products'
        END AS STRING
    )                                                               AS prod_hldng_type,
    CAST(
        CASE
            WHEN (prod.prod_level4_desc != 'Term Deposits' AND (acct.acct_clsd_dt IS NULL OR acct.acct_clsd_dt > cust_info.txn_strt_dt))
              OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal.bal_outst_globl_amt, 0) > 0)
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                               AS acct_incl_ind
FROM cust_info
LEFT JOIN acct_latest acct
    ON cust_info.cust_id = acct.prmry_cust_id
LEFT JOIN prod_latest prod
    ON acct.prod_id = prod.prod_id
LEFT JOIN bal_latest bal
    ON acct.acct_id = bal.acct_id
LEFT JOIN adb_12m adb
    ON cust_info.cust_id = adb.cust_id
   AND cust_info.txn_strt_dt = adb.txn_strt_dt
   AND cust_info.txn_end_dt = adb.txn_end_dt
   AND acct.acct_id = adb.acct_id
;
