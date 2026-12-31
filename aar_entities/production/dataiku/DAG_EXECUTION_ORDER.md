# AAR Entities — Production Dataiku Codebase (DAG Execution Order)

Reconstructed verbatim from `AAR_Entities_Production_Codebase_Full.md` into `production/dataiku/` with numbered zone subfolders and numbered recipe SQL/script files reflecting the **17-level recipe Directed Acyclic Graph (DAG)**.

- **Total Zones:** 26 (`01`–`19` core execution flow; `20`–`26` KIV / diagnostic / deprecated / unassigned / empty)
- **Total Recipes:** 81 (59 Hive SQL + 7 SQL Query = 66 .sql, 2 .py, 13 .sync; each paired with .json config)
- **Total Datasets:** 137 (stored as structured .json inside each zone's datasets/ folder)
- **Project Variables:** `variables.json` (root + inside every zone folder; single-quoted year/month/day values normalized to valid JSON)

> **Cross-Zone Dataiku DAG Notes:** The recipe-level graph is **100% acyclic** (81/81 recipes across 17 levels). Two Dataiku zones contain recipes at multiple DAG levels creating zone-level back-edges: (1) `06_SOURCE_TABLES_TMP_UAT` runs UAT snapshot extracts at Level 0 before `08_CUST_PRFL_DLY_SNAP` (Level 2) and UAT helper recipes (`review_acct_uat` / `annual_adb_uat`) at Levels 3–5 before `09_CUST_ACCT_REL_DLY_SNAP` (Level 6); (2) `23_Delete_Later` holds legacy `ENT_DV_TXN_DTL` (Level 8, still wired as input to `14_TXN_Zone`, `15_CNTPTY_TXN`, `18_FINAL_OUTPUT`, and `20_Consistency_Zone_KIV` in Dataiku JSON while `11_ENT_DV_TXN_DTL` holds its replacement `ENT_DV_TXN_DTL_NEW`).

## Zone Execution Summary

| Order | Zone Folder | Original Zone | Category | DAG Levels | Recipes | Datasets |
| :---: | :--- | :--- | :--- | :---: | :---: | :---: |
| 01 | `01_Source_Table_REDW/` | Source Table - REDW | Core Pipeline (Sources) | L0 | 2 | 36 |
| 02 | `02_Source_Table_Manual/` | Source Table - Manual | Core Pipeline (Sources) | L0 | 4 | 9 |
| 03 | `03_EXPERIAN_INFO_PROD/` | EXPERIAN_INFO_PROD | Core Pipeline (Base Staging) | L0 | 1 | 1 |
| 04 | `04_EXPERIAN_INFO/` | EXPERIAN_INFO | Legacy Experian Staging | L0–L1 | 8 | 15 |
| 05 | `05_ESTR_MANUAL_TMP/` | ESTR MANUAL TMP | Legacy eSTR Staging | L0–L1 | 2 | 5 |
| 06 | `06_SOURCE_TABLES_TMP_UAT/` | SOURCE TABLES TMP - UAT | UAT Staging (Multi-Level L0-L5) | L0–L5 | 6 | 9 |
| 07 | `07_TEST/` | TEST | Control Staging | L0 | 1 | 1 |
| 08 | `08_CUST_PRFL_DLY_SNAP/` | CUST_PRFL_DLY_SNAP | Core Pipeline (Customer Profile) | L2 | 1 | 2 |
| 09 | `09_CUST_ACCT_REL_DLY_SNAP/` | CUST_ACCT_REL_DLY_SNAP | Core Pipeline (Customer-Account Spine) | L6 | 1 | 1 |
| 10 | `10_ENT_ACCT_REV_REF/` | ENT_ACCT_REV_REF | Core Pipeline (Review Month Spine) | L7 | 1 | 1 |
| 11 | `11_ENT_DV_TXN_DTL/` | ENT_DV_TXN_DTL | Core Pipeline (CASA Transactions) | L7 | 1 | 1 |
| 12 | `12_ENT_MO_SUSPC_CARD_ASES/` | ENT_MO_SUSPC_CARD_ASES | Core Pipeline (Non-CASA Cards) | L7 | 1 | 1 |
| 13 | `13_MO_SUSPC_LN_HP_ASES/` | MO_SUSPC_LN_HP_ASES | Core Pipeline (Non-CASA Loans/HP) | L7 | 1 | 1 |
| 14 | `14_TXN_Zone/` | TXN Zone | Core Pipeline (Daily/Monthly/Yearly Metrics) | L9–L11 | 5 | 5 |
| 15 | `15_CNTPTY_TXN/` | CNTPTY TXN | Core Pipeline (Counterparty Metrics & Rank) | L9–L11 | 4 | 4 |
| 16 | `16_ENT_ACCT_RISK_PRFL/` | ENT_ACCT_RISK_PRFL | Core Pipeline (Account Risk Profile) | L11 | 1 | 1 |
| 17 | `17_END_CUST_RISK_PRFL/` | END_CUST_RISK_PRFL | Core Pipeline (Customer Risk Profile) | L12 | 1 | 1 |
| 18 | `18_FINAL_OUTPUT/` | FINAL_OUTPUT | Core Pipeline (Presentation & Comments) | L9–L15 | 7 | 7 |
| 19 | `19_Output_folder/` | Output folder | Core Pipeline (Export) | L16 | 1 | 0 |
| 20 | `20_Consistency_Zone_KIV/` | Consistency Zone - KIV | Deferred / KIV (WL4 Consistency) | L7–L10 | 6 | 6 |
| 21 | `21_SDM_Zone/` | SDM Zone | Diagnostic / Ad-hoc Testing | L7 | 9 | 9 |
| 22 | `22_SM_TEST/` | SM -TEST | Diagnostic / Ad-hoc Testing | L7 | 1 | 1 |
| 23 | `23_Delete_Later/` | Delete Later | Deprecated / Legacy Recipes | L3–L12 | 14 | 14 |
| 24 | `24_Unassigned_to_a_zone/` | Unassigned to a zone | Unassigned Objects | L0 | 2 | 6 |
| 25 | `25_ENT_MO_ACCT_ACTV_SUM/` | ENT_MO_ACCT_ACTV_SUM | Empty Zone | — | 0 | 0 |
| 26 | `26_Default/` | Default | Empty Zone | — | 0 | 0 |

## Per-Zone Recipe Execution Order

### `01_Source_Table_REDW/` (Source Table - REDW)

1. `01_compute_mo_acct_bal_hive.sql` (**L0**, `sql_query`) — Inputs: `MO_ACCT_BAL` → Outputs: `mo_acct_bal_hive`
2. `02_compute_mo_acct_lmt_hive.sql` (**L0**, `sql_query`) — Inputs: `MO_ACCT_LMT` → Outputs: `mo_acct_lmt_hive`

### `02_Source_Table_Manual/` (Source Table - Manual)

1. `01_compute_country_list_hive.sync` (**L0**, `sync`) — Inputs: `country_list` → Outputs: `country_list_hive`
2. `02_compute_gcif_listing.sync` (**L0**, `sync`) — Inputs: `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026` → Outputs: `gcif_listing`
3. `03_compute_Sensitive_Keywords_hive.sync` (**L0**, `sync`) — Inputs: `Sensitive_Keywords` → Outputs: `Sensitive_Keywords_hive`
4. `04_compute_WRTUP_REF_COPY.sync` (**L0**, `sync`) — Inputs: `WRTUP_REF` → Outputs: `WRTUP_REF_COPY`

### `03_EXPERIAN_INFO_PROD/` (EXPERIAN_INFO_PROD)

1. `01_compute_EXPERIAN_INFO_PROD_TEST.sql` (**L0**, `hive`) — Inputs: `si943006_cddc_info_company, si943010_cddc_info_business, si943007_cddc_officer_company, si943008_cddc_shareholder_company, si943009_cddc_financial_company` → Outputs: `EXPERIAN_INFO_PROD_TEST`

### `04_EXPERIAN_INFO/` (EXPERIAN_INFO)

1. `01_compute_CDDC_BRANCH_BUSINESS.sync` (**L0**, `sync`) — Inputs: `CDDC_BRANCH_BUSINESS_20261028` → Outputs: `CDDC_BRANCH_BUSINESS`
2. `02_compute_CDDC_FINANCIAL_COMPANY.sync` (**L0**, `sync`) — Inputs: `CDDC_FINANCIAL_COMPANY_20261028` → Outputs: `CDDC_FINANCIAL_COMPANY`
3. `03_compute_CDDC_INFO_BUSINESS.sync` (**L0**, `sync`) — Inputs: `CDDC_INFO_BUSINESS_20261028` → Outputs: `CDDC_INFO_BUSINESS`
4. `04_compute_CDDC_INFO_COMPANY.sync` (**L0**, `sync`) — Inputs: `CDDC_INFO_COMPANY_20261028` → Outputs: `CDDC_INFO_COMPANY`
5. `05_compute_CDDC_OFFICER_COMPANY.sync` (**L0**, `sync`) — Inputs: `CDDC_OFFICER_COMPANY_20261028` → Outputs: `CDDC_OFFICER_COMPANY`
6. `06_compute_CDDC_OWNER_BUSINESS.sync` (**L0**, `sync`) — Inputs: `CDDC_OWNER_BUSINESS_20261028` → Outputs: `CDDC_OWNER_BUSINESS`
7. `07_compute_CDDC_SHAREHOLDER_COMPANY.sync` (**L0**, `sync`) — Inputs: `CDDC_SHAREHOLDER_COMPANY_20261028` → Outputs: `CDDC_SHAREHOLDER_COMPANY`
8. `08_compute_experian_info.sql` (**L1**, `hive`) — Inputs: `CDDC_FINANCIAL_COMPANY, CDDC_INFO_COMPANY, CDDC_OFFICER_COMPANY, CDDC_SHAREHOLDER_COMPANY, CDDC_BRANCH_BUSINESS, CDDC_INFO_BUSINESS, CDDC_OWNER_BUSINESS` → Outputs: `experian_info`

### `05_ESTR_MANUAL_TMP/` (ESTR MANUAL TMP)

1. `01_compute_eSTR_tagging_copy.sync` (**L0**, `sync`) — Inputs: `eSTR_tagging` → Outputs: `eSTR_tagging_copy`
2. `02_compute_historical_estr_custlvl.sql` (**L1**, `hive`) — Inputs: `eSTR_tagging_copy` → Outputs: `historical_estr_custlvl`

### `06_SOURCE_TABLES_TMP_UAT/` (SOURCE TABLES TMP - UAT)

1. `01_compute_acct_mo_snap_hive_uat.sql` (**L0**, `sql_query`) — Inputs: `ACCT_MO_SNAP_UAT` → Outputs: `acct_mo_snap_hive_uat`
2. `02_compute_cust_mo_snap_hive_uat.sql` (**L0**, `sql_query`) — Inputs: `CUST_MO_SNAP_UAT` → Outputs: `cust_mo_snap_hive_uat`
3. `03_compute_prod_mo_snap_hive_uat.sql` (**L0**, `sql_query`) — Inputs: `PROD_MO_SNAP_UAT` → Outputs: `prod_mo_snap_hive_uat`
4. `04_compute_review_acct_uat.sql` (**L3**, `hive`) — Inputs: `CUST_PRFL_DLY_SNAP, acct_mo_snap_hive_uat` → Outputs: `review_acct_uat`
5. `05_compute_review_acct_uat_teradata.py` (**L4**, `python`) — Inputs: `review_acct_uat` → Outputs: `review_acct_uat_teradata`
6. `06_compute_annual_adb_uat.sql` (**L5**, `sql_query`) — Inputs: `review_acct_uat_teradata, MO_ACCT_BAL` → Outputs: `annual_adb_uat`

### `07_TEST/` (TEST)

1. `01_compute_BUSINESS_DATE_CONTROL_HIVE2.sync` (**L0**, `sync`) — Inputs: `BUSINESS_DATE_CONTROL` → Outputs: `BUSINESS_DATE_CONTROL_HIVE`

### `08_CUST_PRFL_DLY_SNAP/` (CUST_PRFL_DLY_SNAP)

1. `01_compute_CUST_PRFL_DLY_SNAP.sql` (**L2**, `hive`) — Inputs: `si943002_cddc_aar_case_gcif, si553014_trt_party_global, si553016_trt_party_local, cust_mo_snap, BUSINESS_DATE_CONTROL_HIVE, si553048_trt_industry, si553004_trt_party_corp_profile, si553013_trt_party_financials, si553017_trt_party_party_relationship, experian_info, gcif_listing, cust_mo_snap_hive_uat, si943013_ref_cddc_industry_type, historical_estr_custlvl` → Outputs: `CUST_PRFL_DLY_SNAP`

### `09_CUST_ACCT_REL_DLY_SNAP/` (CUST_ACCT_REL_DLY_SNAP)

1. `01_compute_CUST_ACCT_REL_DLY_SNAP.sql` (**L6**, `hive`) — Inputs: `prod_mo_snap, cdd_mo_acct_bal, acct_mo_snap, prod_mo_snap_hive_uat, acct_mo_snap_hive_uat, mo_acct_bal_hive, annual_adb_uat, CUST_PRFL_DLY_SNAP` → Outputs: `CUST_ACCT_REL_DLY_SNAP`

### `10_ENT_ACCT_REV_REF/` (ENT_ACCT_REV_REF)

1. `01_compute_ENT_ACCT_REV_REF.sql` (**L7**, `hive`) — Inputs: `CUST_ACCT_REL_DLY_SNAP` → Outputs: `ENT_ACCT_REV_REF`

### `11_ENT_DV_TXN_DTL/` (ENT_DV_TXN_DTL)

1. `01_compute_ENT_DV_TXN_DTL_NEW.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, si106006_svg_safjrn, tran_ref_core, si943004_ref_fcc_sensitive_kw, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP` → Outputs: `ENT_DV_TXN_DTL_NEW`

### `12_ENT_MO_SUSPC_CARD_ASES/` (ENT_MO_SUSPC_CARD_ASES)

1. `01_compute_ENT_MO_SUSPC_CARD_ASES.sql` (**L7**, `hive`) — Inputs: `CUST_ACCT_REL_DLY_SNAP, si640012_d_cpdstmt, si640006_d_cpdcrd` → Outputs: `ENT_MO_SUSPC_CC_ASES`

### `13_MO_SUSPC_LN_HP_ASES/` (MO_SUSPC_LN_HP_ASES)

1. `01_compute_ENT_MO_SUSPC_LN_HP_ASES.sql` (**L7**, `hive`) — Inputs: `mo_acct_bal_transit, mo_acct_lmt_transit, CUST_ACCT_REL_DLY_SNAP, mo_acct_bal_hive, mo_acct_lmt_hive, cdd_mo_acct_bal` → Outputs: `ENT_MO_SUSPC_LN_HP_ASES`

### `14_TXN_Zone/` (TXN Zone)

1. `01_compute_ENT_DLY_ACCT_TXN_SUM.sql` (**L9**, `hive`) — Inputs: `ENT_DV_TXN_DTL, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_DLY_ACCT_TXN_SUM`
2. `02_compute_ENT_MO_REV_ACCT_MTRC.sql` (**L9**, `hive`) — Inputs: `ENT_ACCT_REV_REF, ENT_DV_TXN_DTL, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_MO_REV_ACCT_MTRC`
3. `03_compute_ENT_DLY_CUST_TXN_SUM.sql` (**L10**, `hive`) — Inputs: `ENT_DLY_ACCT_TXN_SUM` → Outputs: `ENT_DLY_CUST_TXN_SUM`
4. `04_compute_ENT_YR_REV_ACCT_MTRC.sql` (**L10**, `hive`) — Inputs: `ENT_MO_REV_ACCT_MTRC` → Outputs: `ENT_YR_REV_ACCT_MTRC`
5. `05_compute_ENT_YR_REV_CUST_MTRC.sql` (**L11**, `hive`) — Inputs: `ENT_YR_REV_ACCT_MTRC, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_YR_REV_CUST_MTRC`

### `15_CNTPTY_TXN/` (CNTPTY TXN)

1. `01_compute_ENT_YR_REV_CNTPTY_TXN_SUM.sql` (**L9**, `hive`) — Inputs: `ENT_DV_TXN_DTL, cust_mo_snap, si553016_trt_party_local, si553048_trt_industry, si553022_trt_party_watchlist_match, cust_mo_snap_hive_uat` → Outputs: `ENT_YR_REV_CNTPTY_TXN_SUM`
2. `02_compute_ENT_YR_REV_CNTPTY_CR_RNK.sql` (**L10**, `hive`) — Inputs: `ENT_YR_REV_CNTPTY_TXN_SUM` → Outputs: `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
3. `03_compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.sql` (**L10**, `hive`) — Inputs: `ENT_YR_REV_CNTPTY_TXN_SUM` → Outputs: `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
4. `04_compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.sql` (**L11**, `hive`) — Inputs: `ENT_YR_REV_CUST_CNTPTY_TXN_SUM` → Outputs: `ENT_YR_REV_CUST_CNTPTY_CR_RNK`

### `16_ENT_ACCT_RISK_PRFL/` (ENT_ACCT_RISK_PRFL)

1. `01_compute_ENT_ACCT_RISK_PRFL.sql` (**L11**, `hive`) — Inputs: `CUST_PRFL_DLY_SNAP, CUST_ACCT_REL_DLY_SNAP, ENT_YR_REV_ACCT_MTRC, ENT_DLY_ACCT_TXN_SUM, ENT_MO_REV_ACCT_MTRC, ENT_MO_SUSPC_CC_ASES, ENT_MO_SUSPC_LN_HP_ASES, ENT_YR_REV_ACCT_CNTPTY_CR_RNK` → Outputs: `ENT_ACCT_RISK_PRFL`

### `17_END_CUST_RISK_PRFL/` (END_CUST_RISK_PRFL)

1. `01_compute_ENT_CUST_RISK_PRFL.sql` (**L12**, `hive`) — Inputs: `CUST_PRFL_DLY_SNAP, ENT_ACCT_RISK_PRFL, ENT_YR_REV_CUST_CNTPTY_CR_RNK, ENT_DLY_CUST_TXN_SUM, ENT_YR_REV_CUST_MTRC` → Outputs: `ENT_CUST_RISK_PRFL`

### `18_FINAL_OUTPUT/` (FINAL_OUTPUT)

1. `01_compute_ENT_MO_ACCT_ACTV_SUM.sql` (**L9**, `hive`) — Inputs: `ENT_DV_TXN_DTL, ENT_ACCT_REV_REF` → Outputs: `ENT_MO_ACCT_ACTV_SUM`
2. `02_compute_ENT_GENERATED_RULE.sql` (**L12**, `hive`) — Inputs: `ENT_ACCT_RISK_PRFL, WRTUP_REF_COPY` → Outputs: `ENT_GENERATED_RULE`
3. `03_compute_AAR_ENT_CUST_PROFILE.sql` (**L13**, `hive`) — Inputs: `CUST_PRFL_DLY_SNAP, ENT_CUST_RISK_PRFL, ENT_YR_REV_CUST_MTRC` → Outputs: `AAR_ENT_CUST_PROFILE`
4. `04_compute_CUST_TAGLEVEL_COMMENT.sql` (**L13**, `hive`) — Inputs: `ENT_CUST_RISK_PRFL, WRTUP_REF_COPY` → Outputs: `CUST_TAGLEVEL_COMMENT`
5. `05_compute_ENT_RULE_PIECE.sql` (**L13**, `hive`) — Inputs: `ENT_GENERATED_RULE` → Outputs: `ENT_RULE_PIECE`
6. `06_compute_ENT_ACCT_COMMENT.sql` (**L14**, `hive`) — Inputs: `ENT_RULE_PIECE` → Outputs: `ENT_ACCT_COMMENT`
7. `07_compute_AAR_CUST_REVIEW_SUMMARY.sql` (**L15**, `hive`) — Inputs: `CUST_TAGLEVEL_COMMENT, ENT_ACCT_COMMENT, ENT_CUST_RISK_PRFL` → Outputs: `AAR_CUST_REVIEW_SUMMARY`

### `19_Output_folder/` (Output folder)

1. `01_compute_AneValXv.py` (**L16**, `python`) — Inputs: `AAR_CUST_REVIEW_SUMMARY, AAR_ENT_CUST_PROFILE, ENT_MO_ACCT_ACTV_SUM` → Outputs: `AneValXv`

### `20_Consistency_Zone_KIV/` (Consistency Zone - KIV)

1. `01_compute_ENT_REMT_TXN_DTL.sql` (**L7**, `hive`) — Inputs: `si115002_remt_fttext, si115004_remt_iwttext, country_list_hive, CUST_ACCT_REL_DLY_SNAP, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_REMT_TXN_DTL`
2. `02_compute_ENT_REMT_CTRY_CNSTY.sql` (**L8**, `hive`) — Inputs: `ENT_REMT_TXN_DTL, historical_estr_custlvl` → Outputs: `ENT_REMT_CTRY_CNSTY`
3. `03_compute_ENT_REMT_CTRY_DIST_CNSTY.sql` (**L8**, `hive`) — Inputs: `ENT_REMT_TXN_DTL, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_REMT_CTRY_DIST_CNSTY`
4. `04_compute_ENT_MO_DOM_TXN_SUM.sql` (**L9**, `hive`) — Inputs: `ENT_DV_TXN_DTL, ENT_REMT_TXN_DTL` → Outputs: `ENT_MO_DOM_TXN_SUM`
5. `05_compute_ENT_MO_DOM_CNSTY.sql` (**L10**, `hive`) — Inputs: `ENT_MO_DOM_TXN_SUM, ENT_ACCT_REV_REF, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_MO_DOM_CNSTY`
6. `06_compute_ENT_YR_DOM_CNSTY.sql` (**L10**, `hive`) — Inputs: `ENT_MO_DOM_TXN_SUM, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_YR_DOM_CNSTY`

### `21_SDM_Zone/` (SDM Zone)

1. `01_compute_CA.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `CA`
2. `02_compute_CA_12.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `CA_12`
3. `03_compute_CA_3.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `CA_3`
4. `04_compute_CA2.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `CA2`
5. `05_compute_chech.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `chech`
6. `06_compute_MISSING_CA_TXN.sql` (**L7**, `hive`) — Inputs: `CUST_ACCT_REL_DLY_SNAP` → Outputs: `MISSING_CA_TXN`
7. `07_compute_SA1_Test.sql` (**L7**, `hive`) — Inputs: `CUST_ACCT_REL_DLY_SNAP, si106006_svg_safjrn, si943004_ref_fcc_sensitive_kw, si943001_ref_fcc_bank_origin_txn_code` → Outputs: `SA1_Test`
8. `08_compute_SA2_Test.sql` (**L7**, `hive`) — Inputs: `si943001_ref_fcc_bank_origin_txn_code, si943004_ref_fcc_sensitive_kw, si106006_svg_safjrn, CUST_PRFL_DLY_SNAP, CUST_ACCT_REL_DLY_SNAP` → Outputs: `SA2_Test`
9. `09_compute_SA3_Test.sql` (**L7**, `hive`) — Inputs: `CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw, si943001_ref_fcc_bank_origin_txn_code, si106006_svg_safjrn` → Outputs: `SA3_Test`

### `22_SM_TEST/` (SM -TEST)

1. `01_compute_DV_TXN_DTL_CA_MOD.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw, si943001_ref_fcc_bank_origin_txn_code` → Outputs: `DV_TXN_DTL_CA_MOD`

### `23_Delete_Later/` (Delete Later)

1. `01_compute_cust_prfl_sample.sql` (**L3**, `hive`) — Inputs: `CUST_PRFL_DLY_SNAP` → Outputs: `cust_prfl_sample`
2. `02_compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.sql` (**L7**, `hive`) — Inputs: `cust_prfl_sample, CUST_ACCT_REL_DLY_SNAP` → Outputs: `CUST_ACCT_REL_DLY_SNAP_SAMPLE`
3. `03_compute_ENT_DV_TXN_DTL_CA.sql` (**L7**, `hive`) — Inputs: `si100001_cbs_medtl, tran_ref_core, si943001_ref_fcc_bank_origin_txn_code, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `ENT_DV_TXN_DTL_CA`
4. `04_compute_ENT_DV_TXN_DTL_SA.sql` (**L7**, `hive`) — Inputs: `si106006_svg_safjrn, si943001_ref_fcc_bank_origin_txn_code, Sensitive_Keywords_hive, CUST_ACCT_REL_DLY_SNAP, si943004_ref_fcc_sensitive_kw` → Outputs: `ENT_DV_TXN_DTL_SA`
5. `05_compute_ENT_DV_TXN_DTL.sql` (**L8**, `hive`) — Inputs: `ENT_DV_TXN_DTL_CA, ENT_DV_TXN_DTL_SA, CUST_PRFL_DLY_SNAP` → Outputs: `ENT_DV_TXN_DTL`
6. `06_compute_ENT_MO_DOMESTIC_SA_TXN_SUM.sql` (**L8**, `hive`) — Inputs: `ENT_REMT_TXN_DTL, si106006_svg_safjrn, CUST_ACCT_REL_DLY_SNAP` → Outputs: `ENT_MO_DOMESTIC_SA_TXN_SUM`
7. `07_compute_ENT_MO_DOMESTIC_CA_TXN_SUM.sql` (**L9**, `hive`) — Inputs: `ENT_REMT_TXN_DTL, CUST_ACCT_REL_DLY_SNAP, ENT_DV_TXN_DTL` → Outputs: `ENT_MO_DOMESTIC_CA_TXN_SUM`
8. `08_compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.sql` (**L10**, `hive`) — Inputs: `ENT_MO_DOMESTIC_CA_TXN_SUM, ENT_MO_DOMESTIC_SA_TXN_SUM` → Outputs: `ENT_MO_DOMESTIC_CASA_TXN_SUM`
9. `09_compute_ENT_MO_DOMESTIC_TXN_SUM.sql` (**L10**, `hive`) — Inputs: `ENT_MO_DOMESTIC_CA_TXN_SUM, ENT_MO_DOMESTIC_SA_TXN_SUM` → Outputs: `ENT_MO_DOMESTIC_TXN_SUM`
10. `10_compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.sql` (**L11**, `hive`) — Inputs: `ENT_MO_DOMESTIC_CASA_TXN_SUM` → Outputs: `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`
11. `11_compute_ENT_MO_DOMESTIC_CNSTY.sql` (**L11**, `hive`) — Inputs: `ENT_MO_DOMESTIC_TXN_SUM, ENT_ACCT_REV_REF, historical_estr_custlvl` → Outputs: `ENT_MO_DOMESTIC_CNSTY`
12. `12_compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.sql` (**L11**, `hive`) — Inputs: `ENT_MO_DOMESTIC_CASA_TXN_SUM` → Outputs: `ENT_YR_DOMESTIC_CASA_TXN_SUM`
13. `13_compute_ENT_YR_DOMESTIC_CNSTY.sql` (**L11**, `hive`) — Inputs: `ENT_MO_DOMESTIC_TXN_SUM, historical_estr_custlvl` → Outputs: `ENT_YR_DOMESTIC_CNSTY`
14. `14_compute_domestic_monthly_consistent_ind_acctlevel.sql` (**L12**, `hive`) — Inputs: `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL, ENT_MO_DOMESTIC_CASA_TXN_SUM` → Outputs: `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`

### `24_Unassigned_to_a_zone/` (Unassigned to a zone)

1. `01_compute_acct_mo_snap_hive.sql` (**L0**, `sql_query`) — Inputs: `ACCT_MO_SNAP_MOD` → Outputs: `acct_mo_snap_hive`
2. `02_compute_cust_prfl_dly_snap_mod.sql` (**L0**, `hive`) — Inputs: `AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP` → Outputs: `cust_prfl_dly_snap_mod`

