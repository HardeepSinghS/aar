/*
================================================================================
FILE_NAME:         12_ent_yr_rev_acct_cntpty_cr_rnk.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         4 (Top-10 Flagged Counterparties — Account Level)
SOURCE_RECIPES:    15_CNTPTY_TXN/02_compute_ENT_YR_REV_CNTPTY_CR_RNK.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #12, 13 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_yr_rev_acct_cntpty_cr_rnk
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_num)
NOTES:
  - Outputs all 8 *_list columns as rank-ordered comma-delimited STRINGs per V4 Decision 3.
================================================================================
*/

WITH ranked AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        cntpty,
        yrly_cntpty_dr_amt,
        yrly_cntpty_dr_cnt,
        yrly_cntpty_cr_amt,
        yrly_cntpty_cr_cnt,
        cntpty_final_al,
        cntpty_mule_mlex_info_source,
        cntpty_mule_mlex_resolution,
        ROW_NUMBER() OVER (
            PARTITION BY ucif, acct_num
            ORDER BY yrly_cntpty_cr_amt DESC
        ) AS rnk
    FROM my_eprd_tb_fcc_cdd.ent_yr_rev_acct_cntpty_txn_sum
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND fl_2_suspc_cntpty = 1
),

top10 AS (
    SELECT *
    FROM ranked
    WHERE rnk <= 10
)

SELECT
    CAST(cal_dt AS DATE)    AS cal_dt,
    CAST(gcif AS STRING)    AS gcif,
    CAST(ucif AS BIGINT)    AS ucif,
    CAST(wrkf_id AS STRING) AS wrkf_id,
    CAST(acct_num AS STRING) AS acct_num,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty AS STRING), ''))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_dr_amt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_dr_amt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_dr_cnt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_dr_cnt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_cr_amt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_cr_amt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_cr_cnt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_cr_cnt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty_final_al AS STRING), 'NA'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_final_al_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty_mule_mlex_info_source AS STRING), 'NA'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_mule_mlex_info_source_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty_mule_mlex_resolution AS STRING), 'NA'))))),
            '(^|, )[0-9]{2}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_mule_mlex_resolution_list
FROM top10
GROUP BY
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    acct_num
;
