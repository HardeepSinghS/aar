-- =============================================================================
-- Source Table   : my_eprd_tb_utl.tran_ref_core
-- Target Parquet : data/inputs/my_eprd_tb_utl/tran_ref_core.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    src_chnl_cd,
    tran_cd,
    prod_type,
    tran_desc
FROM my_eprd_tb_utl.tran_ref_core;
