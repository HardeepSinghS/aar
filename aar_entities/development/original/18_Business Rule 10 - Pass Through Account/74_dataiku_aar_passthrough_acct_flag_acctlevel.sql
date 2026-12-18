/*
Annotations:
file_name: "74_dataiku_aar_passthrough_acct_flag_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_passthrough_acct_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_passthrough_account_cash_withdrawal_ind"
outputs:
  - "dataiku_db.cddc_aar_entities_passthrough_acct_flag_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303 CUST_RISK_PRFL.FL_8_ABNML_CSH_WDRW [tinyint]
   and L1308 CUST_RISK_PRFL.FL_13_IMMDT_WDRW [tinyint].)
- Standalone intermediate table dataiku_db.cddc_aar_entities_passthrough_acct_flag_acctlevel
  is retired; consolidated (together with writeup fields from 73 & 76) into Final SELECT (L145-176)
  of 10_ent_br10_pass_thru_dly.sql.
- Key changes:
  * Join refactor: replaces FULL OUTER JOIN between partial tables (which still dropped eligible accounts
    having neither daily qualifying txns nor physical cash withdrawals) with:
      FROM elig_accts a LEFT JOIN dly_writeup dw ON a.acct_num = dw.acct_num
                        LEFT JOIN phys_cash_wdrw pc ON a.acct_num = pc.acct_num (L171-175),
    preserving 100% of eligible accounts without needing COALESCE(a.*, b.*) on entity attributes.
  * Adds cal_dt, gcif, wrkf_id, industry_type, and writeup columns (n_days_hit, flgd_*_list).
  * Fixes typo `passthough` -> `fl_dly_spike`; casts all 3 flags to TINYINT and tot_phys_csh_wdrw_amt to DECIMAL(20,2),
    with COALESCE(..., 0) null-safety across counts, amounts, and flags.
*/

-- [PROD -> Final SELECT (10_ent_br10_pass_thru_dly.sql L145-176)]
-- [PROD] Also projects a.cal_dt (L146), a.gcif (L148), a.wrkf_id (L149), a.industry_type (L153),
--        and top-10 daily writeup columns n_days_hit / flgd_*_list (L156-160).
SELECT
    COALESCE(a.v_ucif_id, b.v_ucif_id) as v_ucif_id             -- [PROD] a.ucif directly from elig_accts (L147; BIGINT)
    , COALESCE(a.acct_num, b.acct_num) as acct_num              -- [PROD] a.acct_num directly from elig_accts (L150)
    , COALESCE(a.v_legal_structure, b.v_legal_structure) as v_legal_structure -- [PROD] a.v_legal_structure (L151)
    , COALESCE(a.v_industry_desc, b.v_industry_desc) as v_industry_desc       -- [PROD] a.v_industry_desc (L152)
    , COALESCE(a.v_org_size, b.v_org_size) as v_org_size                      -- [PROD] a.v_org_size (L154)
    , COALESCE(a.daily_deposit_threshold, b.daily_deposit_threshold) as daily_deposit_threshold -- [PROD] a.dly_dep_threshold (L155)
    , b.ttl_physical_cash_txn_cnt                               -- [PROD] COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) AS tot_phys_csh_wdrw_cnt (L161)
    -- [PROD] Null-safe + explicit DECIMAL(20,2) cast (L162):
    --        CAST(COALESCE(pc.tot_phys_csh_wdrw_amt, 0) AS DECIMAL(20,2)) AS tot_phys_csh_wdrw_amt
    , b.ttl_physical_cash_txn_amt
    -- [PROD] Typo fixed, null-safe, cast to TINYINT (L163):
    --        CAST(CASE WHEN COALESCE(dw.n_days_hit, 0) >= 1 THEN 1 ELSE 0 END AS TINYINT) AS fl_dly_spike
    , a.passthough_acct_acctlevel_red_flag
    -- [PROD] Null-safe, cast to TINYINT (L164):
    --        CAST(CASE WHEN COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) >= 300 THEN 1 ELSE 0 END AS TINYINT) AS fl_excs_phys_csh_wdrw
    , b.excess_physical_cash_withdrawal_acctlevel_red_flag
    -- [PROD] Renamed & cast to TINYINT (L165-170): fl_br10_pass_thru_dly
    --        (evaluated directly from COALESCE(dw.n_days_hit, 0) >= 1 OR COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) >= 300)
    , CASE
        WHEN passthough_acct_acctlevel_red_flag = 1 OR excess_physical_cash_withdrawal_acctlevel_red_flag = 1
            THEN 1
        ELSE 0
     END AS final_passthrough_acctlevel_red_flag
FROM
(
    -- [PROD] Replaced with elig_accts a LEFT JOIN dly_writeup dw ON a.acct_num = dw.acct_num (L171-173)
    SELECT *
    FROM dataiku_db.${projectKey}_passthrough_acct_ind_acctlevel a
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
-- [PROD] Replaced FULL OUTER JOIN with LEFT JOIN phys_cash_wdrw pc ON a.acct_num = pc.acct_num (L174-175)
--        anchored on elig_accts a so all eligible CASA accounts are retained.
FULL OUTER JOIN
(
    SELECT *
    FROM dataiku_db.${projectKey}_passthrough_account_cash_withdrawal_ind b
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) b
ON a.acct_num = b.acct_num
;
