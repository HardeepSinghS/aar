/*
Annotations:
file_name: "79_dataiku_aar_active_fd_accounts.sql"
file_type: "sql"
dataiku_zone: "Business Rule - Non CASA"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "mo_acct_bal_hive MAPS TO my_edev_td_hdp_transit.mo_acct_bal"
outputs:
  - "dataiku_db.cddc_aar_entities_active_fd_accounts"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/11_ent_non_casa_oos_ases.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
  (Mirrors my_eprd_tb_fcc_cdd.MO_SUSPC_CC_ASES + MO_SUSPC_LN_HP_ASES in
   AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1153-1209).
- Standalone intermediate table dataiku_db.cddc_aar_entities_active_fd_accounts is retired;
  this file is consolidated with files 77-78 and 80-83 into 11_ent_non_casa_oos_ases.sql:
    * Subquery a (cust_acct_info_review_entity) -> CTE non_casa_accts (L25-44), reading
                                                   my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
                                                   WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'Non CASA'.
    * Subquery b (mo_acct_bal_hive)             -> Retired here; bal_oust_amt and bal_me_dt are already
                                                   enriched upstream in ENT_CUST_ACCT_REL_DLY_SNAP (L39-40).
    * Outer SELECT + WHERE bal_outst_globl_amt > 0 -> Final SELECT (L105-151): instead of filtering to active FDs only,
                                                   retains all Non CASA accounts and emits TINYINT indicator
                                                   fl_oos_fd_dep (L121-123) + CAST(a.bal_oust_amt AS DECIMAL(20,2)) AS curr_bal_amt (L118).
*/

-- [PROD -> Final SELECT (11_ent_non_casa_oos_ases.sql L105-151)]
-- [PROD] Explicit column list replaces SELECT * (avoids duplicate acct_id column from a and b);
--        adds cal_dt, wrkf_id, rview_prd, acct_sub_type, prod_level4_desc, prod_level5_desc,
--        curr_bal_amt (DECIMAL(20,2)), and TINYINT flag fl_oos_fd_dep (L121-123).
SELECT
    *


FROM
(
-- [PROD -> CTE: non_casa_accts (11_ent_non_casa_oos_ases.sql L25-44)]
SELECT
    v_ucif_id                                                                     -- [PROD] Renamed to ucif (BIGINT, L29)
    , gcif
    , cust_id
    , acct_id
    , acct_num
    , acct_sts                                                                    -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES (carried on ENT_CUST_ACCT_REL_DLY_SNAP)
    , acct_clsd_ind                                                               -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
    , prod_cd                                                                     -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
    , acct_opnd_dt
    , prod_desc                                                                   -- [PROD] Dropped from ENT_NON_CASA_OOS_ASES
-- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L41)
--        filtered by WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'Non CASA' (L42-43).
FROM dataiku_db.${projectKey}_cust_acct_info_review_entity a
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
-- [PROD] Moved from WHERE filter into fl_oos_fd_dep CASE expression (L122):
--        CASE WHEN a.prod_level4_desc = 'Term Deposits' AND a.bal_oust_amt > 0 THEN 1 ELSE 0 END
AND PROD_LEVEL4_DESC = 'Term Deposits'
) a
LEFT JOIN
(
    -- [PROD] Separate mo_acct_bal join retired: bal_oust_amt and bal_me_dt are already joined
    --        upstream in my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L39-40) with me_dt partition filter.
    SELECT
        acct_id
        , me_dt
        , bal_outst_globl_amt

    FROM dataiku_db.${projectKey}_mo_acct_bal_hive a
    WHERE record_deleted_flag = 0
) b
ON a.acct_id = b.acct_id
-- [PROD] Converted from row filter into TINYINT flag fl_oos_fd_dep (L121-123) on all Non CASA accounts:
--        CAST(CASE WHEN a.prod_level4_desc = 'Term Deposits' AND a.bal_oust_amt > 0 THEN 1 ELSE 0 END AS TINYINT) AS fl_oos_fd_dep
--        (Mirrors AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, ACCT_RISK_PRFL L1555 FL_OOS_FD_YES / CUST_RISK_PRFL L1334 FL_OOS_FD_DEP).
WHERE bal_outst_globl_amt > 0 ;
