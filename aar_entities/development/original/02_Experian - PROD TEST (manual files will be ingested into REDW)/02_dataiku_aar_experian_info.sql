/*
Annotations:
file_name: "02_dataiku_aar_experian_info.sql"
file_type: "sql"
dataiku_zone: "Experian - PROD TEST (manual files will be ingested into REDW)"
inputs:
  - "dataiku_db.cddc_aar_entities_cddc_info_company_20261012_hive MAPS TO my_eprd_tb_si.si943006_cddc_info_company"
  - "dataiku_db.cddc_aar_entities_cddc_officer_company_20261012_hive MAPS TO my_eprd_tb_si.si943007_cddc_officer_company"
  - "dataiku_db.cddc_aar_entities_cddc_shareholder_company_20261012_hive MAPS TO my_eprd_tb_si.si943008_cddc_shareholder_company"
  - "dataiku_db.cddc_aar_entities_cddc_financial_company_20261012_hive MAPS TO my_eprd_tb_si.si943009_financials_company"
  - "dataiku_db.cddc_aar_entities_cddc_info_business_20261012_hive MAPS TO my_eprd_tb_si.si943010_cddc_info_business"
outputs:
  - "dataiku_db.cddc_aar_entities_experian_info"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/01_ent_cust_prfl_dly_snap.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
  (Mirrors my_eprd_tb_fcc_cdd.CUST_PRFL_DLY_SNAP in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_experian_info is retired;
  this entire query is folded into 5 CTEs in 01_ent_cust_prfl_dly_snap.sql:
    1. subquery base_table -> CTE experian_entity_base (L55-75)
    2. subquery b          -> CTE experian_directors (L77-86)
    3. subquery c          -> CTE experian_shareholders (L88-95)
    4. subquery d          -> CTE experian_latest_financials (L97-117)
    5. outer SELECT        -> CTE experian_info (L119-145)
- All v_ucif_id keys are standardized to 16-char left zero-padded STRING (`ucif_str`)
  via LPAD(CAST(v_ucif_id AS STRING), 16, '0') to match AAR_INDIVIDUAL_FULL_2.0-reviewed.csv
  (CUST_PRFL_DLY_SNAP, L2-3: my_eprd_tb_si.si943002_cddc_aar_case_gcif.v_ucif_id and
  sg_eprd_tb_si.si553014_trt_party_global.v_ucif_id).
*/

-- [PROD -> CTE: experian_info (01_ent_cust_prfl_dly_snap.sql L119-145)]
SELECT
    base_table.v_ucif_id,                     -- [PROD] Renamed to b.ucif_str = LPAD(CAST(v_ucif_id AS STRING), 16, '0')
    base_table.date_incorporated,             -- [PROD] Aliased to b.incorp_dt (merged with MDM d_incorporation_date in final SELECT)
    base_table.expiry_date,                   -- [PROD] Aliased to b.expiry_dt
    base_table.update_date,                   -- [PROD] Aliased to b.update_dt
    base_table.status,
    base_table.nature_of_business,
    b.n_directors,
    b.sole_director_name,
    b.sole_director_id_consolidated,
    c.director_shareholder_name,
    c.director_shareholder_id_consolidated,
    c.director_shareholder_perc_of_shares,
    d.financial_year_end,
    d.revenue,
    d.paidup_capital,
    -- [PROD] Renamed to experian_single_cp_ind and explicitly cast to TINYINT:
    --        CAST(CASE WHEN s.director_shareholder_perc_of_shares = 100 THEN 1 ELSE 0 END AS TINYINT) AS experian_single_cp_ind
    --        (Final SELECT also COALESCEs NULL to 0 and combines with redw_single_cp_ind into single_cp_ind.)
    CASE WHEN director_shareholder_perc_of_shares = 100 THEN 1 ELSE 0 END AS single_cp_ind

FROM
(
    -- [PROD -> CTE: experian_entity_base (01_ent_cust_prfl_dly_snap.sql L55-75)]
    SELECT
        -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-3, UCIF 16-char LPAD join key);
        --        C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L13: SI943006_CDDC_INFO_COMPANY.V_UCIF_ID, STRING).
        v_ucif_id,
        date_incorporated,                    -- [PROD] Aliased AS incorp_dt
        NULL AS expiry_date,                  -- [PROD] CAST(NULL AS DATE) AS expiry_dt (matches SI943010_CDDC_INFO_BUSINESS.EXPIRY_DATE DATE type in C6_FCC_AAR Spec L87)
        update_date,                          -- [PROD] Aliased AS update_dt
        status,
        nature_of_business
    -- [PROD] Replaced dev Hive upload with my_eprd_tb_si.si943006_cddc_info_company
    --        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L13-34, SI943006_CDDC_INFO_COMPANY).
    FROM dataiku_db.${projectKey}_cddc_info_company_20261012_hive

    UNION ALL

    SELECT
        -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-3);
        --        C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L79: SI943010_CDDC_INFO_BUSINESS.V_UCIF_ID, STRING).
        v_ucif_id,
        registration_date AS date_incorporated, -- [PROD] Aliased AS incorp_dt
        expiry_date,                            -- [PROD] Aliased AS expiry_dt
        update_date,                            -- [PROD] Aliased AS update_dt
        status,
        nature_of_business
    -- [PROD] Replaced dev Hive upload with my_eprd_tb_si.si943010_cddc_info_business
    --        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L79-95, SI943010_CDDC_INFO_BUSINESS).
    FROM dataiku_db.${projectKey}_cddc_info_business_20261012_hive
) base_table
LEFT JOIN
(
    -- [PROD -> CTE: experian_directors (01_ent_cust_prfl_dly_snap.sql L77-86)]
    SELECT
        -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str (also applied in GROUP BY)
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-3);
        --        C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L35: SI943007_CDDC_OFFICER_COMPANY.V_UCIF_ID, STRING).
        v_ucif_id,
        COUNT(*) AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(COALESCE(officer_nric, officer_old_ic)) END AS sole_director_id_consolidated
    -- [PROD] Replaced dev Hive upload with my_eprd_tb_si.si943007_cddc_officer_company
    --        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L35-44, SI943007_CDDC_OFFICER_COMPANY).
    FROM dataiku_db.${projectKey}_cddc_officer_company_20261012_hive
    WHERE officer_position = 'DIRECTOR'       -- [PROD] Hardened to WHERE UPPER(TRIM(officer_position)) = 'DIRECTOR'
    GROUP BY v_ucif_id                        -- [PROD] GROUP BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
) b
    ON base_table.v_ucif_id = b.v_ucif_id     -- [PROD] Joined on b.ucif_str = d.ucif_str
LEFT JOIN
(
    -- [PROD -> CTE: experian_shareholders (01_ent_cust_prfl_dly_snap.sql L88-95)]
    SELECT
        -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-3);
        --        C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L45: SI943008_CDDC_SHAREHOLDER_COMPANY.V_UCIF_ID, STRING).
        v_ucif_id,
        shareholder_name AS director_shareholder_name,
        COALESCE(shareholder_nric, shareholder_old_ic) AS director_shareholder_id_consolidated,
        perc_of_shares AS director_shareholder_perc_of_shares
    -- [PROD] Replaced dev Hive upload with my_eprd_tb_si.si943008_cddc_shareholder_company
    --        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L45-55, SI943008_CDDC_SHAREHOLDER_COMPANY).
    FROM dataiku_db.${projectKey}_cddc_shareholder_company_20261012_hive
) c
    ON b.v_ucif_id = c.v_ucif_id              -- [PROD] Joined on d.ucif_str = s.ucif_str
    AND b.sole_director_id_consolidated = c.director_shareholder_id_consolidated
LEFT JOIN
(
    -- [PROD -> CTE: experian_latest_financials (01_ent_cust_prfl_dly_snap.sql L97-117)]
    SELECT
        v_ucif_id,                            -- [PROD] ucif_str
        financial_year_end,
        revenue,
        paidup_capital
    FROM
    (
        SELECT
            -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str (also applied in PARTITION BY)
            --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2-3);
            --        C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L56: SI943009_CDDC_FINANCIAL_COMPANY.V_UCIF_ID, STRING).
            v_ucif_id,
            financial_year_end,
            revenue,
            paidup_capital,
            -- [PROD] PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0') ORDER BY financial_year_end DESC
            ROW_NUMBER() OVER (PARTITION BY v_ucif_id ORDER BY financial_year_end DESC) AS rnk
        -- [PROD] Replaced dev Hive upload with my_eprd_tb_si.si943009_cddc_financial_company
        --        (Corrects typo 'si943009_financials_company' in header annotation above.)
        --        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L56-78, SI943009_CDDC_FINANCIAL_COMPANY).
        FROM dataiku_db.${projectKey}_cddc_financial_company_20261012_hive
        WHERE financial_year_end IS NOT NULL
    ) d1
    WHERE rnk = 1
) d
    ON base_table.v_ucif_id = d.v_ucif_id     -- [PROD] Joined on b.ucif_str = f.ucif_str
;
