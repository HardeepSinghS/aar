/*
Annotations:
file_name: "84_dataiku_aar_final_business_rule_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule consolidated - acctlevel"
inputs:
  - "dataiku_db.cddc_aar_entities_new_corp_excessive_deposit_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_suspicious_txn_desc_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_excessive_deposit_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_passthrough_acct_flag_acctlevel"
  - "dataiku_db.cddc_aar_entities_excess_foreign_inward_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_active_hp_mortgage_accounts"
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_agg"
  - "dataiku_db.cddc_aar_entities_pass_through_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_rf_cards_gcif"
  - "dataiku_db.cddc_aar_entities_suspicious_counterparty_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_active_fd_accounts"
  - "dataiku_db.cddc_aar_entities_single_cp_excessive_txn_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_cust_product_holding_info_review_entity"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_final_business_rule_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/12_ent_acct_risk_prfl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_ACCT_RISK_PRFL
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1337-1599).
- Standalone intermediate table dataiku_db.cddc_aar_entities_final_business_rule_acctlevel is retired;
  this file is consolidated with file 86 (and account-level whitelist/comment merge from file 88)
  into 12_ent_acct_risk_prfl.sql:
    * Main SELECT + 14 LEFT JOINs -> CTE acct_rules (L27-157), reading directly from production
      my_eprd_tb_fcc_cdd.ENT_* tables filtered by cal_dt = '${business_date_key}' (no wrapper subqueries
      and no Dataiku year/month/day run partitions).
    * Also adds LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL_ACCT_SUMMARY wl (L134-135) for acct_whitelst_ind
      and fnl_whitelst_comt (L62-63), eliminating the separate whitelist merge in file 88.
    * Subqueries l (active_fd), m (active_hp_mortgage), n (rf_cards_gcif) -> Consolidated into a single
      LEFT JOIN my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES oos ON a.acct_num = oos.acct_num (L154-155).
    * Subquery j (cust_product_holding_info_review_entity) -> Retired; cust_prod_hldng is already on
      ENT_CUST_ACCT_REL_DLY_SNAP (L42), removing the CAST(gcif AS INT) join.
    * Hit-count rollups & comments -> CTE comments_built (L159-218) + Final SELECT (L220-241).
- Key bugfixes in prod (see 12_ent_acct_risk_prfl.sql L125):
    1. Dead Credit/Charge Card bug (dev L132, L166): Dev checked a.product_casa_category = 'credit/charge cards',
       which never matched ('Credit Cards'/'Charge Cards' live in prod_level5_desc; product_casa_category is
       'CASA'/'Non CASA'/'Other products'), making credit_charge_card_red_flag always 0. Fixed in
       11_ent_non_casa_oos_ases.sql L142 and exposed as fl_oos_suspc_cc (L132).
    2. Broken oos_rf_hit bug (dev L164-165): Dev wrote `l.acct_num is not null = 1 OR m.acct_num = 1`
       (comparing account number string to 1, silently dropping loan red flags). Fixed to clean integer sum
       (fl_oos_fd_dep + fl_oos_suspc_ln_hp + fl_oos_suspc_cc) AS oos_rf_hit (L165).
    3. Typo & type hardening: Fixed `annnual_credit_ast_ratio` -> `anl_cr_ast_ratio` (L67);
       all rule flags explicitly typed via COALESCE(..., CAST(0 AS TINYINT)) to match ACCT_RISK_PRFL
       (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1433-1596).
*/

-- [PROD -> CTE: acct_rules (12_ent_acct_risk_prfl.sql L27-157)]
-- [PROD] New base keys added from ENT_CUST_ACCT_REL_DLY_SNAP to mirror ACCT_RISK_PRFL Cols 1-6 (L1338-1343):
--        a.cal_dt, a.wrkf_id, a.cust_id, a.rview_prd (replaces review_period_start_dt/end_dt);
--        also adds wl.acct_whitelst_ind and wl.fnl_whitelst_comt from ENT_WL_ACCT_SUMMARY (L62-63).
SELECT
    a.gcif
    , a.v_ucif_id                                                                 -- [PROD] Renamed to a.ucif (BIGINT; ACCT_RISK_PRFL Col 3 UCIF, L1340)
    , a.review_period_start_dt                                                    -- [PROD] Replaced by pre-formatted a.rview_prd (L34; ACCT_RISK_PRFL Col 6, L1343)
    , a.review_period_end_dt                                                      -- [PROD] Replaced by pre-formatted a.rview_prd (L34)
    , a.v_regd_party_name                                                         -- [PROD] Renamed to a.nm (L35)
    , a.active_ind
    , a.v_legal_structure
    , a.v_industry_desc
    , a.industry_type_mapped                                                      -- [PROD] Renamed to a.industry_type (L39)
    , a.v_org_size
    , a.v_final_al
    , j.customer_product_holding                                                  -- [PROD] Sourced directly from a.cust_prod_hldng on ENT_CUST_ACCT_REL_DLY_SNAP (L42); join j retired
    , a.acct_num
    , a.acct_sts
    , a.acct_clsd_ind
    , a.acct_clsd_dt
    , a.prod_id
    , a.prod_cd
    , a.acct_type
    , a.prod_desc
    , a.acct_sub_type
    , prod_level4_desc
    , prod_level5_desc
    , a.product_casa_category                                                     -- [PROD] Renamed to a.prod_hldng_type (L55; ACCT_RISK_PRFL Col 9 PROD_HLDNG_TYPE, L1346)

    , a.incorp_dt_consolidated                                                    -- [PROD] Renamed to a.incorp_dt (L56)
    , a.financial_year_end
    , a.consolidated_ast                                                          -- [PROD] Renamed to a.annual_sales_turnover (L58)
    , a.ast_data_available_ind                                                    -- [PROD] Renamed to a.ast_data_avail_ind (L59)
    , a.consolidated_paidup_capital                                               -- [PROD] Renamed to a.paidup_capital (L60)
    , a.paid_up_capital_data_available_ind                                        -- [PROD] Renamed to a.paidup_cap_avail_ind (L61)


    -- [PROD] BR1 columns from my_eprd_tb_fcc_cdd.ENT_BR1_EXCS_ANL_DEP br1 (L65-68):
    , b.total_qualified_credit_amt                                                -- [PROD] Renamed to br1.tot_qual_cr_amt (L66)
    , b.deposit_mode                                                              -- [PROD] Dropped (unused in comments or downstream tables)
    , b.annnual_credit_ast_ratio                                                  -- [PROD] Typo fixed ('annnual') & renamed to br1.anl_cr_ast_ratio (L67)
    , COALESCE(b.excessive_annual_deposit_acctlevel_red_flag, 0) AS excessive_annual_deposit_acctlevel_red_flag -- [PROD] COALESCE(br1.fl_br1_excs_anl_dep, CAST(0 AS TINYINT)) AS fl_br1_excs_anl_dep (L68)

    -- [PROD] BR2 columns from my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY br2 (grnlt='ACCOUNT', L70-79):
    --        Dev intermediate set columns below are dropped and replaced directly by writeup-ready top-10 arrays
    --        (top10_cntpty_nm_list, top10_dr_cnt_list, top10_dr_amt_list, top10_cr_cnt_list, top10_cr_amt_list,
    --         top10_v_final_al_list, top10_v_info_src_list, top10_v_rsltn_list), eliminating the extra join in file 86.
    , c.counterparty_name_set
    , c.total_suspicious_counterparty
    , c.credit_amount_set
    , c.credit_count_set


    , c.counterparty_industry_desc_set
    , c.counterparty_v_final_al_set
    , c.counterparty_v_info_source_set
    , c.counterparty_v_resolution_set


    , COALESCE(c.suspicious_counterparty_acctlevel_red_flag, 0) AS suspicious_counterparty_acctlevel_red_flag -- [PROD] COALESCE(br2.fl_br2_suspc_cntpty, CAST(0 AS TINYINT)) AS fl_br2_suspc_cntpty (L79)

    -- [PROD] BR3 columns from my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL br3 (grnlt='ACCOUNT', L81-85):
    , d.n_suspicious_desc_deposits                                                -- [PROD] Renamed to br3.n_suspc_desc_dep (L82)
    , d.ttl_suspicious_desc_amt                                                   -- [PROD] Renamed to br3.tot_suspc_desc_amt (L83)
    , d.suspicious_odd_narration                                                  -- [PROD] Renamed to br3.suspc_odd_narration (L84)
    , COALESCE(d.suspicious_desc_txn_acctlevel_red_flag, 0) AS suspicious_desc_txn_acctlevel_red_flag -- [PROD] COALESCE(br3.fl_br3_onln_gmbl, CAST(0 AS TINYINT)) AS fl_br3_onln_gmbl (L85)

    -- [PROD] BR5 columns from my_eprd_tb_fcc_cdd.ENT_BR5_IRREG_FGN_INWRD br5 (L87-90):
    , e.nature_of_business                                                        -- [PROD] Dropped here (sourced from ENT_CUST_PRFL_DLY_SNAP in 14_ent_aar_cust_review_summary.sql)
    , e.profit_non_profit_oriented_category                                       -- [PROD] Renamed to br5.prft_orient_cat (L88)
    , e.ttl_credit_txn_amt as ttl_foreign_dep_amt                                 -- [PROD] Renamed to br5.tot_fgn_inwrd_cr_amt (L89)


    , COALESCE(e.irregular_foreign_inward_acctlevel_red_flag, 0) AS irregular_foreign_inward_acctlevel_red_flag -- [PROD] COALESCE(br5.fl_br5_irreg_fgn_inwrd, CAST(0 AS TINYINT)) AS fl_br5_irreg_fgn_inwrd (L90)

    -- [PROD] BR6 columns from my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY br6 (L92-99):
    --        Dev intermediate metrics below are replaced by writeup-ready columns directly from ENT_BR6_PASS_THRU_INDSTRY:
    --        br6_n_days_hit, br6_txn_dt_list, br6_cr_amt_list, br6_dr_amt_list, br6_ratio_list, br6_anl_adb,
    --        eliminating the extra passthrough_acctlevel_industry_writeup join in file 86.
    , f.annual_ttl_credit_amt
    , f.annual_ttl_debit_amt
    , f.annual_debit_credit_ratio
    , f.daily_credit_rf_threshold
    , f.txn_date_set
    , f.avg_annual_adb
    , f.n_months_data as n_months_adb_data
    , f.low_annual_adb_acctlevel_ind
    , f.daily_pass_through_acctlevel_red_flag as daily_pass_through_acctlevel_ind
    , f.annual_pass_through_acctlevel_red_flag as annual_pass_through_acctlevel_ind

    , COALESCE(f.passthrough_acctlevel_red_flag, 0) AS pass_through_acctlevel_red_flag -- [PROD] COALESCE(br6.fl_br6_pass_thru, CAST(0 AS TINYINT)) AS fl_br6_pass_thru (L99)

    -- [PROD] BR7 columns from my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP br7 (grnlt='ACCOUNT', L101-104):
    , k.`ttl_credit_amt`                                                          -- [PROD] Renamed to br7.tot_cr_amt AS br7_tot_cr_amt (L102)
    , k.`ttl_debit_amt`                                                           -- [PROD] Renamed to br7.tot_dr_amt AS br7_tot_dr_amt (L103)
    , COALESCE(k.excessive_txn_single_cp_acctlevel_red_flag, 0) as excessive_txn_single_cp_acctlevel_red_flag -- [PROD] COALESCE(br7.fl_br7_min_paidup_single_cp, CAST(0 AS TINYINT)) AS fl_br7_min_paidup_single_cp (L104)

    -- [PROD] BR8 columns from my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP br8 (L106-108):
    , g.acct_opnd_dt                                                              -- [PROD] Sourced from base a.acct_opnd_dt (L47; avoids NULLs for non-BR8 accounts)
    , g.check_period_end_dt                                                       -- [PROD] Dropped (unused in comments or downstream)
    , ttl_deposit_amt                                                             -- [PROD] Renamed to br8.tot_dep_amt AS br8_tot_dep_amt (L107)
    , COALESCE(g.new_acct_annual_deposit_acctlevel_red_flag,0) as new_acct_annual_deposit_acctlevel_red_flag -- [PROD] COALESCE(br8.fl_br8_new_acct_excs_dep, CAST(0 AS TINYINT)) AS fl_br8_new_acct_excs_dep (L108)

    -- [PROD] BR9 columns from my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP br9 (L110-114):
    --        Also pulls writeup-ready mo_csh_dep_threshold, rf_txn_mo_list, rf_txn_mo_amt_list (eliminating join d in file 86).
    , COALESCE(h.excessive_cdm_cash_deposit_acctlevel_red_flag,0) as excessive_cdm_cash_deposit_acctlevel_red_flag -- [PROD] COALESCE(br9.fl_br9_excs_cdm_csh_dep, CAST(0 AS TINYINT)) AS fl_br9_excs_cdm_csh_dep (L114)

    -- [PROD] BR10 columns from my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY br10 (L116-123):
    --        Replaces intermediate fields below with writeup-ready br10_n_days_hit, br10_txn_dt_list,
    --        br10_cr_amt_list, br10_dr_amt_list, br10_ratio_list, tot_phys_csh_wdrw_cnt (eliminating join e in file 86).
    , i.daily_deposit_threshold
    , i.ttl_physical_cash_txn_cnt                                                 -- [PROD] Renamed to br10.tot_phys_csh_wdrw_cnt (L122)
    , i.ttl_physical_cash_txn_amt
    , i.passthough_acct_acctlevel_red_flag
    , i.excess_physical_cash_withdrawal_acctlevel_red_flag
    , COALESCE(i.final_passthrough_acctlevel_red_flag, 0) as final_passthrough_acctlevel_red_flag -- [PROD] COALESCE(br10.fl_br10_pass_thru_dly, CAST(0 AS TINYINT)) AS fl_br10_pass_thru_dly (L123)

    -- [PROD] Non-CASA OOS columns consolidated from single join my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES oos (L125-132):
    , l.bal_outst_globl_amt as term_dep_balance                                   -- [PROD] Unified with loan_balance into oos.curr_bal_amt (DECIMAL(20,2), L126)
    , CASE WHEN l.acct_num is not null THEN 1 else 0 end as oos_active_fd_ind     -- [PROD] COALESCE(oos.fl_oos_fd_dep, CAST(0 AS TINYINT)) AS fl_oos_fd_dep (L129)

    , CASE WHEN m.acct_num is not null then 1 else 0 end as oos_active_loan_ind   -- [PROD] COALESCE(oos.oos_active_ln_hp_ind, CAST(0 AS TINYINT)) AS oos_active_ln_hp_ind (L130)
    , m.cr_lmt_utilised_globl_amt as loan_cr_lmt_utilised                         -- [PROD] Renamed to oos.cr_lmt_amt (DECIMAL(20,2), L127)
    , m.bal_outst_globl_amt as loan_balance                                       -- [PROD] Unified into oos.curr_bal_amt (DECIMAL(20,2), L126)
    , m.acct_opnd_dt as loan_acct_opnd_dt                                         -- [PROD] Unified into base a.acct_opnd_dt (L47)
    , m.days_since_acct_opnd_dt as days_since_acct_opnd_dt                        -- [PROD] Dropped here (computed inside ENT_NON_CASA_OOS_ASES)
    , m.outstanding_bal_credit_limit_ratio                                        -- [PROD] Renamed to oos.outst_bal_cr_lmt_ratio (L128)
    , rf_loan_acct as loan_acct_red_flag                                          -- [PROD] COALESCE(oos.fl_oos_suspc_ln_hp, CAST(0 AS TINYINT)) AS fl_oos_suspc_ln_hp (L131)

    -- [PROD] CRITICAL BUGFIX (L125, L132): Dev checked a.product_casa_category = 'credit/charge cards' (always FALSE
    --        because product_casa_category only holds 'CASA'/'Non CASA'/'Other products'). Fixed in 11_ent_non_casa_oos_ases.sql L142
    --        using TRIM(a.prod_level5_desc) IN ('Credit Cards', 'Charge Cards') AND rc.gcif IS NOT NULL,
    --        projected here as COALESCE(oos.fl_oos_suspc_cc, CAST(0 AS TINYINT)) AS fl_oos_suspc_cc (L132).
    , CASE WHEN (a.product_casa_category = 'credit/charge cards' AND n.i_gcif > 0) THEN 1 ELSE 0 END AS credit_charge_card_red_flag


    -- [PROD] Dropped any_rf_info and any_rf_hit (L135-161); replaced in CTE comments_built (L162-164) by
    --        integer count casa_rf_hit = SUM of all 9 CASA flags (fl_br1 + fl_br2 + fl_br3 + fl_br5 + fl_br6 + fl_br7 + fl_br8 + fl_br9 + fl_br10).
    , CASE
         WHEN excessive_annual_deposit_acctlevel_red_flag is not null
         OR suspicious_counterparty_acctlevel_red_flag is not null
         OR suspicious_desc_txn_acctlevel_red_flag is not null
         OR irregular_foreign_inward_acctlevel_red_flag is not null
         OR passthrough_acctlevel_red_flag is not null
         OR new_acct_annual_deposit_acctlevel_red_flag is not null
         OR excessive_cdm_cash_deposit_acctlevel_red_flag is not null
         OR final_passthrough_acctlevel_red_flag is not null
         OR excessive_txn_single_cp_acctlevel_red_flag is not null
             THEN 1
         ELSE 0
      END AS any_rf_info

    , CASE
         WHEN excessive_annual_deposit_acctlevel_red_flag = 1
         OR suspicious_counterparty_acctlevel_red_flag = 1
         OR suspicious_desc_txn_acctlevel_red_flag = 1
         OR irregular_foreign_inward_acctlevel_red_flag = 1
         OR passthrough_acctlevel_red_flag = 1
         OR new_acct_annual_deposit_acctlevel_red_flag = 1
         OR excessive_cdm_cash_deposit_acctlevel_red_flag = 1
         OR final_passthrough_acctlevel_red_flag = 1
         OR excessive_txn_single_cp_acctlevel_red_flag = 1
             THEN 1
         ELSE 0
      END AS any_rf_hit

     -- [PROD] CRITICAL BUGFIX (L125, L165): Dev had malformed `l.acct_num is not null = 1`, broken `m.acct_num = 1`
     --        (comparing acct_num string to integer 1, silently dropping loan flags), and dead CC check.
     --        Replaced in CTE comments_built (L165) with (fl_oos_fd_dep + fl_oos_suspc_ln_hp + fl_oos_suspc_cc) AS oos_rf_hit.
     , CASE
          WHEN l.acct_num is not null = 1
          OR m.acct_num = 1
          OR (a.product_casa_category = 'credit/charge cards' AND n.i_gcif > 0)
              THEN 1
          ELSE 0
       END AS oos_rf_hit
FROM
(
    -- [PROD] Direct FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP a WHERE a.cal_dt = '${business_date_key}' (L133, L156).
    --        Also adds LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL_ACCT_SUMMARY wl ON a.acct_num = wl.acct_num AND wl.cal_dt = '${business_date_key}' (L134-135).
    SELECT *
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR1_EXCS_ANL_DEP br1 ON a.acct_num = br1.acct_num AND br1.cal_dt = '${business_date_key}' (L136-137)
    SELECT *
    FROM dataiku_db.${projectKey}_excessive_deposit_ind_acctlevel
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) b
ON a.acct_num = b.acct_number
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY br2 ON a.acct_num = br2.acct_num AND br2.grnlt = 'ACCOUNT' AND br2.cal_dt = '${business_date_key}' (L138-139)
    SELECT *
    FROM dataiku_db.${projectKey}_suspicious_counterparty_ind_acctlevel c
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) c
ON a.acct_num = c.acct_number
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL br3 ON a.acct_num = br3.acct_num AND br3.grnlt = 'ACCOUNT' AND br3.cal_dt = '${business_date_key}' (L140-141)
    SELECT *
    FROM dataiku_db.${projectKey}_suspicious_txn_desc_ind_acctlevel d
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) d
ON a.acct_num = d.acct_number
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR5_IRREG_FGN_INWRD br5 ON a.acct_num = br5.acct_num AND br5.cal_dt = '${business_date_key}' (L142-143)
    SELECT *
    FROM dataiku_db.${projectKey}_excess_foreign_inward_ind_acctlevel e
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) e
ON a.acct_num = e.acct_number
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY br6 ON a.acct_num = br6.acct_num AND br6.cal_dt = '${business_date_key}' (L144-145)
    SELECT *
    FROM dataiku_db.${projectKey}_pass_through_ind_acctlevel f
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) f
ON a.acct_num = f.acct_number
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP br8 ON a.acct_num = br8.acct_num AND br8.cal_dt = '${business_date_key}' (L148-149)
    SELECT *
    FROM dataiku_db.${projectKey}_new_corp_excessive_deposit_ind_acctlevel g
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) g
ON a.acct_num = g.acct_number
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP br9 ON a.acct_num = br9.acct_num AND br9.cal_dt = '${business_date_key}' (L150-151)
    SELECT *
    FROM dataiku_db.${projectKey}_excessive_cash_deposit_ind_acctlevel_agg h
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) h
ON a.acct_num = h.acct_num
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY br10 ON a.acct_num = br10.acct_num AND br10.cal_dt = '${business_date_key}' (L152-153)
    SELECT *
    FROM dataiku_db.${projectKey}_passthrough_acct_flag_acctlevel i
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) i
ON a.acct_num = i.acct_num
LEFT JOIN
(
    -- [PROD] Subquery j retired: cust_prod_hldng is already carried on ENT_CUST_ACCT_REL_DLY_SNAP (L42),
    --        removing this LEFT JOIN and CAST(a.gcif AS INT) = CAST(j.gcif AS INT).
    SELECT *
    FROM dataiku_db.${projectKey}_cust_product_holding_info_review_entity
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) j
ON CAST(a.gcif as int) = CAST(j.gcif as int)
LEFT JOIN
(
    -- [PROD] Direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP br7 ON a.acct_num = br7.acct_num AND br7.grnlt = 'ACCOUNT' AND br7.cal_dt = '${business_date_key}' (L146-147)
    SELECT *
    FROM dataiku_db.${projectKey}_single_cp_excessive_txn_ind_acctlevel
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) k
ON a.acct_num = k.acct_number

LEFT JOIN
(
    -- [PROD] Subqueries l (active_fd), m (active_hp_mortgage), and n (rf_cards_gcif) are consolidated into a single
    --        LEFT JOIN my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES oos ON a.acct_num = oos.acct_num AND oos.cal_dt = '${business_date_key}' (L154-155),
    --        eliminating the CAST(a.gcif AS INT) = CAST(n.i_gcif AS INT) join below.
    SELECT *
    FROM dataiku_db.${projectKey}_active_fd_accounts
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) l
ON a.acct_num = l.acct_num
LEFT JOIN
(
    SELECT *
    fROM dataiku_db.${projectKey}_active_hp_mortgage_accounts
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'

) m
ON a.acct_num = m.acct_num
LEFT JOIN
(
    SELECT *
    FROM dataiku_db.${projectKey}_rf_cards_gcif
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) n
ON CAST(a.gcif as int) = CAST(n.i_gcif as int)

;
