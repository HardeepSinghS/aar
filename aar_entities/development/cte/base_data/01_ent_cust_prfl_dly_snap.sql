/*
================================================================================
FILE_NAME:                   01_ent_cust_prfl_dly_snap.sql
FOLDER:                      aar_entities/development/cte/base_data
ORIGINAL_DATAIKU_ZONES:      Experian - PROD TEST; Experian + MDM Cust Acct info
REPLACES_FILES:              02_dataiku_aar_experian_info.sql,
                             03_dataiku_aar_mdm_cust_info_review_entity.sql,
                             53_dataiku_aar_single_cp_info.sql (dead duplicate)
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.CUST_PRFL_DLY_SNAP
GRANULARITY:                 CUSTOMER (UCIF / GCIF / WRKF_ID)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
INPUT_TABLES:
  - my_eprd_hdp_tb_utl.business_date_control
  - my_eprd_tb_si.si943002_cddc_aar_case_gcif
  - my_eprd_tb_si.si943006_cddc_info_company
  - my_eprd_tb_si.si943007_cddc_officer_company
  - my_eprd_tb_si.si943008_cddc_shareholder_company
  - my_eprd_tb_si.si943009_cddc_financial_company
  - my_eprd_tb_si.si943010_cddc_info_business
  - my_eprd_tb_si.si943013_ref_cddc_industry_type
  - sg_eprd_tb_si.si553001_trt_cross_reference
  - sg_eprd_tb_si.si553004_trt_party_corp_profile
  - sg_eprd_tb_si.si553013_trt_party_financials
  - sg_eprd_tb_si.si553014_trt_party_global
  - sg_eprd_tb_si.si553016_trt_party_local
  - sg_eprd_tb_si.si553017_trt_party_party_relationship
  - sg_eprd_tb_si.si553048_trt_industry
  - my_eprd_td_hdp_transit.cust_mo_snap
================================================================================
*/

WITH business_dt AS (
    SELECT MAX(business_date) AS cal_dt
    FROM my_eprd_hdp_tb_utl.business_date_control
),

review_cases AS (
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0')            AS ucif_str,
        CAST(v_ucif_id AS BIGINT)                           AS ucif,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0')         AS gcif,
        v_party_class                                       AS v_prty_clas,
        workflow_id                                         AS wrkf_id,
        v_workflow_type                                     AS v_wrkf_type,
        CAST(workflow_create_dt AS DATE)                    AS wrkf_crt_dt,
        CAST(tran_start_dt AS DATE)                         AS txn_strt_dt,
        CAST(tran_end_dt AS DATE)                           AS txn_end_dt,
        DATE_SUB(CAST(tran_start_dt AS DATE), 1)            AS p12m_end_dt,
        ADD_MONTHS(CAST(tran_start_dt AS DATE), -12)        AS p12m_strt_dt,
        CONCAT_WS(' - ', CAST(tran_start_dt AS STRING), CAST(tran_end_dt AS STRING)) AS rview_prd
    FROM my_eprd_tb_si.si943002_cddc_aar_case_gcif
    WHERE UPPER(TRIM(v_party_class)) = 'O'
),

experian_entity_base AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        date_incorporated                        AS incorp_dt,
        CAST(NULL AS DATE)                       AS expiry_dt,
        update_date                              AS update_dt,
        status,
        nature_of_business
    FROM my_eprd_tb_si.si943006_cddc_info_company

    UNION ALL

    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        registration_date                        AS incorp_dt,
        expiry_date                              AS expiry_dt,
        update_date                              AS update_dt,
        status,
        nature_of_business
    FROM my_eprd_tb_si.si943010_cddc_info_business
),

experian_directors AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0')                                       AS ucif_str,
        COUNT(*)                                                                       AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END                              AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(COALESCE(officer_nric, officer_old_ic)) END    AS sole_director_id_consolidated
    FROM my_eprd_tb_si.si943007_cddc_officer_company
    WHERE UPPER(TRIM(officer_position)) = 'DIRECTOR'
    GROUP BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
),

experian_shareholders AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0')        AS ucif_str,
        shareholder_name                                AS director_shareholder_name,
        COALESCE(shareholder_nric, shareholder_old_ic)  AS director_shareholder_id_consolidated,
        perc_of_shares                                  AS director_shareholder_perc_of_shares
    FROM my_eprd_tb_si.si943008_cddc_shareholder_company
),

experian_latest_financials AS (
    SELECT
        ucif_str,
        financial_year_end,
        revenue,
        paidup_capital
    FROM (
        SELECT
            LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
            financial_year_end,
            revenue,
            paidup_capital,
            ROW_NUMBER() OVER (
                PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
                ORDER BY financial_year_end DESC
            ) AS rnk
        FROM my_eprd_tb_si.si943009_cddc_financial_company
        WHERE financial_year_end IS NOT NULL
    ) fin
    WHERE rnk = 1
),

experian_info AS (
    SELECT
        b.ucif_str,
        b.incorp_dt,
        b.expiry_dt,
        b.update_dt,
        b.status,
        b.nature_of_business,
        d.n_directors,
        d.sole_director_name,
        d.sole_director_id_consolidated,
        s.director_shareholder_name,
        s.director_shareholder_id_consolidated,
        s.director_shareholder_perc_of_shares,
        f.financial_year_end,
        f.revenue,
        f.paidup_capital,
        CAST(CASE WHEN s.director_shareholder_perc_of_shares = 100 THEN 1 ELSE 0 END AS TINYINT) AS experian_single_cp_ind
    FROM experian_entity_base b
    LEFT JOIN experian_directors d
        ON b.ucif_str = d.ucif_str
    LEFT JOIN experian_shareholders s
        ON d.ucif_str = s.ucif_str
        AND d.sole_director_id_consolidated = s.director_shareholder_id_consolidated
    LEFT JOIN experian_latest_financials f
        ON b.ucif_str = f.ucif_str
),

trt_cross_ref AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0')      AS ucif_str,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0')   AS gcif
    FROM sg_eprd_tb_si.si553001_trt_cross_reference
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

cust_snap AS (
    SELECT
        LPAD(CAST(gcif AS STRING), 9, '0') AS gcif,
        cust_id,
        active_ind
    FROM my_eprd_td_hdp_transit.cust_mo_snap
    WHERE me_dt = '${base_mo_table_refresh_dates}'
),

trt_party_local AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        v_industry_code,
        v_final_al
    FROM sg_eprd_tb_si.si553016_trt_party_local
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

trt_party_global AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        v_regd_party_name                        AS nm,
        CAST(d_incorporation_date AS DATE)       AS d_incorporation_date,
        v_legal_structure
    FROM sg_eprd_tb_si.si553014_trt_party_global
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

trt_industry AS (
    SELECT
        v_industry_code,
        v_industry_desc
    FROM sg_eprd_tb_si.si553048_trt_industry
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

trt_corp_profile AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        v_org_size
    FROM sg_eprd_tb_si.si553004_trt_party_corp_profile
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

trt_financials AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        n_annual_sales_turnover,
        n_paid_up_capital
    FROM sg_eprd_tb_si.si553013_trt_party_financials
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

redw_rel_base AS (
    SELECT
        LPAD(CAST(v_prim_pty_ucif_id AS STRING), 16, '0') AS ucif_str,
        v_sec_pty_ucif_id,
        v_relation_type_cd
    FROM sg_eprd_tb_si.si553017_trt_party_party_relationship
    WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}'
),

redw_directors AS (
    SELECT
        ucif_str,
        COUNT(DISTINCT v_sec_pty_ucif_id) AS redw_n_directors,
        CASE WHEN COUNT(DISTINCT v_sec_pty_ucif_id) = 1 THEN MAX(v_sec_pty_ucif_id) END AS sole_director_ucif_id
    FROM redw_rel_base
    WHERE v_relation_type_cd = 'EXDR'
    GROUP BY ucif_str
),

redw_positions AS (
    SELECT
        ucif_str,
        v_sec_pty_ucif_id,
        COLLECT_SET(v_relation_type_cd) AS all_positions
    FROM redw_rel_base
    GROUP BY ucif_str, v_sec_pty_ucif_id
),

redw_single_cp AS (
    SELECT
        d.ucif_str,
        d.redw_n_directors,
        CAST(
            CASE
                WHEN SORT_ARRAY(p.all_positions) = ARRAY('AUSG', 'EXDR', 'UBOS') THEN 1
                ELSE 0
            END AS TINYINT
        ) AS redw_single_cp_ind
    FROM redw_directors d
    LEFT JOIN redw_positions p
        ON d.ucif_str = p.ucif_str
        AND d.sole_director_ucif_id = p.v_sec_pty_ucif_id
)

SELECT
    bd.cal_dt                                                                   AS cal_dt,
    rc.rview_prd                                                                AS rview_prd,
    COALESCE(rc.gcif, xr.gcif)                                                  AS gcif,
    rc.ucif                                                                     AS ucif,
    cs.cust_id                                                                  AS cust_id,
    pg.nm                                                                       AS nm,
    rc.v_prty_clas                                                              AS v_prty_clas,
    rc.wrkf_id                                                                  AS wrkf_id,
    rc.v_wrkf_type                                                              AS v_wrkf_type,
    rc.wrkf_crt_dt                                                              AS wrkf_crt_dt,
    rc.txn_strt_dt                                                              AS txn_strt_dt,
    rc.txn_end_dt                                                               AS txn_end_dt,
    rc.p12m_strt_dt                                                             AS p12m_strt_dt,
    rc.p12m_end_dt                                                              AS p12m_end_dt,
    cs.active_ind                                                               AS active_ind,
    pl.v_industry_code                                                          AS v_industr_cd,
    ind.v_industry_desc                                                         AS v_industry_desc,
    imap.industry_type                                                          AS industry_type,
    pl.v_final_al                                                               AS v_final_al,
    pg.v_legal_structure                                                        AS v_legal_structure,
    cp.v_org_size                                                               AS v_org_size,
    COALESCE(ex.incorp_dt, pg.d_incorporation_date)                             AS incorp_dt,
    ex.expiry_dt                                                                AS expiry_dt,
    ex.update_dt                                                                AS update_dt,
    ex.status                                                                   AS status,
    ex.nature_of_business                                                       AS nature_of_business,
    ex.financial_year_end                                                       AS financial_year_end,
    CAST(COALESCE(ex.revenue, fn.n_annual_sales_turnover) AS DECIMAL(20,2))     AS annual_sales_turnover,
    CASE
        WHEN ex.revenue IS NOT NULL THEN 'EXPERIAN'
        WHEN fn.n_annual_sales_turnover IS NOT NULL THEN 'MDM'
        ELSE NULL
    END                                                                         AS ast_src,
    CAST(CASE WHEN ex.revenue >= 1 OR fn.n_annual_sales_turnover >= 1 THEN 1 ELSE 0 END AS TINYINT) AS ast_data_avail_ind,
    CAST(COALESCE(ex.paidup_capital, fn.n_paid_up_capital) AS DECIMAL(20,2))    AS paidup_capital,
    CASE
        WHEN ex.paidup_capital IS NOT NULL THEN 'EXPERIAN'
        WHEN fn.n_paid_up_capital IS NOT NULL THEN 'MDM'
        ELSE NULL
    END                                                                         AS paidup_cap_src,
    CAST(CASE WHEN ex.paidup_capital >= 1 OR fn.n_paid_up_capital >= 1 THEN 1 ELSE 0 END AS TINYINT) AS paidup_cap_avail_ind,
    CAST(COALESCE(ex.n_directors, rcp.redw_n_directors) AS INT)                 AS n_directors,
    ex.sole_director_name                                                       AS sole_director_name,
    ex.sole_director_id_consolidated                                            AS sole_director_id_consolidated,
    ex.director_shareholder_name                                                AS shareholder_name,
    ex.director_shareholder_id_consolidated                                     AS shareholder_id_consolidated,
    ex.director_shareholder_perc_of_shares                                      AS shareholder_shares_perc,
    COALESCE(ex.experian_single_cp_ind, CAST(0 AS TINYINT))                     AS experian_single_cp_ind,
    COALESCE(rcp.redw_single_cp_ind, CAST(0 AS TINYINT))                        AS redw_single_cp_ind,
    CAST(
        CASE
            WHEN COALESCE(ex.experian_single_cp_ind, 0) = 1
              OR COALESCE(rcp.redw_single_cp_ind, 0) = 1 THEN 1
            ELSE 0
        END AS TINYINT
    )                                                                           AS single_cp_ind
FROM review_cases rc
CROSS JOIN business_dt bd
LEFT JOIN experian_info ex
    ON rc.ucif_str = ex.ucif_str
LEFT JOIN trt_cross_ref xr
    ON rc.ucif_str = xr.ucif_str
LEFT JOIN cust_snap cs
    ON COALESCE(rc.gcif, xr.gcif) = cs.gcif
LEFT JOIN trt_party_local pl
    ON rc.ucif_str = pl.ucif_str
LEFT JOIN trt_party_global pg
    ON rc.ucif_str = pg.ucif_str
LEFT JOIN trt_industry ind
    ON pl.v_industry_code = ind.v_industry_code
LEFT JOIN my_eprd_tb_si.si943013_ref_cddc_industry_type imap
    ON pl.v_industry_code = imap.v_industry_code
LEFT JOIN trt_corp_profile cp
    ON rc.ucif_str = cp.ucif_str
LEFT JOIN trt_financials fn
    ON rc.ucif_str = fn.ucif_str
LEFT JOIN redw_single_cp rcp
    ON rc.ucif_str = rcp.ucif_str
;
