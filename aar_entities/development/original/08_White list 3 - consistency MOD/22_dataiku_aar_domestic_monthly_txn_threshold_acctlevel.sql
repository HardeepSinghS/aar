/*
Annotations:
file_name: "22_dataiku_aar_domestic_monthly_txn_threshold_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_domestic_monthly_txn_acctlevel"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_domestic_monthly_txn_threshold_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_domestic_monthly_txn_threshold_acctlevel is retired;
  this query is decomposed into 5 clean CTEs in 03_ent_wl3_cnsty_acct.sql (using shared base CTEs acct_meta L27-40
  and dom_monthly L42-52 so ENT_DOM_TXN_24M_SUM is scanned only once instead of twice):
    1. subquery b1        -> CTE dom_curr_accts (L55-61)
    2. subquery b         -> CTE dom_12m_spine  (L63-70)
    3. subquery sub_table -> CTE dom_filled     (L72-84)
    4. outer SELECT (Q1/Q3)       -> CTE dom_iqr_stats  (L86-96)
    5. outer SELECT (thresholds)  -> CTE dom_thresholds (L98-105)
- Key bugfixes & improvements in prod:
    * Bugfix: Standardized mixed PERCENTILE(CAST(... AS BIGINT), 0.75) (integer truncation!) vs PERCENTILE_APPROX(..., 0.25/0.75)
      to consistent PERCENTILE_APPROX(tot_dom_cr_amt/tot_dom_dr_amt, 0.25/0.75) in dom_iqr_stats (L90-93), preserving decimals.
    * Simplified CASE WHEN ... < 1000 THEN 1000 ELSE ... END to GREATEST(1000.0, q3 + 1.5 * (q3 - q1)) (L102-103).
    * Replaced LEFT JOIN on CAST(acct_number AS BIGINT) = CAST(acct_num AS BIGINT) with INNER JOIN acct_meta
      on standardized string d.acct_num = a.acct_num (filtered to prod_hldng_type = 'CASA' AND acct_24m_elig_ind = 1).
    * Intermediate Q1, Q3, and IQR columns are not exposed past dom_iqr_stats (only thresholds are passed to dom_no_outlier).
*/

-- [PROD -> Split into CTE dom_iqr_stats (L86-96) + CTE dom_thresholds (L98-105) in 03_ent_wl3_cnsty_acct.sql]
SELECT
    acct_number                                                             -- [PROD] Renamed to acct_num

    , gcif
    -- [PROD] Bugfix: Replaced PERCENTILE(CAST(... AS BIGINT), ...) (which truncated decimals and conflicted with PERCENTILE_APPROX
    --        used in IQR/threshold formulas below) with consistent PERCENTILE_APPROX in CTE dom_iqr_stats (L90-93):
    --          PERCENTILE_APPROX(tot_dom_cr_amt, 0.25) AS cr_q1
    --          PERCENTILE_APPROX(tot_dom_cr_amt, 0.75) AS cr_q3
    --          PERCENTILE_APPROX(tot_dom_dr_amt, 0.25) AS dr_q1
    --          PERCENTILE_APPROX(tot_dom_dr_amt, 0.75) AS dr_q3
    --        (Intermediate Q1/Q3/IQR columns are consumed in dom_thresholds and not persisted to final table.)
    , PERCENTILE(CAST(ttl_domestic_credit_txn_amt as bigint), 0.25) as ttl_domestic_credit_txn_amt_q1
    , PERCENTILE(CAST(ttl_domestic_credit_txn_amt as bigint), 0.75) as ttl_domestic_credit_txn_amt_q3
    , PERCENTILE(CAST(ttl_domestic_credit_txn_amt as bigint), 0.75) - PERCENTILE_APPROX(ttl_domestic_credit_txn_amt, 0.25) as ttl_domestic_credit_txn_amt_iqr
    , PERCENTILE(CAST(ttl_domestic_debit_txn_amt as bigint), 0.25) as ttl_domestic_debit_txn_amt_q1
    , PERCENTILE(CAST(ttl_domestic_debit_txn_amt as bigint), 0.75) as ttl_domestic_debit_txn_amt_q3
    , PERCENTILE(CAST(ttl_domestic_debit_txn_amt as bigint), 0.75) - PERCENTILE_APPROX(ttl_domestic_debit_txn_amt, 0.25) as ttl_domestic_debit_txn_amt_iqr
    -- [PROD -> CTE dom_thresholds (L102)]:
    --        GREATEST(1000.0, cr_q3 + 1.5 * (cr_q3 - cr_q1)) AS dom_cr_mo_threshold
    , CASE
         WHEN PERCENTILE(CAST(ttl_domestic_credit_txn_amt as bigint), 0.75) + (1.5* (PERCENTILE_APPROX(ttl_domestic_credit_txn_amt, 0.75) - PERCENTILE_APPROX(ttl_domestic_credit_txn_amt, 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(ttl_domestic_credit_txn_amt as bigint), 0.75) + (1.5* (PERCENTILE_APPROX(ttl_domestic_credit_txn_amt, 0.75) - PERCENTILE_APPROX(ttl_domestic_credit_txn_amt, 0.25)))
      END AS domestic_credit_monthly_txn_amt_threshold
    -- [PROD -> CTE dom_thresholds (L103)]:
    --        GREATEST(1000.0, dr_q3 + 1.5 * (dr_q3 - dr_q1)) AS dom_dr_mo_threshold
    , CASE
         WHEN PERCENTILE(CAST(ttl_domestic_debit_txn_amt as bigint), 0.75) + (1.5 * (PERCENTILE_APPROX(ttl_domestic_debit_txn_amt, 0.75) - PERCENTILE_APPROX(ttl_domestic_debit_txn_amt, 0.25))) < 1000
             THEN 1000
         ELSE  PERCENTILE(CAST(ttl_domestic_debit_txn_amt as bigint), 0.75) + (1.5 * (PERCENTILE_APPROX(ttl_domestic_debit_txn_amt, 0.75) - PERCENTILE_APPROX(ttl_domestic_debit_txn_amt, 0.25)))
      END AS domestic_debit_monthly_txn_amt_threshold


FROM
(
    -- [PROD -> CTE: dom_filled (03_ent_wl3_cnsty_acct.sql L72-84)]
    SELECT
        COALESCE(a.`txn_month`, b.target_month) as txn_month                -- [PROD] Simplified to s.target_mo AS txn_mo (L76; identical since LEFT JOIN matches s.target_mo = d.txn_mo)
        , b.acct_number                                                     -- [PROD] s.acct_num
        , b.gcif                                                            -- [PROD] s.gcif
        , COALESCE(a.`ttl_domestic_credit_txn_amt`, 0) as ttl_domestic_credit_txn_amt -- [PROD] COALESCE(d.tot_dom_cr_amt, 0) AS tot_dom_cr_amt (L77)
        , COALESCE(a.`ttl_domestic_debit_txn_amt`, 0) as ttl_domestic_debit_txn_amt   -- [PROD] COALESCE(d.tot_dom_dr_amt, 0) AS tot_dom_dr_amt (L78)
    FROM
    (
         -- [PROD -> CTE: dom_12m_spine (03_ent_wl3_cnsty_acct.sql L63-70)]
         SELECT
                acct_number                                                 -- [PROD] c.acct_num
                , gcif                                                      -- [PROD] c.gcif
                , review_period_start_dt                                    -- [PROD] Dropped from dom_12m_spine SELECT (only used inside ADD_MONTHS)
                , review_period_end_dt                                      -- [PROD] Dropped (unused)

                -- [PROD] TRUNC(ADD_MONTHS(c.txn_strt_dt, m.month_offset), 'MM') AS target_mo (L67; txn_strt_dt is already DATE)
                , TRUNC(add_months(cast(review_period_start_dt as date), m.month_offset), 'MM') as target_month
        FROM
        (
            -- [PROD -> CTE: dom_curr_accts (03_ent_wl3_cnsty_acct.sql L55-61)]
            -- [PROD] Uses SELECT DISTINCT d.acct_num, a.gcif, a.txn_strt_dt instead of GROUP BY; drops unused review_period_end_dt.
            SELECT
                a.acct_number
                , b.gcif
                , b.review_period_start_dt                                  -- [PROD] a.txn_strt_dt
                , b.review_period_end_dt                                    -- [PROD] Dropped (unused)
            FROM
            (
                -- [PROD -> Shared CTE: dom_monthly (03_ent_wl3_cnsty_acct.sql L42-52)]
                -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM (WHERE cal_dt = '${business_date_key}'),
                --        scanned once and filtered in dom_curr_accts by WHERE d.prd_lbl = 'current_12_months' (L60).
                SELECT *
                FROM dataiku_db.${projectKey}_domestic_monthly_txn_acctlevel
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                AND period_label = 'current_12_months'
            ) a
            -- [PROD] Hardened LEFT JOIN -> INNER JOIN acct_meta a (L58-59) so only eligible CASA 24m accounts generate a 12m spine.
            LEFT JOIN
            (
                -- [PROD -> Shared CTE: acct_meta (03_ent_wl3_cnsty_acct.sql L27-40)]
                -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
                --        WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'CASA' AND acct_24m_elig_ind = 1.
                SELECT
                    gcif
                    , acct_num
                    , review_period_start_dt                                -- [PROD] txn_strt_dt (DATE)
                    , review_period_end_dt                                  -- [PROD] txn_end_dt  (DATE)
                FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            ) b
            -- [PROD] Removed CAST(... AS BIGINT); joins directly on standardized string keys: ON d.acct_num = a.acct_num (L59)
            ON CAST(a.`acct_number` as bigint) = CAST(b.acct_num as bigint)
            GROUP BY
                a.acct_number
                , b.gcif
                , b.review_period_start_dt
                , b.review_period_end_dt
        ) b1
        LATERAL VIEW explode(array(0,1,2,3,4,5,6,7,8,9,10,11)) m AS month_offset
    ) b
    LEFT JOIN
    (
        -- [PROD] Eliminated duplicate table scan; CTE dom_filled LEFT JOINs shared CTE dom_monthly d directly
        --        with AND d.prd_lbl = 'current_12_months' in the ON clause (L80-83).
        SELECT *
        FROM dataiku_db.${projectKey}_domestic_monthly_txn_acctlevel a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND period_label = 'current_12_months'
    ) a
    ON a.acct_number = b.acct_number                                        -- [PROD] ON s.acct_num = d.acct_num
    AND a.txn_month = b.target_month                                        -- [PROD] AND s.target_mo = d.txn_mo AND d.prd_lbl = 'current_12_months'
) sub_table
-- [PROD] GROUP BY acct_num, gcif in CTE dom_iqr_stats (L95)
GROUP BY
    acct_number
    , gcif
;
