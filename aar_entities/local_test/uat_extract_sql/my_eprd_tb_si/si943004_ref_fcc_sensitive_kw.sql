-- =============================================================================
-- Source Table   : my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
-- Target Parquet : data/inputs/my_eprd_tb_si/si943004_ref_fcc_sensitive_kw.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    kw.category,
    kw.sensitive_keywords,
    kw.v_party_class,
    kw.year,
    kw.month,
    kw.day
FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw
INNER JOIN (
    SELECT year, month, day
    FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
    ORDER BY year DESC, month DESC, day DESC
    LIMIT 1
) lp
    ON kw.year = lp.year
   AND kw.month = lp.month
   AND kw.day = lp.day
WHERE UPPER(TRIM(kw.v_party_class)) = 'O';
