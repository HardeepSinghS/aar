/*
================================================================================
FILE_NAME:                   14_ent_aar_cust_review_summary.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Comment (Final Pipeline Output)
REPLACES_FILES:              90_dataiku_aar_compute_final_custlevel_comment_mod.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.AAR_CUST_REVIEW_SUMMARY
GRANULARITY:                 CUSTOMER
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_AAR_CUST_REVIEW_SUMMARY
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
================================================================================
*/

WITH cust_prfl AS (
    SELECT *
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
),

cust_risk AS (
    SELECT *
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_RISK_PRFL
    WHERE cal_dt = '${business_date_key}'
)

SELECT
    p.cal_dt,
    p.wrkf_id                                                                   AS wrkf_id,
    CAST(p.ucif AS STRING)                                                      AS ucif,
    p.gcif                                                                      AS gcif,
    p.nm                                                                        AS nm,
    p.incorp_dt                                                                 AS incorp_dt,
    p.v_legal_structure                                                         AS v_legal_structure,
    p.v_industry_desc                                                           AS v_industry_desc,
    p.nature_of_business                                                        AS nature_of_business,
    FORMAT_NUMBER(CAST(p.annual_sales_turnover AS BIGINT), 0)                   AS annual_sales_turnover_declared,
    FORMAT_NUMBER(CAST(p.paidup_capital AS BIGINT), 0)                          AS paidup_capital_declared,
    p.rview_prd                                                                 AS rview_prd,
    FORMAT_NUMBER(COALESCE(r.tot_anl_dep_amt, 0.0), 2)                          AS total_annual_deposit,
    CONCAT(
        'Subject is an entity customer with total annual deposit of RM',
        FORMAT_NUMBER(COALESCE(r.tot_anl_dep_amt, 0.0), 2),
        ' incorporated on ', COALESCE(CAST(p.incorp_dt AS STRING), 'NA'),
        ' with legal structure declared as ', COALESCE(p.v_legal_structure, 'NA'),
        '. The industrial sector classification is ', COALESCE(p.v_industry_desc, 'NA'),
        ' with declared Annual Sales Turnover of RM',
        COALESCE(FORMAT_NUMBER(CAST(p.annual_sales_turnover AS BIGINT), 0), 'NA'),
        '. Review period ended ', CAST(p.txn_end_dt AS STRING),
        ' and covers 12.0 months.'
    )                                                                           AS cust_info,
    r.ta_comt_cmbn                                                              AS ta_comt_cmbn,
    CAST(NULL AS STRING)                                                        AS gos_rsn_cmbn,
    COALESCE(r.cncld, 'No product holding: Not applicable')                     AS cncld,
    CAST(NULL AS STRING)                                                        AS fl_writeup,
    CASE
        WHEN r.cncld = 'CASA: CASA profile whitelisted'                                                        THEN 'Whitelist'
        WHEN r.cncld = 'CASA: CASA Suspicious'                                                                 THEN 'Suspicious'
        WHEN r.cncld = 'CASA: CASA Non-Suspicious'                                                             THEN 'Non-Suspicious'
        WHEN r.cncld = 'Non CASA: Non CASA Require Further Review'                                             THEN 'Suspicious'
        WHEN r.cncld = 'Non CASA: Non CASA No Anomalies Detected'                                              THEN 'Non-Suspicious'
        WHEN r.cncld = 'CASA and Non CASA: CASA profile whitelisted ; Non CASA No Anomalies Detected'          THEN 'Non-Suspicious'
        WHEN r.cncld = 'CASA and Non CASA: CASA profile whitelisted ; Non CASA Require Further Review'         THEN 'Suspicious'
        WHEN r.cncld = 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA Require Further Review'              THEN 'Suspicious'
        WHEN r.cncld = 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA No Anomalies Detected'               THEN 'Non-Suspicious'
        WHEN r.cncld = 'CASA and Non CASA: CASA Suspicious ; Non CASA No Anomalies Detected'                   THEN 'Suspicious'
        WHEN r.cncld = 'CASA and Non CASA: CASA Suspicious ; Non CASA Require Further Review'                  THEN 'Suspicious'
        WHEN UPPER(COALESCE(r.cncld, '')) LIKE '%OTHER PRODUCTS%'                                              THEN 'Suspicious'
        WHEN r.cncld = 'No product holding'                                                                    THEN 'Non-Suspicious'
        ELSE NULL
    END                                                                         AS fnl_sts,
    CAST(NULL AS STRING)                                                        AS v_inst_cd
FROM cust_prfl p
LEFT JOIN cust_risk r
    ON p.ucif = r.ucif
;
