-- =============================================================================
-- Source Table   : sg_eprd_tb_si.si553048_trt_industry
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553048_trt_industry.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    v_industry_code,
    v_industry_desc,
    year,
    month,
    day
FROM sg_eprd_tb_si.si553048_trt_industry
WHERE year = '2026'
  AND month = '07'
  AND day = '31';
