/*
================================================================================
FILE_NAME:                   02_ent_br2_suspc_cntpty.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 2 - Suspicious Counterparty
REPLACES_FILES:              32_dataiku_aar_mdm_cust_info_counterparty_1.sql,
                             33_dataiku_aar_filtered_counterparty_txn_acctlevel.sql,
                             34_dataiku_aar_filtered_counterparty_txn_custlevel.sql,
                             35_dataiku_aar_counterparty_txn_acctlevel_match.sql,
                             36_dataiku_aar_counterparty_txn_custlevel_match.sql,
                             37_dataiku_aar__counterparty_acctlevel_writeup.sql,
                             38_dataiku_aar_suspicious_counterparty_ind_acctlevel.sql,
                             39_dataiku_aar_counterparty_custlevel_writeup.sql,
                             40_dataiku_aar_suspicious_counterparty_ind_custlevel.sql (dead)
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM / FL_11_SUSPC_CNTPTY
GRANULARITY:                 ACCOUNT and CUSTOMER (distinguished by GRNLT column)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_td_hdp_transit.cust_mo_snap
  - sg_eprd_tb_si.si553001_trt_cross_reference
  - sg_eprd_tb_si.si553016_trt_party_local
  - sg_eprd_tb_si.si553048_trt_industry
  - sg_eprd_tb_si.si553022_trt_party_watchlist_match
================================================================================
*/

WITH mdm_cntpty_ref AS (
    SELECT
        LPAD(CAST(c.gcif AS STRING), 9, '0')                                       AS cntpty_gcif,
        LPAD(CAST(xr.v_ucif_id AS STRING), 16, '0')                                AS cntpty_ucif,
        c.cust_nm,
        SUBSTR(TRIM(UPPER(REGEXP_REPLACE(c.cust_nm, '[^a-zA-Z0-9 ]', ''))), 1, 19) AS cust_nm_cleaned,
        ind.v_industry_desc                                                        AS cntpty_industry_desc,
        pl.v_final_al                                                              AS cntpty_v_final_al
    FROM my_eprd_td_hdp_transit.cust_mo_snap c
    LEFT JOIN sg_eprd_tb_si.si553001_trt_cross_reference xr
        ON LPAD(CAST(c.gcif AS STRING), 9, '0') = LPAD(CAST(xr.v_cust_cif_id AS STRING), 9, '0')
        AND concat_ws('-', xr.year, xr.month, xr.day) = '${trt_party_table_day_key}'
    LEFT JOIN sg_eprd_tb_si.si553016_trt_party_local pl
        ON LPAD(CAST(xr.v_ucif_id AS STRING), 16, '0') = LPAD(CAST(pl.v_ucif_id AS STRING), 16, '0')
        AND concat_ws('-', pl.year, pl.month, pl.day) = '${trt_party_table_day_key}'
    LEFT JOIN sg_eprd_tb_si.si553048_trt_industry ind
        ON pl.v_industry_code = ind.v_industry_code
        AND concat_ws('-', ind.year, ind.month, ind.day) = '${trt_party_table_day_key}'
    WHERE c.me_dt = '${base_mo_table_refresh_dates}'
),

watchlist_mule AS (
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS cntpty_ucif,
        v_info_source,
        v_resolution
    FROM sg_eprd_tb_si.si553022_trt_party_watchlist_match
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
      AND v_info_source IN ('MULE', 'MLEX')
      AND v_resolution = 'TH'
),

clean_txns AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        TRIM(UPPER(REGEXP_REPLACE(cntpty, '[^a-zA-Z0-9 ]', ''))) AS cntpty_nm_cleaned,
        dr_cr_ind,
        txn_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
      AND cntpty IS NOT NULL
      AND LENGTH(TRIM(UPPER(REGEXP_REPLACE(cntpty, '[^a-zA-Z0-9 ]', '')))) > 1
),

-- Unified aggregation at both ACCOUNT and CUSTOMER granularity
cntpty_agg AS (
    SELECT
        cal_dt,
        'ACCOUNT' AS grnlt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        cntpty_nm_cleaned,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)       AS tot_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)       AS tot_dr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) AS tot_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END) AS tot_dr_amt
    FROM clean_txns
    GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num, cntpty_nm_cleaned
    HAVING SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) > 150
        OR SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) > 150
        OR SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) > 25000

    UNION ALL

    SELECT
        cal_dt,
        'CUSTOMER' AS grnlt,
        gcif,
        ucif,
        wrkf_id,
        CAST(NULL AS STRING) AS acct_num,
        cntpty_nm_cleaned,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)       AS tot_cr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)       AS tot_dr_cnt,
        SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) AS tot_cr_amt,
        SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END) AS tot_dr_amt
    FROM clean_txns
    GROUP BY cal_dt, gcif, ucif, wrkf_id, cntpty_nm_cleaned
    HAVING SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) > 150
        OR SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) > 150
        OR SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) > 25000
),

-- Unique counterparty GCIF match (n_match_counterparty_gcif = 1)
unique_name_ref AS (
    SELECT
        cust_nm_cleaned,
        MIN(cntpty_gcif) AS matched_cntpty_gcif
    FROM mdm_cntpty_ref
    GROUP BY cust_nm_cleaned
    HAVING COUNT(DISTINCT cntpty_gcif) = 1
),

matched_suspc AS (
    SELECT
        a.cal_dt,
        a.grnlt,
        a.gcif,
        a.ucif,
        a.wrkf_id,
        a.acct_num,
        a.cntpty_nm_cleaned,
        u.matched_cntpty_gcif,
        m.cntpty_ucif,
        m.cntpty_industry_desc,
        m.cntpty_v_final_al,
        w.v_info_source                                            AS cntpty_v_info_source,
        w.v_resolution                                             AS cntpty_v_resolution,
        a.tot_cr_cnt,
        a.tot_dr_cnt,
        a.tot_cr_amt,
        a.tot_dr_amt,
        ROW_NUMBER() OVER (
            PARTITION BY a.grnlt, a.gcif, COALESCE(a.acct_num, 'CUST')
            ORDER BY a.tot_cr_amt DESC
        )                                                          AS cr_amt_rnk
    FROM cntpty_agg a
    INNER JOIN unique_name_ref u
        ON a.cntpty_nm_cleaned = u.cust_nm_cleaned
    INNER JOIN mdm_cntpty_ref m
        ON u.matched_cntpty_gcif = m.cntpty_gcif
    LEFT JOIN watchlist_mule w
        ON m.cntpty_ucif = w.cntpty_ucif
    WHERE m.cntpty_v_final_al IS NOT NULL
      AND TRIM(m.cntpty_v_final_al) <> ''
      AND (
          (a.tot_cr_amt > 25000 AND w.v_info_source IN ('MULE', 'MLEX') AND w.v_resolution = 'TH')
          OR a.tot_cr_cnt > 150
          OR a.tot_dr_cnt > 150
      )
)

SELECT
    cal_dt,
    grnlt,
    gcif,
    ucif,
    wrkf_id,
    acct_num,
    COUNT(DISTINCT matched_cntpty_gcif)                                                      AS tot_suspc_cntpty,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN cntpty_nm_cleaned END)                      AS top10_cntpty_nm_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN FORMAT_NUMBER(tot_dr_cnt, 0) END)           AS top10_dr_cnt_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN FORMAT_NUMBER(tot_dr_amt, 0) END)           AS top10_dr_amt_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN FORMAT_NUMBER(tot_cr_cnt, 0) END)           AS top10_cr_cnt_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN FORMAT_NUMBER(tot_cr_amt, 0) END)           AS top10_cr_amt_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN COALESCE(cntpty_v_final_al, 'NA') END)      AS top10_v_final_al_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN COALESCE(cntpty_v_info_source, 'NA') END)   AS top10_v_info_src_list,
    COLLECT_LIST(CASE WHEN cr_amt_rnk <= 10 THEN COALESCE(cntpty_v_resolution, 'NA') END)    AS top10_v_rsltn_list,
    COLLECT_LIST(COALESCE(cntpty_industry_desc, 'NA'))                                       AS cntpty_industry_desc_list,
    CAST(1 AS TINYINT)                                                                       AS fl_br2_suspc_cntpty
FROM matched_suspc
GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num
;
