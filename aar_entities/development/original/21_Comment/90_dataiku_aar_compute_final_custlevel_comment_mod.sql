/*
Annotations:
file_name: "90_dataiku_aar_compute_final_custlevel_comment_mod.sql"
file_type: "sql"
dataiku_zone: "Comment"
inputs:
  - "dataiku_db.cddc_aar_entities_custlevel_comment_mod_incl_custlevel_rules"
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
  - "dataiku_db.cddc_aar_entities_cust_product_holding_info_review_entity"
  - "dataiku_db.cddc_aar_entities_custlevel_ttl_annual_deposit"
outputs:
  - "dataiku_db.cddc_aar_entities_final_custlevel_comment_mod"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/14_ent_aar_cust_review_summary.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_AAR_CUST_REVIEW_SUMMARY
  (Mirrors my_eprd_tb_fcc_cdd.AAR_CUST_REVIEW_SUMMARY in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1628-1637).
- Subquery-to-CTE mapping in 14_ent_aar_cust_review_summary.sql:
    * Subquery a (mdm_cust_info_review_entity)             -> CTE cust_prfl (L16-20), reading
                                                              my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
                                                              WHERE cal_dt = '${business_date_key}'.
    * Subquery c (custlevel_comment_mod_incl_custlevel_rules)-> CTE cust_risk (L22-26), reading
                                                              my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
                                                              WHERE cal_dt = '${business_date_key}'.
    * Subquery d (cust_product_holding_info_review_entity) -> Retired; ENT_CUST_RISK_PRFL.cncld already
                                                              includes the ': Not applicable' fallback for
                                                              customers with accounts, and L55 uses
                                                              COALESCE(r.cncld, 'No product holding: Not applicable').
    * Subquery b (custlevel_ttl_annual_deposit)            -> Retired; tot_anl_dep_amt is already computed
                                                              (with valid_txn_ind = 1) inside ENT_CUST_RISK_PRFL.
    * Outer SELECT                                         -> Final SELECT (L28-76), joined ON p.ucif = r.ucif
                                                              (BIGINT UCIF join replacing CAST(gcif AS INT)).
- Key fixes & schema alignments:
    1. INT overflow bugfix (L38-39, L49): CAST(consolidated_ast AS INT) and CAST(consolidated_paidup_capital AS INT)
       replaced with CAST(... AS BIGINT) so entity revenues/paid-up capital > 2.14B RM do not overflow.
    2. Output schema mirrors AAR_CUST_REVIEW_SUMMARY (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1628-1637):
       wrkf_id, CAST(p.ucif AS STRING) AS ucif, cust_info, ta_comt_cmbn, gos_rsn_cmbn, cncld,
       fl_writeup, fnl_sts, v_inst_cd (replaces feedback), plus cal_dt and entity profile columns.
    3. Formatting: total_annual_deposit formatted via FORMAT_NUMBER(..., 2) in both standalone column and cust_info;
       DATE fields explicitly cast to STRING in cust_info; trailing space stripped from cust_info.
*/

-- [PROD -> Final SELECT (14_ent_aar_cust_review_summary.sql L28-76)]
-- [PROD] New column added first: p.cal_dt (L29).
SELECT
    a.workflow_id                                                                 -- [PROD] Renamed to p.wrkf_id AS wrkf_id (AAR_CUST_REVIEW_SUMMARY Col 1 WRKF_ID, L1629)
    , a.v_ucif_id                                                                 -- [PROD] CAST(p.ucif AS STRING) AS ucif (AAR_CUST_REVIEW_SUMMARY Col 2 UCIF STRING, L1630)
    , a.gcif                                                                      -- [PROD] p.gcif AS gcif (L32)
    , a.v_regd_party_name                                                         -- [PROD] Renamed to p.nm AS nm (L33)
    , a.incorp_dt_consolidated                                                    -- [PROD] Renamed to p.incorp_dt AS incorp_dt (L34)
    , a.v_legal_structure                                                         -- [PROD] p.v_legal_structure (L35)
    , a.v_industry_desc                                                           -- [PROD] p.v_industry_desc (L36)
    , nature_of_business                                                          -- [PROD] Qualified as p.nature_of_business (L37)

    -- [PROD] Bugfix: CAST(... AS INT) -> CAST(... AS BIGINT) to prevent 32-bit INT overflow on large entity figures (L38-39).
    , FORMAT_NUMBER(CAST(a.consolidated_ast as int), 0) as annual_sales_turnover_declared -- [PROD] FORMAT_NUMBER(CAST(p.annual_sales_turnover AS BIGINT), 0) AS annual_sales_turnover_declared (L38)
    , FORMAT_NUMBER(CAST(a.consolidated_paidup_capital as int), 0) AS paidup_capital      -- [PROD] FORMAT_NUMBER(CAST(p.paidup_capital AS BIGINT), 0) AS paidup_capital_declared (renamed, L39)
    , CONCAT(a.review_period_start_dt,  ' - ', a.review_period_end_dt) as review_period   -- [PROD] Uses pre-computed p.rview_prd AS rview_prd (L40)
    , COALESCE(b.ttl_annual_deposit, 0) as total_annual_deposit                   -- [PROD] Formatted: FORMAT_NUMBER(COALESCE(r.tot_anl_dep_amt, 0.0), 2) AS total_annual_deposit (L41; now sourced from ENT_CUST_RISK_PRFL)
    -- [PROD -> L42-52 (mirrors AAR_CUST_REVIEW_SUMMARY Col 3 CUST_INFO, L1631)]:
    --        * Formats deposit via FORMAT_NUMBER(COALESCE(r.tot_anl_dep_amt, 0.0), 2) (L44)
    --        * Explicitly casts DATE columns: COALESCE(CAST(p.incorp_dt AS STRING), 'NA') (L45) and CAST(p.txn_end_dt AS STRING) (L50)
    --        * Bugfix: CAST(p.annual_sales_turnover AS BIGINT) instead of INT (L49)
    --        * Removes trailing space after '12.0 months.' (L51)
    , CONCAT
    (
        'Subject is an entity customer with total annual deposit of RM'
        , COALESCE(b.ttl_annual_deposit, 0)
        , ' incorporated on '
        , COALESCE(a.incorp_dt_consolidated, 'NA')
        , ' with legal structure declared as '
        , COALESCE(a.v_legal_structure, 'NA')
        , '. The industrial sector classification is '
        , COALESCE(a.v_industry_desc, 'NA')
        , ' with declared Annual Sales Turnover of RM'
        , COALESCE(FORMAT_NUMBER(CAST(a.consolidated_ast as int), 0), 'NA')
        , '. Review period ended '
        , a.review_period_end_dt
        , ' and covers 12.0 months. '
    ) as cust_info
    , c.ta_comment_combined                                                       -- [PROD] Renamed to r.ta_comt_cmbn AS ta_comt_cmbn (AAR_CUST_REVIEW_SUMMARY Col 4 TA_COMT_CMBN, L1632)
    , NULL as gos_reason_combined                                                 -- [PROD] Typed & renamed: CAST(NULL AS STRING) AS gos_rsn_cmbn (AAR_CUST_REVIEW_SUMMARY Col 5 GOS_RSN_CMBN, L1633)
    -- [PROD -> L55 (mirrors AAR_CUST_REVIEW_SUMMARY Col 6 CNCLD, L1634)]:
    --        Simplified to COALESCE(r.cncld, 'No product holding: Not applicable') AS cncld
    --        (eliminates dependency on cust_product_holding_info_review_entity subquery d).
    , CASE
         WHEN c.conclusion is not null
             THEN c.conclusion
         ELSE CONCAT(d.customer_product_holding, ': Not applicable')
      END AS conclusion
    , null as flag_writeup                                                        -- [PROD] Typed & renamed: CAST(NULL AS STRING) AS fl_writeup (AAR_CUST_REVIEW_SUMMARY Col 7 FL_WRITEUP, L1635)
    -- [PROD -> L57-72 (mirrors AAR_CUST_REVIEW_SUMMARY Col 8 FNL_STS, L1636)]:
    --        Renamed to fnl_sts; evaluates r.cncld and hardens LIKE check to UPPER(COALESCE(r.cncld, '')) LIKE '%OTHER PRODUCTS%' (L69).
    , CASE
         WHEN c.conclusion = 'CASA: CASA profile whitelisted'
             THEN 'Whitelist'
         WHEN c.conclusion = 'CASA: CASA Suspicious'
             THEN 'Suspicious'
         WHEN c.conclusion =  'CASA: CASA Non-Suspicious'
             THEN 'Non-Suspicious'
         WHEN c.conclusion = 'Non CASA: Non CASA Require Further Review'
             THEN 'Suspicious'
         WHEN  c.conclusion = 'Non CASA: Non CASA No Anomalies Detected'
             THEN 'Non-Suspicious'
         WHEN c.conclusion = 'CASA and Non CASA: CASA profile whitelisted ; Non CASA No Anomalies Detected'
             THEN 'Non-Suspicious'
         WHEN c.conclusion = 'CASA and Non CASA: CASA profile whitelisted ; Non CASA Require Further Review'
             THEN 'Suspicious'
         WHEN c.conclusion = 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA Require Further Review'
             THEN 'Suspicious'
         WHEN c.conclusion  = 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA No Anomalies Detected'
             THEN 'Non-Suspicious'
         WHEN c.conclusion = 'CASA and Non CASA: CASA Suspicious ; Non CASA No Anomalies Detected'
             THEN 'Suspicious'
         WHEN c.conclusion = 'CASA and Non CASA: CASA Suspicious ; Non CASA Require Further Review'
             THEN 'Suspicious'
         WHEN UPPER(c.conclusion) LIKE '%OTHER PRODUCTS%'
             THEN 'Suspicious'
         WHEN c.conclusion = 'No product holding'
             THEN 'Non-Suspicious'
        ELSE NULL
     END AS final_status
    , null as feedback                                                            -- [PROD] Replaced with CAST(NULL AS STRING) AS v_inst_cd (AAR_CUST_REVIEW_SUMMARY Col 9 V_INST_CD, L1637)
FROM
(
    -- [PROD -> CTE: cust_prfl (14_ent_aar_cust_review_summary.sql L16-20)]
    -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP WHERE cal_dt = '${business_date_key}'
    SELECT *
    FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity a
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD] Subquery d retired: product holding fallback no longer requires joining cust_product_holding_info_review_entity.
    SELECT *
    FROM dataiku_db.${projectKey}_cust_product_holding_info_review_entity d
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) d
ON a.v_ucif_id = d.v_ucif_id
LEFT JOIN
(
    -- [PROD] Subquery b retired: tot_anl_dep_amt is already computed inside my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
    --        (CTE cust_anl_dep in 13_ent_cust_risk_prfl.sql L69-79, with valid_txn_ind = 1 applied).
    SELECT *
    FROM dataiku_db.${projectKey}_custlevel_ttl_annual_deposit b
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) b
ON CAST(a.gcif as int) = CAST(b.gcif as int)
LEFT JOIN
(
    -- [PROD -> CTE: cust_risk (14_ent_aar_cust_review_summary.sql L22-26)]
    -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL WHERE cal_dt = '${business_date_key}'
    SELECT *
    FROM dataiku_db.${projectKey}_custlevel_comment_mod_incl_custlevel_rules c
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) c
-- [PROD] Replaced CAST(gcif AS INT) join with BIGINT UCIF join: ON p.ucif = r.ucif (L75-76)
ON CAST(a.gcif as int) = CAST(c.gcif as int)
;
