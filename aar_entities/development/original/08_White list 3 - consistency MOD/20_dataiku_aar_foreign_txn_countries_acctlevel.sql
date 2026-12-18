/*
Annotations:
file_name: "20_dataiku_aar_foreign_txn_countries_acctlevel.sql"
file_type: "sql"
dataiku_zone: "White list 3 - consistency MOD"
inputs:
  - "dataiku_db.cddc_aar_entities_24m_foreign_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_foreign_txn_countries_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/03_ent_wl3_cnsty_acct.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT
  (Mirrors my_eprd_tb_fcc_cdd.CNTPTY_CNSTY_ASES Entity Consistency WL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L926-932).
- Standalone intermediate table dataiku_db.cddc_aar_entities_foreign_txn_countries_acctlevel is retired;
  this file (along with 9 other consistency dev files: 21-27, 29-30) is consolidated into 03_ent_wl3_cnsty_acct.sql:
    1. Source scan -> Shared CTE fgn_remt (L157-168), scanning my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL once
       for both foreign country set and distribution analyses (cal_dt = '${business_date_key}' AND prd_lbl IS NOT NULL).
    2. Inner subquery a + outer pivot -> Collapsed into single-pass CTE fgn_ctry_sets (L170-180).
- Eliminates awkward 2-stage MAX(CASE ... THEN array END) pattern by using direct conditional
  COLLECT_SET(CASE WHEN ... THEN ctry_cd END), which returns an empty array [] (never NULL) when no rows match.
*/

-- [PROD -> CTE: fgn_ctry_sets (03_ent_wl3_cnsty_acct.sql L170-180)]
-- [PROD] Collapsed inner subquery a + outer pivot into single-pass conditional COLLECT_SET() over CTE fgn_remt.
SELECT
    acct_number                                                             -- [PROD] Renamed to acct_num
    , gcif                                                                  -- [PROD] 9-char LPAD STRING carried from ENT_REMT_TXN_DTL (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2, L5, L16)
    -- [PROD] Single-pass conditional COLLECT_SET (returns [] instead of NULL when empty, ensuring null-safe ARRAY_EXCEPT downstream):
    --        COLLECT_SET(CASE WHEN prd_lbl = 'prior_12_months'   AND dr_cr_ind = 'C' THEN ctry_cd END) AS p12m_cr_ctries (L174)
    , MAX(CASE WHEN period_label = 'prior_12_months' AND transaction_type = 'C' THEN country_array END) AS prior_12_months_credit_countries
    -- [PROD] COLLECT_SET(CASE WHEN prd_lbl = 'current_12_months' AND dr_cr_ind = 'C' THEN ctry_cd END) AS c12m_cr_ctries (L175)
    , MAX(CASE WHEN period_label = 'current_12_months' AND transaction_type = 'C' THEN country_array END) AS latest_12_months_credit_countries
    -- [PROD] COLLECT_SET(CASE WHEN prd_lbl = 'prior_12_months'   AND dr_cr_ind = 'D' THEN ctry_cd END) AS p12m_dr_ctries (L176)
    , MAX(CASE WHEN period_label = 'prior_12_months' AND transaction_type = 'D' THEN country_array END) AS prior_12_months_debit_countries
    -- [PROD] COLLECT_SET(CASE WHEN prd_lbl = 'current_12_months' AND dr_cr_ind = 'D' THEN ctry_cd END) AS c12m_dr_ctries (L177)
    , MAX(CASE WHEN period_label = 'current_12_months' AND transaction_type = 'D' THEN country_array END) AS latest_12_months_debit_countries
FROM
(
    -- [PROD -> Shared source scan CTE: fgn_remt (03_ent_wl3_cnsty_acct.sql L157-168)]
    -- [PROD] First-stage GROUP BY eliminated; CTE fgn_remt scans my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL once
    --        for both fgn_ctry_sets (L170-180) and fgn_ctry_amt (L197-207).
    SELECT
        acct_number                                                         -- [PROD] acct_num
        , gcif
        , transaction_type                                                  -- [PROD] Renamed to dr_cr_ind
        , period_label                                                      -- [PROD] Renamed to prd_lbl
        , COLLECT_SET(country_code) as country_array                        -- [PROD] country_code renamed to ctry_cd; conditional COLLECT_SET moved to fgn_ctry_sets
    -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL (L165)
    FROM dataiku_db.${projectKey}_24m_foreign_casa_txn
    -- [PROD] Replaced pipeline_run year/month/day filter with:
    --        WHERE cal_dt = '${business_date_key}' AND prd_lbl IS NOT NULL (L166-167)
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    GROUP BY
        acct_number
        , gcif
        , transaction_type
        , period_label
) a
-- [PROD] GROUP BY acct_num, gcif (L179)
GROUP BY
    acct_number
    , gcif
;
