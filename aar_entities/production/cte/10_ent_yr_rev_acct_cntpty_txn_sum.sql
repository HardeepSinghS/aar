/*
================================================================================
FILE_NAME:         10_ent_yr_rev_acct_cntpty_txn_sum.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         3 (Yearly Account-Counterparty Transaction Summary)
SOURCE_RECIPES:    15_CNTPTY_TXN/01_compute_ENT_YR_REV_CNTPTY_TXN_SUM.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #10, 19 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_yr_rev_acct_cntpty_txn_sum
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id, acct_num, cntpty)
NOTES:
  - Uses production cust_mo_snap (deduped <= pipeline_run_dt) & sg_eprd_tb_si (Decision 4).
  - Uses V4 column name cntpty_nm_match_ind (Decision 2).
================================================================================
*/

WITH txn_agg AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        cntpty,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS yrly_cntpty_dr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)   AS yrly_cntpty_dr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS yrly_cntpty_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)   AS yrly_cntpty_cr_cnt
    FROM my_eprd_tb_fcc_cdd.ent_dv_txn_dtl
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND reversal_ind = 0
      AND monetary_txn_ind = 1
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        cntpty
),

cust_latest AS (
    SELECT
        SUBSTR(TRIM(UPPER(REGEXP_REPLACE(cust_nm, '[^a-zA-Z0-9 ]', ''))), 1, 19) AS cust_nm,
        gcif
    FROM (
        SELECT
            cust_nm,
            gcif,
            ROW_NUMBER() OVER (
                PARTITION BY LPAD(CAST(gcif AS STRING), 9, '0')
                ORDER BY me_dt DESC
            ) AS rn
        FROM my_eprd_td_hdp_transit.cust_mo_snap
        WHERE me_dt <= TO_DATE('${pipeline_run_dt}')
    ) t
    WHERE rn = 1
),

txn_cntpty_level1 AS (
    SELECT
        txn.cal_dt,
        txn.gcif,
        txn.ucif,
        txn.wrkf_id,
        txn.acct_num,
        txn.cntpty,
        txn.yrly_cntpty_dr_amt,
        txn.yrly_cntpty_dr_cnt,
        txn.yrly_cntpty_cr_amt,
        txn.yrly_cntpty_cr_cnt,
        SIZE(COLLECT_LIST(cust.gcif)) AS n_cntpty_nm_match,
        COLLECT_LIST(cust.gcif)       AS match_gcif_list
    FROM txn_agg txn
    LEFT JOIN cust_latest cust
        ON txn.cntpty = cust.cust_nm
    GROUP BY
        txn.cal_dt,
        txn.gcif,
        txn.ucif,
        txn.wrkf_id,
        txn.acct_num,
        txn.cntpty,
        txn.yrly_cntpty_dr_amt,
        txn.yrly_cntpty_dr_cnt,
        txn.yrly_cntpty_cr_amt,
        txn.yrly_cntpty_cr_cnt
),

txn_cntpty_level2 AS (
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
        n_cntpty_nm_match,
        CASE
            WHEN n_cntpty_nm_match = 1 THEN match_gcif_list[0]
            ELSE NULL
        END AS cntpty_gcif
    FROM txn_cntpty_level1
),

cross_ref AS (
    SELECT
        v_ucif_id,
        CAST(v_cust_cif_id AS INT) AS gcif
    FROM sg_eprd_tb_si.si553001_trt_cross_reference
    WHERE year = '${fcc_txn_end_year}'
      AND month = '${fcc_txn_end_month}'
      AND day = '${fcc_txn_end_day}'
),

party_local AS (
    SELECT
        v_ucif_id,
        v_industry_code,
        v_final_al
    FROM sg_eprd_tb_si.si553016_trt_party_local
    WHERE year = '${fcc_txn_end_year}'
      AND month = '${fcc_txn_end_month}'
      AND day = '${fcc_txn_end_day}'
),

trt_industry AS (
    SELECT
        v_industry_desc,
        v_industry_code
    FROM sg_eprd_tb_si.si553048_trt_industry
    WHERE year = '${fcc_txn_end_year}'
      AND month = '${fcc_txn_end_month}'
      AND day = '${fcc_txn_end_day}'
),

watchlist AS (
    SELECT DISTINCT
        v_ucif_id,
        v_info_source,
        v_resolution
    FROM sg_eprd_tb_si.si553022_trt_party_watchlist_match
    WHERE year = '${fcc_txn_end_year}'
      AND month = '${fcc_txn_end_month}'
      AND day = '${fcc_txn_end_day}'
      AND v_info_source IN ('MULE', 'MLEX')
      AND v_resolution = 'TH'
)

SELECT
    CAST(t2.cal_dt AS DATE)                                             AS cal_dt,
    CAST(t2.gcif AS STRING)                                             AS gcif,
    CAST(t2.ucif AS BIGINT)                                             AS ucif,
    CAST(t2.wrkf_id AS STRING)                                          AS wrkf_id,
    CAST(t2.acct_num AS STRING)                                         AS acct_num,
    CAST(t2.cntpty AS STRING)                                           AS cntpty,
    CAST(t2.yrly_cntpty_dr_amt AS DECIMAL(18,6))                        AS yrly_cntpty_dr_amt,
    CAST(t2.yrly_cntpty_dr_cnt AS INT)                                  AS yrly_cntpty_dr_cnt,
    CAST(t2.yrly_cntpty_cr_amt AS DECIMAL(18,6))                        AS yrly_cntpty_cr_amt,
    CAST(t2.yrly_cntpty_cr_cnt AS INT)                                  AS yrly_cntpty_cr_cnt,
    CAST(t2.n_cntpty_nm_match AS INT)                                   AS n_cntpty_nm_match,
    CAST(CASE WHEN t2.n_cntpty_nm_match = 1 THEN 1 ELSE 0 END AS TINYINT) AS cntpty_nm_match_ind,
    CAST(cross_ref.v_ucif_id AS STRING)                                 AS cntpty_ucif,
    CAST(t2.cntpty_gcif AS STRING)                                      AS cntpty_gcif,
    CAST(industry.v_industry_desc AS STRING)                            AS cntpty_idstry_desc,
    CAST(COALESCE(NULLIF(TRIM(party_local.v_final_al), ''), 'NA') AS STRING) AS cntpty_final_al,
    CAST(COALESCE(watchlist.v_info_source, 'NA') AS STRING)             AS cntpty_mule_mlex_info_source,
    CAST(COALESCE(watchlist.v_resolution, 'NA') AS STRING)              AS cntpty_mule_mlex_resolution,
    CAST(
        CASE
            WHEN (t2.yrly_cntpty_dr_cnt > 150 OR t2.yrly_cntpty_cr_cnt > 150)
             AND COALESCE(TRIM(party_local.v_final_al), '') != ''
                THEN 1
            WHEN t2.yrly_cntpty_cr_amt > 25000
             AND watchlist.v_info_source IN ('MULE', 'MLEX')
             AND watchlist.v_resolution = 'TH'
             AND COALESCE(TRIM(party_local.v_final_al), '') != ''
                THEN 1
            ELSE 0
        END AS TINYINT
    )                                                                   AS fl_2_suspc_cntpty
FROM txn_cntpty_level2 t2
LEFT JOIN cross_ref
    ON t2.cntpty_gcif = cross_ref.gcif
   AND t2.n_cntpty_nm_match = 1
LEFT JOIN party_local
    ON cross_ref.v_ucif_id = party_local.v_ucif_id
LEFT JOIN trt_industry industry
    ON party_local.v_industry_code = industry.v_industry_code
LEFT JOIN watchlist
    ON cross_ref.v_ucif_id = watchlist.v_ucif_id
;
