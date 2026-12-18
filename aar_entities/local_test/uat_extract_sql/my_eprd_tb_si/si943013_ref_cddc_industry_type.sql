-- =============================================================================
-- Source Table   : my_eprd_tb_si.si943013_ref_cddc_industry_type
-- Target Parquet : data/inputs/my_eprd_tb_si/si943013_ref_cddc_industry_type.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    v_industry_code,
    industry_type
FROM my_eprd_tb_si.si943013_ref_cddc_industry_type;
