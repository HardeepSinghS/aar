/*
================================================================================
FILE_NAME:         01_ent_cust_prfl_dly_snap.sql
FOLDER:            aar_entities/production/cte
DAG_LEVEL:         0 (Base Customer Profile)
SOURCE_RECIPES:    03_EXPERIAN_INFO_PROD/01_compute_EXPERIAN_INFO_PROD_TEST.sql
                   08_CUST_PRFL_DLY_SNAP/01_compute_CUST_PRFL_DLY_SNAP.sql
MAPPING_STANDARD:  AAR_ENTITIES_MAPPING_V4.md (Table #1, 28 columns)
TARGET_TABLE:      my_eprd_tb_fcc_cdd.ent_cust_prfl_dly_snap
PRIMARY_KEY:       (cal_dt, gcif, ucif, wrkf_id)
NOTES:
  - Inlines multi-partition EXPERIAN_INFO_PROD_TEST as CTEs (B1 logic kept as-is).
  - UCIF cast to BIGINT with fallback to manual_gcif.v_ucif_id (B2.1).
  - Reads production si943002_cddc_aar_case_gcif & cust_mo_snap (B2.3).
  - Standardizes all sg_eprd_vr_si references to sg_eprd_tb_si (Decision 4).
================================================================================
*/

WITH manual_gcif AS (
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0')    AS ucif_str,
        v_ucif_id                                   AS v_ucif_id_raw,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS gcif,
        v_party_class,
        workflow_id,
        v_workflow_type,
        workflow_create_dt,
        tran_start_dt,
        tran_end_dt
    FROM my_eprd_tb_si.si943002_cddc_aar_case_gcif
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND UPPER(TRIM(v_party_class)) = 'O'
),

party_global AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        v_regd_party_name                        AS name,
        v_legal_structure,
        d_incorporation_date
    FROM sg_eprd_tb_si.si553014_trt_party_global
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
),

party_local AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id_pad,
        v_ucif_id,
        d_last_review_date,
        v_industry_code,
        v_final_al
    FROM sg_eprd_tb_si.si553016_trt_party_local
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
),

cust_latest AS (
    SELECT
        cust_id,
        gcif
    FROM (
        SELECT
            cust_id,
            LPAD(CAST(gcif AS STRING), 9, '0') AS gcif,
            ROW_NUMBER() OVER (
                PARTITION BY LPAD(CAST(gcif AS STRING), 9, '0')
                ORDER BY me_dt DESC
            ) AS rn
        FROM my_eprd_td_hdp_transit.cust_mo_snap
        WHERE me_dt <= TO_DATE('${pipeline_run_dt}')
    ) t
    WHERE rn = 1
),

trt_industry AS (
    SELECT
        v_industry_desc,
        v_industry_code
    FROM sg_eprd_tb_si.si553048_trt_industry
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
),

industry_type_latest AS (
    SELECT
        MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
    FROM my_eprd_tb_si.si943013_ref_cddc_industry_type
),

industry_type AS (
    SELECT
        ind_type.v_industry_code,
        ind_type.industry_type
    FROM my_eprd_tb_si.si943013_ref_cddc_industry_type ind_type
    INNER JOIN industry_type_latest latest
        ON ind_type.year = SUBSTR(latest.max_partition, 1, 4)
       AND LPAD(ind_type.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
       AND LPAD(ind_type.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
),

corp_profile AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        v_org_size
    FROM sg_eprd_tb_si.si553004_trt_party_corp_profile
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
),

trt_financials AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        n_annual_sales_turnover,
        n_paid_up_capital
    FROM sg_eprd_tb_si.si553013_trt_party_financials
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
),

party_rel_directors AS (
    SELECT
        v_prim_pty_ucif_id,
        COUNT(*) AS n_directors,
        CASE
            WHEN COUNT(*) = 1 THEN MAX(v_sec_pty_ucif_id)
            ELSE NULL
        END AS sole_director_ucif_id
    FROM sg_eprd_tb_si.si553017_trt_party_party_relationship
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
      AND v_relation_type_cd = 'EXDR'
    GROUP BY v_prim_pty_ucif_id
),

party_rel_positions AS (
    SELECT
        v_prim_pty_ucif_id,
        v_sec_pty_ucif_id,
        COLLECT_LIST(v_relation_type_cd) AS all_positions
    FROM sg_eprd_tb_si.si553017_trt_party_party_relationship
    WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
      AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
      AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
    GROUP BY v_prim_pty_ucif_id, v_sec_pty_ucif_id
),

party_relationship AS (
    SELECT
        LPAD(CAST(a.v_prim_pty_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        a.n_directors,
        a.sole_director_ucif_id,
        b.all_positions AS sole_director_positions,
        CASE
            WHEN SORT_ARRAY(b.all_positions) = ARRAY('AUSG', 'EXDR', 'UBOS')
                THEN 1
            ELSE 0
        END AS redw_single_cp_ind
    FROM party_rel_directors a
    LEFT JOIN party_rel_positions b
        ON a.v_prim_pty_ucif_id = b.v_prim_pty_ucif_id
       AND a.sole_director_ucif_id = b.v_sec_pty_ucif_id
),

-- ============================================================================
-- Inlined EXPERIAN_INFO_PROD_TEST CTEs (B1: multi-partition logic kept as-is)
-- ============================================================================
ssm_company_info AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        date_incorporated                        AS incorp_dt,
        CAST(NULL AS DATE)                       AS expiry_dt,
        update_date                              AS update_dt,
        status,
        nature_of_business
    FROM (
        SELECT
            v_ucif_id,
            date_incorporated,
            update_date,
            status,
            nature_of_business,
            ROW_NUMBER() OVER (
                PARTITION BY v_ucif_id
                ORDER BY year DESC, month DESC, day DESC
            ) AS rnk
        FROM my_eprd_tb_si.si943006_cddc_info_company
    ) company_info
    WHERE rnk = 1
),

ssm_business_info AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        registration_date                        AS incorp_dt,
        expiry_date                              AS expiry_dt,
        update_date                              AS update_dt,
        status,
        nature_of_business
    FROM (
        SELECT
            v_ucif_id,
            registration_date,
            expiry_date,
            update_date,
            status,
            nature_of_business,
            ROW_NUMBER() OVER (
                PARTITION BY v_ucif_id
                ORDER BY year DESC, month DESC, day DESC
            ) AS rnk
        FROM my_eprd_tb_si.si943010_cddc_info_business
    ) business_info
    WHERE rnk = 1
),

combined_ssm_info AS (
    SELECT * FROM ssm_company_info
    UNION ALL
    SELECT * FROM ssm_business_info
),

ssm_director_info AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        COUNT(*)                                 AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_id) END   AS sole_director_id
    FROM (
        SELECT
            v_ucif_id,
            officer_name,
            COALESCE(NULLIF(TRIM(officer_nric), ''), officer_old_ic) AS officer_id,
            ROW_NUMBER() OVER (
                PARTITION BY v_ucif_id, COALESCE(NULLIF(TRIM(officer_nric), ''), officer_old_ic)
                ORDER BY year DESC, month DESC, day DESC
            ) AS rnk
        FROM my_eprd_tb_si.si943007_cddc_officer_company
        WHERE officer_position = 'DIRECTOR'
    ) b1
    WHERE rnk = 1
    GROUP BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
),

ssm_shareholder_info AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        director_shareholder_name,
        shareholder_id,
        shareholder_shares_perc
    FROM (
        SELECT
            v_ucif_id,
            shareholder_name AS director_shareholder_name,
            COALESCE(shareholder_nric, shareholder_old_ic) AS shareholder_id,
            perc_of_shares AS shareholder_shares_perc,
            ROW_NUMBER() OVER (
                PARTITION BY v_ucif_id, COALESCE(NULLIF(TRIM(shareholder_nric), ''), shareholder_old_ic)
                ORDER BY year DESC, month DESC, day DESC
            ) AS rnk
        FROM my_eprd_tb_si.si943008_cddc_shareholder_company
    ) c1
    WHERE rnk = 1
),

ssm_financial_info AS (
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
        financial_year_end,
        revenue,
        paidup_capital
    FROM (
        SELECT
            v_ucif_id,
            financial_year_end,
            revenue,
            paidup_capital,
            ROW_NUMBER() OVER (
                PARTITION BY v_ucif_id
                ORDER BY financial_year_end, year DESC, month DESC, day DESC
            ) AS rnk
        FROM my_eprd_tb_si.si943009_cddc_financial_company
        WHERE financial_year_end IS NOT NULL
    ) d1
    WHERE rnk = 1
),

ssm_info AS (
    SELECT
        base_table.ucif_str,
        base_table.incorp_dt,
        base_table.expiry_dt,
        base_table.update_dt,
        base_table.status,
        base_table.nature_of_business,
        b.n_directors,
        b.sole_director_id,
        c.shareholder_id,
        c.shareholder_shares_perc,
        d.financial_year_end,
        d.revenue,
        d.paidup_capital,
        CASE WHEN c.shareholder_shares_perc = 100 THEN 1 ELSE 0 END AS single_cp_ind
    FROM combined_ssm_info base_table
    LEFT JOIN ssm_director_info b
        ON base_table.ucif_str = b.ucif_str
    LEFT JOIN ssm_shareholder_info c
        ON b.ucif_str = c.ucif_str
       AND b.sole_director_id = c.shareholder_id
    LEFT JOIN ssm_financial_info d
        ON base_table.ucif_str = d.ucif_str
)

SELECT
    TO_DATE('${pipeline_run_dt}')                                                   AS cal_dt,
    CAST(manual_gcif.tran_start_dt AS DATE)                                         AS txn_strt_dt,
    CAST(manual_gcif.tran_end_dt AS DATE)                                           AS txn_end_dt,
    CAST(CONCAT_WS(' - ', CAST(manual_gcif.tran_start_dt AS STRING), CAST(manual_gcif.tran_end_dt AS STRING)) AS STRING) AS rview_prd,
    CAST(manual_gcif.gcif AS STRING)                                                AS gcif,
    CAST(COALESCE(party_local.v_ucif_id, manual_gcif.v_ucif_id_raw) AS BIGINT)      AS ucif,
    CAST(cust.cust_id AS STRING)                                                    AS cust_id,
    CAST(party_global.name AS STRING)                                               AS nm,
    CAST(manual_gcif.v_party_class AS STRING)                                       AS prty_clas,
    CAST(manual_gcif.workflow_id AS STRING)                                         AS wrkf_id,
    CAST(manual_gcif.v_workflow_type AS STRING)                                     AS wrkf_type,
    CAST(manual_gcif.workflow_create_dt AS DATE)                                    AS wrkf_crt_dt,
    CAST(party_local.v_industry_code AS STRING)                                     AS idstry_cd,
    CAST(industry.v_industry_desc AS STRING)                                        AS idstry_desc,
    CAST(industry_type.industry_type AS STRING)                                     AS idstry_type,
    CAST(party_local.v_final_al AS STRING)                                          AS final_al,
    CAST(party_global.v_legal_structure AS STRING)                                  AS legal_strc,
    CAST(corp_profile.v_org_size AS STRING)                                         AS org_size,
    TO_DATE(COALESCE(experian.incorp_dt, party_global.d_incorporation_date))        AS inc_dt,
    TO_DATE(experian.expiry_dt)                                                     AS exp_dt,
    TO_DATE(experian.update_dt)                                                     AS exp_dt_updt_dt,
    CAST(experian.status AS STRING)                                                 AS sts,
    CAST(experian.nature_of_business AS STRING)                                     AS nob,
    TO_DATE(experian.financial_year_end)                                            AS fin_ye,
    CAST(COALESCE(experian.revenue, financials.n_annual_sales_turnover) AS DECIMAL(18,6)) AS ast,
    CAST(COALESCE(experian.paidup_capital, financials.n_paid_up_capital) AS DECIMAL(18,6)) AS paidup_cap,
    CAST(COALESCE(experian.n_directors, party_relationship.n_directors) AS INT)     AS n_drctrs,
    CAST(COALESCE(experian.single_cp_ind, party_relationship.redw_single_cp_ind) AS TINYINT) AS sngl_cp_ind
FROM manual_gcif
LEFT JOIN party_global
    ON manual_gcif.ucif_str = party_global.v_ucif_id
LEFT JOIN party_local
    ON manual_gcif.ucif_str = party_local.v_ucif_id_pad
LEFT JOIN cust_latest cust
    ON manual_gcif.gcif = cust.gcif
LEFT JOIN trt_industry industry
    ON party_local.v_industry_code = industry.v_industry_code
LEFT JOIN industry_type
    ON industry_type.v_industry_code = party_local.v_industry_code
LEFT JOIN corp_profile
    ON manual_gcif.ucif_str = corp_profile.v_ucif_id
LEFT JOIN ssm_info experian
    ON manual_gcif.ucif_str = experian.ucif_str
LEFT JOIN trt_financials financials
    ON manual_gcif.ucif_str = financials.v_ucif_id
LEFT JOIN party_relationship
    ON manual_gcif.ucif_str = party_relationship.v_ucif_id
;
