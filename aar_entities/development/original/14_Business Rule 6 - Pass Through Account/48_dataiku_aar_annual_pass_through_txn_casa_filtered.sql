/*
Annotations:
file_name: "48_dataiku_aar_annual_pass_through_txn_casa_filtered.sql"
file_type: "sql"
dataiku_zone: "Business Rule 6 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_review_entity"
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_annual_pass_through_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/06_ent_br6_pass_thru_indstry.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_BUSN_RULE_ACCT_13_YES
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv: CUST_RISK_PRFL Col 35 L1308, ACCT_RISK_PRFL Col 107 L1511,
  YR_REV_ACCT_MTRC Col 70-72 L1133-1135.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_annual_pass_through_ind_acctlevel is retired;
  this file (along with files 47, 49, 50, 51) is consolidated into 06_ent_br6_pass_thru_indstry.sql:
    * Subquery b (customer + annual threshold) -> CTE elig_accts     (L21-48, account-level CASA snapshot)
    * Subquery a (filtering)                   -> CTE qualified_txns (L51-81, shared with daily path)
    * Subquery a (annual SUM C/D)              -> CTE annual_summary (L123-130)
    * Outer SELECT (ratio + flag)              -> Final SELECT       (L150-164)
- Key refactors & bugfixes:
    * Bugfix (CRITICAL - missing comma): Dev L92-94 had `'CMS - CR PYMT MARS'` followed by `'CASH WITHDRAWAL'`
      without a comma, causing SQL string literal concatenation into `'CMS - CR PYMT MARSCASH WITHDRAWAL'`
      and silently dropping `'CMS - CR PYMT MARS'` transactions! Fixed in prod CTE qualified_txns (L50, L68, L78),
      which also properly separates SA vs CA txn_desc lists by `t.chnl = 'SA'` and `t.chnl = 'CA'`.
    * Bugfix (NULL remarks): Dev applied NOT RLIKE directly on transaction_remarks_1/2/3 without COALESCE,
      dropping rows with any NULL remark. Prod wraps each remark in COALESCE(..., '') inside CONCAT_WS (L64-65).
      (Note: prod L65 uses single-backslash '\b(...)\b' vs dev's '\\b(...)\\b' — verify Hive/Spark escaping.)
    * Key-join fix: Removed fragile `ON CAST(a.gcif as int) = CAST(b.gcif as int)` (GCIF is a 9-char LPAD
      STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2 & L16). Prod joins ENT_DV_TXN_DTL
      to elig_accts (ENT_CUST_ACCT_REL_DLY_SNAP, filtered to prod_hldng_type = 'CASA') on acct_num (L60, L187).
    * Explicit DECIMAL(20,2) casts on anl_cr_amt/anl_dr_amt and TINYINT cast on fl_anl_pass_thru;
      typo column annual_credit_threhsold_meet_acctlevel_ind eliminated.
*/

-- [PROD -> Final SELECT (06_ent_br6_pass_thru_indstry.sql L150-164)]
SELECT
    *
    -- [PROD] Renamed to fl_anl_pass_thru, explicitly cast to TINYINT (L156-164),
    --        with threshold condition inlined (eliminating typo 'threhsold'):
    --        WHEN a.anl_cr_threshold > 1 AND an.anl_cr_amt > a.anl_cr_threshold
    --             AND an.anl_dr_amt > 0 AND (an.anl_dr_amt / an.anl_cr_amt) > 0.95 THEN 1 ELSE 0
    , CASE
         WHEN annual_credit_threhsold_meet_acctlevel_ind = 1 AND debit_credit_ratio > 0.95
             THEN 1
         ELSE 0
      END AS annual_pass_through_acctlevel_red_flag

FROM
(
    SELECT
        a.acct_number                               -- [PROD] a.acct_num (STRING per DV_TXN_DTL Col 13 L377-382)
        , a.gcif                                    -- [PROD] a.gcif (from CTE elig_accts; 9-char LPAD STRING)
        , b.v_ucif_id                               -- [PROD] a.ucif (BIGINT per CUST_PRFL_DLY_SNAP Col 4 L17)
        , b.v_legal_structure                       -- [PROD] a.v_legal_structure
        , b.v_industry_desc                         -- [PROD] a.v_industry_desc
        , b.industry_type_mapped                    -- [PROD] a.industry_type
        , a.ttl_credit_amt                          -- [PROD] CAST(an.anl_cr_amt AS DECIMAL(20,2)) AS anl_cr_amt (L150)
        , a.ttl_debit_amt                           -- [PROD] CAST(an.anl_dr_amt AS DECIMAL(20,2)) AS anl_dr_amt (L151)
        , b.annual_credit_rf_threshold              -- [PROD] a.anl_cr_threshold (2880000.0 / 14760000.0, L39-43, L143)
        , CASE
             WHEN ttl_credit_amt > 0 AND ttl_debit_amt > 0
                 THEN ttl_debit_amt/ttl_credit_amt
             ELSE 0                                 -- [PROD] ELSE 0.0 (L154)
          END AS debit_credit_ratio                 -- [PROD] Renamed to anl_dr_cr_ratio (L152-155)
        -- [PROD] Dropped (typo 'threhsold'); condition inlined into fl_anl_pass_thru (L156-164)
        , CASE
             WHEN (ttl_credit_amt > annual_credit_rf_threshold) AND annual_credit_rf_threshold > 1
                 THEN 1
             ELSE 0
          END AS annual_credit_threhsold_meet_acctlevel_ind
    FROM
    (
        -- [PROD -> Split into CTE qualified_txns (L51-81, shared with daily path)
        --          and CTE annual_summary (L123-130, grouped by acct_num only)]
        SELECT
            acct_number                             -- [PROD] q.acct_num
            , gcif                                  -- [PROD] Dropped from GROUP BY; carried via CTE elig_accts
            , SUM
             (
                CASE
                     WHEN transaction_type = 'C'    -- [PROD] WHEN q.dr_cr_ind = 'C' THEN q.txn_amt ELSE 0 (L126)
                         THEN `ttl_txn_amt`
                     ELSE 0
                  END
              ) AS ttl_credit_amt                   -- [PROD] Renamed to anl_cr_amt (L126)
            , SUM
             (
                CASE
                     WHEN transaction_type = 'D'    -- [PROD] WHEN q.dr_cr_ind = 'D' THEN q.txn_amt ELSE 0 (L127)
                         THEN `ttl_txn_amt`
                     ELSE 0
                  END
              ) AS ttl_debit_amt                    -- [PROD] Renamed to anl_dr_amt (L127)
        -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (L58), INNER JOINed to elig_accts on acct_num
        FROM dataiku_db.${projectKey}_current_12m_casa_txn a
        -- [PROD] Replaced year/month/day with t.cal_dt = '${business_date_key}' AND t.prd_lbl = 'current_12_months' (L61-62)
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'

            -- [PROD] Replaced reversal_code & trans_type_code filters with t.valid_txn_ind = 1 (L63)
            AND (reversal_code = 0 OR reversal_code IS NULL)
            AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)
            -- [PROD] Consolidated 3 NOT RLIKEs into 1 NULL-safe check on txn_rmrk_1/2/3 (L64-65):
            --        UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, '')))
            --        NOT RLIKE '\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\b'
            AND
            (
                 UPPER(transaction_remarks_1)  NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                AND UPPER(transaction_remarks_2) NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                AND UPPER(transaction_remarks_3) NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
            )
            -- [PROD] Separated by channel in CTE qualified_txns (t.chnl = 'SA' L67-71 vs t.chnl = 'CA' L73-79)
            --        using column t.txn_desc, removing duplicate entries across channels.
            AND transaction_description IN
            (

                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'

                -- [PROD] BUGFIX (L50, L68, L78): Missing comma between 'CMS - CR PYMT MARS' and 'CASH WITHDRAWAL'
                --        silently concatenated them into 'CMS - CR PYMT MARSCASH WITHDRAWAL' in dev!
                --        Restored as separate list elements under CA ('CMS - CR PYMT MARS') and SA ('CASH WITHDRAWAL').
                'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT'

            )
        GROUP BY
            acct_number                             -- [PROD] GROUP BY q.acct_num (L129)
            , gcif
    ) a
    LEFT JOIN
    (
        -- [PROD -> CTE: elig_accts (06_ent_br6_pass_thru_indstry.sql L21-48)]
        -- [PROD] Reads my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (account-level, filtered to
        --        cal_dt = '${business_date_key}', prod_hldng_type = 'CASA', v_legal_structure IN ('PROF', 'SOLE', 'PTNR'))
        --        instead of customer-level mdm_cust_info_review_entity.
        SELECT
             gcif
             , v_ucif_id                            -- [PROD] ucif
             , v_legal_structure
             , v_industry_desc
             , industry_type_mapped                 -- [PROD] industry_type
            , CASE
                 WHEN industry_type_mapped = 'Services & Other Sectors N.E.C'
                     THEN 2880000                   -- [PROD] 2880000.0 (L40)
                 WHEN industry_type_mapped = 'Manufacturing.'
                     THEN 14760000                  -- [PROD] 14760000.0 (L41)
                 ELSE NULL
              END AS annual_credit_rf_threshold     -- [PROD] Renamed to anl_cr_threshold (L39-43)
        FROM dataiku_db.${projectKey}_mdm_cust_info_review_entity
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) b
    -- [PROD] Removed fragile CAST(gcif AS INT) join; GCIF is 9-char LPAD STRING per
    --        AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP L2 & L16).
    --        Prod joins on acct_num: t.acct_num = a.acct_num (L60) and a.acct_num = an.acct_num (L187).
    ON CAST(a.gcif as int) = CAST(b.gcif as int)
) sub
WHERE v_legal_structure in ('PROF', 'SOLE', 'PTNR') -- [PROD] Pushed upstream into CTE elig_accts (L47)
;
