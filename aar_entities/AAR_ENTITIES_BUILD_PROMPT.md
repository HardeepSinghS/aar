# AAR Entities — Clean-Slate PySpark Build Prompt & Execution Blueprint

> **How to use this file:** Start a fresh conversation and instruct the agent to read [AAR_ENTITIES_CLEAN_SLATE_GUIDE.md](AAR_ENTITIES_CLEAN_SLATE_GUIDE.md) and execute this blueprint. It specifies the **most correct hardened 20-package V3 production build** — reconciling `AAR_Entities_Mapping_V3.md`, `AAR_Entities_Dataiku_Codebase.md` (27 Dec 2026), and `AAR_Entities_dev_prod_diff.md` while preserving all verified PySpark/CTE correctness safeguards.

---

## 1. Objective

Build or rebuild the **`aar_entities_pyspark`** production codebase (20 active V3 packages / 80 files), supporting documentation, Entity-Relationship Diagrams (Markdown + PNGs), and **Python 3.7.9 / PySpark 2.4.8** local Parquet test harness from a clean slate using all supplied files cataloged in [AAR_ENTITIES_CLEAN_SLATE_GUIDE.md](AAR_ENTITIES_CLEAN_SLATE_GUIDE.md).

---

## 2. Source-of-Truth Precedence Rules

When building from the supplied files, apply this exact precedence hierarchy:

1. **Target Table Names, Scope & Retention (Highest Authority):**
   - `d:\projects\aar\aar_entities\AAR_Entities_Mapping_V3.md` (**20 active target tables + shared `WRTUP_REF` = 21**; WL4 Consistency 6 tables KIV)
   - `d:\projects\aar\aar_entities\AAR_Entities_Table_List_18122026.csv` (synced to V3)
   - Confirmed PK and naming rules in Section 5 of `AAR_ENTITIES_CLEAN_SLATE_GUIDE.md`.
2. **PySpark Architecture, Packaging & Coding Standard:**
   - `d:\projects\aar\aar_individual\aar_individual_pyspark\` (22 production packages)
   - `d:\projects\aar\aar_individual\AAR_INDIVIDUAL_FULL_2.0-reviewed.md`
   - Target runtime compatibility: **Python 3.7.9 + PySpark 2.4.8 (Spark 2.4 SQL)**.
3. **Production Physical Source Tables & Column Definitions:**
   - `d:\projects\aar\aar_entities\AAR_Entities_Mapping_V3.md`
   - Section 4 of `AAR_ENTITIES_CLEAN_SLATE_GUIDE.md` (production Hive tables only via `getObjectName("L","<table>","BDC_Hive.<schema>","D","HIVE")`; **28 active physical sources** including materialized Experian tables `si943006`–`si943010` and shared `my_eprd_tb_stg.s943015_aar_ref_writeup`; +5 KIV WL4 sources if Consistency is re-enabled).
4. **Business Rule Logic (Most Correct Hardened V3 Standard):**
   - Base production metric-mart & write-up structure from `d:\projects\aar\aar_entities\AAR_Entities_Dataiku_Codebase.md` (27 Dec 2026 export; 81 recipes / 25 zones), audited in `d:\projects\aar\aar_entities\AAR_Entities_dev_prod_diff.md`, **tempered by all verified correctness safeguards** from `d:\projects\aar\aar_entities\development\cte\` and the hardened PySpark codebase (never regress to Dataiku bugs such as missing `me_dt <= bus_dt` dedup, integer division / zero-denominator crashes, `OTHER PRODUCTS` mapped to `'Suspicious'`, `anl_adb` over un-windowed history, missing `n_casa_accts > 0` whitelist guard, cross-channel BR3 omission, or hardcoded test dates/table typos).
   - Zero `_SAMPLE`, `_uat`, `_copy`, or hardcoded test partition dates allowed anywhere in `aar_entities_pyspark`.

---

## 3. Pre-Build Confirmation Gate (Verify Before Generating Code)

Before writing any code, check whether the user has finalized these 3 items (ask concisely if not yet specified):

1. **Write-isolation for shared `EXISTING` V3 presentation tables (`AAR_CUST_REVIEW_SUMMARY` and `AAR_ACCT_ACTV_MO_SNAP`):**
   - Mapping V3 confirms Entities writes to `AAR_CUST_REVIEW_SUMMARY` (Trinity) and `AAR_ACCT_ACTV_MO_SNAP` (PowerBI Dashboard, replacing `ENT_MO_ACCT_ACTV_SUM`). Confirm write-isolation strategy vs Individual `INSERT OVERWRITE` on `(year, month, day)`.
   - *(Already confirmed: `EXPERIAN_INFO` has no new target table and is inlined as a CTE inside `PKG_ENT_CUST_PRFL_DLY_SNAP`; `WRTUP_REF` is shared via `my_eprd_tb_stg.s943015_aar_ref_writeup`; WL4 Consistency 6 tables are KIV in V3.)*
2. **Unique key on `ENT_CUST_PRFL_DLY_SNAP` (`ucif + workflow_id`):**
   - Confirm whether to add a dedicated composite key column (e.g., `cust_wrkf_key = CONCAT_WS('_', CAST(ucif AS STRING), TRIM(wrkf_id))`) across downstream tables or join on `(ucif, wrkf_id)` directly.
3. **Shared `my_eprd_tb_stg.s943015_aar_ref_writeup` (`WRTUP_REF`) discriminator:**
   - Confirm the column/filter that separates Entity write-up rows from Individual write-up rows in `s943015_aar_ref_writeup` (since both pipelines share identical `trigr_col` names).

---

## 4. Phased Build Plan

### Phase 1 — Inspect Supplied Sources & Reconcile Logic
1. Read `AAR_ENTITIES_CLEAN_SLATE_GUIDE.md`, `AAR_Entities_Mapping_V3.md`, `AAR_Entities_dev_prod_diff.md`, `AAR_Entities_Table_List_18122026.csv`, and `UAT_listings.csv`.
2. Cross-check business rules (WL1–WL3, BR1–BR10, OOS FD/Loans/Cards, Consolidation, Write-ups; WL4 Consistency is KIV in V3) across `AAR_Entities_Dataiku_Codebase.md` (27 Dec 2026), `development\original\`, and `development\cte\`.
3. Confirm the 3 Pre-Build Gate items (Section 3) before generating code.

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
- **Confirmed Table & Design Requirements (Hardened V3 Production Build):**
  1. **`ENT_CUST_PRFL_DLY_SNAP`:** Implement unique joining key (`ucif` + `workflow_id`); filter `si943002_cddc_aar_case_gcif` on `UPPER(TRIM(v_party_class)) = 'O'`; **inline `experian_info` as a CTE** reading directly from `my_eprd_tb_si.si943006`–`si943010` (no standalone `EXPERIAN_INFO` package), wrap `officer_nric` and `shareholder_nric` with `NULLIF(TRIM(...), '')` before `COALESCE(..., old_ic)`, and consolidate with REDW party attributes.
  2. **`ENT_CUST_ACCT_REL_DLY_SNAP`:** Compute `anl_adb` from `cdd_mo_acct_bal` (`record_deleted_flag = '0'`) scoped to each customer's `(txn_strt_dt, txn_end_dt)`; preserve zero-balance Term Deposit customers (`acct_incl_ind = 0`).
  3. **`ENT_ACCT_REV_REF`:** 12-month review spine (`SEQUENCE(..., INTERVAL 1 MONTH)`) for active CASA accounts.
  4. **`ENT_DV_TXN_DTL` (Confirmed 12-Month Scope):** Extract CA (`si100001_cbs_medtl`) and SA (`si106006_svg_safjrn`) transactions strictly for the **12-month** review window (`txn_strt_dt` .. `txn_end_dt`) — WL4 Consistency (6 tables) and 24-month lookback are confirmed excluded/KIV.
  5. **`ENT_DLY_ACCT_TXN_SUM` & `ENT_DLY_CUST_TXN_SUM`:** Join `ENT_CUST_PRFL_DLY_SNAP` in `ENT_DLY_ACCT_TXN_SUM` for BR6/BR10 industry/org-size thresholds; aggregate `ENT_DLY_CUST_TXN_SUM` cross-channel (no `GROUP BY chnl`) for customer-level BR3.
  6. **Monthly & Yearly Metrics:** `ENT_MO_REV_ACCT_MTRC`, `ENT_YR_REV_ACCT_MTRC`, `ENT_YR_REV_CUST_MTRC`.
  7. **Consistency / WL4 & eSTR (KIV in Mapping V3):** The 6 Consistency tables (`ENT_REMT_TXN_DTL`, `ENT_REMT_CTRY_CNSTY`, `ENT_REMT_CTRY_DIST_CNSTY`, `ENT_MO_DOM_TXN_SUM`, `ENT_MO_DOM_CNSTY`, `ENT_YR_DOM_CNSTY`) and `fl_whitelst_4_cnsty*` columns are deferred in V3. If re-enabled later, restore them with the Option B inlined 5-table automated eSTR CTE (`si553014`, `si553016`, `si553001`, `si557005`, `si557001`, parameterized by `FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD`).
  8. **Counterparty Tables (Finalized V3 Names):**
     - `ENT_YR_REV_ACCT_CNTPTY_TXN_SUM` (symmetric cleaned name matching against latest `cust_mo_snap`, collapsed MULE/MLEX watchlist).
     - `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`.
     - `ENT_YR_REV_ACCT_CNTPTY_CR_RNK` (top 10 per `(ucif, acct_num)`).
     - `ENT_YR_REV_CUST_CNTPTY_CR_RNK` (top 10 per `ucif`).
  9. **Non-CASA OOS:** `ENT_MO_SUSPC_CC_ASES` (Credit & Charge cards via `si640006_d_cpdcrd` + `si640012_d_cpdstmt`) and `ENT_MO_SUSPC_LN_HP_ASES` (Loans/HP/Mortgage/Floor Stocking via `cdd_mo_acct_bal` + `cdd_mo_acct_lmt`, `DECIMAL(18,6)` ratio with `NULLIF` guard).
  10. **Risk Profiles:** `ENT_ACCT_RISK_PRFL` (all BR1–BR10, WL1–WL3, OOS flags; no WL4 columns; `DECIMAL(18,6)` loan ratio) and `ENT_CUST_RISK_PRFL` (customer rollup, BR4, customer-level BR2/BR3/BR7, `n_casa_rf`, `n_non_casa_rf`, `final_casa_whitelist_ind` with `n_casa_accts > 0`).
  11. **Presentation Outputs (V3 Tables 18–20):**
      - `AAR_ENT_CUST_PRFL` (12-column PowerBI customer profile; `NEW`, `Historical` retention; `annual_sales_turnover`, `paidup_capital`, and `tot_yrly_cr_amt` typed as `DECIMAL(18,6)`).
      - `AAR_CUST_REVIEW_SUMMARY` (9-column Trinity summary; `EXISTING` shared table, `Historical` retention; single-SQL CTE over shared `my_eprd_tb_stg.s943015_aar_ref_writeup` with `[NON CASA - NORMAL]` casing, `FORMAT_NUMBER(..., 2)` in `cust_info`, `OTHER PRODUCTS` → `'Non-Suspicious'` fix, `ELSE CONCAT(prod_hldng, ': Not applicable')`, OOS customer-level flags routed to `[NON CASA - REQUIRE FURTHER REVIEW]`, and `STACK(30, ...)` without WL4).
      - `AAR_ACCT_ACTV_MO_SNAP` (`EXISTING` shared PowerBI activity table replacing `ENT_MO_ACCT_ACTV_SUM`; `Historical` retention; full 5-branch `UNION ALL`: `'debit'` & `'credit'` by `cntpty`, `'withdrawal'` & `'deposit'` by `txn_cat`, and `'acct_summ'` strictly 1 row per `(acct_num, rview_mo)` with `cntpty/desc/tot_amt/tot_cnt = NULL`; filtered to `monetary_txn_ind = 1 AND reversal_ind = 0`; local-test unique key `(cal_dt, gcif, ucif, acct_num, rview_mo, cat, cntpty, desc)`).

### Phase 3 — Static Validation Suite
Run an automated script across all generated packages in `aar_entities_pyspark\` verifying:
1. 4 files per package; valid JSON with standard `Begin_Mapping_Command` / `Load_<TABLE>` keys.
2. Balanced parentheses and braces across all SQL files.
3. 100% of `{VAR}` placeholders declared in each package's `.py` `variables` list.
4. Zero `_SAMPLE`, `_uat`, hardcoded dates, legacy manual eSTR table references, or unescaped `\b` regex patterns.
5. Acyclic DAG topological sort with 100% resolved internal & physical production table references.
6. Full Spark 2.4.8 SQL function compatibility.

### Phase 4 — Update Documentation & Regenerate ERD Diagrams
1. Keep `d:\projects\aar\aar_entities\AAR_Entities_Mapping_V3.md` synchronized with any finalized column/PK changes (20 active target tables + shared `WRTUP_REF`).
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

- [ ] Clean-slate `d:\projects\aar\aar_entities\aar_entities_pyspark\` (all 20 V3 packages generated, 4 files each, 0 static validation errors, PySpark 2.4.8 compatible)
- [ ] Updated `d:\projects\aar\aar_entities\AAR_Entities_Mapping_V3.md` & `AAR_Entities_Table_List_18122026.csv`
- [ ] Updated `d:\projects\aar\aar_entities\ERD_Entities.md` + regenerated `ERD_Entities_Data_Model.png` & `ERD_Entities_Source_Lineage.png`
- [ ] Updated `d:\projects\aar\aar_entities\local_test\` (`run_local_pipeline.py`, `validate_and_diff.py`, `test_params.json`, `requirements.txt`, `README.md`) aligned to `UAT_listings.csv` and finalized table names
- [ ] Concise build summary listing package count, physical source count, and any pre-UAT operational prerequisites
