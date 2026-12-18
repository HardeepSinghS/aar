/*
Annotations:
file_name: "31_dataiku_aar_excissive_credit_ind.sql"
file_type: "sql"
dataiku_zone: "Business Rule 1 - Annual Deposit"
inputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "excessive_deposit_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/01_ent_br1_excs_anl_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR1_EXCS_ANL_DEP (ACCOUNT granularity; fixes dev filename typo 'excissive').
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL [FL_BUSN_RULE_ACCT_1_YES, Col 77, L1433] /
  CUST_RISK_PRFL [FL_1_DEP_INCM_MSMCH, Col 23, L1296] in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Subquery-to-CTE mapping in 01_ent_br1_excs_anl_dep.sql:
    1. subquery a                                          -> CTE qualified_credits (L16-41)
    2. subquery b + outer WHERE TRIM(v_legal_structure) IN -> CTE cust_prfl (L43-54)
    3. outer SELECT                                        -> Final SELECT (L56-81)
- Key refactors & improvements:
    * Switches inputs to standardized prod marts: my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (cal_dt = '${business_date_key}',
      prd_lbl = 'current_12_months', valid_txn_ind = 1) and my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
      (cal_dt = '${business_date_key}'), carrying forward cal_dt, wrkf_id, and exposing tot_qual_cr_cnt
      (computed in dev subquery a as total_qualified_credit_count but omitted from dev outer SELECT).
    * Replaces LEFT JOIN ... ON CAST(a.gcif as int) = CAST(b.gcif as int) + outer WHERE filter with
      explicit INNER JOIN cust_prfl c ON q.ucif = c.ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
      CUST_PRFL_DLY_SNAP Col 4 UCIF, L17), pushing v_legal_structure filter into CTE cust_prfl (L53).
    * Widens DECIMAL(15,2) -> DECIMAL(20,2) for tot_qual_cr_amt, casts red flag to TINYINT
      (fl_br1_excs_anl_dep), and fixes triple-'n' alias typo 'annnual_credit_ast_ratio' -> anl_cr_ast_ratio.
    * Consolidates 7 individual NOT RLIKE predicates into 2 CONCAT_WS(...) NOT RLIKE checks (L36-39).
      NOTE (regex escape watch-out): Dev used double-escaped '\\b(...)\\b'; prod L37 & L39 use single
      backslash '\b(...)\b' (verify Spark/Hive escapedStringLiterals behavior in prod runtime).
*/

-- [PROD -> Final SELECT (01_ent_br1_excs_anl_dep.sql L56-81)]
-- [PROD] Adds q.cal_dt (L57), q.wrkf_id (L60), and q.tot_qual_cr_cnt (L64; computed in dev subquery a L41 but dropped from dev outer SELECT).
SELECT
    a.gcif                                                                  -- [PROD] q.gcif (L58; 9-char LPAD STRING from ENT_DV_TXN_DTL)
    , b.v_ucif_id                                                           -- [PROD] c.ucif (L59; BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 UCIF, L17)
    , a.acct_number                                                         -- [PROD] Renamed to q.acct_num (L61)
    , b.v_legal_structure                                                   -- [PROD] c.v_legal_structure (L62)
    -- [PROD] Widened precision DECIMAL(15,2) -> DECIMAL(20,2) and renamed:
    --        CAST(q.tot_qual_cr_amt AS DECIMAL(20,2)) AS tot_qual_cr_amt (L63)
    , CAST(a.total_qualified_credit_amt as DECIMAL(15,2)) as total_qualified_credit_amt

    , deposit_mode                                                          -- [PROD] q.deposit_mode (L65)
    , consolidated_ast                                                      -- [PROD] Renamed to c.annual_sales_turnover (L66, matching ENT_CUST_PRFL_DLY_SNAP)
    , ast_source                                                            -- [PROD] Renamed to c.ast_src (L67)
    , ast_data_available_ind                                                -- [PROD] Renamed to c.ast_data_avail_ind (L68)
    -- [PROD] Fixed triple-'n' typo ('annnual') and renamed to anl_cr_ast_ratio (L69):
    --        (COALESCE(q.tot_qual_cr_amt, 1) + 1) / (COALESCE(c.annual_sales_turnover, 1) + 1) AS anl_cr_ast_ratio
    , (COALESCE(total_qualified_credit_amt,1)+1) /(COALESCE(consolidated_ast,1)+1) as annnual_credit_ast_ratio
    -- [PROD] Explicitly cast to TINYINT and renamed to fl_br1_excs_anl_dep (L70-78;
    --        mirrors FL_1_DEP_INCM_MSMCH TINYINT [CUST_RISK_PRFL Col 23, L1296] /
    --        FL_BUSN_RULE_ACCT_1_YES TINYINT [ACCT_RISK_PRFL Col 77, L1433]):
    , CASE
         WHEN COALESCE(consolidated_ast,0) = 0
             THEN 0
         WHEN ( ((COALESCE(total_qualified_credit_amt,1)+1) /(COALESCE(consolidated_ast,1)+1)) > 2 AND ast_data_available_ind = 1 )
             THEN 1
         ELSE 0
      END AS excessive_annual_deposit_acctlevel_red_flag

FROM

(
    -- [PROD -> CTE: qualified_credits (01_ent_br1_excs_anl_dep.sql L16-41)]
    -- [PROD] ENT_DV_TXN_DTL is row-level, so SUM(ttl_txn_amt) -> SUM(txn_amt) and SUM(ttl_txn_count) -> COUNT(*).
    SELECT
        gcif                                                                -- [PROD] Plus cal_dt, ucif, wrkf_id (L18-21)
        , acct_number                                                       -- [PROD] acct_num (L22)
        , CONCAT_WS(', ', COLLECT_SET(transaction_description)) AS deposit_mode -- [PROD] COLLECT_SET(txn_desc) (L23)
        , SUM(ttl_txn_amt) as total_qualified_credit_amt                    -- [PROD] SUM(txn_amt) AS tot_qual_cr_amt (L24)
        , SUM(ttl_txn_count) as total_qualified_credit_count                -- [PROD] COUNT(*) AS tot_qual_cr_cnt (L25; now projected in final SELECT at L64)
    FROM dataiku_db.${projectKey}_current_12m_casa_txn a                    -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L26)
    WHERE year = '${pipeline_run_year}'                                     -- [PROD] Replaced pipeline_run partition filters with:
    AND month = '${pipeline_run_month}'                                     --        WHERE cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months' (L27-28)
    AND day = '${pipeline_run_day}'

    AND transaction_type = 'C'                                              -- [PROD] AND dr_cr_ind = 'C' (L30)
    AND (reversal_code = 0 OR reversal_code IS NULL)                        -- [PROD] Replaced both validity checks with pre-computed AND valid_txn_ind = 1 (L29)
    AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)

    AND transaction_description in ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS') -- [PROD] Retained on txn_desc (L31-35)
    AND
    (
        -- [PROD] Collapsed 3 remark NOT RLIKE predicates into single CONCAT_WS check (L36-37):
        --        AND UPPER(CONCAT_WS(' ', COALESCE(txn_rmrk_1, 'NA'), COALESCE(txn_rmrk_2, 'NA'), COALESCE(txn_rmrk_3, 'NA')))
        --            NOT RLIKE '\b(RENTAL|...|INVESTMENT)\b'
        --        (Note: prod uses single backslash \b vs dev \\b — verify parser escape mode.)
        UPPER(COALESCE(transaction_remarks_1, 'NA')) NOT RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        AND UPPER(COALESCE(transaction_remarks_2, 'NA')) NOT RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        AND UPPER(COALESCE(transaction_remarks_3, 'NA'))  NOT RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
    )
    AND
    (
        -- [PROD] Collapsed 4 remark+counterparty NOT RLIKE predicates into single CONCAT_WS check (L38-39):
        --        AND UPPER(CONCAT_WS(' ', COALESCE(txn_rmrk_1, 'NA'), COALESCE(txn_rmrk_2, 'NA'), COALESCE(txn_rmrk_3, 'NA'), COALESCE(cntpty, 'NA')))
        --            NOT RLIKE '\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\b'
        --        (Note: prod uses single backslash \b vs dev \\b — verify parser escape mode.)
        UPPER(COALESCE(transaction_remarks_1, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
        AND UPPER(COALESCE(transaction_remarks_2, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
        AND UPPER(COALESCE(transaction_remarks_3, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
        AND UPPER(COALESCE(counterparty_name, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
    )
    GROUP BY
        gcif                                                                -- [PROD] GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num (L40)
        , acct_number
) a

LEFT JOIN                                                                   -- [PROD] Changed to explicit INNER JOIN cust_prfl c (L80) since outer WHERE filtered on b.v_legal_structure
(
    -- [PROD -> CTE: cust_prfl (01_ent_br1_excs_anl_dep.sql L43-54)]
    SELECT
        v_legal_structure
        , consolidated_ast                                                  -- [PROD] annual_sales_turnover (L48)
        , ast_source                                                        -- [PROD] ast_src (L49)
        , ast_data_available_ind                                            -- [PROD] ast_data_avail_ind (L50)
        , gcif
        , v_ucif_id                                                         -- [PROD] ucif (L46; BIGINT)
    FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity               -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP (L51)
    WHERE year = '${pipeline_run_year}'                                     -- [PROD] Replaced pipeline_run partition filters with WHERE cal_dt = '${business_date_key}' (L52)
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) b
-- [PROD] Removed CAST(... as int) on GCIF; joined on standardized BIGINT ucif:
--        INNER JOIN cust_prfl c ON q.ucif = c.ucif (L80-81)
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP Col 4 UCIF, L17).
ON CAST(a.gcif as int) = CAST(b.gcif as int)
WHERE TRIM(b.v_legal_structure) IN                                          -- [PROD] Pushed into CTE cust_prfl WHERE clause (L53)
 (
     'PVLT'
     , 'PBLT'
     , 'PVUL'
     , 'SOLE'
     , 'PTNR'
     , 'LLPR'
 )

;
