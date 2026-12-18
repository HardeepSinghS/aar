/*
Annotations:
file_name: "24_dataiku_aar_foreign_consistent_countries_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_foreign_txn_countries_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_foreign_consistent_countries_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_foreign_consistent_countries_ind_acctlevel is retired;
  this entire 3-scan LATERAL VIEW explode + 2 LEFT JOIN query is replaced by a single concise CTE:
    * Entire query -> CTE fgn_ctry_cnsty (03_ent_wl3_cnsty_acct.sql L182-194), reading inline CTE fgn_ctry_sets (L170-180).
- Major simplification & performance improvement:
    * Eliminated 3 redundant scans of foreign_txn_countries_acctlevel, 2 LATERAL VIEW explode() expansions,
      2 GROUP BYs, and 2 LEFT JOINs by using native set difference:
        SIZE(ARRAY_EXCEPT(c12m_cr_ctries, p12m_cr_ctries)) = 0
        AND SIZE(ARRAY_EXCEPT(c12m_dr_ctries, p12m_dr_ctries)) = 0
      (Because fgn_ctry_sets uses COLLECT_SET, arrays are [] rather than NULL when empty, preserving
       dev's COALESCE(..., 1) = 1 behavior for accounts with no current-12m activity in one direction.)
    * Raw country array columns are dropped after fgn_ctry_sets (not persisted to ENT_WL3_CNSTY_ACCT).
*/

-- [PROD -> CTE: fgn_ctry_cnsty (03_ent_wl3_cnsty_acct.sql L182-194)]
-- [PROD] Redundant outer wrapper SELECT removed; fgn_ctry_cnsty outputs only acct_num, gcif, fgn_ctry_cnsty_ind (TINYINT).
SELECT
    a.gcif
    , a.acct_number                                                         -- [PROD] Renamed to acct_num
    , a.prior_12_months_credit_countries                                    -- [PROD] Dropped from output (internal to CTE fgn_ctry_sets as p12m_cr_ctries)
    , a.latest_12_months_credit_countries                                   -- [PROD] Dropped from output (internal to CTE fgn_ctry_sets as c12m_cr_ctries)
    , a.prior_12_months_debit_countries                                     -- [PROD] Dropped from output (internal to CTE fgn_ctry_sets as p12m_dr_ctries)
    , a.latest_12_months_debit_countries                                    -- [PROD] Dropped from output (internal to CTE fgn_ctry_sets as c12m_dr_ctries)
    , a.foreign_country_consistent_ind                                      -- [PROD] Renamed to fgn_ctry_cnsty_ind and cast to TINYINT (L186-192)
FROM
(
    SELECT
        a.acct_number
        , a.gcif
        , a.prior_12_months_credit_countries
        , a.latest_12_months_credit_countries
        , a.prior_12_months_debit_countries
        , a.latest_12_months_debit_countries
        -- [PROD] Replaced sub1/sub2 explode + join checks with direct set-difference expression in CTE fgn_ctry_cnsty (L186-192):
        --        CAST(CASE WHEN SIZE(ARRAY_EXCEPT(c12m_cr_ctries, p12m_cr_ctries)) = 0
        --                   AND SIZE(ARRAY_EXCEPT(c12m_dr_ctries, p12m_dr_ctries)) = 0
        --                  THEN 1 ELSE 0 END AS TINYINT) AS fgn_ctry_cnsty_ind
        , CASE
             WHEN (COALESCE(sub1.credit_country_consistent_ind, 1) =1 AND COALESCE(sub2.debit_country_consistent_ind, 1) = 1)
                 THEN 1
             ELSE 0
         END as foreign_country_consistent_ind
    FROM
    (
        -- [PROD] Replaced materialized table scan + year/month/day filter with inline CTE fgn_ctry_sets (L170-180).
        SELECT *
        FROM dataiku_db.${projectKey}_foreign_txn_countries_acctlevel
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a

    -- [PROD] Eliminated sub1 (2nd table scan + LATERAL VIEW explode + GROUP BY + LEFT JOIN);
    --        replaced by SIZE(ARRAY_EXCEPT(c12m_cr_ctries, p12m_cr_ctries)) = 0 (L188).
    LEFT JOIN
    (
        SELECT
            acct_number
            , CASE
                WHEN SUM(CASE WHEN array_contains(prior_12_months_credit_countries, latest_12_months_credit_element) THEN 1 ELSE 0 END) = size(latest_12_months_credit_countries)
                    THEN 1
                ELSE 0
            END AS credit_country_consistent_ind
        FROM
        (
            SELECT *
            FROM dataiku_db.${projectKey}_foreign_txn_countries_acctlevel
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) b
        LATERAL VIEW explode(COALESCE(latest_12_months_credit_countries, array())) exploded_b AS latest_12_months_credit_element
        GROUP BY
            acct_number
            , prior_12_months_credit_countries
            , latest_12_months_credit_countries
    ) sub1
    ON a.acct_number = sub1.acct_number

    -- [PROD] Eliminated sub2 (3rd table scan + LATERAL VIEW explode + GROUP BY + LEFT JOIN);
    --        replaced by SIZE(ARRAY_EXCEPT(c12m_dr_ctries, p12m_dr_ctries)) = 0 (L189).
    LEFT JOIN
    (
        SELECT
            acct_number
            , CASE
                WHEN SUM(CASE WHEN array_contains(prior_12_months_debit_countries, latest_12_months_debit_element) THEN 1 ELSE 0 END) = size(latest_12_months_debit_countries)
                    THEN 1
            ELSE 0
            END AS debit_country_consistent_ind
        FROM
        (
            SELECT *
            FROM dataiku_db.${projectKey}_foreign_txn_countries_acctlevel
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) c
        LATERAL VIEW explode(COALESCE(latest_12_months_debit_countries, array())) exploded_d AS latest_12_months_debit_element
        GROUP BY
            acct_number
            , prior_12_months_debit_countries
            , latest_12_months_debit_countries
    ) sub2
    ON a.acct_number = sub2.acct_number
) a
;
