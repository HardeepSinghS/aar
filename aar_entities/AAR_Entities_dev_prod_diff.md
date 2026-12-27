# AAR Entities — Detailed Production (`2026-12-27`) vs Development Codebase Difference Analysis

**Compiled:** 27 Dec 2026
**Codebases Analyzed:**
1. **Production (Dataiku Export):** `aar_entities/production/AAR_Entities_Dataiku_Codebase_2026-12-27.md` (81 recipes across 25 Dataiku zones; cited as `Prod L...`)
2. **Development — Original (Dataiku Export):** `aar_entities/development/original/` (97 files across 21 numbered folders `01_`–`21_`; cited as `Dev-Orig <file> L...`)
3. **Development — CTE Rewrite:** `aar_entities/development/cte/` (23 consolidated Hive/Spark SQL scripts across `base_data/`, `whitelist/`, `business_rules_and_comments/` + `aar_entities_prod_params.json`; cited as `Dev-CTE <file> L...`)

---

## Table of Contents

1. [Executive Summary & Headline Scorecard](#1-executive-summary--headline-scorecard)
2. [Architecture, Flow Zones & Recipe Inventory](#2-architecture-flow-zones--recipe-inventory)
3. [Source Tables, Schemas, Parameterization & UAT/Manual Leaks](#3-source-tables-schemas-parameterization--uatmanual-leaks)
4. [Experian & eSTR Integration Differences](#4-experian--estr-integration-differences)
5. [Base Tables (`CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_ACCT_REV_REF`)](#5-base-tables-cust_prfl_dly_snap-cust_acct_rel_dly_snap-ent_acct_rev_ref)
6. [CASA Transactions, SDM/Test Recipes & Metric Hubs](#6-casa-transactions-sdmtest-recipes--metric-hubs)
7. [Whitelists (WL1–WL4), Domestic Consistency & Remittance Pipeline](#7-whitelists-wl1wl4-domestic-consistency--remittance-pipeline)
8. [Counterparty Pipeline & Business Rules (BR1–BR10)](#8-counterparty-pipeline--business-rules-br1br10)
9. [Non-CASA Assessments (FD, Loans/HP, Credit & Charge Cards)](#9-non-casa-assessments-fd-loanshp-credit--charge-cards)
10. [Writeup Engine, Comments & Final Outputs (`AneValXv` Export)](#10-writeup-engine-comments--final-outputs-anevalxv-export)
11. [Master Defect & Remediation Register (P0 / P1 / P2)](#11-master-defect--remediation-register-p0--p1--p2)
12. [Mapping V3 (`AAR_Entities_Mapping_V3.md`) Alignment & Spec Errata](#12-mapping-v3-aar_entities_mapping_v3md-alignment--spec-errata)

---

## 1. Executive Summary & Headline Scorecard

The `2026-12-27` Dataiku production codebase represents a major architectural pivot away from `development/original/` (95 fragmented per-rule SQL recipes with hardcoded prose) toward the **AAR Individual 2.0 star-schema architecture**: shared transaction/metric hubs (`ENT_DV_TXN_DTL` → `DLY`/`MO`/`YR` rollups), unified account/customer risk profiles (`ENT_ACCT_RISK_PRFL`, `ENT_CUST_RISK_PRFL`), a metadata-driven `WRTUP_REF` template engine, three UI-aligned final output tables (`AAR_CUST_REVIEW_SUMMARY`, `AAR_ENT_CUST_PROFILE`, `ENT_MO_ACCT_ACTV_SUM`), and a `.dat` SFTP export recipe (`compute_AneValXv.py`).

However, line-by-line inspection reveals that **the `2026-12-27` export is NOT production-ready as-is**:

| Scorecard Area | Prod (`2026-12-27`) | Dev Original (`development/original`) | Dev CTE (`development/cte`) |
|---|---|---|---|
| **Total Code Artifacts** | **81 recipes** across 25 zones (42 active/wired, **39 KIV/test/dead/unassigned**) | **97 files** across 21 folders (95 SQL, 1 Py, 1 JSON) | **23 SQL scripts** + 1 JSON across 3 folders |
| **Hard Compile / Runtime Blockers** | **4 P0 compile/wiring blockers** (`ENT_MO_REV_ACCT_MTRC`, `ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`, `CUST_ACCT_REL_DLY_SNAP` table mismatch, commented eSTR/p12m columns breaking KIV) | Multiple dead files, `09` 3× CA duplication, `84` broken Loan/CC RFs, `89` dropped BR4 status | Hive portability issues (single-backslash `\b`/`\s` regexes, `ARRAY_EXCEPT`, `tran_cd` vs `txn_code`, leading-zero CA `STRING` cast) |
| **Silent Data / Rule Accuracy Bugs** | **15+ P0/P1 silent bugs** (BR7 acct debit COUNT vs AMT, BR7 cust missing `SNGL_CP_IND`, BR3 cust missing `LEGAL_STRC` & omitted from `n_casa_rf`, BR5 missing Trade Finance/Export/Import exclusions, `ENT_DLY_CUST_TXN_SUM` `posexplode` fanout, `ENT_DV_TXN_DTL_CA/SA` partition Cartesian join, `CNTPTY_CR_RNK` `PARTITION BY ucif`, WL1/WL2/BR1/7/8/9 NULL leaks) | `33`/`34` dropped C/D leg, `30` 3-valued NULL bug, `84` dead CC & Loan RFs, `89` dropped BR4 status | Missing `prd_lbl='current_12_months'` in IQR outlier check, `p12m=0` YoY coalesced to `0.0 < 10` |
| **UAT / Manual Data Leaks in Core** | **Heavy:** `LIVETEST_ENTITY_TEMPLATE_21092026`, Teradata `*_hive_uat` (`me_dt='2026-09-30'`), invalid `'2026-09-31'`, manual `CDDC_*_20261028`, manual `eSTR_tagging`, `country_list`, `WRTUP_REF` | All manual/UAT uploads (`*_20261012_hive`, `estr` hardcoded `2026-05-13`) | **Cleanest:** Standardized on `my_eprd_tb_si`, `sg_eprd_tb_si`, `my_eprd_td_hdp_transit` (8 clean parameters) |
| **WL4 / Consistency Status** | **KIV / Unwired** (`Consistency Zone - KIV` has 5 active SQL bugs; `FL_WHITELST_4_CNSTY` commented out) | **Active** (as WL3, 11 files) | **Active** (as WL3, 1 unified CTE file) |
| **Writeup / Final Output Layer** | **Most mature architecture** (`WRTUP_REF_COPY` 4-stage engine + 3 final tables + `AneValXv` export), but has ordering/casing/`param_nm` bugs | Hardcoded prose, single wide output table (`90`) | Hardcoded prose, single wide output table (`14`) |

---

## 2. Architecture, Flow Zones & Recipe Inventory

### 2.1 Production 81-Recipe Categorization (`Prod L224–338`)

Nearly half (**39 of 81 recipes — 48%**) of the `2026-12-27` Dataiku project consists of KIV, test, sandbox, deprecated, or unassigned recipes:

1. **Active Core Pipeline (25 recipes):**
   - Base: `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_ACCT_REV_REF`
   - TXN Hub (`TXN Zone`): `ENT_DLY_ACCT_TXN_SUM`, `ENT_DLY_CUST_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_YR_REV_ACCT_MTRC`, `ENT_YR_REV_CUST_MTRC`
   - Counterparty (`CNTPTY TXN`): `ENT_YR_REV_CNTPTY_TXN_SUM`, `ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`, `ENT_YR_REV_CNTPTY_CR_RNK`, `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`
   - Non-CASA: `ENT_MO_SUSPC_CARD_ASES`, `ENT_MO_SUSPC_LN_HP_ASES`
   - Risk Profiles: `ENT_ACCT_RISK_PRFL`, `ENT_CUST_RISK_PRFL` *(zone typo: `END_CUST_RISK_PRFL` in `zones/Ureh1P9.json`, `Prod L246`)*
   - Final Output & Export (`FINAL_OUTPUT` + `Output folder`): `ENT_GENERATED_RULE`, `ENT_RULE_PIECE`, `ENT_ACCT_COMMENT`, `CUST_TAGLEVEL_COMMENT`, `AAR_CUST_REVIEW_SUMMARY`, `ENT_MO_ACCT_ACTV_SUM`, `AAR_ENT_CUST_PROFILE`, `compute_AneValXv.py`
   - REDW Copy: `compute_mo_acct_bal_hive` *(still consumed by `CUST_ACCT_REL_DLY_SNAP:3584`)*

2. **Active Manual & UAT Staging Still Wired into Core (14 recipes):**
   - `EXPERIAN_INFO` (8 recipes): `compute_experian_info` + 7 `compute_CDDC_*` syncs from `*_20261028` *(note: `CDDC_BRANCH_BUSINESS` and `CDDC_OWNER_BUSINESS` are synced and listed as inputs but never queried)*
   - `Source Table - Manual` (2 active): `compute_gcif_listing`, `compute_WRTUP_REF_COPY`
   - `SOURCE TABLES TMP - UAT` (3 active): `compute_cust_mo_snap_hive_uat`, `compute_acct_mo_snap_hive_uat`, `compute_prod_mo_snap_hive_uat`
   - `ESTR MANUAL TMP` (2 recipes, partially wired into KIV): `compute_eSTR_tagging_copy`, `compute_historical_estr_custlvl` *(note: `workflow_instance_mgr` and `crr_risk_rating_approval` sit as orphan datasets in this zone)*

3. **Critical Lineage Twist — `Delete Later` Zone Still Serving Production (3 live + 11 dead):**
   - `zones/SOUYekS.json` (`Delete Later`, `Prod L245`) contains `compute_ENT_DV_TXN_DTL`, `compute_ENT_DV_TXN_DTL_CA`, and `compute_ENT_DV_TXN_DTL_SA`. **Every downstream TXN consumer** (`ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_MO_ACCT_ACTV_SUM`, `ENT_MO_DOM_TXN_SUM`, `ENT_YR_REV_CNTPTY_TXN_SUM`) still reads legacy `ENT_DV_TXN_DTL` from `Delete Later`!
   - Meanwhile, the intended unified replacement `compute_ENT_DV_TXN_DTL_NEW` in zone `ENT_DV_TXN_DTL` (`zones/xgaIzr5.json`, `Prod L249`) has **zero downstream consumers**.
   - The remaining 11 recipes in `Delete Later` are genuinely obsolete (old `ENT_MO_DOMESTIC_*` / `ENT_YR_DOMESTIC_*` tables + `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP_SAMPLE`).

4. **KIV, Test, Sandbox & Unassigned Recipes (28 additional recipes):**
   - `Consistency Zone - KIV` (6): `ENT_REMT_TXN_DTL`, `ENT_REMT_CTRY_CNSTY`, `ENT_REMT_CTRY_DIST_CNSTY`, `ENT_MO_DOM_TXN_SUM`, `ENT_MO_DOM_CNSTY`, `ENT_YR_DOM_CNSTY` + `compute_country_list_hive` (KIV-only)
   - `EXPERIAN_INFO_PROD` (1): `compute_EXPERIAN_INFO_PROD_TEST` *(unwired!)*
   - `SDM Zone` (9): `compute_CA`, `CA2`, `CA_3`, `CA_12`, `chech`, `SA1_Test`, `SA2_Test`, `SA3_Test`, `MISSING_CA_TXN` *(contains 124 hardcoded account numbers, `Prod L11738–11861`)*
   - `SM -TEST` (1): `compute_DV_TXN_DTL_CA_MOD`
   - `TEST` (1): `compute_BUSINESS_DATE_CONTROL_HIVE2` *(wired as JSON input to `CUST_PRFL_DLY_SNAP`, unused in SQL)*
   - Unused UAT/REDW/Manual helpers (5): `compute_review_acct_uat`, `compute_review_acct_uat_teradata`, `compute_annual_adb_uat`, `compute_mo_acct_lmt_hive`, `compute_Sensitive_Keywords_hive`
   - Unassigned dead recipes (2): `compute_acct_mo_snap_hive` *(syntax error `START_TS START_DATE` missing comma at `Prod L670`)* and `compute_cust_prfl_dly_snap_mod` *(incomplete SQL with blank `WHERE`/`GROUP BY` at `Prod L4033–4053`)*

---

## 3. Source Tables, Schemas, Parameterization & UAT/Manual Leaks

### 3.1 Source Table Comparison

| Logical Source | Prod (`2026-12-27`) — Actual Active Table | Prod Status / Leak | Dev Original | Dev CTE (`development/cte/`) |
|---|---|---|---|---|
| **Review Case List** | `dataiku_db.aar_entities_gcif_listing` (`Prod L3794`) ← `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026` | **MANUAL LIVETEST LEAK** (`si943002` unused; `-- SM: Replace with aar_case_gcif later`) | `experian_summary_cleaned` (`03_ L124`) | `my_eprd_tb_si.si943002_cddc_aar_case_gcif` (`v_party_class='O'`) |
| **Business Date** | Param `'${pipeline_run_dt}'` (`Prod L3738`) | `BUSINESS_DATE_CONTROL_HIVE` unused in SQL | N/A | `my_eprd_hdp_tb_utl.business_date_control` (`01_ L34`) |
| **Customer Snapshot** | `aar_entities_cust_mo_snap_hive_uat` (`Prod L3840, L11181`) ← Teradata `CUST_MO_SNAP` `me_dt='2026-09-30'` | **UAT TERADATA LEAK** (`transit.cust_mo_snap` commented out) | `cust_mo_snap_hive` | `my_eprd_td_hdp_transit.cust_mo_snap` (`me_dt='${base_mo_table_refresh_dates}'`) |
| **Account Snapshot** | `aar_entities_acct_mo_snap_hive_uat` (`Prod L3560`) ← Teradata `ACCT_MO_SNAP` `me_dt='2026-09-30'` | **UAT TERADATA LEAK** + invalid `'2026-09-31' as me_dt` (`L3557`) | `acct_mo_snap_hive` | `my_eprd_td_hdp_transit.acct_mo_snap` |
| **Product Snapshot** | `aar_entities_prod_mo_snap_hive_uat` (`Prod L3573`) ← Teradata `PROD_MO_SNAP` `me_dt='2026-09-30'` | **UAT TERADATA LEAK** | `prod_mo_snap_hive` | `my_eprd_td_hdp_transit.prod_mo_snap` |
| **Monthly Balance** | **Split!** `CUST_ACCT_REL`: Teradata copy `mo_acct_bal_hive` (`L3584`); `ANL_ADB` & `LN_HP_ASES`: `my_eprd_vr_fcc_cdd.cdd_mo_acct_bal` (`L3600, L9827`) | **SPLIT SOURCE** + missing `record_deleted_flag=0` on both | `mo_acct_bal_hive` + Teradata `MO_ACCT_BAL` joined to `_copy_test` | `my_eprd_td_hdp_transit.mo_acct_bal` (`record_deleted_flag=0`) |
| **Account Limit** | `my_eprd_td_hdp_transit.mo_acct_lmt` (`Prod L9842`) | **NO PARTITION FILTER & NO `record_deleted_flag=0`** (`WHERE` commented out `L9843–9845`) | `mo_acct_lmt_hive` (`record_deleted_flag=0`) | `my_eprd_td_hdp_transit.mo_acct_lmt` (`record_deleted_flag=0`, `me_dt=...`) |
| **Experian (5 tables)** | Manual `dataiku_db.${projectKey}_cddc_*` (`*_20261028`, `Prod L11452–11505`) | **MANUAL SNAPSHOT LEAK** (`si943006–si943010` only in unwired `PROD_TEST`) | Manual `*_20261012_hive` | Inline CTEs on `my_eprd_tb_si.si943006`–`si943010` |
| **eSTR Tagging** | Manual `eSTR_tagging_copy` (`Prod L11689`) | **MANUAL LEAK** (and commented out in `CUST_PRFL_DLY_SNAP`) | Manual `estr_list_custlevel` (hardcoded `2026-05-13`) | `my_eprd_tb_si.si943015_estr_list_custlevel` (`'${estr_table_day_key}'`) |
| **Trinity MDM Party** | **Mixed:** `sg_eprd_tb_si` (`si553014`, `si553016` in profile) vs **`sg_eprd_vr_si` views** (`si553048`, `si553004`, `si553013`, `si553017`, and all 4 in `CNTPTY`) | Inconsistent `_tb_si` vs `_vr_si`; `si553001` missing from `CNTPTY` recipe JSON inputs | All `sg_eprd_vr_si.*` | Standardized `sg_eprd_tb_si.*` |
| **CASA / Cards / Remit** | CASA & Cards: `my_eprd_tb_si.*`; Remit (KIV): **`my_eprd_vr_si.*` views** + manual `country_list_hive` | Remit uses views + manual country CSV | All `my_eprd_vr_si.*` + manual CSVs | Standardized `my_eprd_tb_si.*` (`si943014` for country list) |
| **Ref Tables** | `si943013` (prod), `si943001` (prod), `si943004` (prod), `tran_ref_core` (`my_eprd_tb_utl`), **manual `WRTUP_REF_COPY`** | Manual `WRTUP_REF` upload | Manual CSVs (`industry_type`, `bank_initiated`, hardcoded keywords) | Prod `si943013`, `si943001` *(wrong col `txn_code`)*, `tran_ref_core`, hardcoded keywords |

### 3.2 Parameterization & Hardcoded Date Leaks
- **Prod (`2026-12-27`)** uses 18 `${...}` tokens (`pipeline_run_*`, `trt_party_table_day_key`, `cdd_mo_bal_latest_partition`, `fcc_txn_start/end_*`, `p12m_fcc_txn_start_*`, `projectKey`), vs **54 legacy keys** in Dev-Orig and **8 clean keys** in Dev-CTE.
- **Hardcoded / Mismatched Dates in Prod:**
  1. `WHERE me_dt = '2026-09-30'` hardcoded in all 3 active UAT snapshot recipes (`acct_mo_snap_hive_uat:705`, `cust_mo_snap_hive_uat:3725`, `prod_mo_snap_hive_uat:11960`).
  2. Invalid date literal **`'2026-09-31' as me_dt`** in `compute_CUST_ACCT_REL_DLY_SNAP:3557`.
  3. Static date-stamped manual files: `CDDC_*_20261028` and `LIVETEST_ENTITY_TEMPLATE_21092026`.
  4. Partition key drift: `CUST_PRFL_DLY_SNAP` filters TRT tables on `${trt_party_table_day_key}` (`L3810–3964`), whereas `ENT_YR_REV_CNTPTY_TXN_SUM` filters TRT tables (`si553001`, `si553016`, `si553048`, `si553022`) on `${fcc_txn_end_year/month/day}` (`L11205–11243`).
  5. `compute_AneValXv.py:735` uses wall-clock `datetime.today()` instead of `${pipeline_run_dt}`.
  6. `compute_ENT_ACCT_RISK_PRFL:5557` displays `DATEDIFF('${fcc_txn_end_date}', INC_DT)` while BR7 evaluation (`L5376`) checks `DATEDIFF(txn_end_dt, INC_DT) <= 365`.

---

## 4. Experian & eSTR Integration Differences

### 4.1 Experian (`compute_experian_info` vs `compute_EXPERIAN_INFO_PROD_TEST` vs Dev)
- **Active Prod (`compute_experian_info`, `Prod L11416–11512`)** still reads manual `CDDC_*_20261028` copies, has no dedup on company/business/officer/shareholder, uses `ORDER BY financial_year_end DESC` (`L11504`), raw unpadded `v_ucif_id`, and exact `officer_position = 'DIRECTOR'`.
- **Unwired Prod (`compute_EXPERIAN_INFO_PROD_TEST`, `Prod L11513–11652`)** reads production Hive `my_eprd_tb_si.si943006`–`si943010` and adds `ROW_NUMBER()` partition dedup on all 5 tables, **but introduces 2 bugs**:
  1. **CRITICAL (`Prod L11643`):** `ORDER BY financial_year_end, year DESC, month DESC, day DESC` — **omits `DESC` on `financial_year_end`**, selecting the **OLDEST** financial year instead of the latest!
  2. **HIGH (`Prod L11618` vs `L11620`):** Selects `COALESCE(shareholder_nric, shareholder_old_ic)` without `NULLIF(TRIM(...), '')`, whereas `PARTITION BY` uses `NULLIF(TRIM(...), '')` (and director uses `NULLIF(TRIM(officer_nric), '')`), causing empty-string `''` shareholder NRICs to miss the sole-director join.
- **Dev CTE (`01_ent_cust_prfl_dly_snap.sql:55–145`)** inlines `si943006`–`si943010` directly as CTEs with 16-char `LPAD` UCIF keys, `UPPER(TRIM(officer_position)) = 'DIRECTOR'`, and `ORDER BY financial_year_end DESC`.

### 4.2 eSTR Tagging (`compute_historical_estr_custlvl` vs Dev)
- **Prod (`Prod L11662–11697`):** Syncs manual `eSTR_tagging` → `eSTR_tagging_copy`, parses `date_1` (`dd-MMM-yy`), groups by unpadded `gcif, ucif`.
- **Broken Wiring in Prod:** In `compute_CUST_PRFL_DLY_SNAP`, all 4 eSTR output columns (`L3777–3781`) and the `LEFT JOIN aar_entities_historical_estr_custlvl` (`L3972–3979`) are **commented out** — yet 3 KIV recipes (`ENT_MO_DOM_CNSTY:8769`, `ENT_REMT_CTRY_DIST_CNSTY:10198`, `ENT_YR_DOM_CNSTY:10685`) still `SELECT rview_dt_list, estr_raised_ind FROM aar_entities_cust_prfl_dly_snap` (guaranteed column-not-found failure if executed). Meanwhile `ENT_REMT_CTRY_CNSTY:10027` joins `historical_estr_custlvl` directly on unpadded `gcif` vs 9-char `LPAD` `gcif`.
- **Dev-Orig (`30_ L128–136`)** hardcoded `year='2026', month='05', day='13'`; **Dev-CTE (`03_ent_wl3_cnsty_acct.sql:261–311`)** reads parameterized `si943015_estr_list_custlevel` with 9-char `LPAD` GCIF.

---

## 5. Base Tables (`CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_ACCT_REV_REF`)

### 5.1 `CUST_PRFL_DLY_SNAP` (`Prod L3729–3982` vs `Dev-Orig 03_` vs `Dev-CTE 01_`)
- **Missing Entity Filter:** Prod reads `aar_entities_gcif_listing` with **no `UPPER(TRIM(v_party_class)) = 'O'` filter** (present in Dev-CTE `01_ L52`).
- **Output `ucif` Double Bug (`Prod L3748`):** Projects `cast(party_local.v_ucif_id as int) AS ucif` — (1) sourced from a `LEFT JOIN` (becomes `NULL` if `party_local` misses), and (2) 32-bit `INT` overflows UCIFs > 2.14B (Dev-CTE casts base `review_cases.v_ucif_id AS BIGINT`).
- **Asymmetric UCIF Padding (`Prod L3785–3968`):** `manual_gcif` and `party_global` apply `LPAD(CAST(v_ucif_id AS STRING), 16, '0')`, whereas `party_local`, `corp_profile`, `experian`, `financials`, and `party_relationship` do **not** (risking silent join misses if formats differ). Dev-CTE standardizes 16-char `LPAD` on every CTE.
- **`SNGL_CP_IND` Shadowing Bug (`Prod L3776`):** `COALESCE(experian.single_cp_ind, party_relationship.redw_single_cp_ind)` silently drops `redw_single_cp_ind = 1` whenever the entity exists in `experian_info` with `single_cp_ind = 0` (since `0` is non-NULL!). Dev-CTE (`01_ L295–301`) fixes this with logical **`OR`** (`experian_single_cp_ind = 1 OR redw_single_cp_ind = 1`), single-scan `si553017`, `COUNT(DISTINCT v_sec_pty_ucif_id)`, and `COLLECT_SET` (Prod still dual-scans `si553017` with `COUNT(*)` + `COLLECT_LIST`).
- **Commented `prior_12_mo_*` Columns (`Prod L3741–3742`):** Commented out in `CUST_PRFL_DLY_SNAP`, breaking `compute_ENT_REMT_TXN_DTL:10517–10518` which still selects `PRIOR_12_MO_STRT_DT` / `_END_DT`.
- **`d_last_review_date`:** Fetched inside `party_local` subquery (`Prod L3819`) but dropped from the outer `SELECT`.

### 5.2 `CUST_ACCT_REL_DLY_SNAP` (`Prod L3476–3620` vs `Dev-Orig 03a/03b/04/46` vs `Dev-CTE 02_`)
- **Wrong Upstream Table Name (`Prod L3539`):** SQL queries `` `dataiku_db`.`aar_entities_ent_cust_prfl_dly_snap` `` even though `compute_CUST_PRFL_DLY_SNAP` writes `aar_entities_cust_prfl_dly_snap` (and JSON input at `L3480` is `CUST_PRFL_DLY_SNAP`).
- **Retain-and-Flag vs Filter:** Prod retains closed accounts & zero-balance TDs and flags `ACCT_INCL_IND` (`L3526–3532`), whereas Dev-Orig and Dev-CTE filter them out immediately. **NULL-safety bugs in Prod:**
  - `L3527`: `prod.prod_level4_desc != 'Term Deposits'` evaluates to `NULL` → `ACCT_INCL_IND = 0` when `prod_level4_desc IS NULL` (Dev-Orig/CTE preserve `OR prod_level4_desc IS NULL`).
  - `L3515`: `acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT'` routes `NULL` `acct_sub_type` out of `'CASA'` into `'Other products'` (fixed with `COALESCE(..., '')` in Dev-CTE `02_ L143`).
  - Zero/null-balance Term Deposits get `prod_hldng_type = 'Term Deposits without balance'` in Prod (`L3517–3518`) vs `NULL` in Dev-Orig/CTE.
- **`ANL_ADB` (`Prod L3592–3616`):** Uses a **global 12m window** `add_months('${cdd_mo_bal_latest_partition}', -11) .. '${cdd_mo_bal_latest_partition}'` without `record_deleted_flag = 0` (ignoring per-case `txn_strt_dt..txn_end_dt`, unlike Dev-CTE `02_ L61–76`).
- **`acct_age_days` (`Prod L3507`):** `DATEDIFF(txn_end_dt, acct_opnd_dt)` ignores `acct_clsd_dt`; Dev-CTE (`02_ L129–131`) caps age at `COALESCE(acct_clsd_dt, txn_end_dt)`.

### 5.3 `ENT_ACCT_REV_REF` (`Prod L4902–4978`)
- **New in Prod** (no standalone table in Dev-Orig/CTE; Dev only generates an inline 12m spine inside WL3 IQR). Expands CASA `acct_incl_ind = 1` accounts into monthly `rview_mo` rows via `POSEXPLODE(SPLIT(SPACE(...), ''))`.
- **Portability Watch-out:** Empty delimiter `SPLIT(SPACE(11), '')` can emit 13 rows on older Java/Hive versions (`SPLIT(SPACE(11), ' ')` is deterministic).

---

## 6. CASA Transactions, SDM/Test Recipes & Metric Hubs

### 6.1 `ENT_DV_TXN_DTL` (Legacy) vs `ENT_DV_TXN_DTL_NEW` vs Dev-Orig vs Dev-CTE

| Feature | Prod Legacy (`_CA` L6666 + `_SA` L7668 + `ENT_DV_TXN_DTL` L6551) — **ACTIVE** | Prod Unified (`ENT_DV_TXN_DTL_NEW` L7010–7667) — **UNWIRED** | Dev-Orig (`05_CASA ACTIVITY`) | Dev-CTE (`base_data/03_ent_dv_txn_dtl.sql`) |
|---|---|---|---|---|
| **Granularity** | Transaction-level (`tran_src_cd_id`) | Transaction-level (`tran_src_cd_id`) | **Monthly pre-aggregated** | Transaction-level (no `txn_id`/`txn_dttm`) |
| **Date Window** | **12 months only** (`fcc_txn_start_*`..`end_*`, no per-acct date filter, no `txn_prd_lbl`) | Same **12m only** (no `txn_prd_lbl`) | Hardcoded 12m; **`09` L98–158 UNIONs `06+06a+06b` (3× CA duplication!)** | **24 months** (`p12m_strt_dt..txn_end_dt`) + `prd_lbl`; assumes `day` partition on `medtl`/`safjrn` |
| **CA Account Join** | `CAST(acct_num AS BIGINT) = medtl.acct_number` (correct) | Same (correct) | `acct_number = acct_num` (`09` L71 casts SA to `BIGINT` — strips leading zeros!) | **`CAST(m.acct_number AS STRING) = ca.acct_num` (`03_ L85`) — BUG: drops leading-zero CA accounts!** |
| **SA Date Parsing** | **BUG (`_SA` L7683):** `UNIX_TIMESTAMP(CONCAT(txn_dt,' ',txn_time),'ddMMyy HHmmss')` on `'yyyy-MM-dd'` → **`TXN_DTTM` ALWAYS NULL** | Fixes `TXN_DTTM`, **but introduces BUG (`L7329`):** `DATE_FORMAT(jdate,'yyyy-MM')` on `'ddMMyy'` → **SA `RVIEW_MO` ALWAYS NULL!** | String `'yyyy-MM-01'` mixed with CA `DATE` | Clean `ddMMyy` → `DATE` + `TRUNC(..., 'MM')` |
| **`bank_origin` & `sensitive_kw` Joins** | **CRITICAL BUG (`CA` L6978–7004, `SA` L7931–7956):** Unaliased `MAX(...)` + self-equality `concat_Ws('-', kw.year, ...) = concat_Ws('-', year, month, day)` joins **ALL historical partitions** → Cartesian fanout in CA! | **FIXED** (`L7269–7308`, `L7583–7659`) using `max_partition` alias + `SUBSTR` | Manual `bank_initiated_codes_processed`; hardcoded gambling keywords in BR3 | `si943001` **BUG (`03_ L52`):** wrong col `txn_code` (vs `tran_cd`), no partition or `prod_chnl` filter; hardcoded keywords w/ single-backslash `\b` |
| **`cntpty` Cleaning** | Wrapper `ENT_DV_TXN_DTL` (`L6576, 6628`) applies `REGEXP_REPLACE(..., '[^a-zA-Z0-9 ]', '')` | **Omits** `[^a-zA-Z0-9 ]` strip (`L7180, 7492`) | Raw counterparty name | Raw counterparty name |
| **Precomputed BR Flags** | All 14 flags precomputed (`STATUTORY_PAY`, `QR_CASH`, `AMANAH_SAHAM`, `FRGN_TXN`, `SENS_GMBL_*`, `SMALL_TXN`, `INTRNL_TFR`, `INV_DESC`, `PASSTHROUGH`, `NEW_ACCT_CR`, `UTIL_DR`, `BR10_DR`, `CASH_WDRW`, `CASH_DEP`, `ABNML_CR`) | Same 14 flags (`SA` branch drops `TRIM(UPPER(...))` on 3 flags, `L7442–7460`) | Only `bank_init_txn_ind` (rest in BRs) | Only `bank_init_txn_ind` + `valid_txn_ind` (rest in BRs) |

**Notable Indicator Flag Drifts & Bugs:**
- **`BR10_DR_TXN_CAT_INCL_IND` Regex Bug (`Prod L6814, 7145, 7452, 7810`):** Unescaped `DUITNOW PAYMENT (DEBIT)` inside `\\b(...)\\b` never matches literal parentheses (fixed in SDM `compute_CA` and Dev-CTE `10_ L86`).
- **`FRGN_TXN_IND` Scope Drift (`Prod L6713–6719`):** Prod uses word-boundary `RLIKE` on `txn_desc`, `txn_cat`, **AND `cntpty`**; Dev-Orig (`45_`) and Dev-CTE (`05_ L31–34`) use exact `IN (...)` on `txn_desc`/`txn_rmrk_1..3` and **do not scan `cntpty`**.
- **`QR_CASH_IND` (`Prod L6702–6706`):** Scans `txn_desc` only (misses `cntpty`, unlike Dev-CTE `01_ L39`).
- **SDM Zone / SM -TEST Prototypes (`10 recipes`):** `compute_CA` (`L834–1468`) is the cleanest CA prototype in the repo (24m rolling window, `tran_ref_core` `ROW_NUMBER()` dedup with `record_deleted_flag=0`, fixed `latest` partition joins, escaped `\\(DEBIT\\)`), while `SA1_Test` has broken `AND`/`OR` precedence, `SA3_Test` has `year='$2026'` typo, and all `SA*_Test` retain the `TXN_DTTM` NULL bug. None are wired.

### 6.2 Daily, Monthly & Yearly Metric Hubs (`TXN Zone`)
*(Not materialized as hub tables in Dev-Orig or Dev-CTE.)*
- **`compute_ENT_DLY_ACCT_TXN_SUM` (`Prod L6188–6493`):**
  - **Ratio Guard Copy-Paste Bug (`L6247–6251, L6265–6269`):** Both BR6 and BR10 ratio checks test `DR_AMT > 0 AND DR_AMT > 0` twice instead of checking `CR_AMT > 0` → division-by-zero when `CR_AMT = 0, DR_AMT > 0`.
  - **Gambling Keyword Leakage (`L6294`):** `COLLECT_SET(sens_gmbl_kywd)` has no `CASE WHEN` guard — collects keywords from debits, `amt >= 100`, legal gambling, and non-qualifying categories.
- **`compute_ENT_DLY_CUST_TXN_SUM` (`Prod L6494–6550`):**
  - **CRITICAL Fanout Bug (`L6527–6538`):** `LATERAL VIEW OUTER posexplode(a.sens_gmbl_kywd_list)` executes **before** `SUM(dly_cr_amt)`, `SUM(dly_cr_cnt)`, `SUM(DLY_SMALL_GMBL_CR_CNT)`. Whenever an account hits `k > 1` distinct gambling keywords on a day, **all customer-day amounts and counts are multiplied by `k`!**
- **`compute_ENT_MO_REV_ACCT_MTRC` (`Prod L9461–9624`):**
  - **CRITICAL Compile Error (`L9510–9516`):** Subquery `acct` selects typo **`call_dt`** (instead of `cal_dt`) and **omits `acct_num`** entirely, yet outer `SELECT` (`L9470, L9474`) and `JOIN` (`L9619`) reference `acct.cal_dt` and `acct.acct_num`!
- **`compute_ENT_YR_REV_ACCT_MTRC` (`Prod L10872–10963`) & `compute_ENT_YR_REV_CUST_MTRC` (`Prod L11251–11320`):** Cleanly aggregate monthly metrics to account and customer level (including `MAX_MO_CR_AMT`/`MAX_MO_DR_AMT` for WL1/WL2 and `FL_6_YRLY_CR_DR_RATIO` with proper `CR > 0 AND DR > 0` guard).

---

## 7. Whitelists (WL1–WL4), Domestic Consistency & Remittance Pipeline

### 7.1 Whitelist Renumbering & Formula Comparison

| Whitelist Rule | Prod (`2026-12-27`) | Dev Original | Dev CTE | Key Differences & Bugs |
|---|---|---|---|---|
| **No Transactions / Dormant** | **WL1** (`FL_WHITELST_1_NO_TXN_ACCT`, `L5502–5510`) — **Active** | Sub-flag `acct_no_txn_ind` in WL1 (`16_`, `85_`) | Sub-flag `acct_no_txn_ind` (`01_`, `04_`) | **Prod NULL Bug:** `0` branch checks `max_mo_cr_amt > 0 AND max_mo_dr_amt > 0` (uses `AND` instead of `OR`) → credit-only or debit-only accounts evaluate to **`NULL`**! |
| **Minimal Activity (< RM1,000/mo)** | **WL2** (`FL_WHITELST_2_MIN_TXN_ACCT`, `L5511–5518`) — **Active** | **WL2** (`17_`, `18_`, `85_`) | **WL2** (`02_`, `04_`) | **Prod Bugs:** (1) Hardcoded `1000` (parameterized in Dev); (2) `0` branch uses `>= 1000 AND >= 1000` → one-sided `>= 1000` evaluates to **`NULL`**; (3) does **not** exclude `WL1=1`, so zero-txn accounts get **both WL1 & WL2 = 1** (duplicate bullets!). |
| **Bank Initiated Only** | **WL3** (`FL_WHITELST_3_BANK_INIT_TXN_ACCT`, `L5519–5526`) — **Active** | **WL1** (`16_`, `85_`) | **WL1** (`01_`, `04_`) | Prod checks `yrly_non_bank_init_amt = 0` (amount) vs Dev/CTE `non_bank_init_cnt = 0` (count); zero-txn accounts get **`NULL`** instead of `0`. |
| **Consistency (4 sub-checks)** | **WL4** (`Consistency Zone - KIV`) — **UNWIRED / KIV** | **WL3** (`19_`–`30_`, `85_`) — **Active** | **WL3** (`03_`, `04_`) — **Active** | Commented out in `ENT_CUST_RISK_PRFL:6035, 6103` & `ENT_GENERATED_RULE:8220`; absent from `ENT_ACCT_RISK_PRFL`. |
| **Final Cust Whitelist** | `ENT_CUST_RISK_PRFL:5959–5967` | `89_ L275` | `13_ L153–155` | Prod omits `n_casa_accts >= 1` guard (0 CASA accounts → `0 = 0` → `FINAL_CASA_WHITELIST_IND = 1`, partially masked downstream). |

### 7.2 Consistency Zone (`Consistency Zone - KIV`) & Remittance Pipeline Bugs
Between the deprecated `Delete Later` recipes (`ENT_MO_DOMESTIC_*`) and `Consistency Zone - KIV`, Production consolidated CA+SA domestic aggregation into `ENT_MO_DOM_TXN_SUM`, renamed period labels to `'PRIOR_12_MO'`/`'CUR_12_MO'`, and attempted to source eSTR from `CUST_PRFL_DLY_SNAP`. **Five active bugs break the KIV zone:**

1. **`compute_ENT_MO_DOM_TXN_SUM` (`Prod L8818`):** Selects nonexistent column `txn_prd_lbl` from 12m-only `ENT_DV_TXN_DTL` (fails compilation and lacks prior-12m data); anti-joins `ENT_REMT_TXN_DTL` on `remt_join_key = txn_ref` without `acct_num` and omits the 24m account-age filter (`months_between >= 24`).
2. **`compute_ENT_MO_DOM_CNSTY` (`Prod L8667, L8753–8763`):** (a) Accidentally **dropped the debit outlier check** (checks `mo_cr_amt <= threshold` only, unlike Dev-Orig/CTE which check both CR & DR); (b) joins `ENT_ACCT_REV_REF` to `ENT_MO_DOM_TXN_SUM` on `acct_num` **without `AND ref.rview_mo = domestic_txn.rview_mo`**, then groups by `rview_mo` → **12× Cartesian row explosion**!
3. **`compute_ENT_YR_DOM_CNSTY` (`Prod L10608–10697`):** Uses `+1` Laplace smoothing `(((cur+1)-(prior+1))/(prior+1))*100 <= 10` (signed `<= 10`), whereas Dev-Orig (`23_`) and Dev-CTE (`03_ L142–147`) use unsmoothed `< 10.0` (and share a bug coalescing `p12m = 0` to `0.0 < 10.0` = false consistent!).
4. **`compute_ENT_REMT_CTRY_CNSTY` (`Prod L9954–9955, L9992–9993`):** Subqueries `cr` and `dr` filter `TXN_PRD_LBL = 'p12m'` / `'c12m'`, but `ENT_REMT_TXN_DTL` emits `'PRIOR_12_MO'` / `'CUR_12_MO'` → subqueries return 0 rows and `COALESCE(..., 1)` forces **every account to `1`**! *(Also adds `UNID_CTRY_IND = 0` gate absent in Dev-Orig/CTE; Dev-CTE `03_ L188` uses Spark-only `ARRAY_EXCEPT`, incompatible with HiveServer2 < 4.0.)*
5. **`compute_ENT_REMT_CTRY_DIST_CNSTY` (`Prod L10128`):** Typo **`txn_prd_lbl = 'PRIOR_12_MOvc'`** zeroes `prior_12_mo_ttl_txn_amt` for every account!
6. **`compute_ENT_REMT_TXN_DTL` (`Prod L10227–10529`):**
   - Replaces Dev-Orig's 482-line Python/Pandas script (`08_*.py`) with pure HiveQL 7-way `LEFT JOIN` against `country_list_hive` (much broader coverage than Dev-CTE's 9 hardcoded `CASE` countries + single-backslash `\b` bug).
   - **Bugs in Prod:** (a) Computes expensive regex join `h` (`matched_city_code`, `L10442–10449`), **then forgets to include `matched_city_code` in the `CASE` waterfall** (`L10315–10324`); (b) `NULLIF(TRIM(odrcusadd1), ' ')` is a no-op (`TRIM` never returns `' '`); (c) omits `acct_incl_ind = 1` in subquery `ad` (`L10378`) and omits 24m account-age filter; (d) references commented-out `PRIOR_12_MO_STRT_DT`/`_END_DT` (`L10517–10518`).

---

## 8. Counterparty Pipeline & Business Rules (BR1–BR10)

### 8.1 Counterparty Pipeline (`ENT_YR_REV_CNTPTY_*`)
- **Prod** splits BR2 into 4 Hive recipes (`compute_ENT_YR_REV_CNTPTY_TXN_SUM`, `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`, `compute_ENT_YR_REV_CNTPTY_CR_RNK`, `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`), vs 9 files in Dev-Orig and 1 unified CTE table (`ENT_BR2_SUSPC_CNTPTY`) in Dev-CTE.
- **Thresholds match across all 3 codebases:** `(CR_CNT > 150 OR DR_CNT > 150 OR (CR_AMT > 25000 AND v_info_source IN ('MULE','MLEX') AND v_resolution = 'TH'))` gated by non-empty `v_final_al`.
- **5 Bugs in Prod Counterparty Pipeline:**
  1. **P0 Compile Error (`compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL:11369–11391`):** Inner subquery `txn_cntpty` selects `SUM(...)` aggregates alongside 13 non-aggregated columns with **NO `GROUP BY` clause**!
  2. **P0 Wrong Partitioning (`compute_ENT_YR_REV_CNTPTY_CR_RNK:11009`):** Account-level top-10 ranking runs `ROW_NUMBER() OVER (PARTITION BY ucif ORDER BY YRLY_CNTPTY_CR_AMT DESC)` — **partitions by `ucif` instead of `acct_num`**, silently dropping counterparties across multi-account entities!
  3. **P1 Wrong Tie-Breaker (`compute_ENT_YR_REV_CNTPTY_TXN_SUM:11132`):** Uses `SIZE(COLLECT_LIST(cust.gcif))` instead of `COLLECT_SET` / `COUNT(DISTINCT)` — duplicate GCIF rows inflate count > 1 and drop valid matches.
  4. **P1 Name Truncation Mismatch (`L11181–11190`):** Applies `SUBSTR(..., 1, 19)` to `cust_mo_snap_hive_uat.cust_nm` (`me_dt='2026-09-30'`) **but NOT to `txn.cntpty`** (nor `LENGTH(cntpty) > 1`), so >19-char counterparty names never match!
  5. **P1 INT Overflow & Unregistered Input (`L11082, L11216`):** Joins `si553001_trt_cross_reference` via `CAST(v_cust_cif_id AS INT)` (overflow risk) and omits `si553001` from recipe JSON inputs. Also rounds top-10 amounts via `ROUND(..., 0)` without commas (vs `FORMAT_NUMBER(..., 0)` in Dev-CTE).

### 8.2 Business Rules BR1–BR10 Side-by-Side Matrix

*(Note: Across all 3 codebases, BR1–BR10 run on all CASA accounts; whitelist is gated by BRs = 0, not vice versa. In Prod `compute_ENT_ACCT_RISK_PRFL`, BR1, BR7, BR8, and BR9 have **NULL-leak bugs** because their `THEN 0` branches negate nullable predicates instead of using a `WHEN PROD_HLDNG_TYPE = 'CASA' THEN 0` fallback — any NULL `_YES` causes `_NO = NULL` and breaks `FL_FINAL_WHITELIST_ACCT`!)*

| Rule | Granularity | Prod (`2026-12-27`) Logic & Thresholds | Dev-Orig / Dev-CTE Logic & Thresholds | Key Differences & Verified Prod Bugs |
|---|---|---|---|---|
| **BR1** Excessive Annual Deposit vs AST | Acct | `LEGAL_STRC IN ('PVLT','PBLT','PVUL','SOLE','PTNR','LLPR')`, `AST > 0`, `FL_1_CLEAN_CR_AMT / AST > 2` (`L5293–5309`) | Laplace-smoothed `(CR+1)/(AST+1) > 2` + `ast_data_avail_ind = 1` (`Dev-CTE 01_ L69–78`) | (1) Raw ratio vs `+1` smoothing; (2) **NULL bug (`L5300–5306`):** `AST IS NULL` with `CR > 0` yields `_YES = NULL`, `_NO = NULL`; (3) `QR_CASH_IND` misses `cntpty`. |
| **BR2** Suspicious Counterparty | Acct + Cust | `FL_2_SUSPC_CNTPTY_LIST IS NOT NULL` (`L5311`, `L6002`) | Same thresholds (CR/DR cnt > 150 or CR > 25k + MULE/MLEX TH, non-empty `v_final_al`) | **P0 bugs:** Acct ranking partitions by `ucif` (`L11009`); Cust sum missing `GROUP BY` (`L11369–11391`); `COLLECT_LIST` & `SUBSTR(1,19)` mismatch. |
| **BR3** Online Gambling | Acct + Cust | Daily `amt < 100`, `SENS_GMBL_MAN_IND = 1`, `legal = 0`, 5 credit `txn_cat`s, **`DLY_SMALL_GMBL_CR_CNT > 10`** (`>= 11`, `L6239, L6515`); Acct gates `LEGAL_STRC IN ('PVLT','SOLE','PTNR')` (`L5320–5333`) | Dev-CTE (`03_ L18–23, 76, 93`): **`>= 10`**; gates **BOTH** Acct & Cust on `LEGAL_STRC IN ('PVLT','SOLE','PTNR')` | **3 P0 Prod Bugs:** (1) **Cust-level omits `LEGAL_STRC` filter** (`L6128–6142`); (2) **`FL_3_ILGL_GMBL_CUSTLVL` omitted from `n_casa_rf` sum (`L5944–5956`)** → false `CASA Non-Suspicious`!; (3) `ENT_DLY_CUST_TXN_SUM` `posexplode` fanout multiplies daily counts by `k` keywords! Plus `> 10` vs `>= 10` drift & unfiltered keyword `COLLECT_SET`. |
| **BR4** Outdated Customer Info | Cust | `LEGAL_STRC IN ('PVLT','SOLE','PTNR','PROF')` AND (`sts IN ('DISSOLVED','WINDING UP','STRICKING OFF','EXPIRED','TERMINATED')` OR `datediff(EXP_DT_UPDT_DT, EXP_DT) > 365`) (`L6064–6073`) | Same in Dev-CTE (`04_ L43–59`); Dev-Orig `89_ L429` accidentally dropped `status_custlevel_red_flag` | All 3 share `'STRICKING OFF'` spelling. Prod & Dev-CTE both fix Dev-Orig `89`'s dropped status flag. |
| **BR5** Foreign Inward Transfer | Acct | Profit (`SOLE,PVLT,PTNR,LLPR,PROF`): `AST > 0 AND CR > 0.5*AST`; Non-profit (`TRUS,CLUB,COOP`): `CR > 25000` (`L5335–5354`) | Same thresholds **PLUS excludes `acct_sub_type = 'TRADE FINANCE'` and `NOB LIKE '%EXPORT%' OR '%IMPORT%'`** (`Dev-Orig 45_`, `Dev-CTE 05_ L52–55`) | **P0 Prod Omission:** Prod drops BOTH Trade Finance and Export/Import exclusions! Also broadens `FRGN_TXN_IND` to `RLIKE` including `cntpty` (false-positive risk on words like `WISE`/`REMIT`). |
| **BR6** Pass-Through (Industry + Low ADB) | Acct | `LEGAL_STRC IN ('PROF','SOLE','PTNR')`, **`COALESCE(FL_6_ANL_ADB, 0) <= 100`**, Daily `> 8k` (Services) / `> 41k` (Manufacturing.), Annual `> 2.88M` / `> 14.76M`, **`ROUND(DR/CR, 2) > 0.95`** (`L5356–5371, L6241–6263, L10898–10914`) | Bare `anl_adb <= 100` (NULL excluded); unrounded `DR/CR > 0.95`; channel-scoped CA/SA `txn_cat` lists (`Dev-CTE 06_`) | (1) Prod treats **NULL ADB as RM 0** (eligible!); (2) rounds ratio before `> 0.95` check; (3) **copy-paste div-by-zero bug (`L6259–6261`)** checks `DR_AMT > 0` twice; (4) merges CA+SA `txn_cat` lists across both channels; (5) parallel `COLLECT_LIST` top-10 arrays can misalign. |
| **BR7** Min Paid-Up Cap + Single CP | Acct + Cust | `LEGAL_STRC = 'PVLT'`, **`COALESCE(PAIDUP_CAP, 0) <= 100`**, `DATEDIFF(txn_end_dt, INC_DT) <= 365`, `SNGL_CP_IND = 1` (Acct only!), `CLEAN_CR >= 100000 OR DR >= 100000` (`L5373–5391, L6144–6159`) | Bare `paidup_capital <= 100` (NULL excluded); `SNGL_CP_IND = 1` on **both** Acct & Cust (`Dev-CTE 07_ L41, 88–94`) | **3 P0 Prod Bugs:** (1) Acct `L5556` maps **`yr_txn.tot_yrly_dr_cnt AS FL_7_YRLY_DR_AMT`** (debit COUNT instead of AMOUNT!); (2) **Cust-level (`L6144–6159`) completely omits `SNGL_CP_IND = 1`**!; (3) Cust writeup (`L4353`) has trailing space `'FL_7_YRLY_DR_AMT '` → blank writeup! Also treats NULL `PAIDUP_CAP` as RM 0 & emits NULL `_YES` when `INC_DT IS NULL`. |
| **BR8** New Acct Excess Deposit (30d) | Acct | 8 legal structures, `ORG_SIZE IN ('MC','MI')`, `INC_DT >= txn_strt_dt`, `acct_opnd_dt >= txn_strt_dt`, `txn_dt <= DATE_ADD(acct_opnd_dt, 30)`, `SUM > 25000` (`L5393–5412, L5867`) | Same eligibility & `> 25000`, with **`txn_dt BETWEEN acct_opnd_dt AND DATE_ADD(acct_opnd_dt, 30)`** (`Dev-CTE 08_ L56`) | (1) Prod omits `>= acct_opnd_dt` lower bound; (2) **NULL leak (`L5401–5410`):** 0 txns in 30d yields `NULL` sum → `_YES = NULL`; (3) case-sensitive `txn_cat IN (...)`. |
| **BR9** Monthly CDM Cash Deposit | Acct | `PVLT/SOLE/PTNR/LLPR`, `MC/MI`, industry exclusions (`FISH/AUTOMOTIVE/PLANTATION/PAWN/FOOD/BEVERAGE`), `MO_CASH_DEP_AMT > 240k` (Services) / `> 1.23M` (Manufacturing.) (`L5414–5462, L9490–9502`) | Same thresholds & exclusions, with `COALESCE(v_industry_desc, '')` and `SORT_ARRAY(NAMED_STRUCT)` (`Dev-CTE 09_ L44–55, 91–101`) | (1) **NULL leak (`L5418–5459`):** NULL `IDSTRY_DESC` yields `_YES = NULL` and `_NO = NULL`; (2) unsorted parallel `COLLECT_LIST` arrays; (3) blocked by `ENT_MO_REV_ACCT_MTRC` compile bug (`L9510`). |
| **BR10** Daily Pass-Through / Cash Wdrw | Acct | 8 legal structures, `MC` (`> 25k`) / `MI` (`> 50k`), same industry exclusions as BR9, **`ROUND(DR/CR, 2) > 0.9`** OR `CASH_WDRW_CNT >= 300` (`L5463–5491, L6210–6217`) | Same thresholds, but **`>= dly_dep_threshold`** AND **unrounded `>= 0.9`** (`Dev-CTE 10_ L104–105`) | (1) Strict `>` + rounded vs inclusive `>=` unrounded; (2) **copy-paste div-by-zero bug (`L6278–6279`)** checks `DR_AMT > 0` twice; (3) unescaped `DUITNOW PAYMENT (DEBIT)` regex never matches (`L6830, L7815`). |

---

## 9. Non-CASA Assessments (FD, Loans/HP, Credit & Charge Cards)

| Product | Prod (`2026-12-27`) | Dev Original | Dev CTE (`11_ent_non_casa_oos_ases.sql`) | Key Differences & Bugs |
|---|---|---|---|---|
| **Term Deposits (FD)** | Inline in `ENT_ACCT_RISK_PRFL:5493–5497`: `prod_level4_desc = 'Term Deposits' AND COALESCE(CURR_BAL_AMT, 0) > 0` → `FL_OOS_SUSPC_FD_YES = 1 ELSE NULL` (no `_NO` flag) | Standalone `79_` + malformed `l.acct_num is not null = 1` in `84_` | Unified `fl_oos_fd_dep` (`TINYINT 1/0`) | Prod's `CURR_BAL_AMT` currently leaks from Teradata `mo_acct_bal_hive` without `record_deleted_flag=0`. |
| **Loans / HP / Mortgage / Floor Stocking** | `compute_ENT_MO_SUSPC_LN_HP_ASES` (`L9765–9855`): `TRIM(PROD_LEVEL5_DESC) IN ('Floor Stocking','Hire Purchase','Mortgage')`, **`acct_age_days BETWEEN 0 AND 730`**, **`((cr_lmt - bal)/cr_lmt)*100 > 50`** (strict, unrounded) | `80_`: **`DATEDIFF(bal_cal_dt, acct_opnd_dt) < 730`**, **`ROUND((bal+1)/(lmt+1), 2) <= 0.5`**; **DEAD BUG in `84_ L204`: `m.acct_num = 1` dropped all loan RFs!** | Same `< 730` & `ROUND((bal+1)/(lmt+1), 2) <= 0.5` with `record_deleted_flag=0` & `me_dt=...`; fixes `84_` | **Prod Bugs:** (1) **`mo_acct_lmt` has NO partition filter & NO `record_deleted_flag=0` (`L9842–9846`)** → multi-month fanout!; (2) duplicate `COALESCE(cr_lmt_amt,0) > 0` check (`L9797–9798`); (3) age/ratio formula differs from Dev/CTE (`<= 730` & `> 50%` vs `< 730` & `<= 0.50` rounded). |
| **Credit & Charge Cards** | `compute_ENT_MO_SUSPC_CARD_ASES` (`L9625–9764`): scans `si640012`/`si640006` twice; 53 CC `i_type`s + 24 Charge `i_type`s (**4 duplicates: `'401','403','404','602'`**); CC `cr_lmt >= 50k & amt >= 50k`, Charge `amt >= 50k`; `>= 4` distinct months (`ENT_ACCT_RISK_PRFL:5813–5851`) | 5 jobs (`77_`, `78_`, `81_`–`83_`), `sub_mkt_segmt <> 'CFS - INDIVIDUAL'`; **DEAD BUG in `84_ L173`: `product_casa_category = 'credit/charge cards'` made CC flag always 0!** | Single scan, deduplicated 24 Charge `i_type`s, `sub_mkt_segmt <> 'CFS - INDIVIDUAL'`, links by 9-char LPAD `gcif`; fixes `84_` | **Prod Diffs:** (1) Links via **`cust_acct.acct_num = cards.I_CARDHOLDER`** (`L9673, L9761`) instead of `GCIF` (drops cards whose `I_CARDHOLDER` doesn't match `ACCT_MO_SNAP.acct_num`!); (2) omits `sub_mkt_segmt <> 'CFS - INDIVIDUAL'`; (3) omits `TRIM(prod_level5_desc)` in `ENT_ACCT_RISK_PRFL:5578–5588`. |

---

## 10. Writeup Engine, Comments & Final Outputs (`AneValXv` Export)

### 10.1 Metadata-Driven Writeup Engine (Prod) vs Inline Prose (Dev)
- **Dev-Orig (`85_`–`90_`) & Dev-CTE (`12_`–`14_`)** build all narratives via hardcoded inline `CONCAT`/`CONCAT_WS` expressions.
- **Prod (`2026-12-27`)** adopts AAR Individual's 4-stage `WRTUP_REF_COPY`-driven engine (`ENT_GENERATED_RULE` → `ENT_RULE_PIECE` → `ENT_ACCT_COMMENT` + `CUST_TAGLEVEL_COMMENT` → `AAR_CUST_REVIEW_SUMMARY`), with **5 verified defects/drifts**:
  1. **Customer-level `FL_7_YRLY_DR_AMT` trailing space (`compute_CUST_TAGLEVEL_COMMENT:4353`):** `'FL_7_YRLY_DR_AMT '` fails `param_nm` join → `<<FL_7_YRLY_DR_AMT>>` always renders blank! Also omits `FORMAT_NUMBER(..., 2)` on cust-level BR7 amounts and casts Hive arrays directly via `CAST(array AS STRING)` instead of `CONCAT_WS(', ', ...)`.
  2. **Non-deterministic rule & tag ordering:** `compute_ENT_RULE_PIECE` (`L10553–10574`) sorts by `LPAD(tag_priority, 5, '0')` *inside* `GROUP BY tag_priority` (no-op → alphabetical instead of BR1→BR10), and `compute_ENT_ACCT_COMMENT` (`L4862–4874`) drops `tag_priority` before `COLLECT_LIST(section_text)` (random tag order).
  3. **Misplaced customer-level CC flag (`compute_CUST_TAGLEVEL_COMMENT:4135, 4220, 4265`):** `fl_oos_suspc_cc` is stacked in `CUST_TAGLEVEL_COMMENT`, gets `comment_tag = NULL` (no `CAT='OOS'` branch), and prints under hardcoded `[CASA - CUSTOMER LEVEL RED FLAG]`.
  4. **Inconsistent tags & dead `DM` stub:** Prod emits `[NON CASA - Normal]` (mixed case vs `[NON CASA - REQUIRE FURTHER REVIEW]` and Dev's `[Non CASA - NORMAL]`); retains residual `CAT = 'DM'` (`tag_priority = 2`) with no dormancy column and no `comment_tag` branch.
  5. **Narrative order & status label drift:** Prod prints customer-level comments **before** account-level comments (`L388–406`, reversed vs Dev-Orig/CTE); returns `FNL_STS = 'Whitelisted'` (`L359`) vs Dev/CTE `'Whitelist'`; omits the `ELSE CONCAT(prod_hldng_type, ': Not applicable')` fallback on `CNCLD`.
  6. **Shared semantic bug across ALL 3 codebases (`Prod L368`, `Dev-Orig 90_ L111`, `Dev-CTE 14_ L69`):** `OR UPPER(CNCLD) LIKE '%OTHER PRODUCTS%' THEN 'Suspicious'` forces non-suspicious/whitelisted `CASA and Other products` customers to `FNL_STS = 'Suspicious'`!

### 10.2 Final Output Schema & Export Changes
- **`AAR_CUST_REVIEW_SUMMARY` (`Prod L344–589`):** Split from Dev's 20-column wide table into AAR Individual's **9-column schema** (`wrkf_id, ucif, cust_info, TA_COMT_CMBN, GOS_RSN_CMBN, CNCLD, FL_WRITEUP, FNL_STS, V_INST_CD`), joined on `gcif` (vs `ucif` in Dev-CTE). `GOS_RSN_CMBN`, `FL_WRITEUP`, and `V_INST_CD` are hardcoded `NULL`.
- **`AAR_ENT_CUST_PROFILE` (`Prod L590–646` — New in Prod):** 12-column entity profile table (`wrkf_id, UCIF, GCIF, NM, INC_DT, LEGAL_STRC, IDSTRY_DESC, aST, PAIDUP_CAP, NOB, RVIEW_PRD, tot_yrly_cr_amt`). Declares unused JSON input `ENT_CUST_RISK_PRFL`; leaves `aST` and `PAIDUP_CAP` unformatted.
- **`ENT_MO_ACCT_ACTV_SUM` (`Prod L8370–8633` — New in Prod):** 14-column, 5-branch `UNION ALL` monthly activity summary for UI charts (`debit`, `credit`, `withdrawal`, `deposit`, `acct_summ`). **3 Bugs:** (1) omits `reversal_ind = 0 AND monetary_txn_ind = 1` in all 5 branches; (2) `debit` omits `cal_dt` from `GROUP BY`; (3) `acct_summ` (`L8580–8620`) groups by `CNTPTY, TXN_CAT`, exploding monthly account summary rows!
- **`compute_AneValXv.py` (`Prod L709–787` — New in Prod):** Exports all 3 final tables as `§`-delimited UTF-8 `.dat` files under `YYYYMMDD/<PREFIX>_YYYYMMDD.dat` (`QUOTE_ALL` for `AAR_CUST_REVIEW_SUMMARY` only). Uses wall-clock `datetime.today()` instead of `${pipeline_run_dt}` and retains copy-paste variable name `full_file_name_indiv_cust` (`L738`).

---

## 11. Master Defect & Remediation Register (P0 / P1 / P2)

### P0 — Compile Failures, Broken Wiring & Major Rule Accuracy Bugs (Must Fix Before Any Run/UAT)

| # | Recipe & Line(s) (`2026-12-27.md`) | Exact Issue | Recommended Remediation |
|---|---|---|---|
| **P0-1** | `compute_ENT_MO_REV_ACCT_MTRC` (`L9510–9516`) | Typo `call_dt` (not `cal_dt`) AND `acct_num` omitted from `acct` subquery → SQL fails compilation. | Fix `cal_dt` and add `acct_num` to subquery `acct`. |
| **P0-2** | `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL` (`L11369–11391`) | `SUM(...)` aggregates with 13 non-aggregated columns and **no `GROUP BY`** → SQL fails compilation. | Add `GROUP BY` on all 13 non-aggregated columns (or unify into single acct/cust CTE). |
| **P0-3** | `compute_CUST_ACCT_REL_DLY_SNAP` (`L3539, L3557`) | Reads nonexistent `aar_entities_ent_cust_prfl_dly_snap` (mismatch vs `aar_entities_cust_prfl_dly_snap`) AND hardcodes invalid date **`'2026-09-31'`**. | Point to `CUST_PRFL_DLY_SNAP` / `ENT_CUST_PRFL_DLY_SNAP` consistently and replace `'2026-09-31'` with real `me_dt`. |
| **P0-4** | `compute_ENT_DV_TXN_DTL_CA` (`L6978–7004`), `_SA` (`L7931–7956`), `_NEW` (`L7329`) | Active downstream reads legacy `ENT_DV_TXN_DTL` (`Delete Later` zone), which has unaliased `MAX(...)` self-join tautologies on `si943004` & `si943001` (Cartesian fanout across all partitions!). Meanwhile unwired `_NEW` breaks SA `RVIEW_MO` (`DATE_FORMAT` on `'ddMMyy'`). | Fix SA `RVIEW_MO` (and `[^a-zA-Z0-9 ]` `cntpty` strip + 24m window + `txn_prd_lbl`) in `ENT_DV_TXN_DTL_NEW`, rewire all downstream consumers to `_NEW`, and delete legacy `_CA`/`_SA`/`ENT_DV_TXN_DTL`. |
| **P0-5** | `compute_ENT_DLY_CUST_TXN_SUM` (`L6527–6538`) | `LATERAL VIEW OUTER posexplode(sens_gmbl_kywd_list)` before `SUM(...)` multiplies customer daily amounts & counts by `k` keywords! | Aggregate numeric sums/counts in a separate CTE from keyword flattening, then join on `(cal_dt, gcif, ucif, txn_dt)`. |
| **P0-6** | `compute_ENT_ACCT_RISK_PRFL` (`L5556`) | **`yr_txn.tot_yrly_dr_cnt AS FL_7_YRLY_DR_AMT`** — feeds debit COUNT into RM 100k BR7 amount trigger & writeup! | Change to `yr_txn.tot_yrly_dr_amt AS FL_7_YRLY_DR_AMT`. |
| **P0-7** | `compute_ENT_CUST_RISK_PRFL` (`L6144–6159`) | Customer-level BR7 (`br7_custlevel`) **omits `SNGL_CP_IND = 1`** — flags multi-director/shareholder `PVLT` entities! | Add `AND SNGL_CP_IND = 1` to `br7_custlevel` `WHERE` clause. |
| **P0-8** | `compute_ENT_CUST_RISK_PRFL` (`L5944–5956, L6128–6142`) | Customer-level BR3 **omits `LEGAL_STRC IN ('PVLT','SOLE','PTNR')`** AND **`FL_3_ILGL_GMBL_CUSTLVL` is missing from `n_casa_rf` sum**! | Gate `br3_custlvl` by `LEGAL_STRC IN ('PVLT','SOLE','PTNR')` and add `COALESCE(FL_3_ILGL_GMBL_CUSTLVL, 0)` to `n_casa_rf`. |
| **P0-9** | `compute_ENT_YR_REV_CNTPTY_CR_RNK` (`L11009`) | Account-level top-10 ranking uses `PARTITION BY ucif` instead of `PARTITION BY acct_num`. | Change to `PARTITION BY gcif, acct_num` (or `ucif, acct_num`). |
| **P0-10** | `compute_ENT_ACCT_RISK_PRFL` (`L5335–5354`) | BR5 omits `acct_sub_type <> 'TRADE FINANCE'` and `UPPER(NOB) NOT LIKE '%EXPORT%' AND NOT LIKE '%IMPORT%'` exclusions. | Restore both exclusions (matching Dev-Orig `45_` & Dev-CTE `05_`) and confirm with business whether `FRGN_TXN_IND` should scan `cntpty`. |
| **P0-11** | `compute_ENT_MO_SUSPC_LN_HP_ASES` (`L9842–9846`) | Reads `my_eprd_td_hdp_transit.mo_acct_lmt` with **all partition/date filters commented out** and no `record_deleted_flag = 0`. | Restore latest `me_dt` / `cal_dt` filter + `record_deleted_flag = 0` (and fix duplicate `cr_lmt_amt > 0` check at `L9797`). |
| **P0-12** | `compute_EXPERIAN_INFO_PROD_TEST` (`L11643, L11618`) | `ORDER BY financial_year_end` **missing `DESC`** (picks oldest financial year!) + missing `NULLIF(TRIM(shareholder_nric), '')`. | Add `DESC` to `financial_year_end`, add `NULLIF(TRIM(...),'')`, add 16-char `LPAD` UCIF, and wire into `CUST_PRFL_DLY_SNAP`. |
| **P0-13** | `compute_CUST_PRFL_DLY_SNAP` (`L3748, L3776, L3785–3968`) | `CAST(party_local.v_ucif_id AS INT)` (LEFT JOIN NULL + INT overflow), `COALESCE(experian.single_cp_ind, redw_single_cp_ind)` shadowing bug, asymmetric UCIF `LPAD`, missing `v_party_class = 'O'`. | Project `LPAD`/BIGINT `ucif` from base `si943002`, change `SNGL_CP_IND` to logical `OR`, apply 16-char `LPAD` to all joins, add `UPPER(TRIM(v_party_class)) = 'O'`. |

### P1 — High-Impact Logic Bugs, UAT Leaks & Unwired Consistency Zone

| # | Recipe & Line(s) | Exact Issue | Recommended Remediation |
|---|---|---|---|
| **P1-1** | `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_YR_REV_CNTPTY_TXN_SUM` | **UAT/Manual Leaks:** `LIVETEST_ENTITY_TEMPLATE_21092026`, Teradata `*_hive_uat` (`2026-09-30`), `mo_acct_bal_hive`, `CDDC_*_20261028`, `eSTR_tagging`, `country_list`, `WRTUP_REF`, mixed `_vr_si`/`_tb_si`. | Switch all inputs to production Hive `_tb_si` / `my_eprd_td_hdp_transit` / `my_eprd_tb_fcc_cdd` / `my_eprd_tb_stg` tables with parameterized partition dates. |
| **P1-2** | `compute_ENT_ACCT_RISK_PRFL` (`L5300–5526`) | **NULL-leak bugs** in WL1, WL2, WL3, BR1, BR7, BR8, BR9 (`_YES = NULL` / `_NO = NULL` breaks `FL_FINAL_WHITELIST_ACCT` & neutral writeups); WL2 overlaps WL1. | Use clean `WHEN PROD_HLDNG_TYPE = 'CASA' THEN 0 ELSE NULL` fallbacks everywhere, `COALESCE(IDSTRY_DESC, '')` in BR9, and gate WL2 by `WL1 = 0`. |
| **P1-3** | `compute_ENT_DLY_ACCT_TXN_SUM` (`L6247–6269, L6294`) | BR6 & BR10 ratio guards test `DR_AMT > 0` twice (missing `CR_AMT > 0` → div-by-zero); BR3 `COLLECT_SET(sens_gmbl_kywd)` unfiltered. | Guard `CR_AMT > 0 AND DR_AMT > 0`; wrap `sens_gmbl_kywd` inside qualifying `CASE WHEN`. |
| **P1-4** | `compute_ENT_DV_TXN_DTL_CA/SA/NEW` (`L6814, 7145, 7452, 7810`) | Unescaped `DUITNOW PAYMENT (DEBIT)` in `BR10_DR_TXN_CAT_INCL_IND` regex never matches. | Escape parentheses (`\\(DEBIT\\)`) and remove trailing `\\b` after `)`. |
| **P1-5** | `compute_ENT_ACCT_RISK_PRFL` (`L5358, L5375`), `ENT_CUST_RISK_PRFL` (`L6155`) | `COALESCE(FL_6_ANL_ADB, 0) <= 100` & `COALESCE(PAIDUP_CAP, 0) <= 100` treat missing ADB / paid-up capital as RM 0 (eligible). | Remove `COALESCE(..., 0)` so NULL values do not falsely qualify (matching Dev-Orig & Dev-CTE). |
| **P1-6** | `compute_CUST_TAGLEVEL_COMMENT` (`L4353, L4135, L4265`) | Trailing space in `'FL_7_YRLY_DR_AMT '` breaks writeup parameter join; `fl_oos_suspc_cc` stuffed under `[CASA - CUSTOMER LEVEL RED FLAG]`; unformatted BR7 amounts & raw array casts. | Trim key name, format BR7 amounts with `FORMAT_NUMBER(..., 2)`, use `CONCAT_WS(', ', ...)`, and route OOS CC under a `[NON CASA - ...]` tag. |
| **P1-7** | `compute_ENT_RULE_PIECE` (`L10553`), `compute_ENT_ACCT_COMMENT` (`L4862`), `compute_ENT_GENERATED_RULE` (`L8062`) | No-op `tag_priority` sort inside `GROUP BY tag_priority`; `ENT_ACCT_COMMENT` drops `tag_priority` (random section order); `[NON CASA - Normal]` mixed case; dead `DM` tag. | Sort rule pieces by `MIN(id)` / rule order; sort sections in `ENT_ACCT_COMMENT` by `tag_priority` before stripping prefix; standardize `[NON CASA - NORMAL]`. |
| **P1-8** | `compute_ENT_MO_ACCT_ACTV_SUM` (`L8464–8620`) | Missing `reversal_ind = 0 AND monetary_txn_ind = 1`; `debit` omits `cal_dt` from `GROUP BY`; `acct_summ` groups by `CNTPTY, TXN_CAT` (row explosion). | Add valid-txn filter to all 5 branches, align `GROUP BY` columns, and remove `CNTPTY, TXN_CAT` from `acct_summ` `GROUP BY`. |
| **P1-9** | `compute_ENT_YR_REV_CNTPTY_TXN_SUM` (`L11132, L11181–11190, L11216`) | `COLLECT_LIST` instead of `COLLECT_SET`; `SUBSTR(..., 1, 19)` applied to `cust_nm` but not `txn.cntpty`; missing `LENGTH > 1`; `CAST(... AS INT)` overflow risk; `si553001` undeclared in JSON inputs. | Use `COUNT(DISTINCT gcif) = 1` / `COLLECT_SET`, align `SUBSTR(1, 19)` or remove truncation consistently, filter `LENGTH > 1`, use 9-char `LPAD` GCIF joins. |
| **P1-10** | `Consistency Zone - KIV` (6 recipes: `L8634–8860, L9856–10697`) | Unwired + 5 bugs: nonexistent `txn_prd_lbl` on 12m `ENT_DV_TXN_DTL`; `MO_DOM_CNSTY` missing debit check & 12× join fanout; `REMT_CTRY_CNSTY` `'p12m'`/`'c12m'` mismatch; `DIST_CNSTY` `'PRIOR_12_MOvc'` typo; `REMT_TXN_DTL` unused `matched_city_code` & commented `prior_12_mo_*`/eSTR columns. | Fix all 5 SQL bugs, restore `prior_12_mo_*` & automated 5-table eSTR CTE (or `CUST_PRFL` eSTR columns), upgrade `ENT_DV_TXN_DTL` to 24m, and wire combined WL4 flag into `ENT_ACCT_RISK_PRFL` once KIV hold is lifted. |
| **P1-11** | `compute_ENT_MO_SUSPC_CARD_ASES` (`L9673–9761`) | Joins cards via `acct_num = I_CARDHOLDER` instead of `GCIF`, omits `SUB_MKT_SEGMT <> 'CFS - INDIVIDUAL'`, duplicate `i_type` literals, un-trimmed `prod_level5_desc`. | Align on 9-char `LPAD` GCIF join (or confirm with business if `acct_num = I_CARDHOLDER` is intentional), restore segment filter, deduplicate `i_type`, add `TRIM`. |

### P2 — Business-Rule Threshold Sign-Offs & Hygiene Cleanup

| # | Area | Exact Drift / Hygiene Item | Action Required |
|---|---|---|---|
| **P2-1** | **Threshold Drifts (Prod vs Dev-CTE)** | BR1 raw ratio vs `+1` smoothing; BR3 `> 10` (`>= 11`) vs `>= 10`; BR6/BR10 rounded `>` vs unrounded `>=`; BR8 missing `>= acct_opnd_dt`; Loan `BETWEEN 0 AND 730` & `> 50%` vs `< 730` & `<= 0.50`; Domestic YoY `+1` smoothed `<= 10` vs `< 10`; WL3 `non_bank_amt = 0` vs `non_bank_cnt = 0`. | Confirm canonical thresholds with FCC/Business stakeholders and lock consistently across PySpark & UAT baseline. |
| **P2-2** | **Output Status & Narrative Drifts** | `FNL_STS = 'Whitelisted'` vs `'Whitelist'`; shared `LIKE '%OTHER PRODUCTS%' → 'Suspicious'` bug; `ENT_CUST_RISK_PRFL` missing `n_casa_accts >= 1` guard on `FINAL_CASA_WHITELIST_IND` + duplicate `fl_whitelst_1_no_txn_acct` column (`L6099`); `AneValXv.py` `datetime.today()` instead of `${pipeline_run_dt}`. | Fix `OTHER PRODUCTS` condition so only `Other products` alone (or flagged CASA) maps to `Suspicious`; confirm `Whitelist` vs `Whitelisted`; add `n_casa_accts >= 1` guard; use `${pipeline_run_dt}` for `.dat` filenames. |
| **P2-3** | **Project Hygiene (39 non-core recipes)** | Remove `Delete Later` (14), `SDM Zone` (9), `SM -TEST` (1), `TEST` (1), unused UAT/manual helpers, unassigned dead recipes (`compute_acct_mo_snap_hive`, `compute_cust_prfl_dly_snap_mod`), and fix `END_CUST_RISK_PRFL` zone typo. | Archive or delete all sandbox/test recipes before promoting flow to production. |
| **P2-4** | **Dev-CTE Defects (If Reusing CTE Code)** | Single-backslash `\b`/`\s` regex literals across `01/03/04/06/07/10`; `03_ent_dv_txn_dtl.sql` leading-zero CA `STRING` cast & wrong `si943001.txn_code` column; `03_ent_wl3_cnsty_acct.sql` `ARRAY_EXCEPT`, missing `prd_lbl='current_12_months'` in IQR, and `p12m=0` coalesced to `0.0 < 10.0`. | Ensure none of these CTE bugs are copied back when remediating Production / PySpark code (already addressed in `aar_entities_pyspark/`). |

---

## 12. Mapping V3 (`AAR_Entities_Mapping_V3.md`) Alignment & Spec Errata

`AAR_Entities_Mapping_V3.md` (compiled 27 Dec 2026 from `AAR_ENTITIES_MAPPING V3.xlsx`, superseding `AAR_ENTITIES_MAPPING.md`) locks the target production architecture to **20 active target tables + 1 shared reference (`WRTUP_REF`) = 21 tables** in `my_eprd_tb_fcc_cdd` (`38.90 MB`, `3h 26m 27s` total estimated runtime).

### 12.1 Key Architectural Decisions Confirmed by Mapping V3
1. **WL4 / Consistency Zone Removed from Active Scope (KIV):** All 6 Consistency tables (`ENT_REMT_TXN_DTL`, `ENT_REMT_CTRY_CNSTY`, `ENT_REMT_CTRY_DIST_CNSTY`, `ENT_MO_DOM_TXN_SUM`, `ENT_MO_DOM_CNSTY`, `ENT_YR_DOM_CNSTY`) and `FL_WHITELST_4_CNSTY*` flags are excluded from V3 — matching `Consistency Zone - KIV` in `AAR_Entities_Dataiku_Codebase_2026-12-27.md`. Active physical sources drop from **33 → 28** (5 Remittance/eSTR sources deferred; note V3 Section 2.1 still lists `si557001`/`si557005` as prospective sources #16–#17 of `ENT_CUST_PRFL_DLY_SNAP` with no columns mapped yet).
2. **Finalized Target Table Renames (5 tables):**
   - `ENT_YR_REV_CNTPTY_TXN_SUM` → **`ENT_YR_REV_ACCT_CNTPTY_TXN_SUM`**
   - `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLVL` → **`ENT_YR_REV_CUST_CNTPTY_TXN_SUM`**
   - `ENT_YR_REV_CNTPTY_CR_RNK` → **`ENT_YR_REV_ACCT_CNTPTY_CR_RNK`**
   - `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLVL` → **`ENT_YR_REV_CUST_CNTPTY_CR_RNK`**
   - `ENT_MO_ACCT_ACTV_SUM` → **`AAR_ACCT_ACTV_MO_SNAP`** *(confirmed **EXISTING**, Historical retention, shared with AAR Individual for PowerBI Dashboard)*
3. **Final Presentation Tables (3 tables):** `AAR_ENT_CUST_PRFL` (`NEW`, Historical, PowerBI), `AAR_CUST_REVIEW_SUMMARY` (`EXISTING`, Historical, Trinity), and `AAR_ACCT_ACTV_MO_SNAP` (`EXISTING`, Historical, PowerBI) — plus shared `WRTUP_REF` (`EXISTING`, Latest snapshot).
4. **Open V3 Action Items:** (a) Add unique joining key (`ucif + workflow_id`) on `ENT_CUST_PRFL_DLY_SNAP` (`WRKF_ID` is now `PK=Y`); (b) extend `ENT_DV_TXN_DTL` from 12m to 24m (while keeping downstream 12m consumers on `c12m`); (c) confirm `ENT_DLY_ACCT_TXN_SUM` join to customer table (confirmed required for BR6/BR10); (d) confirm `mo_acct_lmt` partition/table in `ENT_MO_SUSPC_LN_HP_ASES`.

### 12.2 Copy-Paste Spec Errata Found Inside `AAR_Entities_Mapping_V3.md` (Recommend Fixing in V3.xlsx)
When implementing from `AAR_Entities_Mapping_V3.md`, watch out for these workbook documentation typos inherited from `2026-12-27.md` or AAR Individual:
- **`ENT_ACCT_RISK_PRFL` (Col 55 `FL_7_YRLY_DR_AMT`):** Source column says `tot_yrly_dr_cnt` (copying Prod bug P0-6!) — must be `tot_yrly_dr_amt`. Also Cols 9 & 10 both say `PROD_LVL5_DESC` (Col 9 should be `PROD_LVL4_DESC`).
- **`ENT_DLY_ACCT_TXN_SUM` (`BR10_DLY_CLEAN_DR_AMT`):** Business logic snippet says `IS_DR_CR = 'C'` (should be `'D'`).
- **`ENT_MO_SUSPC_CC_ASES` (Col 6 `RVIEW_MO`):** Typed `decimal(18,6)` (should be `string`, `'yyyyMM'`); Col 4 named `WRKFL_ID` (vs `WRKF_ID` everywhere else).
- **`ENT_CUST_RISK_PRFL` (Cols 24–31 `FL_2_SUSPC_CNTPTY_*_LIST`):** Typed `tinyint` (should be `string` / `array<string>`).
- **`ENT_YR_REV_ACCT_MTRC` (Col 9 `TOT_YRLY_CR_AMT`) & `ENT_YR_REV_CUST_MTRC` (Col 6 `PAIDUP_CAP`):** Typed `string` with Individual remark; also `MAX_MO_CR_AMT`/`MAX_MO_DR_AMT` logic cells carry Individual copy-paste text (`annual_salary`, `SUM(monthly_clean_cr_amt)`).
- **`ENT_YR_REV_ACCT_CNTPTY_CR_RNK` / `_CUST_CNTPTY_CR_RNK`:** Filter notes copy Individual's top-5 debit ranking (`amt_rank <= 5`, `yearly_cpty_dr_amt`) instead of Entities' top-10 credit ranking (`FL_2_SUSPC_CNTPTY = 1`, `rnk <= 10`).
- **`ENT_MO_SUSPC_LN_HP_ASES`:** Business logic notes copy Individual's `ila`/`lns` (`si109010`/`si109012`) fallback even though Entities joins only `CDD_MO_ACCT_BAL` + `CDD_MO_ACCT_LMT`.
- **`AAR_ENT_CUST_PRFL` & `AAR_CUST_REVIEW_SUMMARY`:** Business logic cells copy Individual columns (`DOB`, `INCM_RNG_DESC`, `OCCP`, `EMPLR`, `MM2H`, `SAL_SRC`) — follow the Entities column tables instead.

