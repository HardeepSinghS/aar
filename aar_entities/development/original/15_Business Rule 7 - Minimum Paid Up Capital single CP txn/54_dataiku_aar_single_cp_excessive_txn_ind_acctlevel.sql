/*
Annotations:
file_name: "54_dataiku_aar_single_cp_excessive_txn_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 7 - Minimum Paid Up Capital single CP txn"
inputs:
  - "dataiku_db.cddc_aar_entities_br7_eligible_cust_filtered"
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_single_cp_excessive_txn_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/07_ent_br7_min_paidup_single_cp.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR7_MIN_PAIDUP_SINGLE_CP
  (Combined ACCOUNT and CUSTOMER granularity distinguished by GRNLT = 'ACCOUNT' / 'CUSTOMER';
  mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL / CUST_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Consolidated with files 52 and 55 (file 53 retired as dead duplicate) into 07_ent_br7_min_paidup_single_cp.sql:
    * Subquery a (br7_eligible_cust_filtered)  -> CTE elig_cust      (L19-43, directly from ENT_CUST_PRFL_DLY_SNAP)
    * Subquery b (txn filtering)               -> CTE qualified_txns (L46-69, shared across ACCOUNT & CUSTOMER branches)
    * Subquery b (account-level aggregation)   -> CTE txn_agg        (L71-81, grnlt = 'ACCOUNT' branch of UNION ALL)
    * Outer SELECT (final output + flag)       -> Final SELECT       (L97-128)
- Key refactors & bugfixes:
    * Bugfix (CRITICAL typo): Dev L97-99 had 'DIVIDENT PAID' (misspelled) instead of 'DIVIDEND PAID'
      (file 55 L96-98 had 'DIVIDEND PAID', causing account-level vs customer-level mismatch!). Fixed to
      'DIVIDEND PAID' in prod CTE qualified_txns (L45, L64).
    * Bugfix (duplicate column): Dev selected both `a.gcif` (L15) and `b.gcif` (L28) in the same SELECT list;
      prod selects `c.gcif` once (L101).
    * Key-join fix: Removed fragile `ON CAST(a.gcif as int) = CAST(b.gcif as int)` (GCIF is 9-char LPAD
      STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2 & L16). Prod joins directly on
      `ucif` (BIGINT per CUST_PRFL_DLY_SNAP Col 4 L17 & DV_TXN_DTL Col 9 L357) in both CTE qualified_txns
      (INNER JOIN on t.ucif = c.ucif, L54-55) and final SELECT (LEFT JOIN on c.ucif = t.ucif, L126-127).
    * Regex consolidation: 3 remark NOT RLIKEs -> 1 CONCAT_WS NOT RLIKE (L63-64); 4 remark+counterparty
      NOT RLIKEs -> 1 CONCAT_WS NOT RLIKE (L65-66). (Note: prod L64 & L66 use single-backslash '\b(...)\b'
      vs dev's '\\b(...)\\b' — verify Hive/Spark escaping.)
    * Adds cal_dt, grnlt (COALESCE(t.grnlt, 'CUSTOMER')), wrkf_id; COALESCEs amounts/counts to 0 with
      DECIMAL(20,2) casts on tot_cr_amt/tot_dr_amt and TINYINT cast on fl_br7_min_paidup_single_cp.
*/

-- [PROD -> Final SELECT (07_ent_br7_min_paidup_single_cp.sql L97-128)]
-- [PROD] Adds c.cal_dt (L98), COALESCE(t.grnlt, 'CUSTOMER') AS grnlt (L99), and c.wrkf_id (L102).
SELECT
    a.v_ucif_id                                     -- [PROD] Renamed to c.ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 L17)
    , a.gcif                                        -- [PROD] c.gcif (9-char LPAD STRING per CUST_PRFL_DLY_SNAP L2 & L16)
    , b.acct_number                                 -- [PROD] Renamed to t.acct_num (STRING per DV_TXN_DTL Col 13 L377-382; NULL on CUSTOMER rows)
    , a.v_regd_party_name                           -- [PROD] Renamed to c.nm (per CUST_PRFL_DLY_SNAP Col 6 L19)
    , a.v_legal_structure                           -- [PROD] c.v_legal_structure
    , a.review_period_start_dt                      -- [PROD] Renamed to c.txn_strt_dt (per CUST_PRFL_DLY_SNAP Col 13 L30)
    , a.review_period_end_dt                        -- [PROD] Renamed to c.txn_end_dt  (per CUST_PRFL_DLY_SNAP Col 14 L31)
    , a.experian_single_cp_ind                      -- [PROD] c.experian_single_cp_ind
    , a.redw_single_cp_ind                          -- [PROD] c.redw_single_cp_ind
    , a.incorp_dt_consolidated                      -- [PROD] Renamed to c.incorp_dt
    , a.consolidated_paidup_capital                 -- [PROD] Renamed to c.paidup_capital
    , a.paidup_capital_source                       -- [PROD] Renamed to c.paidup_cap_src
    , a.paid_up_capital_data_available_ind          -- [PROD] Renamed to c.paidup_cap_avail_ind
    , a.date_diff                                   -- [PROD] Renamed to c.days_since_incorp
    , b.gcif                                        -- [PROD] Bugfix: Dropped duplicate gcif column (already selected as c.gcif on L101)
    , b.ttl_credit_amt                              -- [PROD] CAST(COALESCE(t.tot_cr_amt, 0) AS DECIMAL(20,2)) AS tot_cr_amt (L115)
    , b.ttl_debit_amt                               -- [PROD] CAST(COALESCE(t.tot_dr_amt, 0) AS DECIMAL(20,2)) AS tot_dr_amt (L116)
    , b.ttl_credit_cnt                              -- [PROD] COALESCE(t.tot_cr_cnt, 0) AS tot_cr_cnt (L117)
    , b.ttl_debit_cnt                               -- [PROD] COALESCE(t.tot_dr_cnt, 0) AS tot_dr_cnt (L118)
    -- [PROD] Unified with customer-level flag into fl_br7_min_paidup_single_cp (TINYINT, L119-124),
    --        wrapping tot_cr_amt and tot_dr_amt in COALESCE(..., 0).
    , CASE
         WHEN ttl_credit_amt >= 100000 OR ttl_debit_amt >=100000
             THEN 1
         ELSE 0
      END AS excessive_txn_single_cp_acctlevel_red_flag
FROM
(
    -- [PROD -> CTE: elig_cust (07_ent_br7_min_paidup_single_cp.sql L19-43), directly from ENT_CUST_PRFL_DLY_SNAP]
    SELECT *
    FROM dataiku_db.${projectKey}_br7_eligible_cust_filtered
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a
LEFT JOIN
(
    -- [PROD -> Split into CTE qualified_txns (L46-69, single scan of ENT_DV_TXN_DTL)
    --          and CTE txn_agg (L71-81, 'ACCOUNT' branch of UNION ALL)]
    SELECT
    gcif                                            -- [PROD] Replaced with 'ACCOUNT' AS grnlt, ucif, acct_num (L73-75)
    , acct_number                                   -- [PROD] acct_num
    , SUM
    (
        CASE
             WHEN transaction_type = 'C'            -- [PROD] WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 (L76; ENT_DV_TXN_DTL is txn-level)
                 THEN ttl_txn_amt
             ELSE 0
          END
    ) AS ttl_credit_amt                             -- [PROD] Renamed to tot_cr_amt
    , SUM
     (
        CASE
             WHEN transaction_type = 'D'            -- [PROD] WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 (L77)
                 THEN ttl_txn_amt
             ELSE 0
          END
      ) AS ttl_debit_amt                            -- [PROD] Renamed to tot_dr_amt
    , SUM
     (
         CASE
             WHEN transaction_type = 'C'            -- [PROD] WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 (L78; txn-level count)
                 THEN ttl_txn_count
             ELSE 0
          END
      ) AS ttl_credit_cnt                           -- [PROD] Renamed to tot_cr_cnt
    , SUM
      (
         CASE
             WHEN transaction_type = 'D'            -- [PROD] WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 (L79; txn-level count)
                 THEN ttl_txn_count
             ELSE 0
          END
      ) AS ttl_debit_cnt                            -- [PROD] Renamed to tot_dr_cnt
-- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t INNER JOIN elig_cust c ON t.ucif = c.ucif (L53-55)
FROM dataiku_db.${projectKey}_current_12m_casa_txn a
-- [PROD] Replaced year/month/day with t.cal_dt = '${business_date_key}' AND t.prd_lbl = 'current_12_months' (L56-57)
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    -- [PROD] Replaced reversal_code & trans_type_code filters with t.valid_txn_ind = 1 (L58)
    AND (reversal_code = 0 OR reversal_code IS NULL)
    AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)
    AND
    (
        transaction_type = 'D'                      -- [PROD] t.dr_cr_ind = 'D' (L60)
        OR
        (
            transaction_type = 'C'                  -- [PROD] t.dr_cr_ind = 'C' (L62)
            -- [PROD] Consolidated 3 NOT RLIKEs into 1 CONCAT_WS check on txn_rmrk_1/2/3 (L63-64)
            --        AND BUGFIX (L45, L64): corrected typo 'DIVIDENT PAID' -> 'DIVIDEND PAID'
            --        (note: prod L64 uses single-backslash '\b' vs dev's '\\b').
            AND
            (
                UPPER(COALESCE(transaction_remarks_1, 'NA')) NOT RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDENT PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
                AND UPPER(COALESCE(transaction_remarks_2, 'NA')) NOT RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDENT PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
                AND UPPER(COALESCE(transaction_remarks_3, 'NA'))  NOT RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDENT PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
            )
            -- [PROD] Consolidated 4 NOT RLIKEs into 1 CONCAT_WS check on txn_rmrk_1/2/3 + cntpty (L65-66)
            --        (note: prod L66 uses single-backslash '\b' vs dev's '\\b').
            AND
            (
            UPPER(COALESCE(transaction_remarks_1, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            AND UPPER(COALESCE(transaction_remarks_2, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            AND UPPER(COALESCE(transaction_remarks_3, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            AND UPPER(COALESCE(counterparty_name, 'NA')) NOT RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\b'
            )
        )
    )
GROUP BY  gcif , acct_number                        -- [PROD] GROUP BY ucif, acct_num (L81)
) b
-- [PROD] Removed fragile CAST(gcif AS INT) join (GCIF is 9-char LPAD STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
--        CUST_PRFL_DLY_SNAP L2 & L16); prod joins directly on c.ucif = t.ucif (BIGINT, L127).
ON CAST(a.gcif as int) = CAST(b.gcif as int) ;
