/*
Annotations:
file_name: "35_dataiku_aar_counterparty_txn_acctlevel_match.sql"
file_type: "sql"
dataiku_zone: "Business Rule 2 - Suspicious Counterparty"
inputs:
  - "sg_eprd_vr_si.si553022_trt_party_watchlist_match MAPS TO sg_eprd_tb_si.si553022_trt_party_watchlist_match"
  - "dataiku_db.cddc_aar_entities_filtered_counterparty_txn_acctlevel"
  - "dataiku_db.cddc_aar_entities_mdm_cust_info_counterparty_1"
outputs:
  - "dataiku_db.cddc_aar_entities_counterparty_txn_acctlevel_match"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/02_ent_br2_suspc_cntpty.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR2_SUSPC_CNTPTY
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_CNTPTY_TXN_SUM [L856-873] / FL_11_SUSPC_CNTPTY
  [CUST_RISK_PRFL Col 33, L1306; ACCT_RISK_PRFL.FL_BUSN_RULE_ACCT_11_YES Col 103, L1507]
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_counterparty_txn_acctlevel_match is retired;
  merged with customer-level file 36 into unified CTEs in 02_ent_br2_suspc_cntpty.sql:
    1. subquery c (watchlist lookup) -> CTE watchlist_mule (L49-58)
    2. subquery a + b + outer filter -> CTE matched_suspc (L129-166)
       (also computes cr_amt_rnk via ROW_NUMBER() previously done in file 37).
- Key bugfixes & logic improvements:
    * BUGFIX (watchlist fan-out): Dev did NOT deduplicate sg_eprd_vr_si.si553022_trt_party_watchlist_match
      (and projected unused n_party_watchlist_match_id, n_watchlist_profile_id), causing duplicate rows
      when a counterparty UCIF had multiple watchlist hits. Prod uses SELECT DISTINCT in CTE watchlist_mule
      (L50-53) on (cntpty_ucif, v_info_source, v_resolution).
    * Schema: sg_eprd_vr_si.si553022_trt_party_watchlist_match -> sg_eprd_tb_si.si553022_trt_party_watchlist_match,
      partition filter simplified to concat_ws('-', year, month, day) = '${trt_party_table_day_key}'.
    * Key standardization (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2-5):
      replaces CAST(a.matched_counterparty_gcif_set[0] as int) = CAST(b.gcif as int) with 9-char LPAD
      STRING join u.matched_cntpty_gcif = m.cntpty_gcif, and b.v_ucif_id = c.v_ucif_id with 16-char LPAD
      STRING join m.cntpty_ucif = w.cntpty_ucif.
    * Eliminates 3 intermediate CASE flags + outer WHERE wrapper; applies red-flag criteria directly in
      CTE matched_suspc WHERE clause (L159-165).
*/

-- [PROD -> CTE: matched_suspc (02_ent_br2_suspc_cntpty.sql L129-166)]
-- [PROD] Outer wrapper removed; red-flag filter pushed directly into matched_suspc WHERE clause (L159-165).
SELECT
    *
FROM
(
    SELECT
        a.gcif                                                          -- [PROD] Plus a.cal_dt, a.grnlt ('ACCOUNT'), a.ucif, a.wrkf_id
        , a.acct_number                                                 -- [PROD] a.acct_num
        , a.counterparty_name_cleaned                                   -- [PROD] a.cntpty_nm_cleaned
        , b.v_ucif_id as counterparty_ucif                              -- [PROD] m.cntpty_ucif (16-char LPAD STRING); also selects u.matched_cntpty_gcif (9-char LPAD STRING)
        , a.ttl_credit_count                                            -- [PROD] a.tot_cr_cnt
        , a.ttl_debit_count                                             -- [PROD] a.tot_dr_cnt

        , a.ttl_credit_amount                                           -- [PROD] a.tot_cr_amt
        , a.ttl_debit_amount                                            -- [PROD] a.tot_dr_amt
        , a.matched_counterparty_nm_set                                 -- [PROD] Dropped (unused downstream)
        , a.matched_counterparty_gcif_set                               -- [PROD] Replaced by scalar u.matched_cntpty_gcif (from CTE unique_name_ref)

        , b.party_local_v_final_al as counterparty_v_final_al           -- [PROD] m.cntpty_v_final_al
        , b.industry_desc as counterparty_industry_desc                 -- [PROD] m.cntpty_industry_desc
        , c.v_info_source as counterparty_v_info_source                 -- [PROD] w.v_info_source AS cntpty_v_info_source
        , c.v_resolution as counterparty_v_resolution                   -- [PROD] w.v_resolution AS cntpty_v_resolution
        -- [PROD] Intermediate indicator CASE columns dropped; red-flag predicate applied directly in WHERE (L161-165),
        --        and final SELECT emits CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty (L185).
        , CASE
             WHEN ttl_credit_amount > 25000 AND v_info_source IN ('MULE', 'MLEX') AND v_resolution = 'TH'
                 THEN 1
             ELSE 0
          END AS suspicious_counterparty_credit_limit_mule_mlex_acctlevel_ind -- [PROD] Dropped (folded into WHERE L162)
        , CASE
             WHEN ttl_credit_count > 150 OR ttl_debit_count > 150
                 THEN 1
             ELSE 0
          END AS suspicious_counterparty_txn_cnt_acctlevel_ind          -- [PROD] Dropped (folded into WHERE L163-164)
        , CASE
             WHEN (ttl_credit_amount > 25000 AND v_info_source IN ('MULE', 'MLEX') AND v_resolution = 'TH') OR (ttl_credit_count > 150 OR ttl_debit_count > 150 )
                 THEN 1
             ELSE 0
          END AS suspicious_counterparty_acctlevel_red_flag             -- [PROD] Folded into WHERE L161-165; final flag is CAST(1 AS TINYINT) AS fl_br2_suspc_cntpty
        -- [PROD] Also computes cr_amt_rnk here (L148-151):
        --        ROW_NUMBER() OVER (PARTITION BY a.grnlt, a.gcif, COALESCE(a.acct_num, 'CUST') ORDER BY a.tot_cr_amt DESC) AS cr_amt_rnk
    FROM
    (
        -- [PROD] Replaced by CTE cntpty_agg a (L79-117) INNER JOIN CTE unique_name_ref u (L120-127)
        --        ON a.cntpty_nm_cleaned = u.cust_nm_cleaned (enforces unique GCIF match without n_match_counterparty_gcif = 1).
        SELECT *
        FROM dataiku_db.${projectKey}_filtered_counterparty_txn_acctlevel
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND n_match_counterparty_gcif = 1
    ) a
    LEFT JOIN                                                           -- [PROD] Changed to explicit INNER JOIN mdm_cntpty_ref m (L155-156) since WHERE requires cntpty_v_final_al IS NOT NULL
    (
        -- [PROD] Replaced by CTE mdm_cntpty_ref (L28-47, no pipeline_run partition filter)
        SELECT *
        FROM dataiku_db.${projectKey}_mdm_cust_info_counterparty_1
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) b
    -- [PROD] Removed array index [0] and CAST(... as int); joined on 9-char LPAD STRING:
    --        ON u.matched_cntpty_gcif = m.cntpty_gcif (L156)
    --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (CUST_PRFL_DLY_SNAP, L2, L5).
    ON CAST(a.matched_counterparty_gcif_set[0] as int) = CAST(b.gcif as int)
    LEFT JOIN
    (
        -- [PROD -> CTE: watchlist_mule (02_ent_br2_suspc_cntpty.sql L49-58)]
        -- [PROD] BUGFIX: Added SELECT DISTINCT and dropped unused n_party_watchlist_match_id, n_watchlist_profile_id
        --        to prevent multi-hit watchlist fan-out duplicating counterparty rows.
        SELECT
            v_ucif_id                                                   -- [PROD] LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS cntpty_ucif (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP, L2-3)
            , n_party_watchlist_match_id                                -- [PROD] Dropped (unused; caused duplicate rows per UCIF)
            , n_watchlist_profile_id                                    -- [PROD] Dropped (unused; caused duplicate rows per UCIF)
            , v_info_source
            , v_resolution
        FROM sg_eprd_vr_si.si553022_trt_party_watchlist_match           -- [PROD] Schema sg_eprd_vr_si -> sg_eprd_tb_si (L54)
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]        -- [PROD] Simplified to WHERE concat_ws('-', year, month, day) = '${trt_party_table_day_key}' (L55)
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        AND v_info_source in ('MULE', 'MLEX')
        AND v_resolution = 'TH'
    ) c
    ON b.v_ucif_id = c.v_ucif_id                                        -- [PROD] Joined on 16-char LPAD STRING: ON m.cntpty_ucif = w.cntpty_ucif (L158)
    WHERE party_local_v_final_al is not null                            -- [PROD] WHERE m.cntpty_v_final_al IS NOT NULL (L159)
    AND TRIM(party_local_v_final_al) != ''                              -- [PROD] AND TRIM(m.cntpty_v_final_al) <> '' (L160)
) sub
WHERE suspicious_counterparty_acctlevel_red_flag = 1                    -- [PROD] Merged into matched_suspc WHERE clause (L161-165)

;
