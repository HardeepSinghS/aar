/*
Annotations:
file_name: "09_dataiku_aar_current_12m_casa_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "dataiku_db.cddc_aar_entities_current_12m_sa_txn"
  - "dataiku_db.cddc_aar_entities_current_12m_ca_txn_tmp_1"
outputs:
  - "dataiku_db.cddc_aar_entities_current_12m_casa_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/03_ent_dv_txn_dtl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.DV_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L295-680).
- Consolidates 06, 07, and 09 (while retiring duplicate 06a/06b and dead 07a/07b) into one
  24-month transaction/daily-grain table:
    * Branch 1 (current_12m_ca_txn)        -> CTE ca_txns (L57-92)
    * Branch 2 (current_12m_sa_txn)        -> CTE sa_txns (L94-118)
    * Branch 3 (current_12m_ca_txn_tmp)    -> DELETED (CRITICAL BUGFIX: eliminated 2nd copy of CA data)
    * Branch 4 (current_12m_ca_txn_tmp_1)  -> DELETED (CRITICAL BUGFIX: eliminated 3rd copy of CA data)
    * UNION ALL                            -> CTE combined_txns (L120-124): ONLY `ca_txns UNION ALL sa_txns`
    * Enrichment & output projection       -> Final SELECT (L126-166)
- Critical bugfixes & schema upgrades:
    1. Fixed 3x CA triple-counting bug: dev UNION ALLed current_12m_ca_txn + _tmp + _tmp_1 even though
       all three scripts queried the identical '2025-08-01'..'2026-07-31' date range (note: dev header
       annotations above also missed listing _current_12m_ca_txn and _current_12m_ca_txn_tmp).
    2. Fixed account number type mismatch: dev cast SA acct_number to BIGINT (stripping leading zeros);
       prod standardizes BOTH CA & SA to STRING as `acct_num` (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
       DV_TXN_DTL Col 13 ACCT_NUM, L377-382).
    3. Upgraded from monthly pre-aggregated 12m rows to transaction-level 24m rows (`txn_dt`, `txn_mo`,
       `rview_mo`, `prd_lbl` = 'current_12_months'/'prior_12_months', `txn_amt` DECIMAL(18,6),
       `valid_txn_ind` TINYINT), eliminating 5 redundant raw table re-scans in downstream BRs & WLs.
    4. Explicitly typed NULL placeholders in SA branch (`CAST(NULL AS STRING)` / `CAST(NULL AS INT)`).
*/

-- [PROD -> CTE: combined_txns (03_ent_dv_txn_dtl.sql L120-124): Branch 1 reads CTE ca_txns (L57-92),
--          followed by Final SELECT enrichment (L126-166)]
SELECT
    acct_number                                                             -- [PROD] t.acct_num (STRING; DV_TXN_DTL Col 13 ACCT_NUM, L377-382)
    , gcif                                                                  -- [PROD] ca.gcif (9-char LPAD STRING; Col 8 GCIF, L352)
    , v_ucif_id                                                             -- [PROD] ca.ucif (BIGINT; Col 9 UCIF, L357)
    , review_period_start_dt                                                -- [PROD] ca.txn_strt_dt (DATE)
    , review_period_end_dt                                                  -- [PROD] ca.txn_end_dt (DATE)
    , previous_12months_start_dt                                            -- [PROD] ca.p12m_strt_dt (DATE)
    , previous_12months_end_dt                                              -- [PROD] ca.p12m_end_dt (DATE)
    , txn_month                                                             -- [PROD] t.txn_mo (DATE) + t.txn_dt (DATE) + rview_mo + prd_lbl ('current_12_months'/'prior_12_months')
    , transaction_description                                               -- [PROD] t.txn_desc
    , transaction_type                                                      -- [PROD] t.dr_cr_ind
    , transaction_remarks_1                                                 -- [PROD] t.txn_rmrk_1
    , transaction_remarks_2                                                 -- [PROD] t.txn_rmrk_2
    , transaction_remarks_3                                                 -- [PROD] t.txn_rmrk_3
    , txn_code                                                              -- [PROD] t.txn_cd
    , counterparty_name                                                     -- [PROD] t.cntpty
    , ttl_txn_count                                                         -- [PROD] Removed (transaction-level grain)
    , ttl_txn_amt                                                           -- [PROD] Replaced by per-row t.txn_amt DECIMAL(18,6) (Col 37 AMT, L504)
    , trans_type_code                                                       -- [PROD] t.trans_type_cd
    , reversal_code                                                         -- [PROD] t.reversal_cd (+ centralized t.valid_txn_ind TINYINT)
    , bank_initiated_txn_ind                                                -- [PROD] CAST(... AS TINYINT) AS bank_init_txn_ind (L160)
    , 'CA' as source_tbl                                                    -- [PROD] Set in CTE ca_txns as src_tbl, projected in Final SELECT as t.src_tbl AS chnl (Col 7 CHNL, L346)
FROM dataiku_db.${projectKey}_current_12m_ca_txn                            -- [PROD] Replaced materialized table with inline CTE ca_txns (03_ent_dv_txn_dtl.sql L57-92)
WHERE year = '${pipeline_run_year}'                                         -- [PROD] Pipeline run partition filter removed; driven by ENT_CUST_ACCT_REL_DLY_SNAP cal_dt = '${business_date_key}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL

-- [PROD -> CTE: combined_txns (03_ent_dv_txn_dtl.sql L120-124): Branch 2 reads CTE sa_txns (L94-118)]
SELECT
     -- [PROD] BUGFIX: Removed BIGINT cast (which stripped leading zeros / broke string joins);
     --        both CA & SA standardize to STRING as acct_num (DV_TXN_DTL Col 13 ACCT_NUM, L377-382).
     CAST(`acct_number` AS bigint) as acct_number
    , gcif
    , v_ucif_id
    , review_period_start_dt
    , review_period_end_dt
    , previous_12months_start_dt
    , previous_12months_end_dt
    , txn_month
    , transaction_description
    , transaction_type
    , transaction_remarks_1
    , transaction_remarks_2
    , transaction_remarks_3
    , txn_code
    , counterparty_name
    , ttl_txn_count
    , ttl_txn_amt
    , NULL AS trans_type_code                                               -- [PROD] Explicitly typed in CTE sa_txns: CAST(NULL AS STRING) AS trans_type_cd (L108)
    , NULL AS reversal_code                                                 -- [PROD] Explicitly typed in CTE sa_txns: CAST(NULL AS INT) AS reversal_cd (L109); valid_txn_ind = CAST(1 AS TINYINT) (L110)
    , bank_initiated_txn_ind
    , 'SA' as source_tbl                                                    -- [PROD] Projected as t.src_tbl AS chnl ('SA')
FROM dataiku_db.${projectKey}_current_12m_sa_txn                            -- [PROD] Replaced materialized table with inline CTE sa_txns (03_ent_dv_txn_dtl.sql L94-118)
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'


-- [PROD] CRITICAL BUGFIX (3x CA TRIPLE-COUNTING): Branches 3 & 4 below are COMPLETELY DELETED in
--        03_ent_dv_txn_dtl.sql (CTE combined_txns L120-124 unions ca_txns and sa_txns ONCE each).
--        Both _current_12m_ca_txn_tmp (06a) and _current_12m_ca_txn_tmp_1 (06b) scanned the exact
--        same '2025-08-01'..'2026-07-31' range as 06, tripling every CA count and amount in dev!
UNION ALL
SELECT
    acct_number
    , gcif
    , v_ucif_id
    , review_period_start_dt
    , review_period_end_dt
    , previous_12months_start_dt
    , previous_12months_end_dt
    , txn_month
    , transaction_description
    , transaction_type
    , transaction_remarks_1
    , transaction_remarks_2
    , transaction_remarks_3
    , txn_code
    , counterparty_name
    , ttl_txn_count
    , ttl_txn_amt
    , trans_type_code
    , reversal_code
    , bank_initiated_txn_ind
    , 'CA' as source_tbl
FROM dataiku_db.${projectKey}_current_12m_ca_txn_tmp                        -- [PROD] DELETED (2nd duplicate copy of CA transactions)
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL
SELECT
    acct_number
    , gcif
    , v_ucif_id
    , review_period_start_dt
    , review_period_end_dt
    , previous_12months_start_dt
    , previous_12months_end_dt
    , txn_month
    , transaction_description
    , transaction_type
    , transaction_remarks_1
    , transaction_remarks_2
    , transaction_remarks_3
    , txn_code
    , counterparty_name
    , ttl_txn_count
    , ttl_txn_amt
    , trans_type_code
    , reversal_code
    , bank_initiated_txn_ind
    , 'CA' as source_tbl
FROM dataiku_db.${projectKey}_current_12m_ca_txn_tmp_1                      -- [PROD] DELETED (3rd duplicate copy of CA transactions)
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

;
