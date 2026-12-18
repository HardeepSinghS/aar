/*
Annotations:
file_name: "42_dataiku_aar_suspicious_txn_desc_ind_acctlevel.sql"
file_type: "sql"
dataiku_zone: "Business Rule 3 - Online Gambling Transactions"
inputs:
  - "dataiku_db.cddc_aar_entities_filtered_gambling_casa_txn"
outputs:
  - "dataiku_db.cddc_aar_entities_suspicious_txn_desc_ind_acctlevel"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/03_ent_br3_onln_gmbl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL [FL_BUSN_RULE_ACCT_18_YES, Col 117, L1521] /
  CUST_RISK_PRFL [FL_18_ONLN_GMBL, Col 40, L1313] in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone table dataiku_db.cddc_aar_entities_suspicious_txn_desc_ind_acctlevel is retired;
  merged with customer-level file 43 into unified CTEs (grnlt = 'ACCOUNT' vs 'CUSTOMER') in
  03_ent_br3_onln_gmbl.sql:
    1. subquery a1 (19-branch keyword CASE) -> CTE gambling_txns, REGEXP_EXTRACT (L34-38)
    2. subqueries a2 & b1 (daily counts)    -> CTE daily_hits, 'ACCOUNT' branch (L62-76)
    3. subquery a (LATERAL VIEW explode)    -> CTE kw_exploded (L96-103)
    4. subquery b (account totals)          -> CTE totals (L105-112)
    5. outer SELECT                         -> Final SELECT (L114-129)
- Key bugfixes & logic improvements:
    * MAJOR BUGFIX (inconsistent daily threshold > 10 vs >= 10): Dev subquery a2 filtered
      HAVING n_suspicious_desc_deposits > 10 (L84, i.e. >= 11) while subquery b1 filtered
      HAVING n_daily_suspicious_desc_deposits >= 10 (L122). Because subquery a drove the LEFT JOIN,
      accounts with peak daily count = 10 were dropped completely, and accounts with both > 10 and
      = 10 days had mismatched keyword vs total scope. Prod computes daily counts, sums, and keyword
      sets in a SINGLE CTE daily_hits with consistent HAVING COUNT(*) >= 10 (L76, L93).
    * Removes dead/buggy columns n_suspicious_desc_deposits_wrong and
      ttl_susupicious_desc_deposit_amt_wrong (inflated by LATERAL VIEW explode; note typo
      'susupicious') and eliminates the duplicate scan of _filtered_gambling_casa_txn.
    * Replaces 19-branch CASE WHEN RLIKE with single REGEXP_EXTRACT(..., 1) AS matched_keyword (L34-38).
    * Hardens join key from ON a.acct_number = b.acct_number to
      ON t.grnlt = k.grnlt AND t.ucif = k.ucif AND COALESCE(t.acct_num, 'CUST') = COALESCE(k.acct_num, 'CUST')
      (L127-129), driving from totals t LEFT JOIN kw_exploded k.
    * Adds cal_dt, grnlt, wrkf_id; casts tot_suspc_desc_amt to DECIMAL(18,6) and flag to TINYINT.
*/

-- [PROD -> Final SELECT (03_ent_br3_onln_gmbl.sql L114-129), grnlt = 'ACCOUNT' rows]
-- [PROD] Driven from totals t LEFT JOIN kw_exploded k (reversed from dev's a LEFT JOIN b).
SELECT
    a.acct_number                                                   -- [PROD] t.acct_num (plus t.cal_dt, t.grnlt = 'ACCOUNT', t.wrkf_id)
    , a.gcif                                                        -- [PROD] t.gcif
    , a.v_ucif_id                                                   -- [PROD] t.ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 UCIF, L17)

    , b.n_suspicious_desc_deposits                                  -- [PROD] Renamed to t.n_suspc_desc_dep (L121)
    , b.ttl_suspicious_desc_amt                                     -- [PROD] Cast & renamed: CAST(t.tot_suspc_desc_amt AS DECIMAL(18,6)) AS tot_suspc_desc_amt (L122)
    , a.suspicious_odd_narration                                    -- [PROD] Renamed to k.suspc_odd_narration (L123)
    , 1 as suspicious_desc_txn_acctlevel_red_flag                   -- [PROD] Cast & renamed: CAST(1 AS TINYINT) AS fl_br3_onln_gmbl (L124; mirrors FL_18_ONLN_GMBL TINYINT, L1313/L1521)
FROM
(
    -- [PROD -> CTE: kw_exploded (03_ent_br3_onln_gmbl.sql L96-103)]
    SELECT
        acct_number
        , gcif
        , v_ucif_id
        , v_legal_structure                                         -- [PROD] Dropped (already enforced upstream in CTE elig_entities, L18-23)

        , COLLECT_SET(keywords) as suspicious_odd_narration         -- [PROD] COLLECT_SET(kw) AS suspc_odd_narration (L99)
        -- [PROD] Dead/buggy columns dropped (inflated by LATERAL VIEW explode; note typo 'susupicious'):
        , SUM(n_suspicious_desc_deposits) AS n_suspicious_desc_deposits_wrong
        , SUM(ttl_susupicious_desc_deposit_amt) AS ttl_susupicious_desc_deposit_amt_wrong
    FROM
    (
        -- [PROD -> CTE: daily_hits, 'ACCOUNT' branch (03_ent_br3_onln_gmbl.sql L62-76)]
        -- [PROD] Single daily aggregation feeds BOTH kw_exploded and totals (eliminates double scan).
        SELECT
            acct_number                                             -- [PROD] acct_num (plus cal_dt, 'ACCOUNT' AS grnlt, wrkf_id)
            , gcif
            , v_ucif_id                                             -- [PROD] ucif
            , v_legal_structure                                     -- [PROD] Dropped
            , txn_date                                              -- [PROD] txn_dt
            , COLLECT_SET(keywords) as keywords_set                 -- [PROD] COLLECT_SET(matched_keyword) AS daily_kw_set (L73)
            , count(*) as n_suspicious_desc_deposits                -- [PROD] COUNT(*) AS daily_dep_cnt (L71)
            , SUM(txn_amt) as ttl_susupicious_desc_deposit_amt      -- [PROD] SUM(txn_amt) AS daily_dep_amt (L72; fixes 'susupicious' typo)
        FROM
        (
            -- [PROD -> CTE: gambling_txns (03_ent_br3_onln_gmbl.sql L25-59)]
            -- [PROD] 19-branch CASE WHEN RLIKE replaced by single REGEXP_EXTRACT in CTE gambling_txns (L34-38):
            --        REGEXP_EXTRACT(UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, ''))),
            --            '\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\b', 1) AS matched_keyword
            --        (Note: dev used '\\b...\\b'; prod L36 uses '\b(...)\b' — verify parser escape mode.)
            SELECT
                acct_number
                , gcif
                , v_ucif_id
                , v_legal_structure
                , txn_date
                , CASE
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bBAJU\\b' THEN 'BAJU'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bONG\\b' THEN 'ONG'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bLUCK\\b' THEN 'LUCK'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\b888\\b' THEN '888'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bKASUT\\b' THEN 'KASUT'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bAYAM\\b' THEN 'AYAM'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bOK\\b' THEN 'OK'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bWINNER\\b' THEN 'WINNER'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bCOIN\\b' THEN 'COIN'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bBOLA\\b' THEN 'BOLA'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bWIN\\b' THEN 'WIN'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bBABI\\b' THEN 'BABI'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bABC\\b' THEN 'ABC'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\b123\\b' THEN '123'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bSIAL\\b' THEN 'SIAL'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bIN\\b' THEN 'IN'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bCUCI\\b' THEN 'CUCI'
                    WHEN CONCAT_WS(' ', UPPER(transaction_remarks_1), UPPER(transaction_remarks_2), UPPER(transaction_remarks_3)) RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
                END AS keywords
                , txn_amt
            FROM dataiku_db.${projectKey}_filtered_gambling_casa_txn a -- [PROD] Replaced by CTE gambling_txns (no pipeline_run partition filter)
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) a1
        GROUP BY
            acct_number                                             -- [PROD] GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num, txn_dt (L75)
            , gcif
            , v_ucif_id
            , v_legal_structure
            , txn_date
        HAVING n_suspicious_desc_deposits >10                       -- [PROD] BUGFIX: Changed > 10 to consistent HAVING COUNT(*) >= 10 (L76; matches subquery b1 L122)
    ) a2
    LATERAL VIEW explode(keywords_set) exploded_tbl AS keywords     -- [PROD] LATERAL VIEW EXPLODE(daily_kw_set) e AS kw in CTE kw_exploded (L101)
    GROUP BY
        acct_number                                                 -- [PROD] GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num (L102)
        , gcif
        , v_ucif_id
        , v_legal_structure
) a
LEFT JOIN
(
    -- [PROD -> CTE: totals (03_ent_br3_onln_gmbl.sql L105-112)]
    -- [PROD] Reads directly from CTE daily_hits instead of re-scanning _filtered_gambling_casa_txn.
    SELECT
        acct_number                                                 -- [PROD] acct_num
        , gcif
        , v_ucif_id                                                 -- [PROD] ucif
        , v_legal_structure                                         -- [PROD] Dropped
        , SUM(n_daily_suspicious_desc_deposits) as n_suspicious_desc_deposits -- [PROD] SUM(daily_dep_cnt) AS n_suspc_desc_dep (L108)
        , SUM(ttl_daily_txn_amt) as ttl_suspicious_desc_amt         -- [PROD] SUM(daily_dep_amt) AS tot_suspc_desc_amt (L109)
    FROM
    (
        -- [PROD] Redundant second scan retired; superseded by single CTE daily_hits (L62-76).
        SELECT
            acct_number
            , gcif
            , v_ucif_id
            , v_legal_structure
            , txn_date
            , COUNT(*) as n_daily_suspicious_desc_deposits
            , SUM(txn_amt) as ttl_daily_txn_amt
        FROM dataiku_db.${projectKey}_filtered_gambling_casa_txn a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
            acct_number
            , gcif
            , v_ucif_id
            , v_legal_structure
            , txn_date
        HAVING n_daily_suspicious_desc_deposits >=10
    ) b1
    GROUP BY
        acct_number                                                 -- [PROD] GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num (L111)
        , gcif
        , v_ucif_id
        , v_legal_structure
) b
-- [PROD] Hardened join key (includes grnlt and ucif alongside acct_num):
--        FROM totals t LEFT JOIN kw_exploded k
--        ON t.grnlt = k.grnlt AND t.ucif = k.ucif AND COALESCE(t.acct_num, 'CUST') = COALESCE(k.acct_num, 'CUST') (L125-129)
ON a.acct_number = b.acct_number
;
