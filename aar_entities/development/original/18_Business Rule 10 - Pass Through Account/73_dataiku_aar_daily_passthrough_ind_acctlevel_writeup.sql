/*
Annotations:
file_name: "73_dataiku_aar_daily_passthrough_ind_acctlevel_writeup.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_casa_daily_passthrough_acct_ind"
  - "dataiku_db.cddc_aar_entities_passthrough_account_cash_withdrawal_ind" -- [PROD] Unused in this query; cash withdrawals joined separately in Final SELECT via CTE phys_cash_wdrw (L127-143, L174-175).
outputs:
  - "dataiku_db.cddc_aar_entities_daily_passthrough_ind_acctlevel_writeup"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.YR_REV_ACCT_MTRC / ACCT_RISK_PRFL FL_13_IMMDT_WDRW_AMT_LIST & FL_13_IMMDT_WDRW_MO_LIST;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1134-1135, L1422-1423.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_daily_passthrough_ind_acctlevel_writeup
  is retired; this top-10 daily writeup logic is refactored into 10_ent_br10_pass_thru_dly.sql:
    * subquery a    -> CTE dly_hits (L92-106): filters qualifying daily hits, ranks top-10 by dly_cr_amt DESC, computes n_days_hit
    * subquery sub1 -> CTE dly_writeup (L108-125): builds SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT(...))) AS top10_structs
    * subquery sub2 (LATERAL VIEW explode + DISTRIBUTE BY / SORT BY) + outer GROUP BY COLLECT_LIST(...)
                    -> ELIMINATED; replaced by Spark SQL TRANSFORM(dw.top10_structs, x -> x.<field>) in Final SELECT (L157-160)!
- Key bugfix & optimization:
  * Ordering bugfix: exploding sorted_txns + DISTRIBUTE BY / SORT BY followed by hash GROUP BY COLLECT_LIST() does not
    strictly guarantee preserved element order across parallel arrays in Hive/Spark. Extracting all 4 arrays directly from
    SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT('dt', ...))) via TRANSFORM(...) guarantees exact date-ascending alignment across
    flgd_txn_dt_list, flgd_cr_amt_list, flgd_dr_amt_list, and flgd_ratio_list without an explode/shuffle/re-aggregate pass!
  * Drops redundant n_txn_date_flagged (capped at 10); keeps full COALESCE(dw.n_days_hit, 0) AS n_days_hit (L156).
*/

-- [PROD -> Final SELECT (10_ent_br10_pass_thru_dly.sql L156-160), extracting aligned arrays via TRANSFORM()]
SELECT
    v_ucif_id                                                   -- [PROD] a.ucif (from elig_accts, L147)
    , acct_num                                                  -- [PROD] a.acct_num (L150)
    , daily_deposit_threshold                                   -- [PROD] a.dly_dep_threshold (L155)
    , v_legal_structure                                         -- [PROD] a.v_legal_structure (L151)
    , v_industry_desc                                           -- [PROD] a.v_industry_desc (L152)
    , v_org_size                                                -- [PROD] a.v_org_size (L154)
    , n_days_hit                                                -- [PROD] COALESCE(dw.n_days_hit, 0) AS n_days_hit (L156)
    -- [PROD] Replaced explode + COLLECT_LIST with guaranteed-aligned TRANSFORM() + ARRAY('NA') default (L157-160):
    , COLLECT_LIST(exploded_date) as flagged_txn_date_set       -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.dt), ARRAY('NA')) AS flgd_txn_dt_list (L157)
    , COLLECT_LIST(FORMAT_NUMBER(exploded_credit_amount, 2)) as flagged_credit_amt_set -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.cr), ARRAY('NA')) AS flgd_cr_amt_list (L158; FORMAT_NUMBER done in dly_writeup L116)
    , COLLECT_LIST(FORMAT_NUMBER(exploded_debit_amount, 2)) as flagged_debit_amt_set   -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.dr), ARRAY('NA')) AS flgd_dr_amt_list (L159; FORMAT_NUMBER done in dly_writeup L117)
    , COLLECT_LIST(FORMAT_NUMBER(exploded_debit_credit_ratio, 2)) as flagged_debit_credit_ratio_set -- [PROD] COALESCE(TRANSFORM(dw.top10_structs, x -> x.ratio), ARRAY('NA')) AS flgd_ratio_list (L160; FORMAT_NUMBER done in dly_writeup L118)
    , SIZE(COLLECT_LIST(exploded_date)) as n_txn_date_flagged   -- [PROD] Dropped (redundant with n_days_hit / capped at 10)
FROM (
    -- [PROD] Entire sub2 (LATERAL VIEW explode + DISTRIBUTE BY / SORT BY) eliminated by TRANSFORM() in Final SELECT (L157-160)
    SELECT
           v_ucif_id
            , acct_num
            , daily_deposit_threshold
            , v_legal_structure
            , v_industry_desc
            , v_org_size
            , n_days_hit
            , single_txn.txn_date as exploded_date
            , single_txn.credit_amount as exploded_credit_amount
            , single_txn.debit_amount as exploded_debit_amount
            , single_txn.debit_credit_ratio as exploded_debit_credit_ratio
    FROM (
            -- [PROD -> CTE: dly_writeup (10_ent_br10_pass_thru_dly.sql L108-125)]
            SELECT
                v_ucif_id                                       -- [PROD] Entity metadata dropped from CTE (carried from elig_accts in Final SELECT)
                , acct_num                                      -- [PROD] Retained as sole GROUP BY key (L110, L124)
                , daily_deposit_threshold
                , v_legal_structure
                , v_industry_desc
                , v_org_size
                , MAX(n_days_hit) as n_days_hit                 -- [PROD] Retained (L111)
                -- [PROD] Pre-formats numbers inside NAMED_STRUCT and renames struct fields & output alias (L112-121):
                --        SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT('dt', txn_dt_str, 'cr', FORMAT_NUMBER(dly_cr_amt, 2),
                --        'dr', FORMAT_NUMBER(dly_dr_amt, 2), 'ratio', FORMAT_NUMBER(dr_cr_ratio, 2)))) AS top10_structs
                , sort_array(COLLECT_LIST(NAMED_STRUCT('txn_date', `txn_date`, 'credit_amount', `ttl_credit_amt`, 'debit_amount', `ttl_debit_amt`, 'debit_credit_ratio', debit_credit_ratio))) as sorted_txns
            FROM
            (
                -- [PROD -> CTE: dly_hits (10_ent_br10_pass_thru_dly.sql L92-106)]
                SELECT
                    v_ucif_id                                   -- [PROD] Entity metadata carried from elig_accts in Final SELECT
                    , acct_num                                  -- [PROD] d.acct_num (L94)
                    , `daily_deposit_threshold`                 -- [PROD] Used in WHERE d.dly_cr_amt >= a.dly_dep_threshold (L104)
                    , v_legal_structure
                    , v_industry_desc
                    , v_org_size
                    , txn_date                                  -- [PROD] DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str (L95)
                    , ttl_credit_amt                            -- [PROD] d.dly_cr_amt (L96)
                    , ttl_debit_amt                             -- [PROD] d.dly_dr_amt (L97)
                    , debit_credit_ratio                        -- [PROD] d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) AS dr_cr_ratio (L98)
                    , ROW_NUMBER() OVER(PARTITION BY acct_num ORDER BY ttl_credit_amt desc) as rn -- [PROD] Aliased AS rnk (ORDER BY d.dly_cr_amt DESC, L99)
                    , count(1) OVER(PARTITION BY acct_num) as n_days_hit -- [PROD] COUNT(*) OVER (PARTITION BY d.acct_num) AS n_days_hit (L100)

                -- [PROD] Replaced dev UNION table with CTE dly_pass_thru_txns d INNER JOIN elig_accts a ON d.acct_num = a.acct_num (L101-103)
                FROM dataiku_db.${projectKey}_casa_daily_passthrough_acct_ind a
                WHERE year = '${pipeline_run_year}'             -- [PROD] Partition filter handled upstream via cal_dt = '${business_date_key}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                    -- [PROD] Direct predicate evaluation (L104-105):
                    --        WHERE d.dly_cr_amt >= a.dly_dep_threshold AND (d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0)) >= 0.9
                    AND (`exceed_credit_threshold_ind` = 1 AND `exceed_debit_credit_ratio_ind` = 1)
            ) a
            WHERE rn <=10                                       -- [PROD] WHERE rnk <= 10 (L123)
            GROUP BY
                v_ucif_id
                , acct_num                                      -- [PROD] Simplified to GROUP BY acct_num (L124)
                , daily_deposit_threshold
                , v_legal_structure
                , v_industry_desc
                , v_org_size
    ) sub1
    LATERAL VIEW explode(sorted_txns) t AS single_txn           -- [PROD] Eliminated via TRANSFORM() in Final SELECT (L157-160)
    DISTRIBUTE BY acct_num                                      -- [PROD] Eliminated (avoids extra shuffle & non-deterministic GROUP BY ordering)
    SORT BY acct_num, exploded_date ASC
) sub2
GROUP BY
    v_ucif_id
    , acct_num
    , daily_deposit_threshold
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , n_days_hit
;
