/*
Annotations:
file_name: "76_dataiku_aar_passthough_acct_final_writeup_info.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_daily_passthrough_ind_acctlevel_writeup"
  - "dataiku_db.cddc_aar_entities_passthrough_acct_flag_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_passthough_acct_final_writeup_info"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW & list cols;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303, L1308, L1134-1135, L1422-1423.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_passthough_acct_final_writeup_info
  (note filename/table typo `passthough`) is retired; consolidated together with 74 into Final SELECT (L145-176)
  of 10_ent_br10_pass_thru_dly.sql.
- Key changes:
  * Filter removed: instead of filtering WHERE final_passthrough_acctlevel_red_flag = 1 (splitting flagged writeups
    from unflagged accounts), prod outputs ALL eligible CASA accounts in one unified table with TINYINT flags
    fl_dly_spike (L163), fl_excs_phys_csh_wdrw (L164), and fl_br10_pass_thru_dly (L165-170).
  * Joins elig_accts a LEFT JOIN dly_writeup dw LEFT JOIN phys_cash_wdrw pc (L171-175), extracting the 4 aligned
    writeup arrays directly via Spark SQL TRANSFORM(dw.top10_structs, x -> ...) with ARRAY('NA') defaults (L157-160).
  * Adds cal_dt, gcif, wrkf_id, industry_type, tot_phys_csh_wdrw_amt (DECIMAL(20,2)), and the 3 TINYINT flags.
  * Replaces n_txn_date_flagged (capped at 10) with full COALESCE(dw.n_days_hit, 0) AS n_days_hit (L156).
*/

-- [PROD -> Final SELECT (10_ent_br10_pass_thru_dly.sql L145-176)]
-- [PROD] Also projects a.cal_dt (L146), a.gcif (L148), a.wrkf_id (L149), a.industry_type (L153),
--        tot_phys_csh_wdrw_amt (L162, DECIMAL(20,2)), fl_dly_spike (L163), fl_excs_phys_csh_wdrw (L164),
--        and fl_br10_pass_thru_dly (L165-170).
SELECT
   a.v_ucif_id                                                  -- [PROD] a.ucif (L147; BIGINT)
   , a.acct_num                                                 -- [PROD] a.acct_num (L150)
   , a.v_legal_structure                                        -- [PROD] a.v_legal_structure (L151)
   , a.v_industry_desc                                          -- [PROD] a.v_industry_desc (L152)
   , a.v_org_size                                               -- [PROD] a.v_org_size (L154)
   , a.daily_deposit_threshold                                  -- [PROD] Renamed to a.dly_dep_threshold (L155)
   , COALESCE(a.ttl_physical_cash_txn_cnt, 0) as ttl_physical_cash_txn_cnt -- [PROD] COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) AS tot_phys_csh_wdrw_cnt (L161)
   -- [PROD] Extracted from sorted NAMED_STRUCT array via TRANSFORM() with ARRAY('NA') default (L157-160):
   , COALESCE(b.flagged_txn_date_set, ARRAY('NA')) as flagged_txn_date_set -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.dt), ARRAY('NA')) AS flgd_txn_dt_list (L157)
   , COALESCE(b.flagged_credit_amt_set, ARRAY('NA')) as flagged_credit_amt_set -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.cr), ARRAY('NA')) AS flgd_cr_amt_list (L158)
   , COALESCE(b.flagged_debit_amt_set, ARRAY('NA')) as flagged_debit_amt_set -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.dr), ARRAY('NA')) AS flgd_dr_amt_list (L159)
   , COALESCE(b.flagged_debit_credit_ratio_set, ARRAY('NA')) as flagged_debit_credit_ratio_set -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.ratio), ARRAY('NA')) AS flgd_ratio_list (L160)
   -- [PROD] Dropped capped n_txn_date_flagged (<=10); prod outputs full COALESCE(dw.n_days_hit, 0) AS n_days_hit (L156)
   , COALESCE(b.n_txn_date_flagged, 0) as n_txn_date_flagged

FROM
(
    -- [PROD] Replaced with elig_accts a LEFT JOIN phys_cash_wdrw pc ON a.acct_num = pc.acct_num (L171, L174-175)
    SELECT *
    FROM dataiku_db.${projectKey}_passthrough_acct_flag_acctlevel a
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
        -- [PROD] Flag-only filter removed; ENT_BR10_PASS_THRU_DLY retains all eligible accounts with TINYINT flag columns (L163-170)
        AND final_passthrough_acctlevel_red_flag = 1
) a
LEFT JOIN
(
    -- [PROD -> CTE: dly_writeup dw (10_ent_br10_pass_thru_dly.sql L108-125, joined at L172-173)]
    SELECT *
    FROM dataiku_db.${projectKey}_daily_passthrough_ind_acctlevel_writeup b
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) b
ON a.acct_num = b.acct_num                                      -- [PROD] ON a.acct_num = dw.acct_num (L173)
;
