/*
Annotations:
file_name: "23_dataiku_aar_domestic_12m_consistent_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_domestic_monthly_txn_acctlevel"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_domestic_12m_consistent_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_domestic_12m_consistent_ind_acctlevel is retired;
  this query is folded into 2 CTEs in 03_ent_wl3_cnsty_acct.sql (using shared base CTEs dom_monthly L42-52
  and acct_meta L27-40):
    1. Innermost subquery a1           -> CTE dom_12m_avgs  (L127-136)
    2. Subquery a + LEFT JOIN b + outer -> CTE dom_12m_cnsty (L138-154)
- Critical bugfixes in prod:
    * CRITICAL BUGFIX #1 (32-bit INT overflow on account number join): Dev L64 joined
      ON CAST(a.acct_number AS INT) = CAST(b.acct_num AS INT), which overflows 10-12+ digit account numbers
      (> 2,147,483,647) to NULL/corrupted values. Prod joins directly on standardized string d.acct_num = a.acct_num (L153).
    * CRITICAL BUGFIX #2 (Missing partition filter on subquery b): Dev L59-63 scanned all partitions of
      cust_acct_info_review_entity with NO year/month/day filter, causing historical row fan-out/duplication.
      Prod joins shared CTE acct_meta (ENT_CUST_ACCT_REL_DLY_SNAP filtered by cal_dt = '${business_date_key}',
      prod_hldng_type = 'CASA', acct_24m_elig_ind = 1).
    * Division-by-zero hardening: Wrapped prior-12m averages in NULLIF(..., 0) before dividing (L142-143, L146-147).
*/

-- [PROD -> CTE: dom_12m_cnsty (03_ent_wl3_cnsty_acct.sql L138-154)]
SELECT
    a.acct_number                                                           -- [PROD] d.acct_num
    , b.gcif                                                                -- [PROD] a.gcif (from shared CTE acct_meta)
    , a.prior_12_months_avg_domestic_credit_txn_amt                         -- [PROD] Dropped from dom_12m_cnsty output (computed in dom_12m_avgs as p12m_avg_cr)
    , a.latest_12_months_avg_domestic_credit_txn_amt                        -- [PROD] Dropped from dom_12m_cnsty output (computed in dom_12m_avgs as c12m_avg_cr)
    , a.prior_12_months_avg_domestic_debit_txn_amt                          -- [PROD] Dropped from dom_12m_cnsty output (computed in dom_12m_avgs as p12m_avg_dr)
    , a.latest_12_months_avg_domestic_debit_txn_amt                         -- [PROD] Dropped from dom_12m_cnsty output (computed in dom_12m_avgs as c12m_avg_dr)
    -- [PROD] Inlined with NULLIF(..., 0) guard and renamed to dom_cr_var_pct (L142):
    --        COALESCE(((d.c12m_avg_cr - d.p12m_avg_cr) / NULLIF(d.p12m_avg_cr, 0)) * 100.0, 0.0) AS dom_cr_var_pct
    , COALESCE(a.avg_domestic_credit_txn_variance_perc, 0) as avg_domestic_credit_txn_variance_perc
    -- [PROD] Inlined with NULLIF(..., 0) guard and renamed to dom_dr_var_pct (L143):
    --        COALESCE(((d.c12m_avg_dr - d.p12m_avg_dr) / NULLIF(d.p12m_avg_dr, 0)) * 100.0, 0.0) AS dom_dr_var_pct
    , COALESCE(a.avg_domestic_debit_txn_variance_perc, 0) as avg_domestic_debit_txn_variance_perc
    -- [PROD] Renamed to dom_12m_cnsty_ind and explicitly cast to TINYINT (L144-150; threshold < 10.0 preserved)
    , CASE
         WHEN ((COALESCE(avg_domestic_credit_txn_variance_perc, 0) < 10 AND COALESCE(avg_domestic_debit_txn_variance_perc, 0) < 10 ))
            THEN 1
        ELSE 0
     END AS domestic_consistency_ind
FROM
(
    -- [PROD] Middle subquery a eliminated; variance formulas folded directly into CTE dom_12m_cnsty (L142-147).
    SELECT
        acct_number
        , prior_12_months_avg_domestic_credit_txn_amt
        , prior_12_months_avg_domestic_debit_txn_amt
        , latest_12_months_avg_domestic_credit_txn_amt
        , latest_12_months_avg_domestic_debit_txn_amt
        -- [PROD] Hardened denominator with NULLIF(d.p12m_avg_cr, 0) and float literal * 100.0
        , ((latest_12_months_avg_domestic_credit_txn_amt - prior_12_months_avg_domestic_credit_txn_amt) / prior_12_months_avg_domestic_credit_txn_amt) *100 as avg_domestic_credit_txn_variance_perc
        -- [PROD] Hardened denominator with NULLIF(d.p12m_avg_dr, 0) and float literal * 100.0
        , ((latest_12_months_avg_domestic_debit_txn_amt - prior_12_months_avg_domestic_debit_txn_amt) / prior_12_months_avg_domestic_debit_txn_amt) *100 as avg_domestic_debit_txn_variance_perc


    FROM
    (
        -- [PROD -> CTE: dom_12m_avgs (03_ent_wl3_cnsty_acct.sql L127-136), reading shared CTE dom_monthly (L42-52)]
        SELECT
            acct_number                                                     -- [PROD] acct_num
            -- [PROD] Renamed to p12m_avg_cr, p12m_avg_dr, c12m_avg_cr, c12m_avg_dr using / 12.0 float divisor (L130-133);
            --        columns period_label -> prd_lbl, ttl_domestic_credit_txn_amt -> tot_dom_cr_amt, ttl_domestic_debit_txn_amt -> tot_dom_dr_amt.
            , SUM(CASE WHEN period_label = 'prior_12_months' THEN ttl_domestic_credit_txn_amt ELSE 0 END)/12 AS prior_12_months_avg_domestic_credit_txn_amt
            , SUM(CASE WHEN period_label = 'prior_12_months' THEN ttl_domestic_debit_txn_amt ELSE 0 END)/12 AS prior_12_months_avg_domestic_debit_txn_amt
            , SUM(CASE WHEN period_label = 'current_12_months' THEN ttl_domestic_credit_txn_amt ELSE 0 END)/12 AS latest_12_months_avg_domestic_credit_txn_amt
            , SUM(CASE WHEN period_label = 'current_12_months' THEN ttl_domestic_debit_txn_amt ELSE 0 END)/12 AS latest_12_months_avg_domestic_debit_txn_amt


        -- [PROD] Reads shared CTE dom_monthly (my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM WHERE cal_dt = '${business_date_key}')
        FROM dataiku_db.${projectKey}_domestic_monthly_txn_acctlevel a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
            acct_number                                                     -- [PROD] GROUP BY acct_num
    ) a1
) a
LEFT JOIN
(
    -- [PROD -> Shared CTE: acct_meta (03_ent_wl3_cnsty_acct.sql L27-40)]
    -- [PROD] Bugfix: Dev had NO partition filter here (scanned entire history of cust_acct_info_review_entity!).
    --        Prod joins shared CTE acct_meta (ENT_CUST_ACCT_REL_DLY_SNAP filtered by cal_dt = '${business_date_key}',
    --        prod_hldng_type = 'CASA', acct_24m_elig_ind = 1).
    SELECT
        acct_num
        , gcif
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
) b
-- [PROD] Critical Bugfix: Removed CAST(... AS INT) which overflowed 10-12+ digit account numbers (> 2.14B);
--        replaced with direct standardized string join: ON d.acct_num = a.acct_num (L153).
ON CAST(a.acct_number  as int) = CAST(b.acct_num as int)
;
