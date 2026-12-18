/*
================================================================================
FILE_NAME:                   02_ent_cust_acct_rel_dly_snap.sql
FOLDER:                      aar_entities/development/cte/base_data
ORIGINAL_DATAIKU_ZONES:      Base Tables; Experian + MDM Cust Acct info; BR6 (ADB)
REPLACES_FILES:              03a_dataiku_aar_cust_product_holding_info_review_entity.sql,
                             03b_dataiku_aar_cust_account_prod_mapping.sql,
                             04_dataiku_aar_cust_acct_info_review_entity.sql,
                             46_dataiku_aar_annual_adb_acctlevel.sql (fixes _copy_test bug)
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.CUST_ACCT_REL_DLY_SNAP
GRANULARITY:                 CUSTOMER_ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
  - my_eprd_td_hdp_transit.acct_mo_snap
  - my_eprd_td_hdp_transit.prod_mo_snap
  - my_eprd_td_hdp_transit.mo_acct_bal
================================================================================
*/

WITH cust_prfl AS (
    SELECT *
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
),

acct_prod AS (
    SELECT
        a.me_dt,
        a.acct_id,
        a.acct_num,
        a.prmry_cust_id,
        a.acct_sts,
        a.acct_clsd_ind,
        CAST(a.acct_clsd_dt AS DATE) AS acct_clsd_dt,
        CAST(a.acct_opnd_dt AS DATE) AS acct_opnd_dt,
        a.acct_type,
        a.acct_sub_type,
        a.prod_id,
        p.prod_cd,
        p.prod_desc,
        p.prod_level4_desc,
        p.prod_level5_desc
    FROM my_eprd_td_hdp_transit.acct_mo_snap a
    LEFT JOIN my_eprd_td_hdp_transit.prod_mo_snap p
        ON a.prod_id = p.prod_id
        AND p.me_dt = '${base_mo_table_refresh_dates}'
    WHERE a.me_dt = '${base_mo_table_refresh_dates}'
),

latest_bal AS (
    SELECT
        acct_id,
        me_dt                        AS bal_me_dt,
        bal_outst_globl_amt          AS bal_oust_amt
    FROM my_eprd_td_hdp_transit.mo_acct_bal
    WHERE record_deleted_flag = 0
      AND me_dt = '${base_mo_table_refresh_dates}'
),

annual_adb AS (
    SELECT
        c.ucif,
        a.acct_id,
        AVG(b.avg_bal_out_globl_amt) AS anl_adb,
        COUNT(*)                     AS n_months_adb_data
    FROM cust_prfl c
    INNER JOIN acct_prod a
        ON c.cust_id = CAST(a.prmry_cust_id AS STRING)
    INNER JOIN my_eprd_td_hdp_transit.mo_acct_bal b
        ON a.acct_id = b.acct_id
        AND b.record_deleted_flag = 0
        AND b.me_dt BETWEEN c.txn_strt_dt AND c.txn_end_dt
    WHERE b.me_dt BETWEEN '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
    GROUP BY c.ucif, a.acct_id
),

acct_categorized AS (
    SELECT
        c.cal_dt,
        a.me_dt,
        c.gcif,
        c.ucif,
        c.wrkf_id,
        c.cust_id,
        c.rview_prd,
        c.nm,
        c.v_prty_clas,
        c.active_ind,
        c.txn_strt_dt,
        c.txn_end_dt,
        c.p12m_strt_dt,
        c.p12m_end_dt,
        c.v_industr_cd,
        c.v_industry_desc,
        c.industry_type,
        c.v_final_al,
        c.v_legal_structure,
        c.v_org_size,
        c.incorp_dt,
        c.expiry_dt,
        c.update_dt,
        c.status,
        c.nature_of_business,
        c.financial_year_end,
        c.annual_sales_turnover,
        c.ast_src,
        c.ast_data_avail_ind,
        c.paidup_capital,
        c.paidup_cap_src,
        c.paidup_cap_avail_ind,
        c.n_directors,
        c.sole_director_name,
        c.sole_director_id_consolidated,
        c.shareholder_name,
        c.shareholder_id_consolidated,
        c.shareholder_shares_perc,
        c.experian_single_cp_ind,
        c.redw_single_cp_ind,
        c.single_cp_ind,
        a.acct_id,
        a.acct_num,
        a.acct_type,
        a.acct_sub_type,
        a.acct_sts,
        a.acct_clsd_ind,
        a.acct_clsd_dt,
        a.acct_opnd_dt,
        CAST(
            DATEDIFF(COALESCE(a.acct_clsd_dt, c.txn_end_dt), a.acct_opnd_dt) AS INT
        )                                           AS acct_age_days,
        a.prod_id,
        a.prod_cd,
        a.prod_desc,
        a.prod_level4_desc,
        a.prod_level5_desc,
        CAST(lb.bal_oust_amt AS DECIMAL(20,2))      AS bal_oust_amt,
        lb.bal_me_dt,
        CAST(adb.anl_adb AS DECIMAL(20,2))          AS anl_adb,
        adb.n_months_adb_data,
        CASE
            WHEN a.prod_level4_desc IN ('Savings', 'Current Account', 'OD')
                 AND COALESCE(a.acct_sub_type, '') <> 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT'
                THEN 'CASA'
            WHEN a.prod_level4_desc = 'Term Deposits'
                 AND (lb.bal_oust_amt = 0 OR lb.bal_oust_amt IS NULL)
                THEN NULL
            WHEN TRIM(a.prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards')
                 OR (a.prod_level4_desc = 'Term Deposits' AND lb.bal_oust_amt > 0)
                THEN 'Non CASA'
            WHEN a.acct_num IS NULL
                THEN 'No product holding'
            ELSE 'Other products'
        END                                         AS prod_hldng_type
    FROM cust_prfl c
    LEFT JOIN acct_prod a
        ON c.cust_id = CAST(a.prmry_cust_id AS STRING)
        AND (a.acct_clsd_dt IS NULL OR a.acct_clsd_dt > c.txn_strt_dt)
    LEFT JOIN latest_bal lb
        ON a.acct_id = lb.acct_id
    LEFT JOIN annual_adb adb
        ON c.ucif = adb.ucif
        AND a.acct_id = adb.acct_id
    WHERE a.prod_level4_desc <> 'Term Deposits'
       OR a.prod_level4_desc IS NULL
       OR (a.prod_level4_desc = 'Term Deposits' AND lb.bal_oust_amt > 0)
),

cust_product_holding AS (
    SELECT
        ucif,
        CONCAT_WS(' and ', SORT_ARRAY(COLLECT_SET(prod_hldng_type))) AS cust_prod_hldng
    FROM acct_categorized
    GROUP BY ucif
)

SELECT
    ac.*,
    cph.cust_prod_hldng,
    CAST(
        CASE
            WHEN ac.prod_hldng_type = 'CASA'
                 AND MONTHS_BETWEEN(ac.txn_end_dt, ac.acct_opnd_dt) >= 24 THEN 1
            ELSE 0
        END AS TINYINT
    ) AS acct_24m_elig_ind
FROM acct_categorized ac
LEFT JOIN cust_product_holding cph
    ON ac.ucif = cph.ucif
;
