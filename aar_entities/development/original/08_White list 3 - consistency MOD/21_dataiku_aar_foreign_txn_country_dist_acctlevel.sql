/*
Annotations:
file_name: "21_dataiku_aar_foreign_txn_country_dist_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_24m_foreign_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_foreign_txn_country_dist_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_foreign_txn_country_dist_acctlevel is retired;
  this query is folded into 2 CTEs in 03_ent_wl3_cnsty_acct.sql reading from shared CTE fgn_remt (L157-168):
    1. Innermost subquery a     -> CTE fgn_ctry_amt (L197-207)
    2. Subquery b + outer SELECT -> CTE fgn_ctry_dist (L209-218)
- Key fixes in prod:
    * Bugfix: Removed stray unprojected column acct_opnd_dt from GROUP BY (L40 below) that risked over-granulating sums.
    * Hardening: Wrapped window-sum denominator in NULLIF(..., 0) to prevent division-by-zero errors.
    * Single scan: Reads shared CTE fgn_remt (ENT_REMT_TXN_DTL) instead of re-scanning 24m_foreign_casa_txn.
*/

-- [PROD -> CTE: fgn_ctry_dist (03_ent_wl3_cnsty_acct.sql L209-218)]
-- [PROD] Collapsed subquery b + outer SELECT into CTE fgn_ctry_dist with explicit column list
--        (acct_num, gcif, dr_cr_ind, ctry_cd, prd_lbl, dist_pct); intermediate window total dropped.
SELECT
    *
    -- [PROD] Hardened with NULLIF(..., 0) + float literal 100.0 and renamed to dist_pct (L216):
    --        ROUND(tot_amt / NULLIF(SUM(tot_amt) OVER (PARTITION BY acct_num, prd_lbl, dr_cr_ind), 0), 2) * 100.0 AS dist_pct
    , ROUND((ttl_txn_amt/ ttl_txn_amt_acct_country_period_level), 2) * 100 as country_txn_amt_dist_perc
FROM
(
    -- [PROD] Window SUM inlined directly into denominator in CTE fgn_ctry_dist (L216); wrapper subquery b removed.
    SELECT
        *
        -- [PROD] PARTITION BY acct_num, prd_lbl, dr_cr_ind (inlined inside NULLIF(..., 0) in fgn_ctry_dist)
        , SUM(ttl_txn_amt) OVER(PARTITION BY acct_number, period_label, transaction_type) as ttl_txn_amt_acct_country_period_level
    FROM
    (
        -- [PROD -> CTE: fgn_ctry_amt (03_ent_wl3_cnsty_acct.sql L197-207), reading shared CTE fgn_remt (L157-168)]
        SELECT
            acct_number                                                     -- [PROD] Renamed to acct_num
            , gcif
            , transaction_type                                              -- [PROD] Renamed to dr_cr_ind
            , country_code                                                  -- [PROD] Renamed to ctry_cd
            , period_label                                                  -- [PROD] Renamed to prd_lbl
            , ROUND(SUM(ringgit_amount),2) as ttl_txn_amt                   -- [PROD] ROUND(SUM(amt), 2) AS tot_amt (L204)
        -- [PROD] Reads from shared CTE fgn_remt (my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL,
        --        WHERE cal_dt = '${business_date_key}' AND prd_lbl IS NOT NULL) instead of re-scanning dev table.
        FROM dataiku_db.${projectKey}_24m_foreign_casa_txn
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'

        GROUP BY
            acct_number                                                     -- [PROD] acct_num
            , gcif
            , transaction_type                                              -- [PROD] dr_cr_ind
            , country_code                                                  -- [PROD] ctry_cd
            , period_label                                                  -- [PROD] prd_lbl
            , acct_opnd_dt                                                  -- [PROD] Bugfix: Removed unused/unprojected acct_opnd_dt from GROUP BY (L206)
    ) a
) b ;
