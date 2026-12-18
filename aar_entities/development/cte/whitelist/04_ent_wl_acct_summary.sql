/*
================================================================================
FILE_NAME:                   04_ent_wl_acct_summary.sql
FOLDER:                      aar_entities/development/cte/whitelist
ORIGINAL_DATAIKU_ZONES:      Comment (Whitelist account-level consolidation)
REPLACES_FILES:              85_dataiku_aar_whitelist_acctlevel_comment.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (Whitelist section)
GRANULARITY:                 CUSTOMER_ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_WL_ACCT_SUMMARY
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_WL1_BANK_INIT_ACCT
  - my_eprd_tb_fcc_cdd.ENT_WL2_MIN_ACTV_ACCT
  - my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
================================================================================
*/

WITH acct_base AS (
    SELECT *
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
),

wl_joined AS (
    SELECT
        a.cal_dt,
        a.gcif,
        a.ucif,
        a.wrkf_id,
        a.cust_id,
        a.rview_prd,
        a.active_ind,
        a.txn_strt_dt,
        a.txn_end_dt,
        a.p12m_strt_dt,
        a.p12m_end_dt,
        a.cust_prod_hldng,
        a.acct_clsd_dt,
        a.acct_opnd_dt,
        a.nm,
        a.v_legal_structure,
        a.v_industry_desc,
        a.acct_num,
        a.acct_sts,
        a.acct_type,
        a.acct_sub_type,
        a.prod_desc,
        a.prod_hldng_type,
        a.annual_sales_turnover,
        a.paidup_capital,
        a.incorp_dt,
        COALESCE(w1.fl_wl1_bnk_init_only, CAST(0 AS TINYINT)) AS fl_wl1_bnk_init_only,
        COALESCE(w1.acct_no_txn_ind, CAST(0 AS TINYINT))      AS acct_no_txn_ind,
        COALESCE(w2.fl_wl2_min_actv, CAST(0 AS TINYINT))      AS fl_wl2_min_actv,
        COALESCE(w3.fl_wl3_cnsty, CAST(0 AS TINYINT))         AS fl_wl3_cnsty,
        CASE
            WHEN w1.fl_wl1_bnk_init_only = 1 AND w1.acct_no_txn_ind = 0
                THEN '[Low-Risk Behavior] Account shows only bank-initiated activities, with no external transactional activity.'
            ELSE NULL
        END AS bank_init_only_comt,
        CASE
            WHEN w2.fl_wl2_min_actv = 1 AND COALESCE(w1.acct_no_txn_ind, 0) = 0
                THEN '[Low-Risk Behavior] Account maintains very low activity, with both deposits and withdrawals below RM1,000 per month.'
            ELSE NULL
        END AS min_actv_comt,
        CASE
            WHEN a.prod_hldng_type = 'CASA' AND (w1.fl_wl1_bnk_init_only IS NULL OR w1.acct_no_txn_ind = 1)
                THEN '[Low-Risk Behavior] Account has no transactions.'
            ELSE NULL
        END AS no_txn_comt,
        CASE
            WHEN w3.fl_wl3_cnsty = 1
                THEN '[Low-Risk Behavior] Domestic and non-domestic transaction patterns remain consistent with past analysis and are assessed as normal.'
            ELSE NULL
        END AS cnsty_comt
    FROM acct_base a
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL1_BANK_INIT_ACCT w1
        ON a.acct_num = w1.acct_num
        AND w1.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL2_MIN_ACTV_ACCT w2
        ON a.acct_num = w2.acct_num
        AND w2.cal_dt = '${business_date_key}'
    LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT w3
        ON a.acct_num = w3.acct_num
        AND w3.cal_dt = '${business_date_key}'
)

SELECT
    wl_joined.*,
    CAST(
        CASE
            WHEN prod_hldng_type = 'CASA'
             AND (bank_init_only_comt IS NOT NULL OR min_actv_comt IS NOT NULL OR no_txn_comt IS NOT NULL OR cnsty_comt IS NOT NULL)
            THEN 1 ELSE 0
        END AS TINYINT
    ) AS acct_whitelst_ind,
    CASE
        WHEN prod_hldng_type = 'CASA'
         AND (bank_init_only_comt IS NOT NULL OR min_actv_comt IS NOT NULL OR no_txn_comt IS NOT NULL OR cnsty_comt IS NOT NULL)
            THEN CONCAT(prod_hldng_type, ': Whitelisted')
        ELSE CONCAT(prod_hldng_type, ': Not Whitelisted')
    END AS whitelst_cncld,
    CONCAT_WS(
        '\n',
        bank_init_only_comt,
        min_actv_comt,
        no_txn_comt,
        cnsty_comt
    ) AS fnl_whitelst_comt
FROM wl_joined
;
