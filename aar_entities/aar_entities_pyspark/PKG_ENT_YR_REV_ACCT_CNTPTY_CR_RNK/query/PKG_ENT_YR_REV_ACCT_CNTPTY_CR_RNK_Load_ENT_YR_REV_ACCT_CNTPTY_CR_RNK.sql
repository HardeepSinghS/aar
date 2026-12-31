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
    FROM getObjectName("L","ent_yr_rev_acct_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND fl_2_suspc_cntpty = 1
),

top10 AS (
    SELECT *
    FROM ranked
    WHERE rnk <= 10
),

final_agg AS (
SELECT
    CAST(cal_dt AS DATE)    AS cal_dt,
    CAST(gcif AS STRING)    AS gcif,
    CAST(ucif AS BIGINT)    AS ucif,
    CAST(wrkf_id AS STRING) AS wrkf_id,
    CAST(acct_num AS STRING) AS acct_num,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty AS STRING), ''))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_dr_amt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_dr_amt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_dr_cnt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_dr_cnt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_cr_amt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_cr_amt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(ROUND(yrly_cntpty_cr_cnt, 0) AS STRING), '0'))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_cr_cnt_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty_final_al AS STRING), 'NA'))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_final_al_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty_mule_mlex_info_source AS STRING), 'NA'))))),
            '(^|, )[0-9]{{2}}#@#',
            '$1'
        ) AS STRING
    ) AS cntpty_mule_mlex_info_source_list,
    CAST(
        REGEXP_REPLACE(
            CONCAT_WS(', ', SORT_ARRAY(COLLECT_LIST(CONCAT(LPAD(CAST(rnk AS STRING), 2, '0'), '#@#', COALESCE(CAST(cntpty_mule_mlex_resolution AS STRING), 'NA'))))),
            '(^|, )[0-9]{{2}}#@#',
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
)

INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_acct_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                            AS cal_dt,
    CAST(gcif AS STRING)                            AS gcif,
    CAST(ucif AS BIGINT)                            AS ucif,
    CAST(wrkf_id AS STRING)                         AS wrkf_id,
    CAST(acct_num AS STRING)                        AS acct_num,
    CAST(cntpty_list AS STRING)                     AS cntpty_list,
    CAST(cntpty_dr_amt_list AS STRING)              AS cntpty_dr_amt_list,
    CAST(cntpty_dr_cnt_list AS STRING)              AS cntpty_dr_cnt_list,
    CAST(cntpty_cr_amt_list AS STRING)              AS cntpty_cr_amt_list,
    CAST(cntpty_cr_cnt_list AS STRING)              AS cntpty_cr_cnt_list,
    CAST(cntpty_final_al_list AS STRING)            AS cntpty_final_al_list,
    CAST(cntpty_mule_mlex_info_source_list AS STRING) AS cntpty_mule_mlex_info_source_list,
    CAST(cntpty_mule_mlex_resolution_list AS STRING) AS cntpty_mule_mlex_resolution_list,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_YR_REV_ACCT_CNTPTY_CR_RNK'                         AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM final_agg

