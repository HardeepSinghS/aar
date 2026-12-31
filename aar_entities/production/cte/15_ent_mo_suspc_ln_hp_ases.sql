/*
================================================================================
FILE_NAME:         15_ent_mo_suspc_ln_hp_ases.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         2 (Monthly Loans / Hire Purchase Assessment)
SOURCE_RECIPES:    13_MO_SUSPC_LN_HP_ASES/01_compute_ENT_MO_SUSPC_LN_HP_ASES.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #15, 11 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_mo_suspc_ln_hp_ases
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_num)
NOTES:
  - Uses prod_lvl5_desc from ent_cust_acct_rel_dly_snap (V4).
  - Dynamically deduplicates my_eprd_tb_fcc_cdd.cdd_mo_acct_bal & cdd_mo_acct_lmt (B3).
  - Wraps cr_lmt_amt denominator in NULLIF(..., 0) (B5).
================================================================================
*/

WITH loan_accts AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        acct_age_days,
        acct_id
    FROM my_eprd_tb_fcc_cdd.ent_cust_acct_rel_dly_snap
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND TRIM(prod_lvl5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')
),

latest_bal AS (
    SELECT
        acct_id,
        bal_outst_globl_amt AS curr_bal_amt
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

latest_lmt AS (
    SELECT
        acct_id,
        cr_lmt_utilised_globl_amt AS cr_lmt_amt
    FROM (
        SELECT
            acct_id,
            cr_lmt_utilised_globl_amt,
            ROW_NUMBER() OVER (
                PARTITION BY acct_id
                ORDER BY cal_dt DESC
            ) AS rn
        FROM my_eprd_tb_fcc_cdd.cdd_mo_acct_lmt
        WHERE CAST(record_deleted_flag AS STRING) = '0'
          AND cal_dt <= TO_DATE('${cdd_mo_bal_latest_partition}')
    ) t
    WHERE rn = 1
),

loan_calc AS (
    SELECT
        a.cal_dt,
        a.gcif,
        a.ucif,
        a.wrkf_id,
        a.acct_num,
        a.acct_age_days,
        c.cr_lmt_amt,
        b.curr_bal_amt,
        c.cr_lmt_amt - b.curr_bal_amt AS var_amt,
        CASE
            WHEN COALESCE(c.cr_lmt_amt, 0) > 0
                THEN ((c.cr_lmt_amt - b.curr_bal_amt) / NULLIF(c.cr_lmt_amt, 0)) * 100.0
            ELSE NULL
        END AS bal_cr_lmt_reduc_pct
    FROM loan_accts a
    LEFT JOIN latest_bal b
        ON a.acct_id = b.acct_id
    LEFT JOIN latest_lmt c
        ON a.acct_id = c.acct_id
)

SELECT
    CAST(cal_dt AS DATE)                                  AS cal_dt,
    CAST(gcif AS STRING)                                  AS gcif,
    CAST(ucif AS BIGINT)                                  AS ucif,
    CAST(wrkf_id AS STRING)                               AS wrkf_id,
    CAST(acct_num AS STRING)                              AS acct_num,
    CAST(acct_age_days AS INT)                            AS acct_age_days,
    CAST(cr_lmt_amt AS DECIMAL(18,6))                     AS cr_lmt_amt,
    CAST(curr_bal_amt AS DECIMAL(18,6))                   AS curr_bal_amt,
    CAST(var_amt AS DECIMAL(18,6))                        AS var_amt,
    CAST(bal_cr_lmt_reduc_pct AS DECIMAL(18,6))           AS bal_cr_lmt_reduc_pct,
    CAST(
        CASE
            WHEN acct_age_days BETWEEN 0 AND 730
             AND COALESCE(bal_cr_lmt_reduc_pct, 0) > 50
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                     AS fl_oos_suspc_ln_hp
FROM loan_calc
;
