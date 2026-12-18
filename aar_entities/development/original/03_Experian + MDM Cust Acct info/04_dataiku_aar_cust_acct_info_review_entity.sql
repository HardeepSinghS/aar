/*
Annotations:
file_name: "04_dataiku_aar_cust_acct_info_review_entity.sql"
file_type: "sql"
dataiku_zone: "Experian + MDM Cust Acct info"
inputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
  - "dataiku_db.cddc_aar_entities_cust_account_prod_mapping"
  - "mo_acct_bal_hive MAPS TO my_edev_td_hdp_transit.mo_acct_bal"
outputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/02_ent_cust_acct_rel_dly_snap.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  (Mirrors my_eprd_tb_fcc_cdd.CUST_ACCT_REL_DLY_SNAP in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L170-294).
- Consolidates 4 dev files (03a, 03b, 04, and 46_annual_adb_acctlevel) into one CUSTOMER_ACCOUNT snapshot:
    * subquery a (mdm_cust_info_review_entity) -> CTE cust_prfl (L21-25, ENT_CUST_PRFL_DLY_SNAP)
    * subquery b outer (cust_account_prod_mapping) -> CTE acct_prod (L27-49, acct_mo_snap + prod_mo_snap)
    * subquery b inner (mo_acct_bal_hive)      -> CTE latest_bal (L51-59, my_eprd_td_hdp_transit.mo_acct_bal)
    * (from 46_dataiku_aar_annual_adb_acctlevel) -> CTE annual_adb (L61-76)
    * outer SELECT + categorization + TD filter -> CTE acct_categorized (L78-167)
    * (from 03a_dataiku_aar_cust_product_holding) -> CTE cust_product_holding (L169-175)
    * Final SELECT (L177-190): adds cust_prod_hldng and acct_24m_elig_ind.
- Key bugfixes & enhancements:
    * Join key changed from CAST(a.gcif AS INT) = CAST(b.gcif AS INT) to
      c.cust_id = CAST(a.prmry_cust_id AS STRING) (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
      CUST_ACCT_REL_DLY_SNAP, L171; eliminates GCIF INT-cast mismatch).
    * NULL-safety bugfix in CASA categorization: COALESCE(a.acct_sub_type, '') <> 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT'
      (dev `!=` silently dropped CASA accounts where acct_sub_type IS NULL into 'Other products').
    * Removed premature `AND bal_outst_globl_amt > 0` inside latest_bal so zero/non-positive balances are retained
      in bal_oust_amt while Term Deposits balance filtering stays in acct_categorized WHERE (L164-166).
*/

-- [PROD -> CTE: acct_categorized (02_ent_cust_acct_rel_dly_snap.sql L78-167) + Final SELECT (L177-190)]
-- [PROD] New columns added to mirror AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_ACCT_REL_DLY_SNAP) & serve downstream BRs/WL:
--        * c.cal_dt, a.me_dt, c.rview_prd, c.v_prty_clas (Cols 1, 2, 7, 9; L174-182)
--        * c.update_dt, c.experian_single_cp_ind, c.redw_single_cp_ind (carried from ENT_CUST_PRFL_DLY_SNAP)
--        * acct_age_days = CAST(DATEDIFF(COALESCE(a.acct_clsd_dt, c.txn_end_dt), a.acct_opnd_dt) AS INT) (L129-131; mirrors Col 35 L208-231)
--        * bal_oust_amt = CAST(lb.bal_oust_amt AS DECIMAL(20,2)), lb.bal_me_dt (L137-138; mirrors Col 49 L286; feeds 11_ent_non_casa_oos_ases.sql)
--        * anl_adb = CAST(adb.anl_adb AS DECIMAL(20,2)), adb.n_months_adb_data (L139-140; mirrors Col 50 L287; feeds 06_ent_br6_pass_thru_indstry.sql)
--        * cph.cust_prod_hldng (L179; folded from 03a)
--        * acct_24m_elig_ind = CAST(CASE WHEN prod_hldng_type = 'CASA' AND MONTHS_BETWEEN(txn_end_dt, acct_opnd_dt) >= 24 THEN 1 ELSE 0 END AS TINYINT) (L180-186)
SELECT

    a.v_ucif_id                                                             -- [PROD] c.ucif (BIGINT; CUST_ACCT_REL_DLY_SNAP Col 4 UCIF, L177)
    , a.workflow_id                                                         -- [PROD] c.wrkf_id (Col 5 WRKF_ID, L178)
    , a.review_period_start_dt                                              -- [PROD] c.txn_strt_dt (DATE; Col 10 TXN_STRT_DT, L183)
    , a.review_period_end_dt                                                -- [PROD] c.txn_end_dt  (DATE; Col 11 TXN_END_DT, L184)
    , a.previous_12months_start_dt                                          -- [PROD] c.p12m_strt_dt (DATE; Col 45 P12M_STRT_DT, L282)
    , a.previous_12months_end_dt                                            -- [PROD] c.p12m_end_dt  (DATE; Col 46 P12M_END_DT, L283)
    , a.gcif                                                                -- [PROD] c.gcif (9-char LPAD STRING; Col 3 GCIF, L176)
    , a.cust_id                                                             -- [PROD] c.cust_id (STRING; Col 6 CUST_ID, L179)
    , a.v_regd_party_name                                                   -- [PROD] c.nm (Col 8 NM, L181)
    , a.active_ind                                                          -- [PROD] c.active_ind
    , a.v_legal_structure                                                   -- [PROD] c.v_legal_structure
    , a.id_expiry_dt                                                        -- [PROD] c.expiry_dt (renamed in ENT_CUST_PRFL_DLY_SNAP)
    , a.status                                                              -- [PROD] c.status
    , a.nature_of_business                                                  -- [PROD] c.nature_of_business
    , a.v_industry_code                                                     -- [PROD] c.v_industr_cd (renamed in ENT_CUST_PRFL_DLY_SNAP)
    , a.v_industry_desc                                                     -- [PROD] c.v_industry_desc
    , a.industry_type_mapped                                                -- [PROD] c.industry_type (renamed in ENT_CUST_PRFL_DLY_SNAP)
    , a.v_org_size                                                          -- [PROD] c.v_org_size
    , a.n_directors                                                         -- [PROD] c.n_directors (consolidated Experian + REDW in ENT_CUST_PRFL_DLY_SNAP)
    , a.sole_director_name                                                  -- [PROD] c.sole_director_name
    , a.sole_director_id_consolidated                                       -- [PROD] c.sole_director_id_consolidated
    , a.shareholder_name                                                    -- [PROD] c.shareholder_name
    , a.shareholder_id_consolidated                                         -- [PROD] c.shareholder_id_consolidated
    , a.shareholder_shares_perc                                             -- [PROD] c.shareholder_shares_perc
    , a.financial_year_end                                                  -- [PROD] c.financial_year_end
    , a.financial_revenue                                                   -- [PROD] Dropped as standalone column; consolidated into c.annual_sales_turnover in ENT_CUST_PRFL_DLY_SNAP
    , a.financial_paidup_capital                                            -- [PROD] Dropped as standalone column; consolidated into c.paidup_capital in ENT_CUST_PRFL_DLY_SNAP
    , a.single_cp_ind                                                       -- [PROD] c.single_cp_ind (combined Experian + REDW TINYINT; also carries experian_single_cp_ind & redw_single_cp_ind)
    , a.v_final_al                                                          -- [PROD] c.v_final_al
    , a.incorp_dt_consolidated                                              -- [PROD] c.incorp_dt
    , a.consolidated_ast                                                    -- [PROD] c.annual_sales_turnover (DECIMAL(20,2))
    , a.ast_source                                                          -- [PROD] c.ast_src
    , a.ast_data_available_ind                                              -- [PROD] c.ast_data_avail_ind (TINYINT)
    , a.consolidated_paidup_capital                                         -- [PROD] c.paidup_capital (DECIMAL(20,2))
    , a.paidup_capital_source                                               -- [PROD] c.paidup_cap_src
    , a.paid_up_capital_data_available_ind                                  -- [PROD] c.paidup_cap_avail_ind (TINYINT)

    , b.acct_id                                                             -- [PROD] a.acct_id (BIGINT; Col 25 ACCT_ID, L198)
    , b.acct_num                                                            -- [PROD] a.acct_num (STRING; Col 33 ACCT_NUM, L206)
    , b.acct_sts                                                            -- [PROD] a.acct_sts (Col 28 ACCT_STS, L201)
    , b.acct_clsd_ind                                                       -- [PROD] a.acct_clsd_ind (Col 31 ACCT_CLSD_IND, L204)
    , b.acct_clsd_dt                                                        -- [PROD] a.acct_clsd_dt (DATE; Col 32 ACCT_CLSD_DT, L205)
    , b.prod_id                                                             -- [PROD] a.prod_id (BIGINT; Col 29 PROD_ID, L202)
    , b.prod_cd                                                             -- [PROD] a.prod_cd

    , b.acct_opnd_dt                                                        -- [PROD] a.acct_opnd_dt (DATE; Col 34 ACCT_OPND_DT, L207)
    , b.acct_type                                                           -- [PROD] a.acct_type (Col 26 ACCT_TYPE, L199)
    , b.acct_sub_type                                                       -- [PROD] a.acct_sub_type (Col 36 ACCT_SUB_TYPE, L232)
    , b.prod_desc                                                           -- [PROD] a.prod_desc
    , b.prod_level4_desc                                                    -- [PROD] a.prod_level4_desc (Col 47 PROD_LEVEL4_DESC, L284)
    , b.prod_level5_desc                                                    -- [PROD] a.prod_level5_desc (Col 48 PROD_LEVEL5_DESC, L285)

    -- [PROD] Product holding classification in CTE acct_categorized (02_ent_cust_acct_rel_dly_snap.sql L141-154)
    --        Renamed AS prod_hldng_type (mirrors AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_ACCT_REL_DLY_SNAP Col 39/51, L235 & L288).
    , CASE
         -- [PROD] Bugfix: COALESCE(a.acct_sub_type, '') <> 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT'
         --        (prevents CASA accounts with NULL acct_sub_type from failing != and falling into 'Other products').
         WHEN (b.prod_level4_desc in ('Savings', 'Current Account', 'OD') AND b.acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT')
             THEN 'CASA'
         -- [PROD] Uses lb.bal_oust_amt (from CTE latest_bal); retains THEN NULL (zero/null-balance Term Deposits are excluded by WHERE L164-166).
         WHEN b.prod_level4_desc = 'Term Deposits' AND (bal_outst_globl_amt = 0 OR bal_outst_globl_amt is null)
             THEN null
         WHEN TRIM(b.prod_level5_desc) in ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards') OR (b.prod_level4_desc = 'Term Deposits' AND bal_outst_globl_amt > 0)
             THEN 'Non CASA'
         WHEN acct_num is null
             THEN 'No product holding'
         ELSE 'Other products'
     END AS product_casa_category                                           -- [PROD] Renamed AS prod_hldng_type
FROM
(
    -- [PROD -> CTE: cust_prfl (02_ent_cust_acct_rel_dly_snap.sql L21-25)]
    SELECT *
    FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity               -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE year = '${pipeline_run_year}'                                     -- [PROD] Replaced year/month/day partition filter with WHERE cal_dt = '${business_date_key}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD] Flattened in CTE acct_categorized (L156-166): joins CTE acct_prod (L27-49) and CTE latest_bal (L51-59)
    --        separately to cust_prfl instead of nesting balance inside a single pre-filtered subquery b.
    SELECT
         a.acct_id
        , a.acct_num
        , a.acct_sts
        , a.acct_clsd_ind
        , a.acct_clsd_dt
        , a.prod_id
        , a.prod_cd
        , a.gcif

        , a.acct_opnd_dt
        , a.acct_type
        , a.acct_sub_type
        , a.prod_desc
        , a.prod_level4_desc
        , a.prod_level5_desc
        , bal_outst_globl_amt                                               -- [PROD] Projected as CAST(lb.bal_oust_amt AS DECIMAL(20,2)) AS bal_oust_amt + lb.bal_me_dt
    FROM dataiku_db.${projectKey}_cust_account_prod_mapping a               -- [PROD] Replaced with CTE acct_prod (02_ent_cust_acct_rel_dly_snap.sql L27-49)
    LEFT JOIN
    (
        -- [PROD -> CTE: latest_bal (02_ent_cust_acct_rel_dly_snap.sql L51-59)]
        SELECT
            acct_id

            , bal_outst_globl_amt                                           -- [PROD] Aliased AS bal_oust_amt (Col 49 BAL_OUST_AMT, L286); also selects me_dt AS bal_me_dt
    FROM dataiku_db.${projectKey}_mo_acct_bal_hive a                        -- [PROD] Replaced with my_eprd_td_hdp_transit.mo_acct_bal + AND me_dt = '${base_mo_table_refresh_dates}'
    WHERE record_deleted_flag = 0
    AND bal_outst_globl_amt > 0                                             -- [PROD] Removed premature > 0 filter from latest_bal so actual balance is kept on output (TD > 0 check remains at L166)
    ) b
    ON a.acct_id = b.acct_id                                                -- [PROD] ON a.acct_id = lb.acct_id (L160)
    WHERE prod_level4_desc != 'Term Deposits'                               -- [PROD] Moved to outer WHERE of CTE acct_categorized (L164-166) using lb.bal_oust_amt > 0
    OR prod_level4_desc is null
    OR (prod_level4_desc = 'Term Deposits'  AND bal_outst_globl_amt > 0)
) b
-- [PROD] Join key fix (02_ent_cust_acct_rel_dly_snap.sql L157-158):
--        Replaced CAST(gcif AS INT) join with ON c.cust_id = CAST(a.prmry_cust_id AS STRING)
--        AND (a.acct_clsd_dt IS NULL OR a.acct_clsd_dt > c.txn_strt_dt)
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_ACCT_REL_DLY_SNAP, L171: cust_info.cust_id = acct.prmry_cust_id;
--        CUST_ID STRING at L179 vs PRMRY_CUST_ID BIGINT at L203).
ON CAST(a.gcif as int) = CAST(b.gcif as int)
AND (b.acct_clsd_dt IS NULL OR b.acct_clsd_dt > review_period_start_dt)
;
