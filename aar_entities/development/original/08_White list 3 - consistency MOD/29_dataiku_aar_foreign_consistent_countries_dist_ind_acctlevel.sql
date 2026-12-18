/*
Annotations:
file_name: "29_dataiku_aar_foreign_consistent_countries_dist_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_foreign_txn_country_dist_credit_comparison"
  - "dataiku_db.cddc_aar_entities_foreign_txn_country_dist_debit_comparison"
outputs:
  - "dataiku_db.cddc_aar_entities_foreign_consistent_countries_dist_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_foreign_consistent_countries_dist_ind_acctlevel is retired;
  this entire query collapses into CTE fgn_dist_cnsty (03_ent_wl3_cnsty_acct.sql L234-241).
- Key refactoring:
    * Eliminated UNION ALL of two separate materialized comparison tables (files 25 & 26) because
      upstream CTE fgn_dist_cmp (L220-232) already compares both Credit and Debit together.
    * Folded row-level ABS(dist_diff_pct) < 25.0 check directly into MIN(...) and explicitly cast to TINYINT.
*/

-- [PROD -> CTE: fgn_dist_cnsty (03_ent_wl3_cnsty_acct.sql L234-241)]
-- [PROD] Redundant outer wrapper SELECT removed.
SELECT
     a.gcif
    , a.acct_number                                                         -- [PROD] Renamed to acct_num
    , a.foreign_country_dist_consistent_ind                                 -- [PROD] Renamed to fgn_ctry_dist_cnsty_ind (TINYINT)
FROM
(
    SELECT
        acct_number                                                         -- [PROD] acct_num
        , gcif
        -- [PROD] Simplified directly over unified CTE fgn_dist_cmp (L238):
        --        CAST(MIN(CASE WHEN ABS(dist_diff_pct) < 25.0 THEN 1 ELSE 0 END) AS TINYINT) AS fgn_ctry_dist_cnsty_ind
        , CASE
             WHEN min(consistent_country_txn_dist_ind)=1
                 THEN 1
             ELSE 0
         END AS foreign_country_dist_consistent_ind
    FROM
    (
        -- [PROD] UNION ALL eliminated; CTE fgn_dist_cnsty reads directly from unified Credit+Debit CTE fgn_dist_cmp (L220-232).
        SELECT
            acct_number
            , gcif
            , credit_consistent_country_txn_dist_ind as consistent_country_txn_dist_ind
        FROM dataiku_db.${projectKey}_foreign_txn_country_dist_credit_comparison
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        UNION ALL
        SELECT
            acct_number
            , gcif
            , debit_consistent_country_txn_dist_ind as consistent_country_txn_dist_ind
        FROM dataiku_db.${projectKey}_foreign_txn_country_dist_debit_comparison
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) a1
    -- [PROD] GROUP BY acct_num, gcif (L240)
    GROUP BY
        acct_number
        , gcif
) a
;
