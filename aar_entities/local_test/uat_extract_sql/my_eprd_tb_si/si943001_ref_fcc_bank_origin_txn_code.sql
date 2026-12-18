-- =============================================================================
-- Source Table   : my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
-- Target Parquet : data/inputs/my_eprd_tb_si/si943001_ref_fcc_bank_origin_txn_code.parquet
-- UAT Cohort     : 200 Entities (inline from UAT_listings.csv, no temp tables)
-- Snapshot Date  : 2026-07-31 | 12m: 2025-08-01..2026-07-31 | 24m: 2024-08-01..2026-07-31
-- =============================================================================
SELECT
    b.tran_cd,
    b.tran_desc,
    b.prod_chnl,
    b.year,
    b.month,
    b.day
FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code b
INNER JOIN (
    SELECT year, month, day
    FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
    ORDER BY year DESC, month DESC, day DESC
    LIMIT 1
) lp
    ON b.year = lp.year
   AND b.month = lp.month
   AND b.day = lp.day;
