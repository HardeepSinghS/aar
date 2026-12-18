/*
Annotations:
file_name: "27_dataiku_aar_domestic_monthly_consistent_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_domestic_monthly_txn_threshold_acctlevel"
  - "dataiku_db.cddc_aar_entities_domestic_monthly_txn_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_domestic_monthly_consistent_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_domestic_monthly_consistent_ind_acctlevel is retired;
  all 3 nested query layers are collapsed into a single CTE:
    * Entire query (subqueries a1, a + outer SELECT) -> CTE dom_no_outlier (03_ent_wl3_cnsty_acct.sql L107-124),
      joining shared CTE dom_monthly (L42-52) with inline CTE dom_thresholds (L98-105).
- Key changes in prod:
    * Join hardening: Replaced LEFT JOIN ON CAST(a.acct_number AS BIGINT) = CAST(b.acct_number AS BIGINT)
      with INNER JOIN dom_thresholds t ON d.acct_num = t.acct_num (standardized string key; restricts to
      CASA 24m-eligible accounts with computed thresholds and eliminates NULL-gcif orphan rows).
    * Preserves full-24m evaluation scope: dom_monthly is evaluated across all periods present in ENT_DOM_TXN_24M_SUM
      (no prd_lbl filter here, matching dev).
    * Simplified redundant CASE WHEN MIN(...) = 1 THEN 1 ELSE 0 END directly to CAST(MIN(CASE ...) AS TINYINT).
*/

-- [PROD -> CTE: dom_no_outlier (03_ent_wl3_cnsty_acct.sql L107-124)]
-- [PROD] Redundant outer wrapper SELECT removed; collapsed into single CTE dom_no_outlier.
SELECT
    a.acct_number                                                           -- [PROD] d.acct_num
    , a.gcif                                                                -- [PROD] t.gcif
    , a.domestic_no_monthly_outlier_ind                                     -- [PROD] Renamed to dom_no_mo_outlier_ind (TINYINT)
FROM
(
    SELECT
        acct_number
        , gcif
        -- [PROD] Simplified directly to CAST(MIN(CASE WHEN d.tot_dom_cr_amt <= t.dom_cr_mo_threshold
        --        AND d.tot_dom_dr_amt <= t.dom_dr_mo_threshold THEN 1 ELSE 0 END) AS TINYINT) AS dom_no_mo_outlier_ind (L111-119)
        , CASE WHEN MIN(consistent_domestic_monthly_txn_ind) = 1 THEN 1 ELSE 0 END AS domestic_no_monthly_outlier_ind
    FROM
    (
        -- [PROD] Inner subquery a1 inlined directly into CTE dom_no_outlier (L107-124)
        SELECT
            a.acct_number                                                   -- [PROD] d.acct_num
            , txn_month                                                     -- [PROD] Not projected (aggregated over all months)
            , b.gcif                                                        -- [PROD] t.gcif
            , ttl_domestic_credit_txn_amt                                   -- [PROD] d.tot_dom_cr_amt
            , ttl_domestic_debit_txn_amt                                    -- [PROD] d.tot_dom_dr_amt
            , domestic_credit_monthly_txn_amt_threshold                     -- [PROD] t.dom_cr_mo_threshold
            , domestic_debit_monthly_txn_amt_threshold                      -- [PROD] t.dom_dr_mo_threshold
            , CASE
                 WHEN (`ttl_domestic_credit_txn_amt` <=domestic_credit_monthly_txn_amt_threshold AND `ttl_domestic_debit_txn_amt` <=domestic_debit_monthly_txn_amt_threshold)
                     THEN 1
                 ELSE 0
             END AS consistent_domestic_monthly_txn_ind
        FROM
        (
            -- [PROD] Replaced dev table scan + year/month/day filter with shared CTE dom_monthly d (L42-52,
            --        from my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM WHERE cal_dt = '${business_date_key}').
            SELECT
                acct_number
                , txn_month
                , ttl_domestic_credit_txn_amt
                , ttl_domestic_debit_txn_amt
           FROM dataiku_db.${projectKey}_domestic_monthly_txn_acctlevel a
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
        ) a
        -- [PROD] Hardened LEFT JOIN -> INNER JOIN dom_thresholds t (L121-122)
        LEFT JOIN
        (
            -- [PROD] Replaced materialized table scan + year/month/day filter with inline CTE dom_thresholds t (L98-105)
            SELECT
                acct_number
                , gcif
                , domestic_credit_monthly_txn_amt_threshold
                , domestic_debit_monthly_txn_amt_threshold
            FROM dataiku_db.${projectKey}_domestic_monthly_txn_threshold_acctlevel b
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'

        ) b
        -- [PROD] Removed CAST(... AS BIGINT); joined directly on standardized string keys: ON d.acct_num = t.acct_num (L122)
        ON CAST(a.acct_number as bigint) = CAST(b.acct_number as bigint)
    ) a1
    -- [PROD] GROUP BY d.acct_num, t.gcif (L123)
    GROUP BY
        acct_number
        , gcif
) a
;
