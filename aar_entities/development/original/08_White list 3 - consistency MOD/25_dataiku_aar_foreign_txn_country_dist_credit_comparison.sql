/*
Annotations:
file_name: "25_dataiku_aar_foreign_txn_country_dist_credit_comparison.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_foreign_txn_country_dist_acctlevel"
  - "dataiku_db.cddc_aar_entities_foreign_txn_country_dist_credit_comparison"
outputs:
  - "dataiku_db.cddc_aar_entities_foreign_txn_country_dist_credit_comparison"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_foreign_txn_country_dist_credit_comparison is retired
  (also resolves legacy self-referencing header typo listing the output table as an input on line 8 above).
- Merged with 26_dataiku_aar_foreign_txn_country_dist_debit_comparison.sql into a single direction-agnostic CTE:
    1. Inner subquery c (FULL OUTER JOIN prior vs current) -> CTE fgn_dist_cmp (L220-232),
       joining on (acct_num, dr_cr_ind, ctry_cd) so Credit and Debit are compared in one pass.
    2. Outer SELECT (< 25% check) -> Folded into CTE fgn_dist_cnsty (L234-241) together with
       29_dataiku_aar_foreign_consistent_countries_dist_ind_acctlevel.sql.
- Intermediate raw amount, period-total, and individual dist_pct columns are dropped; only dist_diff_pct is retained.
*/

-- [PROD -> Threshold check folded into CTE: fgn_dist_cnsty (03_ent_wl3_cnsty_acct.sql L234-241)]
SELECT
    *
    -- [PROD] Row-level check moved inside account-level MIN() aggregation in CTE fgn_dist_cnsty (L238):
    --        CAST(MIN(CASE WHEN ABS(dist_diff_pct) < 25.0 THEN 1 ELSE 0 END) AS TINYINT) AS fgn_ctry_dist_cnsty_ind
    --        (Covers both Credit and Debit together, eliminating separate credit/debit indicator columns and UNION ALL.)
    , CASE
         WHEN ABS(country_dist_difference_perc) < 25
             THEN 1
         ELSE 0
      END AS credit_consistent_country_txn_dist_ind
FROM
(
    -- [PROD -> CTE: fgn_dist_cmp (03_ent_wl3_cnsty_acct.sql L220-232)]
    -- [PROD] Unified with Debit comparison (file 26) by adding dr_cr_ind to the FULL OUTER JOIN key.
    SELECT
        COALESCE(a.acct_number, b.acct_number) as acct_number               -- [PROD] COALESCE(p.acct_num, c.acct_num) AS acct_num
        , COALESCE(a.gcif, b.gcif) as gcif                                  -- [PROD] COALESCE(p.gcif, c.gcif) AS gcif
        , COALESCE(a.transaction_type, b.transaction_type) as transaction_type -- [PROD] COALESCE(p.dr_cr_ind, c.dr_cr_ind) AS dr_cr_ind
        , COALESCE(a.country_code, b.country_code) as country_code          -- [PROD] COALESCE(p.ctry_cd, c.ctry_cd) AS ctry_cd
        , COALESCE(prior_12_months_ttl_txn_amt, 0) as prior_12_months_ttl_txn_amt -- [PROD] Dropped (unused downstream)
        , COALESCE(latest_12_months_ttl_txn_amt, 0) as latest_12_months_ttl_txn_amt -- [PROD] Dropped (unused downstream)
        , COALESCE(prior_12_months_ttl_txn_amt_acct_country_period_level, 0) as prior_12_months_ttl_txn_amt_acct_country_period_level -- [PROD] Dropped (unused downstream)
        , COALESCE(latest_12_months_ttl_txn_amt_acct_country_period_level, 0) as latest_12_months_ttl_txn_amt_acct_country_period_level -- [PROD] Dropped (unused downstream)
        , COALESCE(prior_12_months_country_txn_amt_dist_perc, 0) as prior_12_months_country_txn_amt_dist_perc -- [PROD] Dropped (inlined in dist_diff_pct formula)
        , COALESCE(latest_12_months_country_txn_amt_dist_perc, 0) as latest_12_months_country_txn_amt_dist_perc -- [PROD] Dropped (inlined in dist_diff_pct formula)
        -- [PROD] Formula preserved with float literals and renamed to dist_diff_pct (L226):
        --        ((COALESCE(c.dist_pct, 0.0) - COALESCE(p.dist_pct, 0.0)) / (COALESCE(p.dist_pct, 0.0) + 1.0)) * 100.0 AS dist_diff_pct
        , ((COALESCE(latest_12_months_country_txn_amt_dist_perc, 0) - COALESCE(prior_12_months_country_txn_amt_dist_perc, 0)) / ((COALESCE(prior_12_months_country_txn_amt_dist_perc, 0))+1))*100 as country_dist_difference_perc
    FROM
    (
        -- [PROD] Replaced with (SELECT * FROM fgn_ctry_dist WHERE prd_lbl = 'prior_12_months') p (L227);
        --        no transaction_type = 'C' filter because both C and D are joined together via p.dr_cr_ind = c.dr_cr_ind.
        SELECT
            acct_number
            , gcif
            , transaction_type
            , country_code
            , ttl_txn_amt as prior_12_months_ttl_txn_amt
            , ttl_txn_amt_acct_country_period_level as prior_12_months_ttl_txn_amt_acct_country_period_level
            , country_txn_amt_dist_perc as prior_12_months_country_txn_amt_dist_perc
        FROM dataiku_db.${projectKey}_foreign_txn_country_dist_acctlevel a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND transaction_type = 'C'
        AND period_label = 'prior_12_months'
    ) a
    FULL OUTER JOIN
    (
        -- [PROD] Replaced with (SELECT * FROM fgn_ctry_dist WHERE prd_lbl = 'current_12_months') c (L228)
        SELECT
            acct_number
            , gcif
            , transaction_type
            , country_code
            , ttl_txn_amt as latest_12_months_ttl_txn_amt
            , ttl_txn_amt_acct_country_period_level as latest_12_months_ttl_txn_amt_acct_country_period_level
            , country_txn_amt_dist_perc as latest_12_months_country_txn_amt_dist_perc
        FROM dataiku_db.${projectKey}_foreign_txn_country_dist_acctlevel a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND transaction_type = 'C'
        AND period_label = 'current_12_months'
    ) b
    -- [PROD] Unified join keys (L229-231): ON p.acct_num = c.acct_num AND p.dr_cr_ind = c.dr_cr_ind AND p.ctry_cd = c.ctry_cd
    ON a.acct_number = b.acct_number
    AND a.country_code = b.country_code
) c
;
