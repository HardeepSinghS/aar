-- =============================================================================
-- Source Table   : my_eprd_tb_stg.s943015_aar_ref_writeup
-- Target Parquet : data/inputs/my_eprd_tb_stg/s943015_aar_ref_writeup.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
-- Note: Uses SELECT * to preserve all reference columns (id, cat, grnlt, param_no,
--       param_nm, fl, sub_fl, br_strong_prdct, trigr_col, trigr_val, sts, scrp,
--       dec_place, fl_wrtup, gos, oos_cncld, year, month, day, plus any entity
--       discriminator column if present in prod).
SELECT *
FROM my_eprd_tb_stg.s943015_aar_ref_writeup
WHERE year = '2026'
  AND month = '07'
  AND day = '31';
