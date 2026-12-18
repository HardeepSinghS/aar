/*
================================================================================
FILE_NAME:                   09_ent_br9_excs_cdm_csh_dep.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 9 - Cash Deposit Threshold
REPLACES_FILES:              60_dataiku_aar_excess_cash_deposit_threshold.sql,
                             61_dataiku_aar_cdm_cash_deposit_txn_monthly.sql,
                             62_dataiku_aar_excessive_cash_deposit_ind_acctlevel_agg.sql,
                             63_dataiku_aar_excessive_cash_deposit_ind_acctlevel_writeup.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (FL_7_ABNML_CSH_DEP)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
================================================================================
*/

WITH elig_accts AS (
    SELECT
        cal_dt,
        ucif,
        gcif,
        wrkf_id,
        nm,
        v_legal_structure,
        v_industry_desc,
        industry_type,
        v_org_size,
        acct_num,
        acct_sts,
        txn_strt_dt,
        txn_end_dt,
        CASE
            WHEN industry_type = 'Services & Other Sectors N.E.C' THEN 240000.0
            WHEN industry_type = 'Manufacturing.'                 THEN 1230000.0
            ELSE NULL
        END AS mo_csh_dep_threshold
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND acct_num IS NOT NULL
      AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
      AND v_org_size IN ('MC', 'MI')
      AND TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
      AND (
          TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%FOOD%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
      )
      AND (
          TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%BEVERAGE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'
      )
),

monthly_cdm AS (
    SELECT
        acct_num,
        txn_mo,
        SUM(txn_amt) AS tot_cdm_dep_amt,
        COUNT(*)     AS tot_cdm_dep_cnt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND prd_lbl = 'current_12_months'
      AND valid_txn_ind = 1
      AND txn_desc = 'CDM CASH DEPOSIT'
    GROUP BY acct_num, txn_mo
),

scored_months AS (
    SELECT
        a.*,
        m.txn_mo,
        m.tot_cdm_dep_amt,
        CASE
            WHEN m.tot_cdm_dep_amt > a.mo_csh_dep_threshold THEN 1
            ELSE 0
        END AS mo_rf_ind
    FROM elig_accts a
    LEFT JOIN monthly_cdm m
        ON a.acct_num = m.acct_num
        AND m.txn_mo BETWEEN a.txn_strt_dt AND a.txn_end_dt
),

sorted_hits AS (
    SELECT
        acct_num,
        SORT_ARRAY(
            COLLECT_LIST(
                NAMED_STRUCT(
                    'mo', CAST(txn_mo AS STRING),
                    'amt', FORMAT_NUMBER(tot_cdm_dep_amt, 2)
                )
            )
        ) AS hit_structs
    FROM scored_months
    WHERE mo_rf_ind = 1
    GROUP BY acct_num
)

SELECT
    s.cal_dt,
    s.ucif,
    s.gcif,
    s.wrkf_id,
    s.acct_num,
    s.nm,
    s.v_legal_structure,
    s.v_industry_desc,
    s.industry_type,
    s.v_org_size,
    s.mo_csh_dep_threshold,
    TRANSFORM(h.hit_structs, x -> x.mo)  AS rf_txn_mo_list,
    TRANSFORM(h.hit_structs, x -> x.amt) AS rf_txn_mo_amt_list,
    CAST(CASE WHEN MAX(s.mo_rf_ind) = 1 THEN 1 ELSE 0 END AS TINYINT) AS fl_br9_excs_cdm_csh_dep
FROM scored_months s
LEFT JOIN sorted_hits h
    ON s.acct_num = h.acct_num
GROUP BY
    s.cal_dt, s.ucif, s.gcif, s.wrkf_id, s.acct_num, s.nm,
    s.v_legal_structure, s.v_industry_desc, s.industry_type,
    s.v_org_size, s.mo_csh_dep_threshold, h.hit_structs
;
