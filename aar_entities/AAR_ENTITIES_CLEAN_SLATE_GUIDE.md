# AAR Entities — Supplied Files Reference & Clean-Slate PySpark Build Specification

This document catalogs every file supplied in `d:\projects\aar\` and states the confirmed target schema, table list, naming conventions, source specifications, and testing layout required to recreate the `aar_entities` PySpark codebase from a clean slate once updated source code is supplied.

---

## 1. Workspace Structure (Supplied Files)

```text
d:\projects\aar\
├── aar_individual\
│   ├── AAR - Business Requirement Document (BRD) v1.2 - 14Jan2026.md
│   ├── AAR_Individuals_FSD_v3.md
│   ├── AAR_INDIVIDUAL_FULL_2.0-reviewed.md
│   ├── AAR_Individual_PySpark_Codebase.md
│   ├── ERD_Individual.md
│   └── aar_individual_pyspark\          # 22 production PySpark packages (reference standard)
└── aar_entities\
    ├── AAR_Entities_Table_List_18122026.csv
    ├── AAR_ENTITIES_MAPPING.md
    ├── UAT_listings.csv
    ├── AAR_Entities_Dataiku_Codebase.md
    ├── production\                      # Curated Dataiku codebase (formerly dataiku\)
    │   ├── AAR_Entities_Dataiku_Codebase_Curated.md
    │   ├── recipes\                     # 51 executable files + 64 recipe JSONs
    │   └── zones\                       # 20 Flow zone JSONs
    ├── development\
    │   ├── original\                    # 21 numbered folders (95 .sql, 1 .py, 1 .json)
    │   └── cte\                         # 23 CTE .sql files, params JSON, lineage xlsx, 3 docx
    └── local_test\                      # Local Python 3.7.9 + PySpark 2.4.8 Parquet test harness
```

---

## 2. Supplied Reference Files — `aar_individual\`

These files define the production PySpark engineering pattern, package structure, and documentation format to follow when building `aar_entities`.

| File / Folder | Format / Size | Role in Clean-Slate Build |
| :--- | :--- | :--- |
| `AAR - Business Requirement Document (BRD) v1.2 - 14Jan2026.md` | Markdown | Business requirements baseline for the Account Activity Review (AAR) project. |
| `AAR_Individuals_FSD_v3.md` | Markdown | Functional Specification Document (v3) for AAR Individuals, detailing data flows, rule definitions, and write-up outputs. |
| `AAR_INDIVIDUAL_FULL_2.0-reviewed.md` | Markdown | Coding, naming, schema, and architecture standard (AAR Individual 2.0 metric-mart + `WRTUP_REF` pattern). |
| `AAR_Individual_PySpark_Codebase.md` | Markdown | Consolidated text export of the production AAR Individual PySpark codebase. |
| `aar_individual_pyspark\` | 22 packages (88 files) | Production PySpark implementation used as the code style and packaging template. Every package has 4 files: `pyspark/<PKG>.py`, `pyspark/<PKG>.json`, `query/<PKG>_Begin_Mapping_Command.sql`, and `query/<PKG>_Load_<TABLE>.sql`. |
| `ERD_Individual.md` | Markdown (Mermaid) | Reference format for the Data Model ERD, Source-to-Target Lineage ERD, color coding (red = generated tables, green = manual reference tables), and SQL Join Reference table. |

### Reference Package List in `aar_individual_pyspark\` (22 Packages)
`PKG_AAR_ACCT_ACTV_MO_SNAP`, `PKG_AAR_CUST_REVIEW_SUMMARY`, `PKG_AAR_INDIV_CUST_PROFILE`, `PKG_ACCT_REV_REF`, `PKG_ACCT_RISK_PRFL`, `PKG_CNTPTY_CNSTY_ASES`, `PKG_CUST_ACCT_REL_DLY_SNAP`, `PKG_CUST_PRFL_DLY_SNAP`, `PKG_CUST_RISK_PRFL`, `PKG_DLY_ACCT_TXN_SUM`, `PKG_DV_TXN_DTL`, `PKG_MO_ACCT_ACTV_SUM`, `PKG_MO_CNTPTY_ACTV_SUM`, `PKG_MO_REV_ACCT_MTRC`, `PKG_MO_REV_CNTPTY_TXN_SUM`, `PKG_MO_SUSPC_CC_ASES`, `PKG_MO_SUSPC_LN_HP_ASES`, `PKG_REMT_TXN_DTL`, `PKG_YR_REV_ACCT_MTRC`, `PKG_YR_REV_CNTPTY_CR_RNK`, `PKG_YR_REV_CNTPTY_DR_RNK`, `PKG_YR_REV_CNTPTY_TXN_SUM`.

---

## 3. Supplied Files — `aar_entities\`

### 3.1 Finalized Table & Input Inventory — `AAR_Entities_Table_List_18122026.csv`
Pipe-delimited (`|`) master specification (**62 entries** across 9 columns: `No`, `Schema`, `Table`, `Description`, `New/Existing Table`, `Category`, `Action item`, `Retention`, `Comments / Issues`), covering:
- **Rows 1–24:** All 24 `NEW` AAR Entities target tables in `my_eprd_tb_fcc_cdd` (retention: `latest snapshot` for Rows 1–23, `Historical` for Row 24 `AAR_ENT_CUST_PRFL`).
- **Rows 25–30:** Existing productionized, shared Individual, and pending-confirmation tables (`EXPERIAN_INFO`, `WRTUP_REF` / `s943015_aar_ref_writeup`, `AAR_CUST_REVIEW_SUMMARY`, `ENT_MO_ACCT_ACTV_SUM`, and Individual references `MO_ACCT_ACTV_SUM` / `AAR_ACCT_ACTV_MO_SNAP`).
- **Rows 31–62:** All 32 remaining physical production input tables across `my_eprd_tb_fcc_cdd`, `my_eprd_tb_si`, `my_eprd_tb_utl`, `my_eprd_td_hdp_transit`, and `sg_eprd_tb_si` (total **33 physical inputs** including shared `my_eprd_tb_stg.s943015_aar_ref_writeup`).

#### Summary of the 24 `NEW` AAR Entities Target Tables (Rows 1–24)

| No | Schema | Table | Description | Action Item | Retention |
| :---: | :--- | :--- | :--- | :--- | :--- |
| 1 | `my_eprd_tb_fcc_cdd` | `ENT_CUST_PRFL_DLY_SNAP` | List of customers under review and their cust level information. | Add unique key (`ucif` + `workflow_id`) as joining key | latest snapshot |
| 2 | `my_eprd_tb_fcc_cdd` | `ENT_CUST_ACCT_REL_DLY_SNAP` | List of customers under review, their product holding information and account level information. | | latest snapshot |
| 3 | `my_eprd_tb_fcc_cdd` | `ENT_ACCT_REV_REF` | Reference table containing the list of accounts under review and the corresponding month-end dates covering the complete 12-month review period. | | latest snapshot |
| 4 | `my_eprd_tb_fcc_cdd` | `ENT_DV_TXN_DTL` | 24 months CASA transaction information for CASA accounts under review. | Modified from 12 months to 24 months data | latest snapshot |
| 5 | `my_eprd_tb_fcc_cdd` | `ENT_DLY_ACCT_TXN_SUM` | 12 months CASA transaction aggregated at daily account level. | Join to cust table confirmed required for BR6/BR10 threshold calculation | latest snapshot |
| 6 | `my_eprd_tb_fcc_cdd` | `ENT_DLY_CUST_TXN_SUM` | 12 months CASA transaction aggregated at daily customer level. | | latest snapshot |
| 7 | `my_eprd_tb_fcc_cdd` | `ENT_MO_REV_ACCT_MTRC` | CASA transaction information aggregated at account & monthly level. | | latest snapshot |
| 8 | `my_eprd_tb_fcc_cdd` | `ENT_YR_REV_ACCT_MTRC` | CASA transaction information aggregated at yearly account level. | | latest snapshot |
| 9 | `my_eprd_tb_fcc_cdd` | `ENT_YR_REV_CUST_MTRC` | CASA transaction information aggregated at yearly customer level. | | latest snapshot |
| 10 | `my_eprd_tb_fcc_cdd` | `ENT_REMT_TXN_DTL` | 24 months CASA Remittance (Foreign) transaction information. | | latest snapshot |
| 11 | `my_eprd_tb_fcc_cdd` | `ENT_REMT_CTRY_CNSTY` | 24 months CASA Remittance (Foreign) country list at account level. | | latest snapshot |
| 12 | `my_eprd_tb_fcc_cdd` | `ENT_REMT_CTRY_DIST_CNSTY` | 24 months CASA Remittance (Foreign) country distribution information aggregated at account level. | | latest snapshot |
| 13 | `my_eprd_tb_fcc_cdd` | `ENT_MO_DOM_TXN_SUM` | 24 months CASA domestic transaction aggregated at monthly account level. | | latest snapshot |
| 14 | `my_eprd_tb_fcc_cdd` | `ENT_YR_DOM_CNSTY` | 24 months CASA domestic transaction aggregated at yearly account level. | | latest snapshot |
| 15 | `my_eprd_tb_fcc_cdd` | `ENT_MO_DOM_CNSTY` | 12 months CASA domestic transaction aggregated at monthly account level. | | latest snapshot |
| 16 | `my_eprd_tb_fcc_cdd` | `ENT_YR_REV_ACCT_CNTPTY_TXN_SUM` | 12 months CASA transaction aggregated at account, transaction counterparty level. | | latest snapshot |
| 17 | `my_eprd_tb_fcc_cdd` | `ENT_YR_REV_CUST_CNTPTY_TXN_SUM` | 12 months CASA transaction aggregated at customer, transaction counterparty level. | | latest snapshot |
| 18 | `my_eprd_tb_fcc_cdd` | `ENT_YR_REV_ACCT_CNTPTY_CR_RNK` | Top 10 flagged counterparty information ranked by total credit transactions aggregated at account, counterparty level. | | latest snapshot |
| 19 | `my_eprd_tb_fcc_cdd` | `ENT_YR_REV_CUST_CNTPTY_CR_RNK` | Top 10 flagged counterparty information ranked by total credit transactions aggregated at customer, counterparty level. | | latest snapshot |
| 20 | `my_eprd_tb_fcc_cdd` | `ENT_MO_SUSPC_CC_ASES` | Credit / charge card transactions aggregated at monthly account level for credit/charge cards account under review. | | latest snapshot |
| 21 | `my_eprd_tb_fcc_cdd` | `ENT_MO_SUSPC_LN_HP_ASES` | Information for Loan accounts under review. | | latest snapshot |
| 22 | `my_eprd_tb_fcc_cdd` | `ENT_ACCT_RISK_PRFL` | Account level risk profile with all applicable account level flags. | | latest snapshot |
| 23 | `my_eprd_tb_fcc_cdd` | `ENT_CUST_RISK_PRFL` | Customer level risk profile with all applicable customer level flags. | | latest snapshot |
| 24 | `my_eprd_tb_fcc_cdd` | `AAR_ENT_CUST_PRFL` | Output file with customer level profile information to be consumed by Trinity. | | Historical |

#### Confirmed Existing / Shared Tables & Pending Scope Items (Rows 25–30)

| Table | Schema | Status | Open Items / Specifications |
| :--- | :--- | :--- | :--- |
| **`EXPERIAN_INFO`** | N/A *(Inlined CTE)* | **Confirmed — Inlined CTE (No New Table)** | No standalone `EXPERIAN_INFO` target table in ENT production. Consumed strictly once by `ENT_CUST_PRFL_DLY_SNAP`, implemented as an inlined CTE reading directly from the already-productionized Experian tables `my_eprd_tb_si.si943006_cddc_info_company`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company`, `si943009_cddc_financial_company`, and `si943010_cddc_info_business`. |
| **`WRTUP_REF`** (`s943015_aar_ref_writeup`) | `my_eprd_tb_stg` | **Confirmed — Shared with AAR Individual** | Daily `year/month/day` partition. Pending confirmation of the entity vs. individual row discriminator filter (both pipelines use identical `trigr_col` strings `fl_busn_rule_acct_1_yes`..`10_no`). |
| **`AAR_CUST_REVIEW_SUMMARY`** | `my_eprd_tb_fcc_cdd` | **Pending Confirmation (Shared with Individual)** | Identical 9-column schema (`WRKF_ID`, `UCIF`, `CUST_INFO`, `TA_COMT_CMBN`, `GOS_RSN_CMBN`, `CNCLD`, `FL_WRITEUP`, `FNL_STS`, `V_INST_CD`) as Individual. Confirm write-isolation strategy since Individual runs `INSERT OVERWRITE` on `(year, month, day)` (separate entity table + union, separate schema, or sub-partition). |
| **`ENT_MO_ACCT_ACTV_SUM`** | `my_eprd_tb_fcc_cdd` | **Pending Confirmation** | Present in `AAR_ENTITIES_MAPPING.md` & Dataiku but omitted from the 24 `NEW` table list. Confirm: (1) whether required as a new table, replaced by Individual's `MO_ACCT_ACTV_SUM` / `AAR_ACCT_ACTV_MO_SNAP`, or dropped; (2) target grain — `(acct_num, rview_mo, cntpty, txn_desc, txn_cat)` vs. Individual's 1-row-per-account-month `(cal_dt, gcif, acct_num, rview_mo, cat = 'acct_summ')`. |

### 3.2 Column & Source Mapping — `AAR_ENTITIES_MAPPING.md`
Converted from `AAR_ENTITIES_MAPPING.xlsx`. Contains column-level specifications for AAR Entities tables, including:
- Target schema, target table name, column order, target column name, description, data type, and primary key (`Y`/`N`).
- Production source schema, source table, source column, and transformation/derivation business logic.

### 3.3 UAT Sample Listing — `UAT_listings.csv`
Pipe-delimited (`|`) file containing the 200 entity customers selected for UAT validation:
- **Columns:** `V_UCIF_ID`, `V_CUST_CIF_ID`, `V_PARTY_CLASS`, `WORKFLOW_ID`, `V_WORKFLOW_TYPE`, `WORKFLOW_CREATE_DT`, `TRAN_START_DT`, `TRAN_END_DT` (matches `my_eprd_tb_si.si943002_cddc_aar_case_gcif`).
- **Scope:** 200 rows; 200 unique `V_UCIF_ID`, 200 unique `V_CUST_CIF_ID`, 200 unique `WORKFLOW_ID`; all `V_PARTY_CLASS = 'O'`.
- **Review window:** `TRAN_START_DT = 2025-08-01`, `TRAN_END_DT = 2026-07-31` (prior 12-month window `2024-08-01` to `2025-07-31`; full 24-month window `2024-08-01` to `2026-07-31`).

### 3.4 Curated Dataiku Codebase — `production\`
- **`production\AAR_Entities_Dataiku_Codebase_Curated.md`** — Curated static export of the redeveloped Dataiku project (135 source files).
- **`AAR_Entities_Dataiku_Codebase.md`** — Earlier raw markdown export of the Dataiku project.
- **`production\recipes\`** (115 files reconstructed from `AAR_Entities_Dataiku_Codebase_Curated.md`):
  - 43 `.hive` files, 7 `.sql` files, 1 `.py` file (51 executable recipes).
  - 64 recipe `.json` configuration files (recipe type, shared execution settings, declared inputs, partition dependencies, outputs).
- **`production\zones\`** (20 `.json` files) — Dataiku Flow zone membership (`DATASET`, `RECIPE`, and `shared` objects).

### 3.5 Original Development Codebase — `development\original\`
97 files (95 `.sql`, 1 `.py`, 1 `.json`) organized into 21 numbered folders (awaiting latest corrected code from the team):

| Folder | Scope |
| :--- | :--- |
| `01_Project parameters` | Dataiku project parameter JSON |
| `02_Experian - PROD TEST (manual files will be ingested into REDW)` | Experian company/business consolidation SQL |
| `03_Experian + MDM Cust Acct info` | Entity customer profile & MDM join SQL |
| `04_Base Tables` | Base account and snapshot tables |
| `05_CASA ACTIVITY` | Current & Savings account transaction and domestic activity SQL |
| `06_White list 1 - Bank Initiated` | Bank-initiated-only whitelist SQL |
| `07_White list 2 - Minimal Activity` | Minimal activity whitelist SQL |
| `08_White list 3 - consistency MOD` | Domestic & foreign consistency + eSTR whitelist SQL |
| `09_Business Rule 1 - Annual Deposit` | BR1 annual clean credit vs. annual sales turnover SQL |
| `10_Business Rule 2 - Suspicious Counterparty` | BR2 counterparty matching, watchlist, and ranking SQL |
| `11_Business Rule 3 - Online Gambling Transactions` | BR3 daily online gambling account & customer SQL |
| `12_Business Rule 4 - Outdated Customer Information` | BR4 SSM/Experian status & expiry SQL |
| `13_Business Rule 5 - Foreign Inward Transactions` | BR5 foreign inward remittance SQL |
| `14_Business Rule 6 - Pass Through Account` | BR6 daily/yearly pass-through + low ADB SQL |
| `15_Business Rule 7 - Minimum Paid Up Capital single CP txn` | BR7 low paid-up capital + single connected party SQL |
| `16_Business Rule 8 - New Account Excess Deposit` | BR8 newly incorporated / newly opened 30-day deposit SQL |
| `17_Business Rule 9 - Cash Deposit Threshold` | BR9 monthly CDM cash deposit threshold SQL |
| `18_Business Rule 10 - Pass Through Account` | BR10 daily pass-through spike & cash withdrawal count SQL |
| `19_Business Rule - Non CASA` | Fixed deposits, Loans/HP/Mortgage/Floor Stocking, Credit & Charge cards SQL |
| `20_Business Rule consolidated - acctlevel` | Account-level & customer-level consolidation SQL |
| `21_Comment` | Write-up / narrative generation SQL |

### 3.6 CTE Conversion — `development\cte\`
CTE-based SQL rewrite of `development\original\` containing:
- `aar_entities_prod_params.json` — Runtime parameter file.
- `AAR_Entities_Dev_to_Prod_Lineage_Mapping.xlsx` — Mapping between `development\original\` scripts and `development\cte\` scripts.
- `base_data\` (5 `.sql` + `changes.md.docx`): `01_ent_cust_prfl_dly_snap.sql`, `02_ent_cust_acct_rel_dly_snap.sql`, `03_ent_dv_txn_dtl.sql`, `04_ent_remt_txn_dtl.sql`, `05_ent_dom_txn_24m_sum.sql`.
- `whitelist\` (4 `.sql` + `changes.md.docx`): `01_ent_wl1_bank_init_acct.sql`, `02_ent_wl2_min_actv_acct.sql`, `03_ent_wl3_cnsty_acct.sql`, `04_ent_wl_acct_summary.sql`.
- `business_rules_and_comments\` (14 `.sql` + `changes.md.docx`): `01_ent_br1_excs_anl_dep.sql` through `10_ent_br10_pass_thru_dly.sql`, `11_ent_non_casa_oos_ases.sql`, `12_ent_acct_risk_prfl.sql`, `13_ent_cust_risk_prfl.sql`, `14_ent_aar_cust_review_summary.sql`.

---

## 4. Production Input Tables & Upstream eSTR Definition

### 4.1 Physical Production Source Tables (33 Tables Across 6 Schemas)

| Schema | Tables |
| :--- | :--- |
| `my_eprd_tb_fcc_cdd` (2) | `cdd_mo_acct_bal`, `cdd_mo_acct_lmt` |
| `my_eprd_tb_si` (18) | `si100001_cbs_medtl`, `si106006_svg_safjrn`, `si115002_remt_fttext`, `si115004_remt_iwttext`, `si557001_crr_risk_rating_approval`, `si557005_workflow_instance_mgr`, `si640006_d_cpdcrd`, `si640012_d_cpdstmt`, `si943001_ref_fcc_bank_origin_txn_code`, `si943002_cddc_aar_case_gcif`, `si943004_ref_fcc_sensitive_kw`, `si943006_cddc_info_company`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company`, `si943009_cddc_financial_company`, `si943010_cddc_info_business`, `si943013_ref_cddc_industry_type`, `si943014_ref_fcc_country_list` |
| `my_eprd_tb_stg` (1) | `s943015_aar_ref_writeup` *(shared `WRTUP_REF` with AAR Individual; daily `year/month/day` partition)* |
| `my_eprd_tb_utl` (1) | `tran_ref_core` |
| `my_eprd_td_hdp_transit` (3) | `acct_mo_snap`, `cust_mo_snap`, `prod_mo_snap` |
| `sg_eprd_tb_si` (8) | `si553001_trt_cross_reference`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553014_trt_party_global`, `si553016_trt_party_local`, `si553017_trt_party_party_relationship`, `si553022_trt_party_watchlist_match`, `si553048_trt_industry` |

### 4.2 Upstream eSTR SQL Definition (Ported from Oracle to Hive)
The manual `eSTR_tagging` dataset in Dataiku was extracted from Oracle using the following logic. Both `my_eprd_tb_si.si557005_workflow_instance_mgr` and `my_eprd_tb_si.si557001_crr_risk_rating_approval` are ported to Hive and partitioned by `year/month/day`:

```sql
-- Reference Oracle extraction logic (convert to Hive/Spark SQL with year/month/day partitions):
SELECT
    wim.v_external_instance_id AS WORKFLOWID,
    cr.v_cust_cif_id AS GCIF,
    wim.v_primary_entity_id AS UCIF,
    COALESCE(crra.f_estr_download, 'NA') AS Raise_eSTR,
    CAST(wim.d_updated_dtm AS DATE) AS Date_1
FROM sg_eprd_tb_si.si553014_trt_party_global pg
INNER JOIN sg_eprd_tb_si.si553016_trt_party_local pl
    ON pg.v_ucif_id = pl.v_ucif_id
INNER JOIN sg_eprd_tb_si.si553001_trt_cross_reference cr
    ON pg.v_ucif_id = cr.v_ucif_id
INNER JOIN my_eprd_tb_si.si557005_workflow_instance_mgr wim
    ON wim.v_primary_entity_id = pg.v_ucif_id
LEFT OUTER JOIN my_eprd_tb_si.si557001_crr_risk_rating_approval crra
    ON crra.v_ucif_id = pg.v_ucif_id
WHERE wim.v_extn_column_1 NOT LIKE 'CSC'
  AND wim.v_status = 'COMPLETED'
  AND CAST(wim.d_updated_dtm AS DATE)
      BETWEEN DATE_SUB(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'), CAST('{FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD}' AS INT))
          AND TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
```

Confirmed rules for this eSTR logic:
- Inline as a CTE (Option B — no separate eSTR table) inside `ENT_REMT_CTRY_DIST_CNSTY` and `ENT_ACCT_RISK_PRFL`.
- Filter all 5 tables on `year/month/day`.
- Parameterize the lookback window via `FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD` (e.g., `1278` days).
- Keep `wim.v_extn_column_1 NOT LIKE 'CSC'` as-is.

---

## 5. Confirmed Target Architecture & Conventions

1. **Target Schema:** `my_eprd_tb_fcc_cdd` (separate Entities environment/schema from AAR Individual).
2. **Architecture Pattern:** AAR Individual 2.0 metric-mart + metadata-driven `WRTUP_REF` (`my_eprd_tb_stg.s943015_aar_ref_writeup`) PySpark architecture.
3. **Production Tables Only:** All SQL must reference production Hive tables via `getObjectName("L","<table>","BDC_Hive.<schema>","D","HIVE")` (including materialized production Experian tables `si943006`–`si943010`).
4. **4-File PySpark Package Convention (matching `aar_individual_pyspark\`):**
   - `PKG_<TABLE>/pyspark/PKG_<TABLE>.py`
   - `PKG_<TABLE>/pyspark/PKG_<TABLE>.json` (`Begin_Mapping_Command` + `Load_<TABLE>`)
   - `PKG_<TABLE>/query/PKG_<TABLE>_Begin_Mapping_Command.sql`
   - `PKG_<TABLE>/query/PKG_<TABLE>_Load_<TABLE>.sql` (`INSERT OVERWRITE TABLE ... PARTITION (year, month, day)` + standard `PROCESS_RELATED_COLUMNS`)
5. **Standard Runtime Variables:**
   - `REDW_3B.VAR_MY_VR_UTL_STD`, `REDW_3B.VAR_HDFS_Business_Date_STD`, `REDW_3B.VAR_DAILY_PARTITION_YYYY_STD`, `REDW_3B.VAR_DAILY_PARTITION_MM_STD`, `REDW_3B.VAR_DAILY_PARTITION_DD_STD`, `REDW_3B.VAR_Start_ts`, `REDW_3B.VAR_End_ts`, `REDW_3B.VAR_End_Date`
   - `FCC_DM.VAR_MY_TB_FCC_CDD`, `FCC_DM.VAR_TRAN_START_DT_YYYY_STD`, `FCC_DM.VAR_TRAN_START_DT_MM_STD`, `FCC_DM.VAR_TRAN_START_DT_DD_STD`, `FCC_DM.VAR_TRAN_END_DT_YYYY_STD`, `FCC_DM.VAR_TRAN_END_DT_MM_STD`, `FCC_DM.VAR_TRAN_END_DT_DD_STD`, `FCC_DM.VAR_ESTR_LOOKBACK_DAYS_STD`
   - `SESS_NO`
6. **Confirmed Naming & Primary Key Specifications:**
   - `ENT_MO_ACCT_ACTV_SUM`: include `rview_mo` and `cat` (`'acct_summ'`) in PK.
   - `ENT_MO_DOM_TXN_SUM`: include `rview_mo` in PK.
   - `ENT_REMT_TXN_DTL`: rename `transaction_ref` to `txn_ref`; include `txn_dt` and `txn_ref` in PK.
   - Use `DOM` instead of `DOMESTIC` (`ENT_MO_DOM_TXN_SUM`, `ENT_MO_DOM_CNSTY`, `ENT_YR_DOM_CNSTY`).
   - Use finalized counterparty table names (`ENT_YR_REV_ACCT_CNTPTY_TXN_SUM`, `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`, `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`, `ENT_YR_REV_CUST_CNTPTY_CR_RNK`).
   - Use `AAR_ENT_CUST_PRFL` (Historical retention for Trinity).
   - Use `WRTUP_REF` (`my_eprd_tb_stg.s943015_aar_ref_writeup`) shared with AAR Individual.
   - Include `ENT_DLY_CUST_TXN_SUM` for daily customer-level aggregation.
   - Add unique joining key (`ucif` + `workflow_id`) on `ENT_CUST_PRFL_DLY_SNAP`.
   - Extend `ENT_DV_TXN_DTL` from 12 months to 24 months (retaining 12-month scope on downstream 12-month consumers).

---

## 6. Local Validation Environment Specification (`local_test\`)

- **Runtime:** Python 3.7.9 + PySpark 2.4.8 (JDK 8 + Hadoop `winutils.exe` on Windows).
- **Data Folder Structure:**
  - `data\inputs\<schema>\<table>.parquet` — 200-UCIF extracts derived from `UAT_listings.csv` (`2025-08-01` to `2026-07-31`; 24-month window `2024-08-01` to `2026-07-31`; full lookup/reference tables; retaining `year`, `month`, `day`, `me_dt` partition columns).
  - `data\interim\<schema>\<table>.parquet` — Interim PySpark package outputs.
  - `data\final\<schema>\<table>.parquet` — Final presentation outputs for comparison against Dataiku baselines.
- **Harness Files in `aar_entities\local_test\`:** `run_local_pipeline.py`, `validate_and_diff.py`, `test_params.json`, `requirements.txt`, `README.md`.
