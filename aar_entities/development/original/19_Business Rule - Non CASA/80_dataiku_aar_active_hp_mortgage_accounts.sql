/*
Annotations:
file_name: "80_dataiku_aar_active_hp_mortgage_accounts.sql"
file_type: "sql"
dataiku_zone: "Business Rule - Non CASA"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "mo_acct_bal_hive MAPS TO my_edev_td_hdp_transit.mo_acct_bal"
  - "mo_acct_lmt_hive MAPS TO my_edev_td_hdp_transit.mo_acct_lmt"
outputs:
  - "dataiku_db.cddc_aar_entities_active_hp_mortgage_accounts"
  - "dataiku_db.cddc_aar_entities_"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/11_ent_non_casa_oos_ases.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
  (Mirrors my_eprd_tb_fcc_cdd.MO_SUSPC_CC_ASES + MO_SUSPC_LN_HP_ASES in
   AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1153-1209).
- Standalone intermediate table dataiku_db.cddc_aar_entities_active_hp_mortgage_accounts is retired;
  this file is consolidated with files 77-79 and 81-83 into 11_ent_non_casa_oos_ases.sql:
    * Subquery a (cust_acct_info_review_entity) -> CTE non_casa_accts (L25-44), reading
                                                   my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
                                                   WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'Non CASA'.
    * Subquery b (mo_acct_bal_hive)             -> Retired here; bal_oust_amt and bal_me_dt are already
                                                   enriched upstream in ENT_CUST_ACCT_REL_DLY_SNAP (L39-40).
    * Subquery c (mo_acct_lmt_hive)             -> CTE acct_lmt (L47-54), reading
                                                   my_eprd_td_hdp_transit.mo_acct_lmt with added partition
                                                   filter me_dt = '${base_mo_table_refresh_dates}'.
    * Outer SELECT + WHERE filter               -> Final SELECT (L105-151): retains all Non CASA rows and
                                                   converts the active/suspicious loan criteria into TINYINT
                                                   indicators oos_active_ln_hp_ind (L124-130) and
                                                   fl_oos_suspc_ln_hp (L131-139).
- Note vs Individual spec (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, MO_SUSPC_LN_HP_ASES L1196-1199):
    * Output amounts cast to DECIMAL(20,2) as curr_bal_amt & cr_lmt_amt (L118-119) and flag named
      fl_oos_suspc_ln_hp (L139) to match MO_SUSPC_LN_HP_ASES Cols 10, 11, 16 (L1196, L1199, L1209).
    * Entity pipeline uses mo_acct_lmt joined on acct_id (matching L1185-1186), without the
      ILA/LNS fallback (which uses LPAD(account_number, 12, '0') in Individual L1198).
*/

-- [PROD -> Final SELECT (11_ent_non_casa_oos_ases.sql L105-151)]
-- [PROD] Explicit column list replaces SELECT * (avoids duplicate acct_id columns from a, b, c);
--        casts bal_oust_amt -> CAST(a.bal_oust_amt AS DECIMAL(20,2)) AS curr_bal_amt (L118)
--        and l.cr_lmt_amt -> CAST(l.cr_lmt_amt AS DECIMAL(20,2)) AS cr_lmt_amt (L119).
SELECT
    *
    , DATEDIFF(bal_cal_dt, acct_opnd_dt) as days_since_acct_opnd_dt               -- [PROD] Uses a.bal_me_dt; renamed to days_since_acct_opnd (L117)
    -- [PROD] Dropped as standalone column; < 730 check is inlined inside fl_oos_suspc_ln_hp (L135).
    , CASE
         WHEN DATEDIFF(bal_cal_dt, acct_opnd_dt) < 730
             THEN 1
         ELSE 0
      END AS acct_opnd_less_than_2yrs_ind
    , ROUND(((bal_outst_globl_amt + 1) /(CR_LMT_UTILISED_GLOBL_AMT + 1)), 2) outstanding_bal_credit_limit_ratio -- [PROD] Renamed to outst_bal_cr_lmt_ratio (L120)
    -- [PROD] Cast to TINYINT & renamed to fl_oos_suspc_ln_hp (L131-139; mirrors MO_SUSPC_LN_HP_ASES Col 16, L1209);
    --        includes TRIM(a.prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')
    --        AND a.bal_oust_amt IS NOT NULL AND l.cr_lmt_amt IS NOT NULL directly in the CASE.
    , CASE
         WHEN DATEDIFF(bal_cal_dt, acct_opnd_dt) < 730 AND ROUND(((bal_outst_globl_amt + 1) /(CR_LMT_UTILISED_GLOBL_AMT + 1)), 2) <= 0.5
             THEN 1
         ELSE 0
      END AS rf_loan_acct
FROM
(
    -- [PROD -> CTE: non_casa_accts (11_ent_non_casa_oos_ases.sql L25-44)]
    SELECT
        v_ucif_id                                                                 -- [PROD] Renamed to ucif (BIGINT, L29)
        , gcif
        , cust_id
        , acct_id
        , acct_num
        , acct_sts                                                                -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
        , acct_clsd_ind                                                           -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
        , prod_cd                                                                 -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
        , acct_opnd_dt
        , prod_desc                                                               -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
    -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L41)
    --        filtered by WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'Non CASA' (L42-43).
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity a
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    -- [PROD] Moved from WHERE filter into oos_active_ln_hp_ind (L126) and fl_oos_suspc_ln_hp (L133) CASE expressions.
    AND TRIM(PROD_LEVEL5_DESC) in ('Floor Stocking', 'Hire Purchase', 'Mortgage')
) a
LEFT JOIN
(
    -- [PROD] Separate mo_acct_bal join retired: bal_oust_amt and bal_me_dt are already joined
    --        upstream in my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L39-40) with me_dt partition filter.
    SELECT
        acct_id
        , me_dt as bal_cal_dt
        , bal_outst_globl_amt

    FROM dataiku_db.${projectKey}_mo_acct_bal_hive b
    WHERE record_deleted_flag = 0
) b
ON a.acct_id = b.acct_id
LEFT JOIN
(
    -- [PROD -> CTE: acct_lmt (11_ent_non_casa_oos_ases.sql L47-54)]
    SELECT
        acct_id
        , cal_dt as credit_lmt_cal_dt                                             -- [PROD] Unused in outer SELECT; dropped
        , CR_LMT_UTILISED_GLOBL_AMT                                               -- [PROD] Aliased AS cr_lmt_amt (L50; matches MO_SUSPC_LN_HP_ASES Col 10, L1196)

    -- [PROD] Replaced dev Hive sync with my_eprd_td_hdp_transit.mo_acct_lmt (L51)
    --        and added missing partition filter AND me_dt = '${base_mo_table_refresh_dates}' (L53).
    FROM dataiku_db.${projectKey}_mo_acct_lmt_hive c
    WHERE RECORD_DELETED_FLAG = 0
) c
ON a.acct_id = c.acct_id                                                          -- [PROD] ON a.acct_id = l.acct_id (L148-149)
-- [PROD] Converted from row filter into TINYINT indicators oos_active_ln_hp_ind (L124-130)
--        and fl_oos_suspc_ln_hp (L131-139) so all Non CASA accounts remain in ENT_NON_CASA_OOS_ASES.
WHERE (bal_outst_globl_amt is not null AND CR_LMT_UTILISED_GLOBL_AMT is not null) ;
