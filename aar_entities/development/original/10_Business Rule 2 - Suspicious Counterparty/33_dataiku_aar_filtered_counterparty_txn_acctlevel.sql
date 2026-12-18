/*
Annotations:
file_name: "33_dataiku_aar_filtered_counterparty_txn_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_counterparty_1"
outputs:
  - "dataiku_db.cddc_aar_entities_filtered_counterparty_txn_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_filtered_counterparty_txn_acctlevel is retired;
  merged with customer-level file 34 into unified CTEs (distinguished by grnlt = 'ACCOUNT' vs 'CUSTOMER')
  in 02_ent_br2_suspc_cntpty.sql:
    1. Inner transaction filter (subquery b FROM/WHERE) -> CTE clean_txns (L60-76)
    2. Two-stage aggregation (subqueries a & b)         -> CTE cntpty_agg, 'ACCOUNT' branch (L79-97)
    3. Counterparty name deduplication (subquery b JOIN
       + SIZE(collect_set(...)) = 1 check)              -> CTE unique_name_ref (L120-127)
       (joined downstream in CTE matched_suspc, L153-154)
- Key bugfixes & logic improvements:
    * BUGFIX (dropped debit/credit leg): Dev grouped inner subquery by transaction_type BEFORE applying
      HAVING ttl_credit_count > 150 OR ttl_debit_count > 150 OR ttl_credit_amount > 25000, silently
      dropping the non-qualifying D (or C) row before summing into a single counterparty row. Prod
      aggregates both C and D in a single GROUP BY (without dr_cr_ind) so both debit and credit totals
      are preserved whenever any threshold triggers.
    * Eliminates the AVG(...) fan-out workaround on the outer SELECT by pre-filtering unique counterparty
      names in CTE unique_name_ref (HAVING COUNT(DISTINCT cntpty_gcif) = 1).
    * Switches source from pre-aggregated dev table _current_12m_casa_txn to unified row-level mart
      my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (cal_dt = '${business_date_key}', prd_lbl = 'current_12_months',
      valid_txn_ind = 1), carrying forward cal_dt, ucif, wrkf_id.
*/

-- [PROD] Outer AVG/collect_set dedup query retired; replaced by CTE cntpty_agg ('ACCOUNT' branch, L79-97)
--        joined to CTE unique_name_ref (L120-127) inside CTE matched_suspc (L129-166).
SELECT
    gcif                                                                -- [PROD] Plus cal_dt, 'ACCOUNT' AS grnlt, ucif, wrkf_id
    , acct_number                                                       -- [PROD] Renamed to acct_num
    , counterparty_name_cleaned                                         -- [PROD] Renamed to cntpty_nm_cleaned
    -- [PROD] AVG(...) workaround removed (no longer needed once unique_name_ref pre-deduplicates counterparty names).
    , AVG(ttl_credit_count) as ttl_credit_count                         -- [PROD] Renamed to tot_cr_cnt
    , AVG(ttl_debit_count) as ttl_debit_count                           -- [PROD] Renamed to tot_dr_cnt

    , AVG(ttl_credit_amount) as ttl_credit_amount                       -- [PROD] Renamed to tot_cr_amt
    , AVG(ttl_debit_amount) as ttl_debit_amount                         -- [PROD] Renamed to tot_dr_amt
    -- [PROD] Array collections & n_match_counterparty_gcif replaced by CTE unique_name_ref (L120-127):
    --        SELECT cust_nm_cleaned, MIN(cntpty_gcif) AS matched_cntpty_gcif
    --        FROM mdm_cntpty_ref GROUP BY cust_nm_cleaned HAVING COUNT(DISTINCT cntpty_gcif) = 1
    , collect_set(b.cust_nm) as matched_counterparty_nm_set             -- [PROD] Dropped (unused downstream)
    , collect_set(b.counterparty_gcif) as matched_counterparty_gcif_set -- [PROD] Replaced by scalar matched_cntpty_gcif
    , SIZE(collect_set(b.counterparty_gcif)) as n_match_counterparty_gcif -- [PROD] Enforced directly via HAVING COUNT(DISTINCT cntpty_gcif) = 1 in unique_name_ref
FROM
(
     -- [PROD -> CTE: cntpty_agg, 'ACCOUNT' branch (02_ent_br2_suspc_cntpty.sql L79-97)]
     -- [PROD] Collapsed 2-stage aggregation (subqueries a & b) into a single GROUP BY over CTE clean_txns.
     SELECT
        gcif
        , acct_number
        , counterparty_name_cleaned
        , SUM(ttl_credit_count) as ttl_credit_count
        , SUM(ttl_debit_count) as ttl_debit_count
        , SUM(ttl_txn_count) as ttl_txn_count                           -- [PROD] Dropped (unused downstream)
        , SUM(ttl_credit_amount) as ttl_credit_amount
        , SUM(ttl_debit_amount) as ttl_debit_amount
    FROM
    (
        -- [PROD -> CTE: clean_txns (02_ent_br2_suspc_cntpty.sql L60-76) + CTE: cntpty_agg (L79-97)]
        -- [PROD] ENT_DV_TXN_DTL is row-level, so counts sum 1 (instead of ttl_txn_count) and amounts sum txn_amt.
        SELECT
            gcif
            , acct_number                                               -- [PROD] acct_num
            , TRIM(UPPER(regexp_replace(counterparty_name, '[^a-zA-Z0-9 ]', ''))) as counterparty_name_cleaned -- [PROD] Computed once in clean_txns as cntpty_nm_cleaned (L67)
            , SUM
                (
                    CASE
                         WHEN transaction_type = 'C'                    -- [PROD] WHEN dr_cr_ind = 'C' THEN 1 ELSE 0
                              THEN ttl_txn_count
                          ELSE 0
                       END
                ) AS ttl_credit_count                                   -- [PROD] AS tot_cr_cnt
            , SUM
                (
                    CASE
                         WHEN transaction_type = 'D'                    -- [PROD] WHEN dr_cr_ind = 'D' THEN 1 ELSE 0
                              THEN ttl_txn_count
                          ELSE 0
                       END
                ) AS ttl_debit_count                                    -- [PROD] AS tot_dr_cnt
            , transaction_type                                          -- [PROD] BUGFIX: Removed from GROUP BY so C and D totals are aggregated together before HAVING
            , SUM(ttl_txn_count) as ttl_txn_count                       -- [PROD] Dropped (unused)
            , SUM
                 (
                    CASE
                         WHEN transaction_type = 'C'                    -- [PROD] WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0
                             THEN `ttl_txn_amt`
                         ELSE 0
                     END
                 )
             AS ttl_credit_amount                                       -- [PROD] AS tot_cr_amt
             , SUM
                 (
                    CASE
                         WHEN transaction_type = 'D'                    -- [PROD] WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0
                             THEN `ttl_txn_amt`
                         ELSE 0
                     END
                 )
             AS ttl_debit_amount                                        -- [PROD] AS tot_dr_amt
        -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL in CTE clean_txns (L70)
        FROM dataiku_db.${projectKey}_current_12m_casa_txn
        WHERE year = '${pipeline_run_year}'                             -- [PROD] Replaced pipeline_run partition filters with:
        AND month = '${pipeline_run_month}'                             --        WHERE cal_dt = '${business_date_key}' AND prd_lbl = 'current_12_months' (L71-72)
        AND day = '${pipeline_run_day}'

        AND (reversal_code = 0 OR reversal_code IS NULL)                -- [PROD] Replaced both validity checks with pre-computed AND valid_txn_ind = 1 (L73)
        AND (trans_type_code in ('1', '3') OR trans_type_code IS NULL)
        AND TRIM(UPPER(regexp_replace(counterparty_name, '[^a-zA-Z0-9 ]', ''))) is not null -- [PROD] Simplified to AND cntpty IS NOT NULL (L74)
        AND LENGTH(TRIM(UPPER(regexp_replace(counterparty_name, '[^a-zA-Z0-9 ]', '')))) > 1 -- [PROD] Retained on cntpty (L75)
        GROUP BY
            gcif                                                        -- [PROD] GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num, cntpty_nm_cleaned (L93)
            , acct_number
            , TRIM(UPPER(regexp_replace(counterparty_name, '[^a-zA-Z0-9 ]', '')))
            , transaction_type                                          -- [PROD] BUGFIX: Dropped transaction_type from GROUP BY (fixes dropped D/C half when only one side passes HAVING)
        HAVING ttl_credit_count > 150 OR ttl_debit_count > 150 OR ttl_credit_amount > 25000 -- [PROD] Applied on combined C+D aggregates (L94-96)
    ) b
    GROUP BY
        gcif
        , acct_number
        , counterparty_name_cleaned
) a
LEFT JOIN
(
    -- [PROD -> CTE: mdm_cntpty_ref (L28-47) + CTE: unique_name_ref (L120-127)]
    -- [PROD] cust_nm_cleaned is pre-computed in mdm_cntpty_ref (L33); unique_name_ref deduplicates by cust_nm_cleaned
    --        with HAVING COUNT(DISTINCT cntpty_gcif) = 1 and is INNER JOINed in matched_suspc (L153-154).
    SELECT
        gcif as counterparty_gcif                                       -- [PROD] cntpty_gcif (9-char LPAD STRING)
        , cust_nm
        , SUBSTR(TRIM(UPPER(regexp_replace(cust_nm, '[^a-zA-Z0-9 ]', ''))), 1,19) as cust_nm_cleaned
        , party_local_v_final_al                                        -- [PROD] Unused in this subquery; fetched via mdm_cntpty_ref join in matched_suspc (L141, L155-156)
    FROM dataiku_db.${projectKey}_mdm_cust_info_counterparty_1          -- [PROD] Replaced by CTE mdm_cntpty_ref (no pipeline_run partition filter)
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) b
ON b.cust_nm_cleaned = a.counterparty_name_cleaned                      -- [PROD] INNER JOIN unique_name_ref u ON a.cntpty_nm_cleaned = u.cust_nm_cleaned (L153-154)
GROUP BY
    gcif
    , acct_number
    , counterparty_name_cleaned
;
