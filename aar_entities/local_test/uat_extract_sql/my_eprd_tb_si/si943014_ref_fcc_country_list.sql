-- =============================================================================
-- Source Table   : my_eprd_tb_si.si943014_ref_fcc_country_list
-- Target Parquet : data/inputs/my_eprd_tb_si/si943014_ref_fcc_country_list.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    country,
    iso2,
    iso3,
    admin_name,
    city_ascii
FROM my_eprd_tb_si.si943014_ref_fcc_country_list
WHERE iso2 IS NOT NULL
  AND TRIM(iso2) <> '';
