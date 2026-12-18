# AAR Entities — Clean-Slate PySpark Build Prompt & Execution Blueprint

> **How to use this file:** Once the updated/corrected code has been placed into `d:\projects\aar\aar_entities\development\original\`, start a fresh conversation and instruct the agent to read [AAR_ENTITIES_CLEAN_SLATE_GUIDE.md](AAR_ENTITIES_CLEAN_SLATE_GUIDE.md) and execute this blueprint.

---

## 1. Objective

Rebuild the **`aar_entities_pyspark`** production codebase, supporting documentation, Entity-Relationship Diagrams (Markdown + PNGs), and **Python 3.7.9 / PySpark 2.4.8** local Parquet test harness from a clean slate using all supplied files cataloged in [AAR_ENTITIES_CLEAN_SLATE_GUIDE.md](AAR_ENTITIES_CLEAN_SLATE_GUIDE.md).

---

## 2. Source-of-Truth Precedence Rules

When building from the supplied files, apply this exact precedence hierarchy:

1. **Target Table Names, Scope & Retention (Highest Authority):**
   - `d:\projects\aar\aar_entities\AAR_Entities_Table_List_18122026.csv`
   - Confirmed PK and naming rules in Section 5 of `AAR_ENTITIES_CLEAN_SLATE_GUIDE.md`.
2. **PySpark Architecture, Packaging & Coding Standard:**
   - `d:\projects\aar\aar_individual\aar_individual_pyspark\` (22 production packages)
   - `d:\projects\aar\aar_individual\AAR_INDIVIDUAL_FULL_2.0-reviewed.md`
   - Target runtime compatibility: **Python 3.7.9 + PySpark 2.4.8 (Spark 2.4 SQL)**.
3. **Production Physical Source Tables & Column Definitions:**
   - `d:\projects\aar\aar_entities\AAR_ENTITIES_MAPPING.md`
   - Section 4 of `AAR_ENTITIES_CLEAN_SLATE_GUIDE.md` (production Hive tables only via `getObjectName("L","<table>","BDC_Hive.<schema>","D","HIVE")`; materialized Experian tables `si943006`–`si943010`; shared `my_eprd_tb_stg.s943015_aar_ref_writeup`; automated 5-table eSTR CTE from `si557005_workflow_instance_mgr` + `si557001_crr_risk_rating_approval`).
4. **Business Rule Logic:**
   - Newly supplied corrected code in `d:\projects\aar\aar_entities\development\original\`, structured onto the metric-mart + `WRTUP_REF` architecture from `d:\projects\aar\aar_entities\production\` (curated Dataiku codebase) and hardened with CTE/production patterns from `d:\projects\aar\aar_entities\development\cte\`.
   - Zero `_SAMPLE`, `_uat`, `_copy`, or hardcoded test partition dates allowed anywhere in `aar_entities_pyspark`.

---

## 3. Pre-Build Confirmation Gate (Verify Before Generating Code)

Before writing any code, check whether the user has finalized these 3 items (ask concisely if not yet specified):

1. **Tables outside the 24 `NEW` table list in `AAR_Entities_Table_List_18122026.csv`:**
   - Confirm whether `AAR_CUST_REVIEW_SUMMARY` and `ENT_MO_ACCT_ACTV_SUM` are built as packages in `aar_entities_pyspark` (writing to existing/shared tables or `my_eprd_tb_fcc_cdd`), and confirm `ENT_MO_ACCT_ACTV_SUM` grain if kept.
   - *(Already confirmed: `EXPERIAN_INFO` has no new target table and is inlined as a CTE inside `PKG_ENT_CUST_PRFL_DLY_SNAP` reading `my_eprd_tb_si.si943006`–`si943010` directly; `WRTUP_REF` is shared with Individual via `my_eprd_tb_stg.s943015_aar_ref_writeup`.)*
2. **Unique key on `ENT_CUST_PRFL_DLY_SNAP` (`ucif + workflow_id`):**
   - Confirm whether to add a dedicated composite key column (e.g., `cust_wrkf_key = CONCAT_WS('_', CAST(ucif AS STRING), TRIM(wrkf_id))`) across downstream tables or join on `(ucif, wrkf_id)` directly.
3. **Shared `my_eprd_tb_stg.s943015_aar_ref_writeup` (`WRTUP_REF`) discriminator:**
   - Confirm the column/filter that separates Entity write-up rows from Individual write-up rows in `s943015_aar_ref_writeup` (since both pipelines share identical `trigr_col` names).

---

## 4. Phased Build Plan

### Phase 1 — Inspect Updated `development\original\` Code & Reconcile Logic
1. Read `AAR_ENTITIES_CLEAN_SLATE_GUIDE.md`, `AAR_Entities_Table_List_18122026.csv`, `AAR_ENTITIES_MAPPING.md`, and `UAT_listings.csv`.
2. Read the newly updated code in `d:\projects\aar\aar_entities\development\original\` and cross-check business rules (WL1–WL4, BR1–BR10, OOS FD/Loans/Cards, Consolidation, Write-ups) against curated `production\recipes\` and `development\cte\`.
3. If any business-rule ambiguities exist between the updated `development\original\` code and `production\`/`development\cte\`, list them concisely and obtain user sign-off before coding Phase 2.

### Phase 2 — Generate Clean-Slate `aar_entities_pyspark\`
Delete any stale packages in `d:\projects\aar\aar_entities\aar_entities_pyspark\` and generate every package fresh following the exact 4-file `aar_individual_pyspark\` template:
- `PKG_<TABLE>/pyspark/PKG_<TABLE>.py`
- `PKG_<TABLE>/pyspark/PKG_<TABLE>.json` (`Begin_Mapping_Command` + `Load_<TABLE>`)
- `PKG_<TABLE>/query/PKG_<TABLE>_Begin_Mapping_Command.sql`
- `PKG_<TABLE>/query/PKG_<TABLE>_Load_<TABLE>.sql`

#### Mandatory Build Specifications
- **Target Schema & Partitioning:** All generated tables target `BDC_Hive.my_eprd_tb_fcc_cdd` using `INSERT OVERWRITE TABLE getObjectName(...) PARTITION (year, month, day)` with standard `PROCESS_RELATED_COLUMNS` (`start_ts`, `end_ts`, `start_date`, `end_date`, `record_deleted_flag`, `ctl_id`, `process_name`, `process_id`, `update_process_name`, `update_process_id`, `year`, `month`, `day`), except presentation tables matching Individual's layout (`AAR_ENT_CUST_PRFL`, `AAR_CUST_REVIEW_SUMMARY`).
- **Standard Variables:** Declare every referenced variable in each `.py` `variables` list (`REDW_3B.*`, `FCC_DM.*`, `FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD` where used, and `SESS_NO`), escaping literal regex braces as `{{n}}` for Python `.format()`.
- **Key & Partition Discipline:**
  - Standardize `gcif` (`LPAD(CAST(... AS STRING), 9, '0')`) and `ucif` (`LPAD(CAST(... AS STRING), 16, '0')`) on joins.
  - Enforce `me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')` when deduplicating monthly snapshots (`cust_mo_snap`, `acct_mo_snap`, `prod_mo_snap`, `cdd_mo_acct_bal`, `cdd_mo_acct_lmt`).
  - Double-escape regex metacharacters (`\\b`, `\\(DEBIT\\)`) for Spark SQL string literals, and guard dynamic regex lists with `NULLIF(..., '')`.
  - Use `SORT_ARRAY(COLLECT_LIST(NAMED_STRUCT(...)))` + `TRANSFORM(...)` for all top-10 parallel arrays.
  - Use Spark 2.4.8 compatible SQL functions only.
- **Confirmed Table & Design Requirements:**
  1. **`ENT_CUST_PRFL_DLY_SNAP`:** Implement unique joining key (`ucif` + `workflow_id`); filter `si943002_cddc_aar_case_gcif` on `UPPER(TRIM(v_party_class)) = 'O'`; **inline `experian_info` as a CTE** reading directly from `my_eprd_tb_si.si943006`–`si943010` (no standalone `EXPERIAN_INFO` package) and consolidate with REDW party attributes.
  2. **`ENT_CUST_ACCT_REL_DLY_SNAP`:** Compute `anl_adb` from `cdd_mo_acct_bal` (`record_deleted_flag = '0'`) scoped to each customer's `(txn_strt_dt, txn_end_dt)`; preserve zero-balance Term Deposit customers (`acct_incl_ind = 0`).
  3. **`ENT_ACCT_REV_REF`:** 12-month review spine (`SEQUENCE(..., INTERVAL 1 MONTH)`) for active CASA accounts.
  4. **`ENT_DV_TXN_DTL` (24-Month Scope):** Build with **24 months** of CASA (`si100001_cbs_medtl` + `si106006_svg_safjrn`) transactions tagged with `period_label` (`'p12m'` / `'c12m'`), all precomputed rule/exclusion indicator flags, and `reversal_cd` as `INT`.
     - **Downstream 12-month tables** (`ENT_DLY_ACCT_TXN_SUM`, `ENT_DLY_CUST_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_YR_REV_ACCT_CNTPTY_TXN_SUM`, `ENT_ACCT_RISK_PRFL` WL3 count, `ENT_MO_ACCT_ACTV_SUM`) **must filter `period_label = 'c12m'`** (current 12 months only).
     - **`ENT_MO_DOM_TXN_SUM` (24-month domestic summary)** reads directly from 24-month **`ENT_DV_TXN_DTL`** and anti-joins `ENT_REMT_TXN_DTL` on `(acct_num, txn_ref)`, eliminating duplicate raw scans of `cbs_medtl` and `svg_safjrn` (PK includes `rview_mo`).
  5. **`ENT_DLY_ACCT_TXN_SUM` & `ENT_DLY_CUST_TXN_SUM`:** Join `ENT_CUST_PRFL_DLY_SNAP` in `ENT_DLY_ACCT_TXN_SUM` for BR6/BR10 industry/org-size thresholds; aggregate `ENT_DLY_CUST_TXN_SUM` cross-channel (no `GROUP BY chnl`) for customer-level BR3.
  6. **Monthly & Yearly Metrics:** `ENT_MO_REV_ACCT_MTRC`, `ENT_YR_REV_ACCT_MTRC`, `ENT_YR_REV_CUST_MTRC`.
  7. **Remittance & Domestic Consistency (WL4):**
     - `ENT_REMT_TXN_DTL` (`txn_ref` + `txn_dt` in PK; 24-month window; 7-stage country resolution against `si943014_ref_fcc_country_list`).
     - `ENT_REMT_CTRY_CNSTY` (single-pass inline `SIZE(ARRAY_EXCEPT(...)) = 0` without self-join fan-out).
     - `ENT_REMT_CTRY_DIST_CNSTY` (per-country YoY `< 25%` distribution + `'no_match'` check + **inlined 5-table automated eSTR CTE**).
     - `ENT_MO_DOM_CNSTY` (12m `c12m` zero-filled spine + `PERCENTILE_APPROX` Q1/Q3/IQR checking both CR & DR outliers).
     - `ENT_YR_DOM_CNSTY` (24m YoY variance `< 10%`; `0/0` passes `1`, `0-prior + positive-current` fails `0`).
  8. **Automated 5-Table eSTR CTE (Option B — Inlined in `ENT_REMT_CTRY_DIST_CNSTY` & `ENT_ACCT_RISK_PRFL`):**
     - Source tables (all filtered on daily `year/month/day`): `sg_eprd_tb_si.si553014_trt_party_global`, `sg_eprd_tb_si.si553016_trt_party_local`, `sg_eprd_tb_si.si553001_trt_cross_reference`, `my_eprd_tb_si.si557005_workflow_instance_mgr`, `my_eprd_tb_si.si557001_crr_risk_rating_approval`.
     - Keep `wim.v_extn_column_1 NOT LIKE 'CSC'`, `wim.v_status = 'COMPLETED'`, `COALESCE(crra.f_estr_download, 'NA')`, and parameterized lookback window `FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD`.
  9. **Counterparty Tables (Finalized Names):**
     - `ENT_YR_REV_ACCT_CNTPTY_TXN_SUM` (symmetric cleaned name matching against latest `cust_mo_snap`, collapsed MULE/MLEX watchlist).
     - `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`.
     - `ENT_YR_REV_ACCT_CNTPTY_CR_RNK` (top 10 per `(ucif, acct_num)`).
     - `ENT_YR_REV_CUST_CNTPTY_CR_RNK` (top 10 per `ucif`).
  10. **Non-CASA OOS:** `ENT_MO_SUSPC_CC_ASES` (Credit & Charge cards via `si640006_d_cpdcrd` + `si640012_d_cpdstmt`) and `ENT_MO_SUSPC_LN_HP_ASES` (Loans/HP/Mortgage/Floor Stocking via `cdd_mo_acct_bal` + `cdd_mo_acct_lmt`, `DECIMAL(18,6)` ratio with `NULLIF` guard).
  11. **Risk Profiles:** `ENT_ACCT_RISK_PRFL` (all BR1–BR10, WL1–WL4, OOS flags + inlined 5-table eSTR gate; `DECIMAL(18,6)` loan ratio) and `ENT_CUST_RISK_PRFL` (customer rollup, BR4, customer-level BR2/BR3/BR7, `n_casa_rf`, `n_non_casa_rf`, `final_casa_whitelist_ind` with `n_casa_accts > 0`).
  12. **Presentation Outputs:**
      - `AAR_ENT_CUST_PRFL` (12-column Trinity customer profile; `Historical` retention).
      - `AAR_CUST_REVIEW_SUMMARY` (single-SQL CTE over shared `my_eprd_tb_stg.s943015_aar_ref_writeup` with confirmed discriminator filter, `UPPER(TRIM(param_nm))`, symbolic + numeric `dec_place` formatting, literal `REPLACE`, deterministic `SORT_ARRAY`, `n_casa_rf >= 1` / `n_non_casa_rf >= 1`).
      - `ENT_MO_ACCT_ACTV_SUM` (`rview_mo` + `cat = 'acct_summ'` in PK; filtered to `period_label = 'c12m'`, `monetary_txn_ind = 1`, `reversal_ind = 0`).

### Phase 3 — Static Validation Suite
Run an automated script across all generated packages in `aar_entities_pyspark\` verifying:
1. 4 files per package; valid JSON with standard `Begin_Mapping_Command` / `Load_<TABLE>` keys.
2. Balanced parentheses and braces across all SQL files.
3. 100% of `{VAR}` placeholders declared in each package's `.py` `variables` list.
4. Zero `_SAMPLE`, `_uat`, hardcoded dates, legacy manual eSTR table references, or unescaped `\b` regex patterns.
5. Acyclic DAG topological sort with 100% resolved internal & physical production table references.
6. Full Spark 2.4.8 SQL function compatibility.

### Phase 4 — Update Documentation & Regenerate ERD Diagrams
1. Update `d:\projects\aar\aar_entities\AAR_ENTITIES_MAPPING.md` to reflect finalized table names, columns, data types, PKs, 24-month `ENT_DV_TXN_DTL`, unique key (`ucif + workflow_id`), and automated 5-table eSTR lineage.
2. Regenerate `d:\projects\aar\aar_entities\ERD_Entities.md` matching `ERD_Individual.md` (Data Model Mermaid ERD + Source-to-Target Lineage Mermaid ERD + full SQL Join Reference table).
3. Render and visually verify both high-resolution PNG diagrams:
   - `d:\projects\aar\aar_entities\ERD_Entities_Data_Model.png`
   - `d:\projects\aar\aar_entities\ERD_Entities_Source_Lineage.png`

### Phase 5 — Synchronize Local PySpark 2.4.8 Test Harness (`local_test\`)
1. Update `local_test\run_local_pipeline.py` with the finalized package list, DAG order, PK definitions, and physical source list.
2. Update `local_test\test_params.json` with the `UAT_listings.csv` review window (`2025-08-01` → `2026-07-31`), confirmed run date (`VAR_HDFS_Business_Date_STD`), `FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD`, and `wrtup_ref_extra_where`.
3. Update `local_test\validate_and_diff.py` so Tier 1–4 validation and the 6-sheet `data\validation_report.xlsx` align with the finalized table/column names.
4. Run static verification (`--dry-run` / config cross-check) on `local_test\`.

### Phase 6 — Local 200-UCIF UAT Execution (Once Input Parquets Are Loaded)
1. Initialize folders (`python run_local_pipeline.py --init-folders`) and verify all input Parquets under `data\inputs\<schema>\<table>.parquet` (`--check-inputs`).
2. Execute the full DAG locally on Python 3.7.9 + PySpark 2.4.8 (`python run_local_pipeline.py`), writing interim tables to `data\interim\` and final tables to `data\final\`.
3. Run `python validate_and_diff.py` against Dataiku baseline exports in `data\dataiku_baseline\` and review `data\validation_report.xlsx` (zero Tier-1 failures; all rule/status deltas reconciled).

---

## 5. Deliverables Checklist (Definition of Done)

- [ ] Clean-slate `d:\projects\aar\aar_entities\aar_entities_pyspark\` (all packages generated, 4 files each, 0 static validation errors, PySpark 2.4.8 compatible)
- [ ] Updated `d:\projects\aar\aar_entities\AAR_ENTITIES_MAPPING.md`
- [ ] Updated `d:\projects\aar\aar_entities\ERD_Entities.md` + regenerated `ERD_Entities_Data_Model.png` & `ERD_Entities_Source_Lineage.png`
- [ ] Updated `d:\projects\aar\aar_entities\local_test\` (`run_local_pipeline.py`, `validate_and_diff.py`, `test_params.json`, `requirements.txt`, `README.md`) aligned to `UAT_listings.csv` and finalized table names
- [ ] Concise build summary listing package count, physical source count, and any pre-UAT operational prerequisites
