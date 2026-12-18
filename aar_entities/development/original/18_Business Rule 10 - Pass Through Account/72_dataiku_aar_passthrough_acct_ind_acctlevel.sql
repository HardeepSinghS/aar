/*
Annotations:
file_name: "72_dataiku_aar_passthrough_acct_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_casa_daily_passthrough_acct_ind"
outputs:
  - "dataiku_db.cddc_aar_entities_passthrough_acct_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303, L1308, L1134-1135, L1422-1423.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_passthrough_acct_ind_acctlevel
  is retired; this account-level daily-spike flag logic is folded into 10_ent_br10_pass_thru_dly.sql:
    * subquery a -> CTE dly_hits (L92-106), which filters directly to qualifying hit days and computes n_days_hit
    * account-level rollup -> CTE dly_writeup (L108-125) + Final SELECT (L163)
- Key changes:
  * Fixes typo `passthough` -> `fl_dly_spike` (CAST to TINYINT, L163).
  * Anchors Final SELECT on elig_accts LEFT JOIN dly_writeup (L171-173) so eligible accounts with 0 qualifying
    daily transactions are preserved with fl_dly_spike = 0 (avoiding the need for FULL OUTER JOIN in file 74).
  * Carries standardized keys cal_dt, ucif (BIGINT), gcif (9-char LPAD), wrkf_id, industry_type, dly_dep_threshold.
*/

-- [PROD -> CTE: dly_hits (L92-106) + CTE: dly_writeup (L108-125) + Final SELECT (L163) in 10_ent_br10_pass_thru_dly.sql]
SELECT
    v_ucif_id                                                   -- [PROD] a.ucif (L147; BIGINT; also projects cal_dt, gcif, wrkf_id, industry_type)
    , acct_num                                                  -- [PROD] a.acct_num (L150)
    , v_legal_structure                                         -- [PROD] a.v_legal_structure (L151)
    , v_industry_desc                                           -- [PROD] a.v_industry_desc (L152)
    , v_org_size                                                -- [PROD] a.v_org_size (L154)
    , daily_deposit_threshold                                   -- [PROD] Renamed to a.dly_dep_threshold (L155)
    -- [PROD] Typo fixed (`passthough` -> `fl_dly_spike`), null-safe, and explicitly cast to TINYINT in Final SELECT (L163):
    --        CAST(CASE WHEN COALESCE(dw.n_days_hit, 0) >= 1 THEN 1 ELSE 0 END AS TINYINT) AS fl_dly_spike
    , CASE
         WHEN SUM(passthough_acct_ind) >=1
             THEN 1
         ELSE 0
      END AS passthough_acct_acctlevel_red_flag
FROM
(
    -- [PROD -> CTE: dly_hits (10_ent_br10_pass_thru_dly.sql L92-106)]
    -- [PROD] Instead of scanning all daily rows and flagging 1/0, CTE dly_hits filters directly with:
    --        WHERE d.dly_cr_amt >= a.dly_dep_threshold AND (d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0)) >= 0.9 (L104-105)
    --        and computes COUNT(*) OVER (PARTITION BY d.acct_num) AS n_days_hit (L100).
    SELECT
        *
        , CASE
             WHEN exceed_credit_threshold_ind = 1 AND exceed_debit_credit_ratio_ind = 1
                 THEN 1
             ELSE 0
         END AS passthough_acct_ind                             -- [PROD] Replaced by WHERE filter + n_days_hit in CTE dly_hits (L100, L104-105)
    -- [PROD] Replaced dev UNION table with CTE dly_pass_thru_txns INNER JOIN elig_accts (L101-103)
    FROM dataiku_db.${projectKey}_casa_daily_passthrough_acct_ind a
    WHERE year = '${pipeline_run_year}'                         -- [PROD] Partition filter handled upstream via cal_dt = '${business_date_key}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
-- [PROD] Account-level grouping performed by acct_num in CTE dly_writeup (L124) and LEFT JOINed to elig_accts (L171-173)
GROUP BY
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
;
