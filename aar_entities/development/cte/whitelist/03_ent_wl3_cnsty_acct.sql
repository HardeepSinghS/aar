/*
================================================================================
FILE_NAME:                   03_ent_wl3_cnsty_acct.sql
FOLDER:                      aar_entities/development/cte/whitelist
ORIGINAL_DATAIKU_ZONES:      White list 3 - consistency MOD
REPLACES_FILES:              20_dataiku_aar_foreign_txn_countries_acctlevel.sql,
                             21_dataiku_aar_foreign_txn_country_dist_acctlevel.sql,
                             22_dataiku_aar_domestic_monthly_txn_threshold_acctlevel.sql,
                             23_dataiku_aar_domestic_12m_consistent_ind_acctlevel.sql,
                             24_dataiku_aar_foreign_consistent_countries_ind_acctlevel.sql,
                             25_dataiku_aar_foreign_txn_country_dist_credit_comparison.sql,
                             26_dataiku_aar_foreign_txn_country_dist_debit_comparison.sql,
                             27_dataiku_aar_domestic_monthly_consistent_ind_acctlevel.sql,
                             29_dataiku_aar_foreign_consistent_countries_dist_ind_acctlevel.sql,
                             30_dataiku_aar_consistent_txn_ind_acctlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES (Entity Consistency WL)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
  - my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_si.si943015_estr_list_custlevel (mapped from manual estr_list_custlevel)
================================================================================
*/

WITH acct_meta AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        txn_strt_dt,
        txn_end_dt
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'CASA'
      AND acct_24m_elig_ind = 1
),

dom_monthly AS (
    SELECT
        acct_num,
        gcif,
        prd_lbl,
        txn_mo,
        tot_dom_cr_amt,
        tot_dom_dr_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
    WHERE cal_dt = '${business_date_key}'
),

-- 1. Domestic monthly IQR outlier threshold (12-month spine with zero-filled months)
dom_curr_accts AS (
    SELECT DISTINCT d.acct_num, a.gcif, a.txn_strt_dt
    FROM dom_monthly d
    INNER JOIN acct_meta a
        ON d.acct_num = a.acct_num
    WHERE d.prd_lbl = 'current_12_months'
),

dom_12m_spine AS (
    SELECT
        c.acct_num,
        c.gcif,
        TRUNC(ADD_MONTHS(c.txn_strt_dt, m.month_offset), 'MM') AS target_mo
    FROM dom_curr_accts c
    LATERAL VIEW EXPLODE(ARRAY(0,1,2,3,4,5,6,7,8,9,10,11)) m AS month_offset
),

dom_filled AS (
    SELECT
        s.acct_num,
        s.gcif,
        s.target_mo                                AS txn_mo,
        COALESCE(d.tot_dom_cr_amt, 0)              AS tot_dom_cr_amt,
        COALESCE(d.tot_dom_dr_amt, 0)              AS tot_dom_dr_amt
    FROM dom_12m_spine s
    LEFT JOIN dom_monthly d
        ON s.acct_num = d.acct_num
        AND s.target_mo = d.txn_mo
        AND d.prd_lbl = 'current_12_months'
),

dom_iqr_stats AS (
    SELECT
        acct_num,
        gcif,
        PERCENTILE_APPROX(tot_dom_cr_amt, 0.25) AS cr_q1,
        PERCENTILE_APPROX(tot_dom_cr_amt, 0.75) AS cr_q3,
        PERCENTILE_APPROX(tot_dom_dr_amt, 0.25) AS dr_q1,
        PERCENTILE_APPROX(tot_dom_dr_amt, 0.75) AS dr_q3
    FROM dom_filled
    GROUP BY acct_num, gcif
),

dom_thresholds AS (
    SELECT
        acct_num,
        gcif,
        GREATEST(1000.0, cr_q3 + 1.5 * (cr_q3 - cr_q1)) AS dom_cr_mo_threshold,
        GREATEST(1000.0, dr_q3 + 1.5 * (dr_q3 - dr_q1)) AS dom_dr_mo_threshold
    FROM dom_iqr_stats
),

dom_no_outlier AS (
    SELECT
        d.acct_num,
        t.gcif,
        CAST(
            MIN(
                CASE
                    WHEN d.tot_dom_cr_amt <= t.dom_cr_mo_threshold
                     AND d.tot_dom_dr_amt <= t.dom_dr_mo_threshold
                    THEN 1 ELSE 0
                END
            ) AS TINYINT
        ) AS dom_no_mo_outlier_ind
    FROM dom_monthly d
    INNER JOIN dom_thresholds t
        ON d.acct_num = t.acct_num
    GROUP BY d.acct_num, t.gcif
),

-- 2. Domestic 12m YoY average variance (< 10%)
dom_12m_avgs AS (
    SELECT
        acct_num,
        SUM(CASE WHEN prd_lbl = 'prior_12_months'   THEN tot_dom_cr_amt ELSE 0 END) / 12.0 AS p12m_avg_cr,
        SUM(CASE WHEN prd_lbl = 'prior_12_months'   THEN tot_dom_dr_amt ELSE 0 END) / 12.0 AS p12m_avg_dr,
        SUM(CASE WHEN prd_lbl = 'current_12_months' THEN tot_dom_cr_amt ELSE 0 END) / 12.0 AS c12m_avg_cr,
        SUM(CASE WHEN prd_lbl = 'current_12_months' THEN tot_dom_dr_amt ELSE 0 END) / 12.0 AS c12m_avg_dr
    FROM dom_monthly
    GROUP BY acct_num
),

dom_12m_cnsty AS (
    SELECT
        d.acct_num,
        a.gcif,
        COALESCE(((d.c12m_avg_cr - d.p12m_avg_cr) / NULLIF(d.p12m_avg_cr, 0)) * 100.0, 0.0) AS dom_cr_var_pct,
        COALESCE(((d.c12m_avg_dr - d.p12m_avg_dr) / NULLIF(d.p12m_avg_dr, 0)) * 100.0, 0.0) AS dom_dr_var_pct,
        CAST(
            CASE
                WHEN COALESCE(((d.c12m_avg_cr - d.p12m_avg_cr) / NULLIF(d.p12m_avg_cr, 0)) * 100.0, 0.0) < 10.0
                 AND COALESCE(((d.c12m_avg_dr - d.p12m_avg_dr) / NULLIF(d.p12m_avg_dr, 0)) * 100.0, 0.0) < 10.0
                THEN 1 ELSE 0
            END AS TINYINT
        ) AS dom_12m_cnsty_ind
    FROM dom_12m_avgs d
    LEFT JOIN acct_meta a
        ON d.acct_num = a.acct_num
),

-- 3. Foreign country set consistency (single scan of ENT_REMT_TXN_DTL)
fgn_remt AS (
    SELECT
        acct_num,
        gcif,
        dr_cr_ind,
        ctry_cd,
        prd_lbl,
        amt
    FROM my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl IS NOT NULL
),

fgn_ctry_sets AS (
    SELECT
        acct_num,
        gcif,
        COLLECT_SET(CASE WHEN prd_lbl = 'prior_12_months'   AND dr_cr_ind = 'C' THEN ctry_cd END) AS p12m_cr_ctries,
        COLLECT_SET(CASE WHEN prd_lbl = 'current_12_months' AND dr_cr_ind = 'C' THEN ctry_cd END) AS c12m_cr_ctries,
        COLLECT_SET(CASE WHEN prd_lbl = 'prior_12_months'   AND dr_cr_ind = 'D' THEN ctry_cd END) AS p12m_dr_ctries,
        COLLECT_SET(CASE WHEN prd_lbl = 'current_12_months' AND dr_cr_ind = 'D' THEN ctry_cd END) AS c12m_dr_ctries
    FROM fgn_remt
    GROUP BY acct_num, gcif
),

fgn_ctry_cnsty AS (
    SELECT
        acct_num,
        gcif,
        CAST(
            CASE
                WHEN SIZE(ARRAY_EXCEPT(c12m_cr_ctries, p12m_cr_ctries)) = 0
                 AND SIZE(ARRAY_EXCEPT(c12m_dr_ctries, p12m_dr_ctries)) = 0
                THEN 1 ELSE 0
            END AS TINYINT
        ) AS fgn_ctry_cnsty_ind
    FROM fgn_ctry_sets
),

-- 4. Foreign country distribution consistency (unified Credit + Debit, < 25% diff)
fgn_ctry_amt AS (
    SELECT
        acct_num,
        gcif,
        dr_cr_ind,
        ctry_cd,
        prd_lbl,
        ROUND(SUM(amt), 2) AS tot_amt
    FROM fgn_remt
    GROUP BY acct_num, gcif, dr_cr_ind, ctry_cd, prd_lbl
),

fgn_ctry_dist AS (
    SELECT
        acct_num,
        gcif,
        dr_cr_ind,
        ctry_cd,
        prd_lbl,
        ROUND(tot_amt / NULLIF(SUM(tot_amt) OVER (PARTITION BY acct_num, prd_lbl, dr_cr_ind), 0), 2) * 100.0 AS dist_pct
    FROM fgn_ctry_amt
),

fgn_dist_cmp AS (
    SELECT
        COALESCE(p.acct_num, c.acct_num)   AS acct_num,
        COALESCE(p.gcif, c.gcif)           AS gcif,
        COALESCE(p.dr_cr_ind, c.dr_cr_ind) AS dr_cr_ind,
        COALESCE(p.ctry_cd, c.ctry_cd)     AS ctry_cd,
        ((COALESCE(c.dist_pct, 0.0) - COALESCE(p.dist_pct, 0.0)) / (COALESCE(p.dist_pct, 0.0) + 1.0)) * 100.0 AS dist_diff_pct
    FROM (SELECT * FROM fgn_ctry_dist WHERE prd_lbl = 'prior_12_months') p
    FULL OUTER JOIN (SELECT * FROM fgn_ctry_dist WHERE prd_lbl = 'current_12_months') c
        ON p.acct_num = c.acct_num
        AND p.dr_cr_ind = c.dr_cr_ind
        AND p.ctry_cd = c.ctry_cd
),

fgn_dist_cnsty AS (
    SELECT
        acct_num,
        gcif,
        CAST(MIN(CASE WHEN ABS(dist_diff_pct) < 25.0 THEN 1 ELSE 0 END) AS TINYINT) AS fgn_ctry_dist_cnsty_ind
    FROM fgn_dist_cmp
    GROUP BY acct_num, gcif
),

-- 5. Combine all 4 consistency dimensions + ESTR check
combined_cnsty AS (
    SELECT
        COALESCE(d1.acct_num, d2.acct_num, f1.acct_num, f2.acct_num) AS acct_num,
        COALESCE(d1.gcif, d2.gcif, f1.gcif, f2.gcif)                 AS gcif,
        d1.dom_no_mo_outlier_ind,
        d2.dom_12m_cnsty_ind,
        f1.fgn_ctry_dist_cnsty_ind,
        f2.fgn_ctry_cnsty_ind
    FROM dom_no_outlier d1
    FULL OUTER JOIN dom_12m_cnsty d2
        ON d1.acct_num = d2.acct_num
    FULL OUTER JOIN fgn_dist_cnsty f1
        ON COALESCE(d1.acct_num, d2.acct_num) = f1.acct_num
    FULL OUTER JOIN fgn_ctry_cnsty f2
        ON COALESCE(d1.acct_num, d2.acct_num, f1.acct_num) = f2.acct_num
),

estr_ref AS (
    SELECT
        LPAD(CAST(gcif AS STRING), 9, '0') AS gcif,
        review_dates_list,
        last_review_date,
        estr_tagging_list,
        estr_raised_ind
    FROM my_eprd_tb_si.si943015_estr_list_custlevel
    WHERE concat_ws('-', year, month, day) = '${estr_table_day_key}'
)

SELECT
    a.cal_dt,
    c.acct_num,
    c.gcif,
    a.ucif,
    a.wrkf_id,
    c.dom_no_mo_outlier_ind,
    c.dom_12m_cnsty_ind,
    c.fgn_ctry_dist_cnsty_ind,
    c.fgn_ctry_cnsty_ind,
    e.review_dates_list,
    e.last_review_date,
    e.estr_tagging_list,
    e.estr_raised_ind,
    CAST(
        CASE
            WHEN (
                (
                    c.dom_no_mo_outlier_ind = 1
                    AND c.dom_12m_cnsty_ind = 1
                    AND COALESCE(c.fgn_ctry_dist_cnsty_ind, 1) <> 0
                    AND COALESCE(c.fgn_ctry_cnsty_ind, 1) <> 0
                )
                OR (
                    c.fgn_ctry_dist_cnsty_ind = 1
                    AND c.fgn_ctry_cnsty_ind = 1
                    AND COALESCE(c.dom_no_mo_outlier_ind, 1) <> 0
                    AND COALESCE(c.dom_12m_cnsty_ind, 1) <> 0
                )
            )
            AND e.last_review_date IS NOT NULL
            AND e.estr_raised_ind = 0
            THEN 1 ELSE 0
        END AS TINYINT
    ) AS fl_wl3_cnsty
FROM combined_cnsty c
LEFT JOIN acct_meta a
    ON c.acct_num = a.acct_num
LEFT JOIN estr_ref e
    ON c.gcif = e.gcif
;
