-- =============================================================================
-- Source Table   : sg_eprd_tb_si.si553022_trt_party_watchlist_match
-- Target Parquet : data/inputs/sg_eprd_tb_si/si553022_trt_party_watchlist_match.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
-- Note: Full MULE/MLEX + TH partition is small and guarantees all BR2 counterparty
--       watchlist matches are captured.
SELECT
    w.v_ucif_id,
    w.v_info_source,
    w.v_resolution,
    w.year,
    w.month,
    w.day
FROM sg_eprd_tb_si.si553022_trt_party_watchlist_match w
WHERE w.year = '2026'
  AND w.month = '07'
  AND w.day = '31'
  AND w.v_info_source IN ('MULE', 'MLEX')
  AND w.v_resolution = 'TH';
