/*
Annotations:
file_name: "63_dataiku_aar_excessive_cash_deposit_ind_acctlevel_writeup.sql"
file_type: "sql"
dataiku_zone: "Business Rule 9 - Cash Deposit Threshold"
inputs:
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel"
outputs:
  - "dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_writeup"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/09_ent_br9_excs_cdm_csh_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR9_EXCS_CDM_CSH_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL -> FL_BUSN_RULE_ACCT_7_YES, aggregated to
   CUST_RISK_PRFL.FL_7_ABNML_CSH_DEP per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1302).
- Standalone writeup table dataiku_db.cddc_aar_entities_excessive_cash_deposit_ind_acctlevel_writeup
  is retired; this logic is refactored into CTE `sorted_hits` (L88-102) and merged with
  62_dataiku_aar_excessive_cash_deposit_ind_acctlevel_agg.sql in the Final SELECT (L104-126):
    * subquery sub1 (SORT_ARRAY + COLLECT_LIST(NAMED_STRUCT(...))) -> CTE sorted_hits (L88-102),
      grouping solely by acct_num (dropping redundant 8-column pass-through).
    * subquery sub2 (LATERAL VIEW explode + DISTRIBUTE BY / SORT BY) -> ELIMINATED.
    * outer SELECT (two re-COLLECT_LIST calls) -> Deterministic Spark SQL higher-order
      TRANSFORM(h.hit_structs, x -> x.mo) AS rf_txn_mo_list and
      TRANSFORM(h.hit_structs, x -> x.amt) AS rf_txn_mo_amt_list in Final SELECT (L116-117).
- Major Bugfix & Simplification:
    * Dev built a sorted array of structs, exploded it with LATERAL VIEW explode, used
      DISTRIBUTE BY / SORT BY, and re-aggregated with two separate COLLECT_LIST calls.
      The outer GROUP BY shuffle is not guaranteed to preserve SORT BY order in Hive/Spark,
      risking unsorted or misaligned month/amount arrays.
    * Prod eliminates the explode/re-aggregate round-trip completely via TRANSFORM() over
      SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT('mo', CAST(txn_mo AS STRING), 'amt', FORMAT_NUMBER(tot_cdm_dep_amt, 2)))),
      guaranteeing deterministic 1-to-1 alignment between rf_txn_mo_list and rf_txn_mo_amt_list.
    * Also fixes key column from right-side `acct_number` to primary `acct_num`, explicitly casts
      `txn_mo` to STRING inside NAMED_STRUCT, and LEFT JOINs sorted_hits onto scored_months so
      all eligible accounts are emitted in one unified table (non-hit accounts get NULL arrays
      and fl_br9_excs_cdm_csh_dep = 0).
*/

-- [PROD -> Merged into Final SELECT (09_ent_br9_excs_cdm_csh_dep.sql L104-126) via LEFT JOIN CTE sorted_hits (L88-102)]
-- [PROD] Additional columns in merged Final SELECT: s.cal_dt (L105), s.wrkf_id (L108), s.nm (L110),
--        and fl_br9_excs_cdm_csh_dep (TINYINT, L118).
SELECT
    v_ucif_id                                                   -- [PROD] s.ucif (from CTE scored_months, L106)
    , gcif                                                      -- [PROD] s.gcif (L107)
    , acct_number                                               -- [PROD] Standardized to primary key s.acct_num (L109; replaces right-side join key acct_number)
    , monthly_cash_dep_threshold                                -- [PROD] Renamed to s.mo_csh_dep_threshold (L115)
    , v_legal_structure                                         -- [PROD] s.v_legal_structure (L111)
    , v_industry_desc                                           -- [PROD] s.v_industry_desc (L112)
    , industry_type_mapped                                      -- [PROD] Renamed to s.industry_type (L113)
    , v_org_size                                                -- [PROD] s.v_org_size (L114)
    , COLLECT_LIST(exploded_month) as rf_txn_month_set          -- [PROD] Bugfix & rename: TRANSFORM(h.hit_structs, x -> x.mo) AS rf_txn_mo_list (L116; preserves exact sort order without explode/re-collect)
    , COLLECT_LIST(exploded_amount) as rf_txn_month_amt_set     -- [PROD] Bugfix & rename: TRANSFORM(h.hit_structs, x -> x.amt) AS rf_txn_mo_amt_list (L117; guaranteed 1-to-1 alignment with rf_txn_mo_list)
FROM (
    -- [PROD] Entire sub2 (LATERAL VIEW explode + DISTRIBUTE BY / SORT BY) is ELIMINATED;
    --        replaced by higher-order TRANSFORM() directly on CTE sorted_hits.hit_structs (L116-117).
    SELECT
        v_ucif_id, gcif, acct_number, monthly_cash_dep_threshold, v_legal_structure, v_industry_desc, industry_type_mapped, v_org_size
        , single_txn.month as exploded_month
        , single_txn.amount as exploded_amount
    FROM (
        -- [PROD -> CTE: sorted_hits (09_ent_br9_excs_cdm_csh_dep.sql L88-102)]
        -- [PROD] Simplified to project & GROUP BY only acct_num (L90, L101); descriptor columns
        --        are carried by CTE scored_months in the Final SELECT.
        SELECT
            v_ucif_id                                           -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s in Final SELECT)
            , gcif                                              -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s)
            , acct_number                                       -- [PROD] Standardized to acct_num (L90)
            , monthly_cash_dep_threshold                        -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s)
            , v_legal_structure                                 -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s)
            , v_industry_desc                                   -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s)
            , industry_type_mapped                              -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s)
            , v_org_size                                        -- [PROD] Dropped from CTE sorted_hits (supplied by scored_months s)
            -- [PROD] Struct fields renamed & hardened:
            --        SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT('mo', CAST(txn_mo AS STRING), 'amt', FORMAT_NUMBER(tot_cdm_dep_amt, 2)))) AS hit_structs (L91-98)
            , sort_array(COLLECT_LIST(NAMED_STRUCT('month', `txn_month`, 'amount', format_number(ttl_cdm_cash_deposit_amt, 2 )))) as sorted_txns
        FROM dataiku_db.${projectKey}_excessive_cash_deposit_ind_acctlevel a -- [PROD] Replaced by CTE scored_months (L99)
        WHERE year = '${pipeline_run_year}'                     -- [PROD] Partition filter handled upstream via cal_dt = '${business_date_key}' (L40, L66)
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND excessive_cdm_cash_deposit_acctlevel_red_flag = 1 -- [PROD] Renamed to WHERE mo_rf_ind = 1 (L100)
        GROUP BY                                                -- [PROD] Simplified to GROUP BY acct_num (L101)
            v_ucif_id, gcif, acct_number, monthly_cash_dep_threshold, v_legal_structure, v_industry_desc, industry_type_mapped, v_org_size
    ) sub1
    LATERAL VIEW explode(sorted_txns) t AS single_txn           -- [PROD] Eliminated (replaced by TRANSFORM in Final SELECT, L116-117)
    DISTRIBUTE BY acct_number                                   -- [PROD] Eliminated (non-deterministic across outer GROUP BY shuffle)
    SORT BY acct_number, single_txn.month ASC                   -- [PROD] Eliminated (SORT_ARRAY in CTE sorted_hits already orders by 'mo' ascending)
) sub2
GROUP BY                                                        -- [PROD] Merged with file 62 Final SELECT GROUP BY (L122-125, including s.cal_dt, s.wrkf_id, s.nm, h.hit_structs)
    v_ucif_id
    , gcif
    , acct_number
    , monthly_cash_dep_threshold
    , v_legal_structure
    , v_industry_desc
    , industry_type_mapped
    , v_org_size
;
