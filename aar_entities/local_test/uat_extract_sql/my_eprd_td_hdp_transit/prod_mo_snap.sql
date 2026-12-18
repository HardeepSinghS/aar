-- =============================================================================
-- Source Table   : my_eprd_td_hdp_transit.prod_mo_snap
-- Target Parquet : data/inputs/my_eprd_td_hdp_transit/prod_mo_snap.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    prod_id,
    prod_level4_desc,
    prod_level5_desc,
    me_dt
FROM (
    SELECT
        prod_id,
        prod_level4_desc,
        prod_level5_desc,
        me_dt,
        ROW_NUMBER() OVER (PARTITION BY prod_id ORDER BY me_dt DESC) AS rn
    FROM my_eprd_td_hdp_transit.prod_mo_snap
    WHERE me_dt <= DATE '2026-07-31'
) t
WHERE rn = 1;
