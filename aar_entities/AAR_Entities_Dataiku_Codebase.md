# AAR Entities — Production Codebase

**Source folder:** `Documents/aar_project/aar_entities/production` (OneDrive of Hardeep Singh)
**Project type:** Dataiku DSS project export (flow recipes + flow zones)
**Compiled:** 27 Dec 2026
**Contents:** 174 files with content across 2 sub-folders (`recipes/`, `zones/`), plus 13 empty `.sync` placeholder files.

> Relevant information only: each recipe's full code is kept verbatim; the Dataiku JSON recipe configs are condensed to type, engine, inputs, outputs and partition dependencies (UI/audit boilerplate dropped). Zone files are condensed to zone name and member objects.

## Table of Contents

1. [Folder Structure](#1-folder-structure)
2. [Flow Zones](#2-flow-zones)
3. [Recipe Lineage Summary](#3-recipe-lineage-summary)
4. [Recipe Code](#4-recipe-code)

## 1. Folder Structure

```text
Documents/aar_project/aar_entities/production/
├── recipes/   (162 files)
│   ├── compute_AAR_CUST_REVIEW_SUMMARY.hive
│   ├── compute_AAR_CUST_REVIEW_SUMMARY.json
│   ├── compute_AAR_ENT_CUST_PROFILE.hive
│   ├── compute_AAR_ENT_CUST_PROFILE.json
│   ├── compute_acct_mo_snap_hive.json
│   ├── compute_acct_mo_snap_hive.sql
│   ├── compute_acct_mo_snap_hive_uat.json
│   ├── compute_acct_mo_snap_hive_uat.sql
│   ├── compute_AneValXv.json
│   ├── compute_AneValXv.py
│   ├── compute_annual_adb_uat.json
│   ├── compute_annual_adb_uat.sql
│   ├── compute_BUSINESS_DATE_CONTROL_HIVE2.json
│   ├── compute_BUSINESS_DATE_CONTROL_HIVE2.sync
│   ├── compute_CA.hive
│   ├── compute_CA.json
│   ├── compute_CA2.hive
│   ├── compute_CA2.json
│   ├── compute_CA_12.hive
│   ├── compute_CA_12.json
│   ├── compute_CA_3.hive
│   ├── compute_CA_3.json
│   ├── compute_CDDC_BRANCH_BUSINESS.json
│   ├── compute_CDDC_BRANCH_BUSINESS.sync
│   ├── compute_CDDC_FINANCIAL_COMPANY.json
│   ├── compute_CDDC_FINANCIAL_COMPANY.sync
│   ├── compute_CDDC_INFO_BUSINESS.json
│   ├── compute_CDDC_INFO_BUSINESS.sync
│   ├── compute_CDDC_INFO_COMPANY.json
│   ├── compute_CDDC_INFO_COMPANY.sync
│   ├── compute_CDDC_OFFICER_COMPANY.json
│   ├── compute_CDDC_OFFICER_COMPANY.sync
│   ├── compute_CDDC_OWNER_BUSINESS.json
│   ├── compute_CDDC_OWNER_BUSINESS.sync
│   ├── compute_CDDC_SHAREHOLDER_COMPANY.json
│   ├── compute_CDDC_SHAREHOLDER_COMPANY.sync
│   ├── compute_chech.hive
│   ├── compute_chech.json
│   ├── compute_country_list_hive.json
│   ├── compute_country_list_hive.sync
│   ├── compute_CUST_ACCT_REL_DLY_SNAP.hive
│   ├── compute_CUST_ACCT_REL_DLY_SNAP.json
│   ├── compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive
│   ├── compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json
│   ├── compute_cust_mo_snap_hive_uat.json
│   ├── compute_cust_mo_snap_hive_uat.sql
│   ├── compute_CUST_PRFL_DLY_SNAP.hive
│   ├── compute_CUST_PRFL_DLY_SNAP.json
│   ├── compute_cust_prfl_dly_snap_mod.hive
│   ├── compute_cust_prfl_dly_snap_mod.json
│   ├── compute_cust_prfl_sample.hive
│   ├── compute_cust_prfl_sample.json
│   ├── compute_CUST_TAGLEVEL_COMMENT.hive
│   ├── compute_CUST_TAGLEVEL_COMMENT.json
│   ├── compute_domestic_monthly_consistent_ind_acctlevel.hive
│   ├── compute_domestic_monthly_consistent_ind_acctlevel.json
│   ├── compute_DV_TXN_DTL_CA_MOD.hive
│   ├── compute_DV_TXN_DTL_CA_MOD.json
│   ├── compute_ENT_ACCT_COMMENT.hive
│   ├── compute_ENT_ACCT_COMMENT.json
│   ├── compute_ENT_ACCT_REV_REF.hive
│   ├── compute_ENT_ACCT_REV_REF.json
│   ├── compute_ENT_ACCT_RISK_PRFL.hive
│   ├── compute_ENT_ACCT_RISK_PRFL.json
│   ├── compute_ENT_CUST_RISK_PRFL.hive
│   ├── compute_ENT_CUST_RISK_PRFL.json
│   ├── compute_ENT_DLY_ACCT_TXN_SUM.hive
│   ├── compute_ENT_DLY_ACCT_TXN_SUM.json
│   ├── compute_ENT_DLY_CUST_TXN_SUM.hive
│   ├── compute_ENT_DLY_CUST_TXN_SUM.json
│   ├── compute_ENT_DV_TXN_DTL.hive
│   ├── compute_ENT_DV_TXN_DTL.json
│   ├── compute_ENT_DV_TXN_DTL_CA.hive
│   ├── compute_ENT_DV_TXN_DTL_CA.json
│   ├── compute_ENT_DV_TXN_DTL_NEW.hive
│   ├── compute_ENT_DV_TXN_DTL_NEW.json
│   ├── compute_ENT_DV_TXN_DTL_SA.hive
│   ├── compute_ENT_DV_TXN_DTL_SA.json
│   ├── compute_ENT_GENERATED_RULE.hive
│   ├── compute_ENT_GENERATED_RULE.json
│   ├── compute_ENT_MO_ACCT_ACTV_SUM.hive
│   ├── compute_ENT_MO_ACCT_ACTV_SUM.json
│   ├── compute_ENT_MO_DOM_CNSTY.hive
│   ├── compute_ENT_MO_DOM_CNSTY.json
│   ├── compute_ENT_MO_DOM_TXN_SUM.hive
│   ├── compute_ENT_MO_DOM_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json
│   ├── compute_ENT_MO_DOMESTIC_CNSTY.hive
│   ├── compute_ENT_MO_DOMESTIC_CNSTY.json
│   ├── compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_TXN_SUM.json
│   ├── compute_ENT_MO_REV_ACCT_MTRC.hive
│   ├── compute_ENT_MO_REV_ACCT_MTRC.json
│   ├── compute_ENT_MO_SUSPC_CARD_ASES.hive
│   ├── compute_ENT_MO_SUSPC_CARD_ASES.json
│   ├── compute_ENT_MO_SUSPC_LN_HP_ASES.hive
│   ├── compute_ENT_MO_SUSPC_LN_HP_ASES.json
│   ├── compute_ENT_REMT_CTRY_CNSTY.hive
│   ├── compute_ENT_REMT_CTRY_CNSTY.json
│   ├── compute_ENT_REMT_CTRY_DIST_CNSTY.hive
│   ├── compute_ENT_REMT_CTRY_DIST_CNSTY.json
│   ├── compute_ENT_REMT_TXN_DTL.hive
│   ├── compute_ENT_REMT_TXN_DTL.json
│   ├── compute_ENT_RULE_PIECE.hive
│   ├── compute_ENT_RULE_PIECE.json
│   ├── compute_ENT_YR_DOM_CNSTY.hive
│   ├── compute_ENT_YR_DOM_CNSTY.json
│   ├── compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive
│   ├── compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json
│   ├── compute_ENT_YR_DOMESTIC_CNSTY.hive
│   ├── compute_ENT_YR_DOMESTIC_CNSTY.json
│   ├── compute_ENT_YR_REV_ACCT_MTRC.hive
│   ├── compute_ENT_YR_REV_ACCT_MTRC.json
│   ├── compute_ENT_YR_REV_CNTPTY_CR_RNK.hive
│   ├── compute_ENT_YR_REV_CNTPTY_CR_RNK.json
│   ├── compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive
│   ├── compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json
│   ├── compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive
│   ├── compute_ENT_YR_REV_CNTPTY_TXN_SUM.json
│   ├── compute_ENT_YR_REV_CUST_MTRC.hive
│   ├── compute_ENT_YR_REV_CUST_MTRC.json
│   ├── compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive
│   ├── compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json
│   ├── compute_eSTR_tagging_copy.json
│   ├── compute_eSTR_tagging_copy.sync
│   ├── compute_experian_info.hive
│   ├── compute_experian_info.json
│   ├── compute_EXPERIAN_INFO_PROD_TEST.hive
│   ├── compute_EXPERIAN_INFO_PROD_TEST.json
│   ├── compute_gcif_listing.json
│   ├── compute_gcif_listing.sync
│   ├── compute_historical_estr_custlvl.hive
│   ├── compute_historical_estr_custlvl.json
│   ├── compute_MISSING_CA_TXN.hive
│   ├── compute_MISSING_CA_TXN.json
│   ├── compute_mo_acct_bal_hive.json
│   ├── compute_mo_acct_bal_hive.sql
│   ├── compute_mo_acct_lmt_hive.json
│   ├── compute_mo_acct_lmt_hive.sql
│   ├── compute_prod_mo_snap_hive_uat.json
│   ├── compute_prod_mo_snap_hive_uat.sql
│   ├── compute_review_acct_uat.hive
│   ├── compute_review_acct_uat.json
│   ├── compute_review_acct_uat_teradata.json
│   ├── compute_review_acct_uat_teradata.py
│   ├── compute_SA1_Test.hive
│   ├── compute_SA1_Test.json
│   ├── compute_SA2_Test.hive
│   ├── compute_SA2_Test.json
│   ├── compute_SA3_Test.hive
│   ├── compute_SA3_Test.json
│   ├── compute_Sensitive_Keywords_hive.json
│   ├── compute_Sensitive_Keywords_hive.sync
│   ├── compute_WRTUP_REF_COPY.json
│   ├── compute_WRTUP_REF_COPY.sync
└── zones/     (25 files)
    ├── 1H1Wrtr.json
    ├── a1svzp6.json
    ├── bzL4sWJ.json
    ├── default.json
    ├── dTDuI1b.json
    ├── groRnDr.json
    ├── HDWU9D9.json
    ├── HTZannn.json
    ├── IP8hsQk.json
    ├── Jk79qUK.json
    ├── JvfIFu6.json
    ├── NEv2Bs4.json
    ├── omFY1DV.json
    ├── paEAF0I.json
    ├── puxrhPx.json
    ├── QUfz3DD.json
    ├── SKF9jRF.json
    ├── SOUYekS.json
    ├── Ureh1P9.json
    ├── vmgjAjK.json
    ├── WdzDGsV.json
    ├── xgaIzr5.json
    ├── Y04VBpe.json
    ├── Y9rcgwX.json
    ├── ydSCrs9.json
```

**File types**

| Extension | Meaning |
|---|---|
| `.hive` | HiveQL recipe code (runs on HiveServer2) |
| `.sql` | SQL recipe code |
| `.py` | Python recipe code |
| `.json` | Dataiku recipe/zone configuration |
| `.sync` | Sync (copy) recipe — empty placeholder; configuration is in the matching `.json` |

## 2. Flow Zones

Path: `Documents/aar_project/aar_entities/production/zones/`

| File | Zone name | Members |
|---|---|---|
| `zones/1H1Wrtr.json` | CNTPTY TXN | `ENT_YR_REV_CNTPTY_TXN_SUM`, `compute_ENT_YR_REV_CNTPTY_TXN_SUM` (recipe), `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL` (recipe), `compute_ENT_YR_REV_CNTPTY_CR_RNK` (recipe), `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL` (recipe), `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`, `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`, `ENT_YR_REV_CUST_CNTPTY_CR_RNK` |
| `zones/a1svzp6.json` | Consistency Zone - KIV | `ENT_REMT_CTRY_CNSTY`, `ENT_REMT_CTRY_DIST_CNSTY`, `compute_ENT_REMT_CTRY_DIST_CNSTY` (recipe), `compute_ENT_REMT_CTRY_CNSTY` (recipe), `compute_ENT_REMT_TXN_DTL` (recipe), `ENT_REMT_TXN_DTL`, `ENT_MO_DOM_TXN_SUM`, `compute_ENT_MO_DOM_TXN_SUM` (recipe), `ENT_YR_DOM_CNSTY`, `compute_ENT_YR_DOM_CNSTY` (recipe), `ENT_MO_DOM_CNSTY`, `compute_ENT_MO_DOM_CNSTY` (recipe) |
| `zones/bzL4sWJ.json` | ESTR MANUAL TMP | `workflow_instance_mgr`, `crr_risk_rating_approval`, `compute_historical_estr_custlvl` (recipe), `eSTR_tagging_copy`, `compute_eSTR_tagging_copy` (recipe), `eSTR_tagging`, `historical_estr_custlvl` |
| `zones/default.json` | Default | — |
| `zones/dTDuI1b.json` | Source Table - Manual | `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`, `compute_gcif_listing` (recipe), `gcif_listing`, `ACCT`, `Sensitive_Keywords`, `compute_Sensitive_Keywords_hive` (recipe), `Sensitive_Keywords_hive`, `country_list`, `compute_country_list_hive` (recipe), `country_list_hive`, `WRTUP_REF`, `compute_WRTUP_REF_COPY` (recipe), `WRTUP_REF_COPY` |
| `zones/groRnDr.json` | FINAL_OUTPUT | `ENT_GENERATED_RULE`, `compute_ENT_GENERATED_RULE` (recipe), `ENT_RULE_PIECE`, `compute_ENT_RULE_PIECE` (recipe), `ENT_ACCT_COMMENT`, `compute_ENT_ACCT_COMMENT` (recipe), `CUST_TAGLEVEL_COMMENT`, `compute_CUST_TAGLEVEL_COMMENT` (recipe), `compute_AAR_CUST_REVIEW_SUMMARY` (recipe), `AAR_CUST_REVIEW_SUMMARY`, `ENT_MO_ACCT_ACTV_SUM`, `compute_ENT_MO_ACCT_ACTV_SUM` (recipe), `AAR_ENT_CUST_PROFILE`, `compute_AAR_ENT_CUST_PROFILE` (recipe) |
| `zones/HDWU9D9.json` | CUST_ACCT_REL_DLY_SNAP | `CUST_ACCT_REL_DLY_SNAP`, `compute_CUST_ACCT_REL_DLY_SNAP` (recipe) |
| `zones/HTZannn.json` | SOURCE TABLES TMP - UAT | `ACCT_MO_SNAP_UAT`, `PROD_MO_SNAP_UAT`, `CUST_MO_SNAP_UAT`, `cust_mo_snap_hive_uat`, `compute_cust_mo_snap_hive_uat` (recipe), `acct_mo_snap_hive_uat`, `compute_acct_mo_snap_hive_uat` (recipe), `prod_mo_snap_hive_uat`, `compute_prod_mo_snap_hive_uat` (recipe), `review_acct_uat`, `compute_review_acct_uat` (recipe), `review_acct_uat_teradata`, `compute_review_acct_uat_teradata` (recipe), `annual_adb_uat`, `compute_annual_adb_uat` (recipe) |
| `zones/IP8hsQk.json` | SM -TEST | `DV_TXN_DTL_CA_MOD`, `compute_DV_TXN_DTL_CA_MOD` (recipe) |
| `zones/Jk79qUK.json` | EXPERIAN_INFO_PROD | `EXPERIAN_INFO_PROD_TEST`, `compute_EXPERIAN_INFO_PROD_TEST` (recipe) |
| `zones/JvfIFu6.json` | Output folder | `AneValXv` (managed_folder), `compute_AneValXv` (recipe) |
| `zones/NEv2Bs4.json` | MO_SUSPC_LN_HP_ASES | `ENT_MO_SUSPC_LN_HP_ASES`, `compute_ENT_MO_SUSPC_LN_HP_ASES` (recipe) |
| `zones/omFY1DV.json` | Source Table - REDW | `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL`, `si943002_cddc_aar_case_gcif`, `si553016_trt_party_local`, `si553014_trt_party_global`, `acct_mo_snap`, `si640006_d_cpdcrd`, `si640012_d_cpdstmt`, `si109010_loan_ilaext`, `si109012_loan_lnsext`, `prod_mo_snap`, `MO_ACCT_BAL`, `mo_acct_bal_hive`, `compute_mo_acct_bal_hive` (recipe), `si943001_ref_fcc_bank_origin_txn_code_1`, `si943001_ref_fcc_bank_origin_txn_code_2`, `si115004_remt_iwttext`, `si115002_remt_fttext`, `si100001_cbs_medtl`, `MO_ACCT_LMT`, `mo_acct_lmt_hive`, `compute_mo_acct_lmt_hive` (recipe), `si553022_trt_party_watchlist_match`, `cdd_mo_acct_bal`, `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `tran_ref_core`, `si106006_svg_safjrn`, `si943004_ref_fcc_sensitive_kw`, `si553001_trt_cross_reference`, `si943006_cddc_info_company`, `si943010_cddc_info_business`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company` |
| `zones/paEAF0I.json` | ENT_ACCT_RISK_PRFL | `ENT_ACCT_RISK_PRFL`, `compute_ENT_ACCT_RISK_PRFL` (recipe) |
| `zones/puxrhPx.json` | SDM Zone | `CA`, `CA2`, `CA_12`, `compute_CA_12` (recipe), `compute_CA2` (recipe), `compute_CA` (recipe), `CA_3`, `compute_CA_3` (recipe), `chech`, `compute_chech` (recipe), `compute_SA1_Test` (recipe), `SA1_Test`, `SA2_Test`, `compute_SA2_Test` (recipe), `SA3_Test`, `compute_SA3_Test` (recipe), `MISSING_CA_TXN`, `compute_MISSING_CA_TXN` (recipe) |
| `zones/QUfz3DD.json` | EXPERIAN_INFO | `CDDC_INFO_COMPANY_20261028`, `CDDC_OFFICER_COMPANY_20261028`, `CDDC_SHAREHOLDER_COMPANY_20261028`, `CDDC_INFO_BUSINESS_20261028`, `CDDC_BRANCH_BUSINESS_20261028`, `CDDC_OWNER_BUSINESS_20261028`, `CDDC_FINANCIAL_COMPANY_20261028`, `compute_CDDC_BRANCH_BUSINESS` (recipe), `CDDC_BRANCH_BUSINESS`, `compute_CDDC_OFFICER_COMPANY` (recipe), `CDDC_OFFICER_COMPANY`, `compute_CDDC_INFO_COMPANY` (recipe), `CDDC_INFO_COMPANY`, `compute_CDDC_INFO_BUSINESS` (recipe), `CDDC_INFO_BUSINESS`, `compute_CDDC_FINANCIAL_COMPANY` (recipe), `CDDC_FINANCIAL_COMPANY`, `compute_CDDC_OWNER_BUSINESS` (recipe), `CDDC_OWNER_BUSINESS`, `compute_CDDC_SHAREHOLDER_COMPANY` (recipe), `CDDC_SHAREHOLDER_COMPANY`, `experian_info`, `compute_experian_info` (recipe) |
| `zones/SKF9jRF.json` | CUST_PRFL_DLY_SNAP | `CUST_PRFL_DLY_SNAP`, `compute_CUST_PRFL_DLY_SNAP` (recipe), `ENT_CUST_PRFL_DLY_SNAP` |
| `zones/SOUYekS.json` | Delete Later | `ENT_YR_DOMESTIC_CASA_TXN_SUM`, `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM` (recipe), `ENT_MO_DOMESTIC_CASA_TXN_SUM`, `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`, `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL` (recipe), `compute_domestic_monthly_consistent_ind_acctlevel` (recipe), `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM` (recipe), `cust_prfl_sample`, `compute_cust_prfl_sample` (recipe), `CUST_ACCT_REL_DLY_SNAP_SAMPLE`, `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE` (recipe), `ENT_MO_DOMESTIC_SA_TXN_SUM`, `ENT_MO_DOMESTIC_CA_TXN_SUM`, `compute_ENT_MO_DOMESTIC_SA_TXN_SUM` (recipe), `compute_ENT_MO_DOMESTIC_CA_TXN_SUM` (recipe), `compute_ENT_MO_DOMESTIC_TXN_SUM` (recipe), `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_MO_DOMESTIC_CNSTY`, `compute_ENT_MO_DOMESTIC_CNSTY` (recipe), `compute_ENT_YR_DOMESTIC_CNSTY` (recipe), `ENT_YR_DOMESTIC_CNSTY`, `ENT_DV_TXN_DTL`, `compute_ENT_DV_TXN_DTL` (recipe), `ENT_DV_TXN_DTL_SA`, `ENT_DV_TXN_DTL_CA`, `compute_ENT_DV_TXN_DTL_CA` (recipe), `compute_ENT_DV_TXN_DTL_SA` (recipe) |
| `zones/Ureh1P9.json` | END_CUST_RISK_PRFL | `ENT_CUST_RISK_PRFL`, `compute_ENT_CUST_RISK_PRFL` (recipe) |
| `zones/vmgjAjK.json` | TXN Zone | `ENT_DLY_ACCT_TXN_SUM`, `compute_ENT_DLY_ACCT_TXN_SUM` (recipe), `ENT_MO_REV_ACCT_MTRC`, `compute_ENT_MO_REV_ACCT_MTRC` (recipe), `ENT_YR_REV_ACCT_MTRC`, `compute_ENT_YR_REV_ACCT_MTRC` (recipe), `ENT_DLY_CUST_TXN_SUM`, `compute_ENT_DLY_CUST_TXN_SUM` (recipe), `compute_ENT_YR_REV_CUST_MTRC` (recipe), `ENT_YR_REV_CUST_MTRC` |
| `zones/WdzDGsV.json` | ENT_MO_SUSPC_CARD_ASES | `compute_ENT_MO_SUSPC_CARD_ASES` (recipe), `ENT_MO_SUSPC_CC_ASES` |
| `zones/xgaIzr5.json` | ENT_DV_TXN_DTL | `ENT_DV_TXN_DTL_NEW`, `compute_ENT_DV_TXN_DTL_NEW` (recipe) |
| `zones/Y04VBpe.json` | ENT_ACCT_REV_REF | `ENT_ACCT_REV_REF`, `compute_ENT_ACCT_REV_REF` (recipe) |
| `zones/Y9rcgwX.json` | ENT_MO_ACCT_ACTV_SUM | — |
| `zones/ydSCrs9.json` | TEST | `compute_BUSINESS_DATE_CONTROL_HIVE2` (recipe), `BUSINESS_DATE_CONTROL_HIVE` |

## 3. Recipe Lineage Summary

| Recipe | Type | Inputs | Outputs |
|---|---|---|---|
| `compute_AAR_CUST_REVIEW_SUMMARY` | hive | `CUST_TAGLEVEL_COMMENT`, `ENT_ACCT_COMMENT`, `ENT_CUST_RISK_PRFL` | `AAR_CUST_REVIEW_SUMMARY` |
| `compute_AAR_ENT_CUST_PROFILE` | hive | `CUST_PRFL_DLY_SNAP`, `ENT_CUST_RISK_PRFL`, `ENT_YR_REV_CUST_MTRC` | `AAR_ENT_CUST_PROFILE` |
| `compute_acct_mo_snap_hive` | sql_query | `ACCT_MO_SNAP_MOD` | `acct_mo_snap_hive` |
| `compute_acct_mo_snap_hive_uat` | sql_query | `ACCT_MO_SNAP_UAT` | `acct_mo_snap_hive_uat` |
| `compute_AneValXv` | python | `AAR_CUST_REVIEW_SUMMARY`, `AAR_ENT_CUST_PROFILE`, `ENT_MO_ACCT_ACTV_SUM` | `AneValXv` |
| `compute_annual_adb_uat` | sql_query | `review_acct_uat_teradata`, `MO_ACCT_BAL` | `annual_adb_uat` |
| `compute_BUSINESS_DATE_CONTROL_HIVE2` | sync | `BUSINESS_DATE_CONTROL` | `BUSINESS_DATE_CONTROL_HIVE` |
| `compute_CA` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `CA` |
| `compute_CA2` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `CA2` |
| `compute_CA_12` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `CA_12` |
| `compute_CA_3` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `CA_3` |
| `compute_CDDC_BRANCH_BUSINESS` | sync | `CDDC_BRANCH_BUSINESS_20261028` | `CDDC_BRANCH_BUSINESS` |
| `compute_CDDC_FINANCIAL_COMPANY` | sync | `CDDC_FINANCIAL_COMPANY_20261028` | `CDDC_FINANCIAL_COMPANY` |
| `compute_CDDC_INFO_BUSINESS` | sync | `CDDC_INFO_BUSINESS_20261028` | `CDDC_INFO_BUSINESS` |
| `compute_CDDC_INFO_COMPANY` | sync | `CDDC_INFO_COMPANY_20261028` | `CDDC_INFO_COMPANY` |
| `compute_CDDC_OFFICER_COMPANY` | sync | `CDDC_OFFICER_COMPANY_20261028` | `CDDC_OFFICER_COMPANY` |
| `compute_CDDC_OWNER_BUSINESS` | sync | `CDDC_OWNER_BUSINESS_20261028` | `CDDC_OWNER_BUSINESS` |
| `compute_CDDC_SHAREHOLDER_COMPANY` | sync | `CDDC_SHAREHOLDER_COMPANY_20261028` | `CDDC_SHAREHOLDER_COMPANY` |
| `compute_chech` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `chech` |
| `compute_country_list_hive` | sync | `country_list` | `country_list_hive` |
| `compute_CUST_ACCT_REL_DLY_SNAP` | hive | `prod_mo_snap`, `cdd_mo_acct_bal`, `acct_mo_snap`, `prod_mo_snap_hive_uat`, `acct_mo_snap_hive_uat`, `mo_acct_bal_hive`, `annual_adb_uat`, `CUST_PRFL_DLY_SNAP` | `CUST_ACCT_REL_DLY_SNAP` |
| `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE` | hive | `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP` | `CUST_ACCT_REL_DLY_SNAP_SAMPLE` |
| `compute_cust_mo_snap_hive_uat` | sql_query | `CUST_MO_SNAP_UAT` | `cust_mo_snap_hive_uat` |
| `compute_CUST_PRFL_DLY_SNAP` | hive | `si943002_cddc_aar_case_gcif`, `si553014_trt_party_global`, `si553016_trt_party_local`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL_HIVE`, `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `experian_info`, `gcif_listing`, `cust_mo_snap_hive_uat`, `si943013_ref_cddc_industry_type`, `historical_estr_custlvl` | `CUST_PRFL_DLY_SNAP` |
| `compute_cust_prfl_dly_snap_mod` | hive | `AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP` | `cust_prfl_dly_snap_mod` |
| `compute_cust_prfl_sample` | hive | `CUST_PRFL_DLY_SNAP` | `cust_prfl_sample` |
| `compute_CUST_TAGLEVEL_COMMENT` | hive | `ENT_CUST_RISK_PRFL`, `WRTUP_REF_COPY` | `CUST_TAGLEVEL_COMMENT` |
| `compute_domestic_monthly_consistent_ind_acctlevel` | hive | `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_MO_DOMESTIC_CASA_TXN_SUM` | `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL` |
| `compute_DV_TXN_DTL_CA_MOD` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code` | `DV_TXN_DTL_CA_MOD` |
| `compute_ENT_ACCT_COMMENT` | hive | `ENT_RULE_PIECE` | `ENT_ACCT_COMMENT` |
| `compute_ENT_ACCT_REV_REF` | hive | `CUST_ACCT_REL_DLY_SNAP` | `ENT_ACCT_REV_REF` |
| `compute_ENT_ACCT_RISK_PRFL` | hive | `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_YR_REV_ACCT_MTRC`, `ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_MO_SUSPC_CC_ASES`, `ENT_MO_SUSPC_LN_HP_ASES`, `ENT_YR_REV_ACCT_CNTPTY_CR_RNK` | `ENT_ACCT_RISK_PRFL` |
| `compute_ENT_CUST_RISK_PRFL` | hive | `CUST_PRFL_DLY_SNAP`, `ENT_ACCT_RISK_PRFL`, `ENT_YR_REV_CUST_CNTPTY_CR_RNK`, `ENT_DLY_CUST_TXN_SUM`, `ENT_YR_REV_CUST_MTRC` | `ENT_CUST_RISK_PRFL` |
| `compute_ENT_DLY_ACCT_TXN_SUM` | hive | `ENT_DV_TXN_DTL`, `CUST_PRFL_DLY_SNAP` | `ENT_DLY_ACCT_TXN_SUM` |
| `compute_ENT_DLY_CUST_TXN_SUM` | hive | `ENT_DLY_ACCT_TXN_SUM` | `ENT_DLY_CUST_TXN_SUM` |
| `compute_ENT_DV_TXN_DTL` | hive | `ENT_DV_TXN_DTL_CA`, `ENT_DV_TXN_DTL_SA`, `CUST_PRFL_DLY_SNAP` | `ENT_DV_TXN_DTL` |
| `compute_ENT_DV_TXN_DTL_CA` | hive | `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `ENT_DV_TXN_DTL_CA` |
| `compute_ENT_DV_TXN_DTL_NEW` | hive | `si100001_cbs_medtl`, `si106006_svg_safjrn`, `tran_ref_core`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP` | `ENT_DV_TXN_DTL_NEW` |
| `compute_ENT_DV_TXN_DTL_SA` | hive | `si106006_svg_safjrn`, `si943001_ref_fcc_bank_origin_txn_code`, `Sensitive_Keywords_hive`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw` | `ENT_DV_TXN_DTL_SA` |
| `compute_ENT_GENERATED_RULE` | hive | `ENT_ACCT_RISK_PRFL`, `WRTUP_REF_COPY` | `ENT_GENERATED_RULE` |
| `compute_ENT_MO_ACCT_ACTV_SUM` | hive | `ENT_DV_TXN_DTL`, `ENT_ACCT_REV_REF` | `ENT_MO_ACCT_ACTV_SUM` |
| `compute_ENT_MO_DOM_CNSTY` | hive | `ENT_MO_DOM_TXN_SUM`, `ENT_ACCT_REV_REF`, `CUST_PRFL_DLY_SNAP` | `ENT_MO_DOM_CNSTY` |
| `compute_ENT_MO_DOM_TXN_SUM` | hive | `ENT_DV_TXN_DTL`, `ENT_REMT_TXN_DTL` | `ENT_MO_DOM_TXN_SUM` |
| `compute_ENT_MO_DOMESTIC_CA_TXN_SUM` | hive | `ENT_REMT_TXN_DTL`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_DV_TXN_DTL` | `ENT_MO_DOMESTIC_CA_TXN_SUM` |
| `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM` | hive | `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM` | `ENT_MO_DOMESTIC_CASA_TXN_SUM` |
| `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL` | hive | `ENT_MO_DOMESTIC_CASA_TXN_SUM` | `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL` |
| `compute_ENT_MO_DOMESTIC_CNSTY` | hive | `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_ACCT_REV_REF`, `historical_estr_custlvl` | `ENT_MO_DOMESTIC_CNSTY` |
| `compute_ENT_MO_DOMESTIC_SA_TXN_SUM` | hive | `ENT_REMT_TXN_DTL`, `si106006_svg_safjrn`, `CUST_ACCT_REL_DLY_SNAP` | `ENT_MO_DOMESTIC_SA_TXN_SUM` |
| `compute_ENT_MO_DOMESTIC_TXN_SUM` | hive | `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM` | `ENT_MO_DOMESTIC_TXN_SUM` |
| `compute_ENT_MO_REV_ACCT_MTRC` | hive | `ENT_ACCT_REV_REF`, `ENT_DV_TXN_DTL`, `CUST_PRFL_DLY_SNAP` | `ENT_MO_REV_ACCT_MTRC` |
| `compute_ENT_MO_SUSPC_CARD_ASES` | hive | `CUST_ACCT_REL_DLY_SNAP`, `si640012_d_cpdstmt`, `si640006_d_cpdcrd` | `ENT_MO_SUSPC_CC_ASES` |
| `compute_ENT_MO_SUSPC_LN_HP_ASES` | hive | `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `CUST_ACCT_REL_DLY_SNAP`, `mo_acct_bal_hive`, `mo_acct_lmt_hive`, `cdd_mo_acct_bal` | `ENT_MO_SUSPC_LN_HP_ASES` |
| `compute_ENT_REMT_CTRY_CNSTY` | hive | `ENT_REMT_TXN_DTL`, `historical_estr_custlvl` | `ENT_REMT_CTRY_CNSTY` |
| `compute_ENT_REMT_CTRY_DIST_CNSTY` | hive | `ENT_REMT_TXN_DTL`, `CUST_PRFL_DLY_SNAP` | `ENT_REMT_CTRY_DIST_CNSTY` |
| `compute_ENT_REMT_TXN_DTL` | hive | `si115002_remt_fttext`, `si115004_remt_iwttext`, `country_list_hive`, `CUST_ACCT_REL_DLY_SNAP`, `CUST_PRFL_DLY_SNAP` | `ENT_REMT_TXN_DTL` |
| `compute_ENT_RULE_PIECE` | hive | `ENT_GENERATED_RULE` | `ENT_RULE_PIECE` |
| `compute_ENT_YR_DOM_CNSTY` | hive | `ENT_MO_DOM_TXN_SUM`, `CUST_PRFL_DLY_SNAP` | `ENT_YR_DOM_CNSTY` |
| `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM` | hive | `ENT_MO_DOMESTIC_CASA_TXN_SUM` | `ENT_YR_DOMESTIC_CASA_TXN_SUM` |
| `compute_ENT_YR_DOMESTIC_CNSTY` | hive | `ENT_MO_DOMESTIC_TXN_SUM`, `historical_estr_custlvl` | `ENT_YR_DOMESTIC_CNSTY` |
| `compute_ENT_YR_REV_ACCT_MTRC` | hive | `ENT_MO_REV_ACCT_MTRC` | `ENT_YR_REV_ACCT_MTRC` |
| `compute_ENT_YR_REV_CNTPTY_CR_RNK` | hive | `ENT_YR_REV_CNTPTY_TXN_SUM` | `ENT_YR_REV_ACCT_CNTPTY_CR_RNK` |
| `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL` | hive | `ENT_YR_REV_CUST_CNTPTY_TXN_SUM` | `ENT_YR_REV_CUST_CNTPTY_CR_RNK` |
| `compute_ENT_YR_REV_CNTPTY_TXN_SUM` | hive | `ENT_DV_TXN_DTL`, `cust_mo_snap`, `si553016_trt_party_local`, `si553048_trt_industry`, `si553022_trt_party_watchlist_match`, `cust_mo_snap_hive_uat` | `ENT_YR_REV_CNTPTY_TXN_SUM` |
| `compute_ENT_YR_REV_CUST_MTRC` | hive | `ENT_YR_REV_ACCT_MTRC`, `CUST_PRFL_DLY_SNAP` | `ENT_YR_REV_CUST_MTRC` |
| `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL` | hive | `ENT_YR_REV_CNTPTY_TXN_SUM` | `ENT_YR_REV_CUST_CNTPTY_TXN_SUM` |
| `compute_eSTR_tagging_copy` | sync | `eSTR_tagging` | `eSTR_tagging_copy` |
| `compute_experian_info` | hive | `CDDC_FINANCIAL_COMPANY`, `CDDC_INFO_COMPANY`, `CDDC_OFFICER_COMPANY`, `CDDC_SHAREHOLDER_COMPANY`, `CDDC_BRANCH_BUSINESS`, `CDDC_INFO_BUSINESS`, `CDDC_OWNER_BUSINESS` | `experian_info` |
| `compute_EXPERIAN_INFO_PROD_TEST` | hive | `si943006_cddc_info_company`, `si943010_cddc_info_business`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company`, `si943009_cddc_financial_company` | `EXPERIAN_INFO_PROD_TEST` |
| `compute_gcif_listing` | sync | `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026` | `gcif_listing` |
| `compute_historical_estr_custlvl` | hive | `eSTR_tagging_copy` | `historical_estr_custlvl` |
| `compute_MISSING_CA_TXN` | hive | `CUST_ACCT_REL_DLY_SNAP` | `MISSING_CA_TXN` |
| `compute_mo_acct_bal_hive` | sql_query | `MO_ACCT_BAL` | `mo_acct_bal_hive` |
| `compute_mo_acct_lmt_hive` | sql_query | `MO_ACCT_LMT` | `mo_acct_lmt_hive` |
| `compute_prod_mo_snap_hive_uat` | sql_query | `PROD_MO_SNAP_UAT` | `prod_mo_snap_hive_uat` |
| `compute_review_acct_uat` | hive | `CUST_PRFL_DLY_SNAP`, `acct_mo_snap_hive_uat` | `review_acct_uat` |
| `compute_review_acct_uat_teradata` | python | `review_acct_uat` | `review_acct_uat_teradata` |
| `compute_SA1_Test` | hive | `CUST_ACCT_REL_DLY_SNAP`, `si106006_svg_safjrn`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code` | `SA1_Test` |
| `compute_SA2_Test` | hive | `si943001_ref_fcc_bank_origin_txn_code`, `si943004_ref_fcc_sensitive_kw`, `si106006_svg_safjrn`, `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP` | `SA2_Test` |
| `compute_SA3_Test` | hive | `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`, `si106006_svg_safjrn` | `SA3_Test` |
| `compute_Sensitive_Keywords_hive` | sync | `Sensitive_Keywords` | `Sensitive_Keywords_hive` |
| `compute_WRTUP_REF_COPY` | sync | `WRTUP_REF` | `WRTUP_REF_COPY` |

## 4. Recipe Code

Path for all files below: `Documents/aar_project/aar_entities/production/recipes/`

### compute_AAR_CUST_REVIEW_SUMMARY

- **Files:** `recipes/compute_AAR_CUST_REVIEW_SUMMARY.hive`, `recipes/compute_AAR_CUST_REVIEW_SUMMARY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_TAGLEVEL_COMMENT`, `ENT_ACCT_COMMENT`, `ENT_CUST_RISK_PRFL`
- **Outputs:** `AAR_CUST_REVIEW_SUMMARY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.hive`

```sql
SELECT
  wrkf_id
  , ucif
  , cust_info
  , TA_COMT_CMBN
  , GOS_RSN_CMBN
  , CNCLD
  , FL_WRITEUP
  , CASE
      WHEN CNCLD = 'CASA: CASA profile whitelisted'
        THEN 'Whitelisted'
      WHEN CNCLD IN
      (
        'CASA: CASA Suspicious'
        , 'Non CASA: Non CASA Require Further Review'
        , 'CASA and Non CASA: CASA profile whitelisted ; Non CASA Require Further Review'
        , 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA Require Further Review'
        , 'CASA and Non CASA: CASA Suspicious ; Non CASA No Anomalies Detected'
        , 'CASA and Non CASA: CASA Suspicious ; Non CASA Require Further Review'
      )
      OR UPPER(CNCLD) LIKE '%OTHER PRODUCTS%'
        THEN 'Suspicious'
      WHEN CNCLD IN
      (
        'CASA: CASA Non-Suspicious'
        , 'Non CASA: Non CASA No Anomalies Detected'
        , 'CASA and Non CASA: CASA profile whitelisted ; Non CASA No Anomalies Detected'
        , 'CASA and Non CASA: CASA Non-Suspicious ; Non CASA No Anomalies Detected'
        , 'No product holding'
      )
        THEN 'Non-Suspicious'
    END AS FNL_STS
    , V_INST_CD
FROM
(
  SELECT
     cust.wrkf_id
    , cust.ucif
    , cust.cust_info
    , cust.prod_hldng
    , CONCAT
      (
        '**Current scope covers ONLY (1) CASA: Savings/Current accounts (2) FD accounts (3) Loans: Floor Stocking/Hire Purchase/Mortgage (4) Credit/Charge cards**\n'
        , '\n'
        , CASE
            WHEN section_text is not null
            AND TRIM(section_text)!=''
              THEN concat(section_text, '\n\n')
            ELSE ''
          END
        , CASE
            WHEN ACCT_CUSTLVL_AGG_COMMENT IS NOT NULL
            AND TRIM(ACCT_CUSTLVL_AGG_COMMENT) !=''
              THEN ACCT_CUSTLVL_AGG_COMMENT
            ELSE ''
          END
      ) AS TA_COMT_CMBN
    , NULL AS GOS_RSN_CMBN
    , CASE
        -- 1. CASA only: whitelist
        WHEN n_casa_accts >=1
        AND n_non_casa_accts = 0
        AND final_casa_whitelist_ind = 1
          THEN CONCAT(prod_hldng, ': CASA profile whitelisted')
        -- 2. CASA only : no sus
        WHEN n_casa_accts >=1
        AND n_non_casa_accts = 0
        AND final_casa_whitelist_ind = 0
        AND n_casa_rf = 0
          THEN CONCAT(prod_hldng , ': CASA Non-Suspicious')
        -- 3. CASA only: suspicious
        WHEN n_casa_accts >=1
        AND final_casa_whitelist_ind = 0
        AND n_non_casa_accts = 0
        AND n_casa_rf >=1
          THEN CONCAT(prod_hldng , ': CASA Suspicious')
        -- 4. Non CASA only : Non Suspicious
        WHEN n_casa_accts =0
        AND n_non_casa_accts >=1
        AND n_non_casa_rf = 0
          THEN CONCAT(prod_hldng , ': Non CASA No Anomalies Detected')
        -- 5. Non CASA only : Suspicious
        WHEN n_casa_accts =0
        AND n_non_casa_accts >=1
        AND n_non_casa_rf >= 1
          THEN CONCAT(prod_hldng , ': Non CASA Require Further Review')
        -- 6.CASA Whitelist + non CASA non suspicious
        WHEN n_casa_accts >=1
        AND n_non_casa_accts >=1
        AND  final_casa_whitelist_ind = 1
        AND n_non_casa_rf = 0
          THEN CONCAT(prod_hldng , ': CASA profile whitelisted ; Non CASA No Anomalies Detected')
        -- 7. CASA Whitelist + non CASA suspicious
        WHEN n_casa_accts >=1
        AND n_non_casa_accts >=1
        AND  final_casa_whitelist_ind = 1
        AND n_non_casa_rf >= 1
          THEN CONCAT(prod_hldng , ': CASA profile whitelisted ; Non CASA Require Further Review')
        -- 8. CASA Non suspicious + Non CASA non suspicious
        WHEN n_casa_accts >=1
        AND n_non_casa_accts >=1
        AND final_casa_whitelist_ind = 0
        AND n_casa_rf = 0
        AND n_non_casa_rf = 0
          THEN CONCAT(prod_hldng , ': CASA Non-Suspicious ; Non CASA No Anomalies Detected')
        -- 9. CASA Non suspicious + Non CASA suspicious
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf = 0
          AND n_non_casa_rf >= 1
            THEN CONCAT(prod_hldng, ': CASA Non-Suspicious ; Non CASA Require Further Review')
        -- 10. CASA Suspicious + Non CASA non suspicious
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf >= 1
          AND n_non_casa_rf = 0
            THEN CONCAT(prod_hldng, ': CASA Suspicious ; Non CASA No Anomalies Detected')
        -- 11. CASA Suspicious + Non CASA suspicious
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf >= 1
          AND n_non_casa_rf >= 1
            THEN CONCAT(prod_hldng, ': CASA Suspicious ; Non CASA Require Further Review')
        -- 12. Other product holding only
        WHEN n_casa_accts = 0
        AND n_non_casa_accts = 0
        AND n_accts >=1
          THEN CONCAT(prod_hldng, ': Product with no balances')
        -- 13. No account holding
        WHEN n_accts =0
          THEN prod_hldng
      END AS CNCLD

     -- , CONCAT
      -- (
      --   CASE
      --     WHEN section_text is not null
      --     AND TRIM(section_text)!=''
      --       THEN section_text
      --     ELSE NULL
      --   END
        --  , CASE
         --    WHEN ACCT_CUSTLVL_AGG_FL_WRITEUP is not null
         --    AND TRIM(ACCT_CUSTLVL_AGG_FL_WRITEUP)!=''
         --      THEN ACCT_CUSTLVL_AGG_FL_WRITEUP
         --    ELSE NULL
         --  END
         -- ) AS FL_WRITEUP

    , NULL as fl_writeup
    , NULL AS V_INST_CD

  FROM
  (
    SELECT
      wrkf_id
      , ucif
      , gcif
      , prod_hldng
      , CONCAT
      (
          'Subject is an entity customer with total annual deposit of RM'
          , FORMAT_NUMBER(COALESCE(tot_yrly_cr_amt, 0),2)
          , ' incorporated on '
          , COALESCE(INC_DT, 'NA')
          , ' with legal structure declared as '
          , COALESCE(LEGAL_STRC, 'NA')
          , '. The industrial sector classification is '
          , COALESCE(IDSTRY_DESC, 'NA')
          , ' with declared Annual Sales Turnover of RM'
          , COALESCE(FORMAT_NUMBER(AST, 2), 'NA')
          , '. Review period ended '
          , TXN_END_DT
          , ' and covers 12 months. '
      ) as cust_info
      , n_accts
      , n_casa_accts
      , n_non_casa_accts
      , n_other_accts
      , n_casa_whitelist_accts
      , n_casa_rf
      , n_non_casa_rf
      , final_casa_whitelist_ind
    FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
  ) cust
  LEFT JOIN
  (
    SELECT
      gcif
      , ucif
      , wrkf_id
      , CONCAT_WS
        (
          '\n\n'
          , COLLECT_LIST(acct_comment_block)
        ) as ACCT_CUSTLVL_AGG_COMMENT
      , CONCAT_WS
        (
          '\n\n'
          , COLLECT_LIST(flag_writeup)
        )AS ACCT_CUSTLVL_AGG_FL_WRITEUP
    FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_COMMENT
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    GROUP BY
      gcif
      , ucif
      , wrkf_id
  ) ACCT_CUSTLVL_AGG_COMMENT
  ON cust.gcif = ACCT_CUSTLVL_AGG_COMMENT.gcif

  LEFT JOIN
  (
    SELECT
      gcif
      , ucif
      , wrkf_id
      , section_text
    FROM dataiku_db.AAR_ENTITIES_CUST_TAGLEVEL_COMMENT
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) CUST_COMMENT
  ON cust.gcif = CUST_COMMENT.gcif
) final_table
;
```

### compute_AAR_ENT_CUST_PROFILE

- **Files:** `recipes/compute_AAR_ENT_CUST_PROFILE.hive`, `recipes/compute_AAR_ENT_CUST_PROFILE.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_PRFL_DLY_SNAP`, `ENT_CUST_RISK_PRFL`, `ENT_YR_REV_CUST_MTRC`
- **Outputs:** `AAR_ENT_CUST_PROFILE`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_AAR_ENT_CUST_PROFILE.hive`

```sql
SELECT
    cust.wrkf_id
    , CUST.UCIF
    , cust.GCIF
    , cust.NM
    , cust.INC_DT
    , cust.LEGAL_STRC
    , cust.IDSTRY_DESC
    , cust.aST
    , cust.PAIDUP_CAP
    , cust.NOB
    , cust.RVIEW_PRD
    , tot_yrly_cr_amt
FROM
(
    SELECT
        wrkf_id
        , UCIF
        , GCIF
        , NM
        , INC_DT
        , `LEGAL_STRC`
        , `IDSTRY_DESC`
        , AST
        , PAIDUP_CAP
        , NOB
        , `RVIEW_PRD`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) CUST
LEFT JOIN
(
    SELECT
        UCIF
        , gcif
        , FORMAT_NUMBER(tot_yrly_cr_amt,2) AS tot_yrly_cr_amt
    FROM `dataiku_db`.`aar_entities_ent_yr_rev_cust_mtrc`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) CUST_RISK
ON CUST.gcif = CUST_RISK.gcif  ;
```

### compute_acct_mo_snap_hive

- **Files:** `recipes/compute_acct_mo_snap_hive.json`, `recipes/compute_acct_mo_snap_hive.sql`
- **Type / engine:** sql_query
- **Inputs:** `ACCT_MO_SNAP_MOD`
- **Outputs:** `acct_mo_snap_hive`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive.sql`

```sql
SELECT DISTINCT
    me_dt
  , ACCT_ID
  , ACCT_STS
  , PROD_ID
  , PRMRY_CUST_ID
  , ACCT_OPND_DT
  , ACCT_CLSD_DT
  , ACCT_CLSD_IND
  , ACCT_NUM
  , ACCT_TYPE
  , ACCT_SUB_TYPE
  , BUSN_SEGMT_ID
  , START_TS
  START_DATE
FROM
  "MY_EPRD2_VR_CDM"."ACCT_MO_SNAP"
WHERE me_dt = '${trt_party_table_day_key}'
  ;
```

### compute_acct_mo_snap_hive_uat

- **Files:** `recipes/compute_acct_mo_snap_hive_uat.json`, `recipes/compute_acct_mo_snap_hive_uat.sql`
- **Type / engine:** sql_query
- **Inputs:** `ACCT_MO_SNAP_UAT`
- **Outputs:** `acct_mo_snap_hive_uat`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.sql`

```sql
SELECT DISTINCT
  ACCT_ID
  , ACCT_STS
  , PROD_ID
  , PRMRY_CUST_ID
  , ACCT_OPND_DT
  , ACCT_CLSD_DT
  , ACCT_CLSD_IND
  , ACCT_NUM
  , ACCT_TYPE
  , ACCT_SUB_TYPE
  , BUSN_SEGMT_ID
  , START_TS
  , START_DATE
  , CTL_ID
FROM
  "MY_EPRD2_VR_CDM"."ACCT_MO_SNAP"
WHERE me_dt = '2026-09-30'
  ;
```

### compute_AneValXv

- **Files:** `recipes/compute_AneValXv.json`, `recipes/compute_AneValXv.py`
- **Type / engine:** python
- **Inputs:** `AAR_CUST_REVIEW_SUMMARY`, `AAR_ENT_CUST_PROFILE`, `ENT_MO_ACCT_ACTV_SUM`
- **Outputs:** `AneValXv`
- **Partition dependencies:** latest_available day→None; latest_available month→None; latest_available year→None

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_AneValXv.py`

```python
# -*- coding: utf-8 -*-

import dataiku
import pandas as pd, numpy as np
import csv
from dataiku import pandasutils as pdu
from datetime import datetime

# Read recipe inputs

file_name_prefix_cust_rev = "AAR_CUST_REVIEW_SUMMARY"
file_name_prefix_acct_actv = "ENT_MO_ACCT_ACTV_SUM"
file_name_prefix_ent_cust = "AAR_ENT_CUST_PROFILE"

file_ext = ".dat"
file_name_date = datetime.today().strftime("%Y%m%d")

full_file_name_cust_rev = (
    f"{file_name_date}/{file_name_prefix_cust_rev}_{file_name_date}{file_ext}"
)
full_file_name_acct_actv = (
    f"{file_name_date}/{file_name_prefix_acct_actv}_{file_name_date}{file_ext}"
)
full_file_name_indiv_cust = (
    f"{file_name_date}/{file_name_prefix_ent_cust}_{file_name_date}{file_ext}"
)

# Read recipe inputs

# Dataset AAR_CUST_REVIEW_SUMMARY renamed to AAR_CUST_REVIEW_SUMMARY_UPDATED by 00159664 on 2026-12-04 02:22:55

AAR_CUST_REVIEW_SUMMARY = dataiku.Dataset("AAR_CUST_REVIEW_SUMMARY")
df_cust_rev = AAR_CUST_REVIEW_SUMMARY.get_dataframe()

# Dataset AAR_ACCT_ACTV_MO_SNAP renamed to AAR_ACCT_ACTV_MO_SNAP_UPDATED by 00159664 on 2026-12-04 02:22:55

ENT_MO_ACCT_ACTV_SUM = dataiku.Dataset("ENT_MO_ACCT_ACTV_SUM")
df_acct_actv = ENT_MO_ACCT_ACTV_SUM.get_dataframe()

# Dataset AAR_INDIV_CUST_PROFILE renamed to AAR_INDIV_CUST_PROFILE_UPDATED by 00159664 on 2026-12-04 02:22:55

AAR_ENT_CUST_PROFILE = dataiku.Dataset("AAR_ENT_CUST_PROFILE")
df_ent_cust = AAR_ENT_CUST_PROFILE.get_dataframe()

# Write recipe outputs

COMMENT_EXPORT = dataiku.Folder("AneValXv")

COMMENT_EXPORT.upload_stream(
    full_file_name_cust_rev,
    df_cust_rev.to_csv(
        index=False, sep="§", quoting=csv.QUOTE_ALL, quotechar='"', encoding="utf-8"
    ),
)

COMMENT_EXPORT.upload_stream(
    full_file_name_acct_actv,
    df_acct_actv.to_csv(index=False, sep="§", encoding="utf-8"),
)

COMMENT_EXPORT.upload_stream(
    full_file_name_indiv_cust,
    df_ent_cust.to_csv(index=False, sep="§", encoding="utf-8"),
)

COMMENT_EXPORT_info = COMMENT_EXPORT.get_info()
```

### compute_annual_adb_uat

- **Files:** `recipes/compute_annual_adb_uat.json`, `recipes/compute_annual_adb_uat.sql`
- **Type / engine:** sql_query
- **Inputs:** `review_acct_uat_teradata`, `MO_ACCT_BAL`
- **Outputs:** `annual_adb_uat`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_annual_adb_uat.sql`

```sql
SELECT

     b."txn_strt_dt"
    , b."txn_end_dt"
    , b."acct_num"
    , b."acct_id"
    , a.acct_id as acct_id_acct_bal
    , AVG(a.AVG_BAL_OUT_GLOBL_AMT) as avg_annual_adb
    , COUNT(*) as n_months_data
    , b."acct_opnd_dt"
    , b."acct_clsd_dt"
FROM MY_EPRD2_VR_CDM.MO_ACCT_BAL a
INNER JOIN "MY_EPRD_TB_DATAIKU_DB"."AAR_ENTITIES_review_acct_uat_teradata" b
    ON a.acct_id = b.acct_id
WHERE a.me_dt BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}'
GROUP BY

    b."txn_strt_dt"
    , b."txn_end_dt"
    , b."acct_num"
    , b."acct_id"
    , a.acct_id
    , b."acct_opnd_dt"
    , b."acct_clsd_dt"
;
```

### compute_BUSINESS_DATE_CONTROL_HIVE2

- **Files:** `recipes/compute_BUSINESS_DATE_CONTROL_HIVE2.json`, `recipes/compute_BUSINESS_DATE_CONTROL_HIVE2.sync`
- **Type / engine:** sync
- **Inputs:** `BUSINESS_DATE_CONTROL`
- **Outputs:** `BUSINESS_DATE_CONTROL_HIVE`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CA

- **Files:** `recipes/compute_CA.hive`, `recipes/compute_CA.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `CA`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year
- **Description:** @00142610

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CA.hive`

```sql
SELECT
    base.cal_dt,
    base.rview_prd,
    DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
    base.txn_id,
    base.process_date AS txn_dt,

    CAST(
        FROM_UNIXTIME(
            UNIX_TIMESTAMP(
                CONCAT_WS(
                    ' ',
                    CAST(base.process_date AS STRING),
                    LPAD(CAST(base.process_time AS STRING), 6, '0')
                ),
                'yyyy-MM-dd HHmmss'
            ),
            'yyyy-MM-dd HH:mm:ss'
        ) AS TIMESTAMP
    ) AS txn_dttm,

    'CURRENT' AS chnl,

    base.gcif,
    base.ucif,
    base.cust_id,
    base.wrkf_id,
    base.acct_id,
    base.acct_num,
    base.acct_age_days,
    base.acct_sub_type,
    base.cntpty,
    base.dr_cr_ind,
    base.txn_cat,
    base.txn_desc,
    base.amt,

    -- Statutory payments
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
          OR base.cntpty RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        THEN 1 ELSE 0
    END AS STATUTORY_PAY_IND,

    -- QR cash rewards
    CASE
        WHEN base.txn_desc RLIKE 'QR CASH REWARDS'
        THEN 1 ELSE 0
    END AS QR_CASH_IND,

    -- Amanah Saham
    CASE
        WHEN base.txn_desc RLIKE 'AMANAH SAHAM'
          OR base.cntpty RLIKE 'AMANAH SAHAM'
        THEN 1 ELSE 0
    END AS AMANAH_SAHAM_IND,

    -- Foreign transactions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.txn_cat RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.cntpty RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        THEN 1 ELSE 0
    END AS FRGN_TXN_IND,

    -- Illegal gambling
    CASE
        WHEN base.sens_illegal_gmbl_man_ind IS NOT NULL
         AND base.txn_desc RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_illegal_gmbl_man_ind,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS SENS_GMBL_MAN_IND,

    -- Gambling keywords
    CASE
        WHEN base.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN base.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN base.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN base.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN base.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN base.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN base.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN base.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN base.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN base.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN base.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN base.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN base.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN base.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN base.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN base.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN base.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN base.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN base.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        ELSE NULL
    END AS SENS_GMBL_KYWD,

    -- Legal gambling counterparties
    CASE
        WHEN base.sens_legal_gmbl_man_cntpty_pattern IS NOT NULL
         AND base.cntpty RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_legal_gmbl_man_cntpty_pattern,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS sens_legal_gmbl_man_cntpty_ind,

    CASE
        WHEN base.amt < 100 THEN 1
        ELSE 0
    END AS SMALL_TXN_IND,

    -- Bank-originated transactions
    CASE
        WHEN base.bank_origin_tran_cd IS NOT NULL
        THEN 1 ELSE 0
    END AS BANK_INIT_MAN_IND,

    base.bank_origin_tran_desc AS BANK_INIT_MAN_DESC,

    base.reversal_code AS reversal_cd,

    CASE
        WHEN base.reversal_code = 0 THEN 0
        ELSE 1
    END AS REVERSAL_IND,

    base.trans_type_code,

    CASE
        WHEN base.trans_type_code IN (1, 3)
        THEN 1 ELSE 0
    END AS MONETARY_TXN_IND,

    -- Internal transfers
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
        THEN 1 ELSE 0
    END AS INTERNAL_TRANSFERS_DESC_IND,

    -- Pass-through transaction categories
    CASE
        WHEN base.txn_cat IN (
            'WITHDRAWAL/FASTCASH',
            'ATM WITHDRAWAL',
            'CARDLESS WITHDRAWAL',
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'TRANSFER FR A/C',
            'INWARD CLEARING CHQ DEBIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHEQUE DEPOSIT',
            'CMS - CR PYMT MARS',
            'TRANSFER FROM A/C',
            'IBK FUND TFR FR A/C',
            'FUND TRANSFER TO A/C',
            'IBK FUND TFR TO A/C',
            'HOUSE CHQ DEPOSIT'
        )
        THEN 1 ELSE 0
    END AS PASSTHROUGH_TXN_CAT_INCL_IND,

    -- New account credit categories
    CASE
        WHEN base.txn_cat IN (
            'ACTIVATE ACCOUNT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'IBK FUND TRANSFER TO A/C',
            'HOUSE CHEQUE DEPOSIT',
            'CLEARING CHEQUE DEPOSIT',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS CR-PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS NEW_ACCT_CR_TXN_CAT_INCL_IND,

    -- Utility debit
    CASE
        WHEN base.dr_cr_ind = 'D'
         AND (
             TRIM(UPPER(base.txn_desc)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'

             OR TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
        THEN 1 ELSE 0
    END AS UTIL_DR_IND,

    -- BR10 debit categories
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
        THEN 1 ELSE 0
    END AS BR10_DR_TXN_CAT_INCL_IND,

    -- Cash withdrawal
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) IN (
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'ATM WITHDRAWAL',
            'WITHDRAWAL/FASTCASH',
            'CARDLESS WITHDRAWAL'
        )
        THEN 1 ELSE 0
    END AS CASH_WDRW_IND,

    -- Cash deposit
    CASE
        WHEN base.txn_cat = 'CDM CASH DEPOSIT'
        THEN 1 ELSE 0
    END AS CASH_DEP_IND,

    -- BR1 credit categories
    CASE
        WHEN base.txn_cat IN (
            'CASH DEPOSIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS - CR PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS BR1_CR_TXN_CAT_INCL_IND,

    -- Investment descriptions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        THEN 1 ELSE 0
    END AS INVESTMENT_DESC_IND,

    base.remt_join_key

FROM
(
    SELECT
        enriched.cal_dt,
        enriched.rview_prd,
        enriched.gcif,
        enriched.ucif,
        enriched.cust_id,
        enriched.wrkf_id,
        enriched.acct_id,
        enriched.acct_num,
        enriched.acct_age_days,
        enriched.acct_sub_type,

        enriched.txn_id,
        enriched.process_date,
        enriched.process_time,
        enriched.amt,

        TRIM(
            REGEXP_REPLACE(
                REPLACE(
                    UPPER(COALESCE(enriched.counterparty_name, '')),
                    '*',
                    ''
                ),
                '\\s+',
                ' '
            )
        ) AS cntpty,

        CASE
            WHEN enriched.trans_type_code IN (1, 2) THEN 'D'
            WHEN enriched.trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind,

        enriched.txn_cat,

        UPPER(
            CONCAT_WS(
                ' ',
                enriched.oth_pymt_dtls,
                enriched.recipient_ref,
                enriched.serial_number
            )
        ) AS txn_desc,

        enriched.trans_type_code,
        enriched.reversal_code,
        enriched.serial_number AS remt_join_key,

        enriched.bank_origin_tran_cd,
        enriched.bank_origin_tran_desc,

        enriched.sens_illegal_gmbl_man_ind,
        enriched.sens_legal_gmbl_man_cntpty_pattern

    FROM
    (
        SELECT
            cust_acct.cal_dt,
            cust_acct.rview_prd,
            cust_acct.gcif,
            cust_acct.ucif,
            cust_acct.cust_id,
            cust_acct.wrkf_id,
            cust_acct.acct_id,
            cust_acct.acct_num,
            cust_acct.acct_age_days,
            cust_acct.acct_sub_type,

            medtl.tran_src_cd_id AS txn_id,
            medtl.process_date,
            medtl.process_time,
            medtl.amount AS amt,
            medtl.counterparty_name,
            medtl.trans_type_code,
            medtl.oth_pymt_dtls,
            medtl.recipient_ref,
            medtl.serial_number,
            medtl.reversal_code,

            tran_ref.txn_cat,

            bank_origin_cd.tran_cd AS bank_origin_tran_cd,
            bank_origin_cd.tran_desc AS bank_origin_tran_desc,

            sens_kw.sens_illegal_gmbl_man_ind,
            sens_kw.sens_legal_gmbl_man_cntpty_pattern

        FROM
        (
            -- ==========================================
            -- 1. ELIGIBLE CURRENT ACCOUNTS
            -- ==========================================
            SELECT
                cal_dt,
                rview_prd,
                gcif,
                ucif,
                cust_id,
                wrkf_id,
                acct_id,
                acct_num,
                CAST(acct_num AS BIGINT) AS acct_num_bigint,
                acct_age_days,
                acct_sub_type

            FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
              AND ACCT_INCL_IND = 1
              AND prod_level4_desc = 'Current Account'

              -- Testing only:
              -- AND acct_num IN (...)

        ) cust_acct

        INNER JOIN
        (
            -- ==========================================
            -- 2. TRANSACTION SOURCE
            -- ROLLING 24 MONTHS
            -- ==========================================
            SELECT
                tran_src_cd_id,
                acct_number,
                process_date,
                process_time,
                amount,
                counterparty_name,
                trans_type_code,
                oth_pymt_dtls,
                recipient_ref,
                serial_number,
                trans_source_code,
                external_trans_code,
                product,
                reversal_code

            FROM my_eprd_tb_si.si100001_cbs_medtl

            WHERE trans_type_code <> 5

              AND
              (
                  -- Starting year
                  (
                      year = '${p12m_fcc_txn_start_year}'
                      AND month >= LPAD(
                          '${p12m_fcc_txn_start_month}',
                          2,
                          '0'
                      )
                  )

                  OR

                  -- Full intermediate years
                  (
                      year > '${p12m_fcc_txn_start_year}'
                      AND year < '${fcc_txn_end_year}'
                  )

                  OR

                  -- Ending year
                  (
                      year = '${fcc_txn_end_year}'
                      AND month <= LPAD(
                          '${fcc_txn_end_month}',
                          2,
                          '0'
                      )
                  )
              )

        ) medtl

            ON cust_acct.acct_num_bigint = medtl.acct_number

        -- ==========================================
        -- 3. TRANSACTION CATEGORY REFERENCE
        -- LATEST MAPPING PER JOIN KEY
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                src_chnl_cd,
                tran_cd,
                prod_type,
                tran_desc AS txn_cat

            FROM
            (
                SELECT
                    src_chnl_cd,
                    tran_cd,
                    prod_type,
                    tran_desc,

                    ROW_NUMBER() OVER
                    (
                        PARTITION BY
                            src_chnl_cd,
                            tran_cd,
                            prod_type

                        ORDER BY
                            start_ts DESC,
                            ctl_id DESC
                    ) AS rn

                FROM my_eprd_tb_utl.tran_ref_core

                -- Assumes 0 identifies non-deleted records.
                WHERE record_deleted_flag = 0

            ) ref_ranked

            WHERE rn = 1

        ) tran_ref

            ON medtl.trans_source_code = tran_ref.src_chnl_cd
           AND medtl.external_trans_code = tran_ref.tran_cd
           AND medtl.product = tran_ref.prod_type

        -- ==========================================
        -- 4. BANK-ORIGIN TRANSACTION REFERENCE
        -- LATEST PARTITION
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                bank_origin_cd.tran_cd,
                bank_origin_cd.tran_desc

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
                 bank_origin_cd

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
            ) latest

                ON bank_origin_cd.year =
                   SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(bank_origin_cd.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(bank_origin_cd.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE bank_origin_cd.prod_chnl = 'CA'

        ) bank_origin_cd

            ON medtl.external_trans_code = bank_origin_cd.tran_cd

        -- ==========================================
        -- 5. SENSITIVE KEYWORD REFERENCE
        -- SINGLE-ROW AGGREGATION
        -- ==========================================
        CROSS JOIN
        (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Illegal Gambling'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_illegal_gmbl_man_ind,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Legal Gambling Counterparty'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_legal_gmbl_man_cntpty_pattern

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
            ) latest

                ON kw.year = SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(kw.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(kw.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE kw.v_party_class = 'O'

        ) sens_kw

    ) enriched

) base;
```

### compute_CA2

- **Files:** `recipes/compute_CA2.hive`, `recipes/compute_CA2.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `CA2`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year
- **Description:** @00142610

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CA2.hive`

```sql
SELECT
    base.cal_dt,
    base.rview_prd,
    DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
    base.txn_id,
    base.process_date AS txn_dt,

    CAST(
        FROM_UNIXTIME(
            UNIX_TIMESTAMP(
                CONCAT_WS(
                    ' ',
                    CAST(base.process_date AS STRING),
                    LPAD(CAST(base.process_time AS STRING), 6, '0')
                ),
                'yyyy-MM-dd HHmmss'
            ),
            'yyyy-MM-dd HH:mm:ss'
        ) AS TIMESTAMP
    ) AS txn_dttm,

    'CURRENT' AS chnl,

    base.gcif,
    base.ucif,
    base.cust_id,
    base.wrkf_id,
    base.acct_id,
    base.acct_num,
    base.acct_age_days,
    base.acct_sub_type,
    base.cntpty,
    base.dr_cr_ind,
    base.txn_cat,
    base.txn_desc,
    base.amt,

    -- Statutory payments
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
          OR base.cntpty RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        THEN 1 ELSE 0
    END AS STATUTORY_PAY_IND,

    -- QR cash rewards
    CASE
        WHEN base.txn_desc RLIKE 'QR CASH REWARDS'
        THEN 1 ELSE 0
    END AS QR_CASH_IND,

    -- Amanah Saham
    CASE
        WHEN base.txn_desc RLIKE 'AMANAH SAHAM'
          OR base.cntpty RLIKE 'AMANAH SAHAM'
        THEN 1 ELSE 0
    END AS AMANAH_SAHAM_IND,

    -- Foreign transactions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.txn_cat RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.cntpty RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        THEN 1 ELSE 0
    END AS FRGN_TXN_IND,

    -- Illegal gambling
    CASE
        WHEN base.sens_illegal_gmbl_man_ind IS NOT NULL
         AND base.txn_desc RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_illegal_gmbl_man_ind,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS SENS_GMBL_MAN_IND,

    -- Gambling keywords
    CASE
        WHEN base.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN base.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN base.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN base.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN base.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN base.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN base.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN base.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN base.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN base.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN base.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN base.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN base.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN base.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN base.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN base.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN base.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN base.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN base.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        ELSE NULL
    END AS SENS_GMBL_KYWD,

    -- Legal gambling counterparties
    CASE
        WHEN base.sens_legal_gmbl_man_cntpty_pattern IS NOT NULL
         AND base.cntpty RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_legal_gmbl_man_cntpty_pattern,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS sens_legal_gmbl_man_cntpty_ind,

    CASE
        WHEN base.amt < 100 THEN 1
        ELSE 0
    END AS SMALL_TXN_IND,

    -- Bank-originated transactions
    CASE
        WHEN base.bank_origin_tran_cd IS NOT NULL
        THEN 1 ELSE 0
    END AS BANK_INIT_MAN_IND,

    base.bank_origin_tran_desc AS BANK_INIT_MAN_DESC,

    base.reversal_code AS reversal_cd,

    CASE
        WHEN base.reversal_code = 0 THEN 0
        ELSE 1
    END AS REVERSAL_IND,

    base.trans_type_code,

    CASE
        WHEN base.trans_type_code IN (1, 3)
        THEN 1 ELSE 0
    END AS MONETARY_TXN_IND,

    -- Internal transfers
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
        THEN 1 ELSE 0
    END AS INTERNAL_TRANSFERS_DESC_IND,

    -- Pass-through transaction categories
    CASE
        WHEN base.txn_cat IN (
            'WITHDRAWAL/FASTCASH',
            'ATM WITHDRAWAL',
            'CARDLESS WITHDRAWAL',
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'TRANSFER FR A/C',
            'INWARD CLEARING CHQ DEBIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHEQUE DEPOSIT',
            'CMS - CR PYMT MARS',
            'TRANSFER FROM A/C',
            'IBK FUND TFR FR A/C',
            'FUND TRANSFER TO A/C',
            'IBK FUND TFR TO A/C',
            'HOUSE CHQ DEPOSIT'
        )
        THEN 1 ELSE 0
    END AS PASSTHROUGH_TXN_CAT_INCL_IND,

    -- New account credit categories
    CASE
        WHEN base.txn_cat IN (
            'ACTIVATE ACCOUNT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'IBK FUND TRANSFER TO A/C',
            'HOUSE CHEQUE DEPOSIT',
            'CLEARING CHEQUE DEPOSIT',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS CR-PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS NEW_ACCT_CR_TXN_CAT_INCL_IND,

    -- Utility debit
    CASE
        WHEN base.dr_cr_ind = 'D'
         AND (
             TRIM(UPPER(base.txn_desc)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'

             OR TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
        THEN 1 ELSE 0
    END AS UTIL_DR_IND,

    -- BR10 debit categories
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
        THEN 1 ELSE 0
    END AS BR10_DR_TXN_CAT_INCL_IND,

    -- Cash withdrawal
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) IN (
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'ATM WITHDRAWAL',
            'WITHDRAWAL/FASTCASH',
            'CARDLESS WITHDRAWAL'
        )
        THEN 1 ELSE 0
    END AS CASH_WDRW_IND,

    -- Cash deposit
    CASE
        WHEN base.txn_cat = 'CDM CASH DEPOSIT'
        THEN 1 ELSE 0
    END AS CASH_DEP_IND,

    -- BR1 credit categories
    CASE
        WHEN base.txn_cat IN (
            'CASH DEPOSIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS - CR PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS BR1_CR_TXN_CAT_INCL_IND,

    -- Investment descriptions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        THEN 1 ELSE 0
    END AS INVESTMENT_DESC_IND,

    base.remt_join_key

FROM
(
    SELECT
        enriched.cal_dt,
        enriched.rview_prd,
        enriched.gcif,
        enriched.ucif,
        enriched.cust_id,
        enriched.wrkf_id,
        enriched.acct_id,
        enriched.acct_num,
        enriched.acct_age_days,
        enriched.acct_sub_type,

        enriched.txn_id,
        enriched.process_date,
        enriched.process_time,
        enriched.amt,

        TRIM(
            REGEXP_REPLACE(
                REPLACE(
                    UPPER(COALESCE(enriched.counterparty_name, '')),
                    '*',
                    ''
                ),
                '\\s+',
                ' '
            )
        ) AS cntpty,

        CASE
            WHEN enriched.trans_type_code IN (1, 2) THEN 'D'
            WHEN enriched.trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind,

        enriched.txn_cat,

        UPPER(
            CONCAT_WS(
                ' ',
                enriched.oth_pymt_dtls,
                enriched.recipient_ref,
                enriched.serial_number
            )
        ) AS txn_desc,

        enriched.trans_type_code,
        enriched.reversal_code,
        enriched.serial_number AS remt_join_key,

        enriched.bank_origin_tran_cd,
        enriched.bank_origin_tran_desc,

        enriched.sens_illegal_gmbl_man_ind,
        enriched.sens_legal_gmbl_man_cntpty_pattern

    FROM
    (
        SELECT
            cust_acct.cal_dt,
            cust_acct.rview_prd,
            cust_acct.gcif,
            cust_acct.ucif,
            cust_acct.cust_id,
            cust_acct.wrkf_id,
            cust_acct.acct_id,
            cust_acct.acct_num,
            cust_acct.acct_age_days,
            cust_acct.acct_sub_type,

            medtl.tran_src_cd_id AS txn_id,
            medtl.process_date,
            medtl.process_time,
            medtl.amount AS amt,
            medtl.counterparty_name,
            medtl.trans_type_code,
            medtl.oth_pymt_dtls,
            medtl.recipient_ref,
            medtl.serial_number,
            medtl.reversal_code,

            tran_ref.txn_cat,

            bank_origin_cd.tran_cd AS bank_origin_tran_cd,
            bank_origin_cd.tran_desc AS bank_origin_tran_desc,

            sens_kw.sens_illegal_gmbl_man_ind,
            sens_kw.sens_legal_gmbl_man_cntpty_pattern

        FROM
        (
            -- ==========================================
            -- 1. ELIGIBLE ACCOUNT POPULATION
            -- ==========================================
            SELECT
                cal_dt,
                rview_prd,
                gcif,
                ucif,
                cust_id,
                wrkf_id,
                acct_id,
                acct_num,
                CAST(acct_num AS BIGINT) AS acct_num_bigint,
                acct_age_days,
                acct_sub_type

            FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
              AND ACCT_INCL_IND = 1

              -- Retained from updated SQL.
              -- Remove if the approved scope includes all CASA.
           --   AND prod_level4_desc = 'Current Account'

              -- Testing only:
              -- AND acct_num IN (...)
        ) cust_acct

        INNER JOIN
        (
            -- ==========================================
            -- 2. TRANSACTION SOURCE
            -- ==========================================
            SELECT
                tran_src_cd_id,
                acct_number,
                process_date,
                process_time,
                amount,
                counterparty_name,
                trans_type_code,
                oth_pymt_dtls,
                recipient_ref,
                serial_number,
                trans_source_code,
                external_trans_code,
                product,
                reversal_code

            FROM my_eprd_tb_si.si100001_cbs_medtl

            WHERE trans_type_code <> 5

              AND
              (
                  (
                      year = '${p12m_fcc_txn_start_year}'
                      AND month >= LPAD(
                          '${p12m_fcc_txn_start_month}', 2, '0'
                      )
                  )

                  OR

                  (
                      year > '${p12m_fcc_txn_start_year}'
                      AND year < '${fcc_txn_end_year}'
                  )

                  OR

                  (
                      year = '${fcc_txn_end_year}'
                      AND month <= LPAD(
                          '${fcc_txn_end_month}', 2, '0'
                      )
                  )
              )

        ) medtl

            ON cust_acct.acct_num_bigint = medtl.acct_number

        -- ==========================================
        -- 3. TRANSACTION CATEGORY REFERENCE
        -- ==========================================
        LEFT JOIN
        (
            SELECT DISTINCT
                src_chnl_cd,
                tran_cd,
                prod_type,
                tran_desc AS txn_cat

            FROM my_eprd_tb_utl.tran_ref_core
        ) tran_ref

            ON medtl.trans_source_code = tran_ref.src_chnl_cd
           AND medtl.external_trans_code = tran_ref.tran_cd
           AND medtl.product = tran_ref.prod_type

        -- ==========================================
        -- 4. BANK-ORIGIN TRANSACTION REFERENCE
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                bank_origin_cd.tran_cd,
                bank_origin_cd.tran_desc

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
                 bank_origin_cd

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
            ) latest

                ON bank_origin_cd.year =
                   SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(bank_origin_cd.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(bank_origin_cd.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE bank_origin_cd.prod_chnl = 'CA'

        ) bank_origin_cd

            ON medtl.external_trans_code = bank_origin_cd.tran_cd

        -- ==========================================
        -- 5. SENSITIVE KEYWORD REFERENCE
        -- ==========================================
        CROSS JOIN
        (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Illegal Gambling'
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_illegal_gmbl_man_ind,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Legal Gambling Counterparty'
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_legal_gmbl_man_cntpty_pattern

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
            ) latest

                ON kw.year = SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(kw.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(kw.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE kw.v_party_class = 'O'

        ) sens_kw

    ) enriched

) base;
```

### compute_CA_12

- **Files:** `recipes/compute_CA_12.hive`, `recipes/compute_CA_12.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `CA_12`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year
- **Description:** @00142610

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CA_12.hive`

```sql
SELECT
    base.cal_dt,
    --base.rview_prd,
    DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
    base.txn_id,
    base.process_date AS txn_dt,

    CAST(
        FROM_UNIXTIME(
            UNIX_TIMESTAMP(
                CONCAT_WS(
                    ' ',
                    CAST(base.process_date AS STRING),
                    LPAD(CAST(base.process_time AS STRING), 6, '0')
                ),
                'yyyy-MM-dd HHmmss'
            ),
            'yyyy-MM-dd HH:mm:ss'
        ) AS TIMESTAMP
    ) AS txn_dttm,

    'CURRENT' AS chnl,

    base.gcif,
    base.ucif,
    --base.cust_id,
    base.wrkf_id,
    base.acct_id,
    base.acct_num,
    base.acct_age_days,
    base.acct_sub_type,
    base.cntpty,
    base.dr_cr_ind,
    base.txn_cat,
    base.txn_desc,
    base.amt,

    -- Statutory payments
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
          OR base.cntpty RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        THEN 1 ELSE 0
    END AS STATUTORY_PAY_IND,

    -- QR cash rewards
    CASE
        WHEN base.txn_desc RLIKE 'QR CASH REWARDS'
        THEN 1 ELSE 0
    END AS QR_CASH_IND,

    -- Amanah Saham
    CASE
        WHEN base.txn_desc RLIKE 'AMANAH SAHAM'
          OR base.cntpty RLIKE 'AMANAH SAHAM'
        THEN 1 ELSE 0
    END AS AMANAH_SAHAM_IND,

    -- Foreign transactions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.txn_cat RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.cntpty RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        THEN 1 ELSE 0
    END AS FRGN_TXN_IND,

    -- Illegal gambling
    CASE
        WHEN base.sens_illegal_gmbl_man_ind IS NOT NULL
         AND base.txn_desc RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_illegal_gmbl_man_ind,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS SENS_GMBL_MAN_IND,

    -- Gambling keywords
    CASE
        WHEN base.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN base.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN base.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN base.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN base.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN base.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN base.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN base.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN base.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN base.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN base.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN base.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN base.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN base.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN base.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN base.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN base.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN base.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN base.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        ELSE NULL
    END AS SENS_GMBL_KYWD,

    -- Legal gambling counterparties
    CASE
        WHEN base.sens_legal_gmbl_man_cntpty_pattern IS NOT NULL
         AND base.cntpty RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_legal_gmbl_man_cntpty_pattern,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS sens_legal_gmbl_man_cntpty_ind,

    CASE
        WHEN base.amt < 100 THEN 1
        ELSE 0
    END AS SMALL_TXN_IND,

    -- Bank-originated transactions
    CASE
        WHEN base.bank_origin_tran_cd IS NOT NULL
        THEN 1 ELSE 0
    END AS BANK_INIT_MAN_IND,

    base.bank_origin_tran_desc AS BANK_INIT_MAN_DESC,

    base.reversal_code AS reversal_cd,

    CASE
        WHEN base.reversal_code = 0 THEN 0
        ELSE 1
    END AS REVERSAL_IND,

    base.trans_type_code,

    CASE
        WHEN base.trans_type_code IN (1, 3)
        THEN 1 ELSE 0
    END AS MONETARY_TXN_IND,

    -- Internal transfers
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
        THEN 1 ELSE 0
    END AS INTERNAL_TRANSFERS_DESC_IND,

    -- Pass-through transaction categories
    CASE
        WHEN base.txn_cat IN (
            'WITHDRAWAL/FASTCASH',
            'ATM WITHDRAWAL',
            'CARDLESS WITHDRAWAL',
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'TRANSFER FR A/C',
            'INWARD CLEARING CHQ DEBIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHEQUE DEPOSIT',
            'CMS - CR PYMT MARS',
            'TRANSFER FROM A/C',
            'IBK FUND TFR FR A/C',
            'FUND TRANSFER TO A/C',
            'IBK FUND TFR TO A/C',
            'HOUSE CHQ DEPOSIT'
        )
        THEN 1 ELSE 0
    END AS PASSTHROUGH_TXN_CAT_INCL_IND,

    -- New account credit categories
    CASE
        WHEN base.txn_cat IN (
            'ACTIVATE ACCOUNT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'IBK FUND TRANSFER TO A/C',
            'HOUSE CHEQUE DEPOSIT',
            'CLEARING CHEQUE DEPOSIT',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS CR-PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS NEW_ACCT_CR_TXN_CAT_INCL_IND,

    -- Utility debit
    CASE
        WHEN base.dr_cr_ind = 'D'
         AND (
             TRIM(UPPER(base.txn_desc)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'

             OR TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
        THEN 1 ELSE 0
    END AS UTIL_DR_IND,

    -- BR10 debit categories
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
        THEN 1 ELSE 0
    END AS BR10_DR_TXN_CAT_INCL_IND,

    -- Cash withdrawal
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) IN (
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'ATM WITHDRAWAL',
            'WITHDRAWAL/FASTCASH',
            'CARDLESS WITHDRAWAL'
        )
        THEN 1 ELSE 0
    END AS CASH_WDRW_IND,

    -- Cash deposit
    CASE
        WHEN base.txn_cat = 'CDM CASH DEPOSIT'
        THEN 1 ELSE 0
    END AS CASH_DEP_IND,

    -- BR1 credit categories
    CASE
        WHEN base.txn_cat IN (
            'CASH DEPOSIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS - CR PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS BR1_CR_TXN_CAT_INCL_IND,

    -- Investment descriptions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        THEN 1 ELSE 0
    END AS INVESTMENT_DESC_IND,

    base.remt_join_key

FROM
(
    SELECT
        enriched.cal_dt,
        --enriched.rview_prd,
        enriched.gcif,
        enriched.ucif,
        --enriched.cust_id,
        enriched.wrkf_id,
        enriched.acct_id,
        enriched.acct_num,
        enriched.acct_age_days,
        enriched.acct_sub_type,

        enriched.txn_id,
        enriched.process_date,
        enriched.process_time,
        enriched.amt,

        TRIM(
            REGEXP_REPLACE(
                REPLACE(
                    UPPER(COALESCE(enriched.counterparty_name, '')),
                    '*',
                    ''
                ),
                '\\s+',
                ' '
            )
        ) AS cntpty,

        CASE
            WHEN enriched.trans_type_code IN (1, 2) THEN 'D'
            WHEN enriched.trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind,

        enriched.txn_cat,

        UPPER(
            CONCAT_WS(
                ' ',
                enriched.oth_pymt_dtls,
                enriched.recipient_ref,
                enriched.serial_number
            )
        ) AS txn_desc,

        enriched.trans_type_code,
        enriched.reversal_code,
        enriched.serial_number AS remt_join_key,

        enriched.bank_origin_tran_cd,
        enriched.bank_origin_tran_desc,

        enriched.sens_illegal_gmbl_man_ind,
        enriched.sens_legal_gmbl_man_cntpty_pattern

    FROM
    (
        SELECT
            cust_acct.cal_dt,
            --cust_acct.rview_prd,
            cust_acct.gcif,
            cust_acct.ucif,
            --cust_acct.cust_id,
            cust_acct.wrkf_id,
            cust_acct.acct_id,
            cust_acct.acct_num,
            cust_acct.acct_age_days,
            cust_acct.acct_sub_type,

            medtl.tran_src_cd_id AS txn_id,
            medtl.process_date,
            medtl.process_time,
            medtl.amount AS amt,
            medtl.counterparty_name,
            medtl.trans_type_code,
            medtl.oth_pymt_dtls,
            medtl.recipient_ref,
            medtl.serial_number,
            medtl.reversal_code,

            tran_ref.txn_cat,

            bank_origin_cd.tran_cd AS bank_origin_tran_cd,
            bank_origin_cd.tran_desc AS bank_origin_tran_desc,

            sens_kw.sens_illegal_gmbl_man_ind,
            sens_kw.sens_legal_gmbl_man_cntpty_pattern

        FROM
        (
            -- ==========================================
            -- 1. ELIGIBLE CURRENT ACCOUNTS
            -- ==========================================
            SELECT
                cal_dt,
                --rview_prd,
                gcif,
                ucif,
                --cust_id,
                wrkf_id,
                acct_id,
                acct_num,
                CAST(acct_num AS BIGINT) AS acct_num_bigint,
                acct_age_days,
                acct_sub_type

            FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
              AND ACCT_INCL_IND = 1
              AND prod_level4_desc = 'Current Account'

              -- Testing only:
              -- AND acct_num IN (...)

        ) cust_acct

        INNER JOIN
        (
            -- ==========================================
            -- 2. TRANSACTION SOURCE
            -- ROLLING 12 MONTHS
            -- ==========================================
            SELECT
                tran_src_cd_id,
                acct_number,
                process_date,
                process_time,
                amount,
                counterparty_name,
                trans_type_code,
                oth_pymt_dtls,
                recipient_ref,
                serial_number,
                trans_source_code,
                external_trans_code,
                product,
                reversal_code

            FROM my_eprd_tb_si.si100001_cbs_medtl

            WHERE trans_type_code <> 5

              AND
              (
                  -- Previous year: start month to December
                  (
                      year = CAST(
                          CAST('${fcc_txn_end_year}' AS INT) - 1
                          AS STRING
                      )

                      AND month >= LPAD(
                          CAST(
                              PMOD(
                                  CAST('${fcc_txn_end_month}' AS INT),
                                  12
                              ) + 1
                              AS STRING
                          ),
                          2,
                          '0'
                      )

                      AND CAST('${fcc_txn_end_month}' AS INT) <> 12
                  )

                  OR

                  -- Ending year: January to end month
                  (
                      year = '${fcc_txn_end_year}'

                      AND month <= LPAD(
                          '${fcc_txn_end_month}',
                          2,
                          '0'
                      )

                      AND CAST('${fcc_txn_end_month}' AS INT) <> 12
                  )

                  OR

                  -- December ending: January to December
                  (
                      year = '${fcc_txn_end_year}'

                      AND CAST('${fcc_txn_end_month}' AS INT) = 12
                  )
              )

        ) medtl

            ON cust_acct.acct_num_bigint = medtl.acct_number

        -- ==========================================
        -- 3. TRANSACTION CATEGORY REFERENCE
        -- LATEST MAPPING PER JOIN KEY
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                src_chnl_cd,
                tran_cd,
                prod_type,
                tran_desc AS txn_cat

            FROM
            (
                SELECT
                    src_chnl_cd,
                    tran_cd,
                    prod_type,
                    tran_desc,

                    ROW_NUMBER() OVER
                    (
                        PARTITION BY
                            src_chnl_cd,
                            tran_cd,
                            prod_type

                        ORDER BY
                            start_ts DESC,
                            ctl_id DESC
                    ) AS rn

                FROM my_eprd_tb_utl.tran_ref_core

                -- Assumes 0 identifies non-deleted records.
                WHERE record_deleted_flag = 0

            ) ref_ranked

            WHERE rn = 1

        ) tran_ref

            ON medtl.trans_source_code = tran_ref.src_chnl_cd
           AND medtl.external_trans_code = tran_ref.tran_cd
           AND medtl.product = tran_ref.prod_type

        -- ==========================================
        -- 4. BANK-ORIGIN TRANSACTION REFERENCE
        -- LATEST PARTITION
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                bank_origin_cd.tran_cd,
                bank_origin_cd.tran_desc

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
                 bank_origin_cd

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
            ) latest

                ON bank_origin_cd.year =
                   SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(bank_origin_cd.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(bank_origin_cd.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE bank_origin_cd.prod_chnl = 'CA'

        ) bank_origin_cd

            ON medtl.external_trans_code = bank_origin_cd.tran_cd

        -- ==========================================
        -- 5. SENSITIVE KEYWORD REFERENCE
        -- SINGLE-ROW AGGREGATION
        -- ==========================================
        CROSS JOIN
        (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Illegal Gambling'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_illegal_gmbl_man_ind,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Legal Gambling Counterparty'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_legal_gmbl_man_cntpty_pattern

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
            ) latest

                ON kw.year = SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(kw.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(kw.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE kw.v_party_class = 'O'

        ) sens_kw

    ) enriched

) base;
```

### compute_CA_3

- **Files:** `recipes/compute_CA_3.hive`, `recipes/compute_CA_3.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `CA_3`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year
- **Description:** @00142610

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CA_3.hive`

```sql
SELECT
    base.cal_dt,
    base.rview_prd,
    DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
    base.txn_id,
    base.process_date AS txn_dt,

    CAST(
        FROM_UNIXTIME(
            UNIX_TIMESTAMP(
                CONCAT_WS(
                    ' ',
                    CAST(base.process_date AS STRING),
                    LPAD(CAST(base.process_time AS STRING), 6, '0')
                ),
                'yyyy-MM-dd HHmmss'
            ),
            'yyyy-MM-dd HH:mm:ss'
        ) AS TIMESTAMP
    ) AS txn_dttm,

    'CURRENT' AS chnl,

    base.gcif,
    base.ucif,
    base.cust_id,
    base.wrkf_id,
    base.acct_id,
    base.acct_num,
    base.acct_age_days,
    base.acct_sub_type,
    base.cntpty,
    base.dr_cr_ind,
    base.txn_cat,
    base.txn_desc,
    base.amt,

    -- Statutory payments
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
          OR base.cntpty RLIKE
             '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        THEN 1 ELSE 0
    END AS STATUTORY_PAY_IND,

    -- QR cash rewards
    CASE
        WHEN base.txn_desc RLIKE 'QR CASH REWARDS'
        THEN 1 ELSE 0
    END AS QR_CASH_IND,

    -- Amanah Saham
    CASE
        WHEN base.txn_desc RLIKE 'AMANAH SAHAM'
          OR base.cntpty RLIKE 'AMANAH SAHAM'
        THEN 1 ELSE 0
    END AS AMANAH_SAHAM_IND,

    -- Foreign transactions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.txn_cat RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR base.cntpty RLIKE
             '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        THEN 1 ELSE 0
    END AS FRGN_TXN_IND,

    -- Illegal gambling
    CASE
        WHEN base.sens_illegal_gmbl_man_ind IS NOT NULL
         AND base.txn_desc RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_illegal_gmbl_man_ind,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS SENS_GMBL_MAN_IND,

    -- Gambling keywords
    CASE
        WHEN base.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN base.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN base.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN base.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN base.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN base.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN base.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN base.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN base.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN base.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN base.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN base.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN base.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN base.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN base.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN base.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN base.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN base.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN base.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
        ELSE NULL
    END AS SENS_GMBL_KYWD,

    -- Legal gambling counterparties
    CASE
        WHEN base.sens_legal_gmbl_man_cntpty_pattern IS NOT NULL
         AND base.cntpty RLIKE
             CONCAT(
                 '\\b(',
                 base.sens_legal_gmbl_man_cntpty_pattern,
                 ')\\b'
             )
        THEN 1 ELSE 0
    END AS sens_legal_gmbl_man_cntpty_ind,

    CASE
        WHEN base.amt < 100 THEN 1
        ELSE 0
    END AS SMALL_TXN_IND,

    -- Bank-originated transactions
    CASE
        WHEN base.bank_origin_tran_cd IS NOT NULL
        THEN 1 ELSE 0
    END AS BANK_INIT_MAN_IND,

    base.bank_origin_tran_desc AS BANK_INIT_MAN_DESC,

    base.reversal_code AS reversal_cd,

    CASE
        WHEN base.reversal_code = 0 THEN 0
        ELSE 1
    END AS REVERSAL_IND,

    base.trans_type_code,

    CASE
        WHEN base.trans_type_code IN (1, 3)
        THEN 1 ELSE 0
    END AS MONETARY_TXN_IND,

    -- Internal transfers
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
        THEN 1 ELSE 0
    END AS INTERNAL_TRANSFERS_DESC_IND,

    -- Pass-through transaction categories
    CASE
        WHEN base.txn_cat IN (
            'WITHDRAWAL/FASTCASH',
            'ATM WITHDRAWAL',
            'CARDLESS WITHDRAWAL',
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'TRANSFER FR A/C',
            'INWARD CLEARING CHQ DEBIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHEQUE DEPOSIT',
            'CMS - CR PYMT MARS',
            'TRANSFER FROM A/C',
            'IBK FUND TFR FR A/C',
            'FUND TRANSFER TO A/C',
            'IBK FUND TFR TO A/C',
            'HOUSE CHQ DEPOSIT'
        )
        THEN 1 ELSE 0
    END AS PASSTHROUGH_TXN_CAT_INCL_IND,

    -- New account credit categories
    CASE
        WHEN base.txn_cat IN (
            'ACTIVATE ACCOUNT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'IBK FUND TRANSFER TO A/C',
            'HOUSE CHEQUE DEPOSIT',
            'CLEARING CHEQUE DEPOSIT',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS CR-PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS NEW_ACCT_CR_TXN_CAT_INCL_IND,

    -- Utility debit
    CASE
        WHEN base.dr_cr_ind = 'D'
         AND (
             TRIM(UPPER(base.txn_desc)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'

             OR TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
        THEN 1 ELSE 0
    END AS UTIL_DR_IND,

    -- BR10 debit categories
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) RLIKE
             '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\(DEBIT\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
        THEN 1 ELSE 0
    END AS BR10_DR_TXN_CAT_INCL_IND,

    -- Cash withdrawal
    CASE
        WHEN TRIM(UPPER(base.txn_cat)) IN (
            'CASH WITHDRAWAL',
            'MISC CASH WITHDRAWAL',
            'ATM WITHDRAWAL',
            'WITHDRAWAL/FASTCASH',
            'CARDLESS WITHDRAWAL'
        )
        THEN 1 ELSE 0
    END AS CASH_WDRW_IND,

    -- Cash deposit
    CASE
        WHEN base.txn_cat = 'CDM CASH DEPOSIT'
        THEN 1 ELSE 0
    END AS CASH_DEP_IND,

    -- BR1 credit categories
    CASE
        WHEN base.txn_cat IN (
            'CASH DEPOSIT',
            'CDM CASH DEPOSIT',
            'TRANSFER TO A/C',
            'INTER-BANK PAYMENT INTO A/C',
            'CLEARING CHQ DEP',
            'HOUSE CHQ DEP',
            'CMS - CR PYMT MARS'
        )
        THEN 1 ELSE 0
    END AS BR1_CR_TXN_CAT_INCL_IND,

    -- Investment descriptions
    CASE
        WHEN base.txn_desc RLIKE
             '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
        THEN 1 ELSE 0
    END AS INVESTMENT_DESC_IND,

    base.remt_join_key

FROM
(
    SELECT
        enriched.cal_dt,
        enriched.rview_prd,
        enriched.gcif,
        enriched.ucif,
        enriched.cust_id,
        enriched.wrkf_id,
        enriched.acct_id,
        enriched.acct_num,
        enriched.acct_age_days,
        enriched.acct_sub_type,

        enriched.txn_id,
        enriched.process_date,
        enriched.process_time,
        enriched.amt,

        TRIM(
            REGEXP_REPLACE(
                REPLACE(
                    UPPER(COALESCE(enriched.counterparty_name, '')),
                    '*',
                    ''
                ),
                '\\s+',
                ' '
            )
        ) AS cntpty,

        CASE
            WHEN enriched.trans_type_code IN (1, 2) THEN 'D'
            WHEN enriched.trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind,

        enriched.txn_cat,

        UPPER(
            CONCAT_WS(
                ' ',
                enriched.oth_pymt_dtls,
                enriched.recipient_ref,
                enriched.serial_number
            )
        ) AS txn_desc,

        enriched.trans_type_code,
        enriched.reversal_code,
        enriched.serial_number AS remt_join_key,

        enriched.bank_origin_tran_cd,
        enriched.bank_origin_tran_desc,

        enriched.sens_illegal_gmbl_man_ind,
        enriched.sens_legal_gmbl_man_cntpty_pattern

    FROM
    (
        SELECT
            cust_acct.cal_dt,
            cust_acct.rview_prd,
            cust_acct.gcif,
            cust_acct.ucif,
            cust_acct.cust_id,
            cust_acct.wrkf_id,
            cust_acct.acct_id,
            cust_acct.acct_num,
            cust_acct.acct_age_days,
            cust_acct.acct_sub_type,

            medtl.tran_src_cd_id AS txn_id,
            medtl.process_date,
            medtl.process_time,
            medtl.amount AS amt,
            medtl.counterparty_name,
            medtl.trans_type_code,
            medtl.oth_pymt_dtls,
            medtl.recipient_ref,
            medtl.serial_number,
            medtl.reversal_code,

            tran_ref.txn_cat,

            bank_origin_cd.tran_cd AS bank_origin_tran_cd,
            bank_origin_cd.tran_desc AS bank_origin_tran_desc,

            sens_kw.sens_illegal_gmbl_man_ind,
            sens_kw.sens_legal_gmbl_man_cntpty_pattern

        FROM
        (
            -- ==========================================
            -- 1. ELIGIBLE CURRENT ACCOUNTS
            -- ==========================================
            SELECT
                cal_dt,
                rview_prd,
                gcif,
                ucif,
                cust_id,
                wrkf_id,
                acct_id,
                acct_num,
                CAST(acct_num AS BIGINT) AS acct_num_bigint,
                acct_age_days,
                acct_sub_type

            FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
              AND ACCT_INCL_IND = 1
          --    AND prod_level4_desc = 'Current Account'

              -- Testing only:
              -- AND acct_num IN (...)

        ) cust_acct

        INNER JOIN
        (
            -- ==========================================
            -- 2. TRANSACTION SOURCE
            -- ROLLING 24 MONTHS
            -- ==========================================
            SELECT
                tran_src_cd_id,
                acct_number,
                process_date,
                process_time,
                amount,
                counterparty_name,
                trans_type_code,
                oth_pymt_dtls,
                recipient_ref,
                serial_number,
                trans_source_code,
                external_trans_code,
                product,
                reversal_code

            FROM my_eprd_tb_si.si100001_cbs_medtl

            WHERE trans_type_code <> 5

              AND
              (
                  -- Starting year
                  (
                      year = '${p12m_fcc_txn_start_year}'
                      AND month >= LPAD(
                          '${p12m_fcc_txn_start_month}',
                          2,
                          '0'
                      )
                  )

                  OR

                  -- Full intermediate years
                  (
                      year > '${p12m_fcc_txn_start_year}'
                      AND year < '${fcc_txn_end_year}'
                  )

                  OR

                  -- Ending year
                  (
                      year = '${fcc_txn_end_year}'
                      AND month <= LPAD(
                          '${fcc_txn_end_month}',
                          2,
                          '0'
                      )
                  )
              )

        ) medtl

            ON cust_acct.acct_num_bigint = medtl.acct_number

        -- ==========================================
        -- 3. TRANSACTION CATEGORY REFERENCE
        -- LATEST MAPPING PER JOIN KEY
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                src_chnl_cd,
                tran_cd,
                prod_type,
                tran_desc AS txn_cat

            FROM
            (
                SELECT
                    src_chnl_cd,
                    tran_cd,
                    prod_type,
                    tran_desc,

                    ROW_NUMBER() OVER
                    (
                        PARTITION BY
                            src_chnl_cd,
                            tran_cd,
                            prod_type

                        ORDER BY
                            start_ts DESC,
                            ctl_id DESC
                    ) AS rn

                FROM my_eprd_tb_utl.tran_ref_core

                -- Assumes 0 identifies non-deleted records.
                WHERE record_deleted_flag = 0

            ) ref_ranked

            WHERE rn = 1

        ) tran_ref

            ON medtl.trans_source_code = tran_ref.src_chnl_cd
           AND medtl.external_trans_code = tran_ref.tran_cd
           AND medtl.product = tran_ref.prod_type

        -- ==========================================
        -- 4. BANK-ORIGIN TRANSACTION REFERENCE
        -- LATEST PARTITION
        -- ==========================================
        LEFT JOIN
        (
            SELECT
                bank_origin_cd.tran_cd,
                bank_origin_cd.tran_desc

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
                 bank_origin_cd

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
            ) latest

                ON bank_origin_cd.year =
                   SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(bank_origin_cd.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(bank_origin_cd.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE bank_origin_cd.prod_chnl = 'CA'

        ) bank_origin_cd

            ON medtl.external_trans_code = bank_origin_cd.tran_cd

        -- ==========================================
        -- 5. SENSITIVE KEYWORD REFERENCE
        -- SINGLE-ROW AGGREGATION
        -- ==========================================
        CROSS JOIN
        (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Illegal Gambling'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_illegal_gmbl_man_ind,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN 1
                        END
                    ) > 0

                    THEN CONCAT_WS(
                        '|',
                        COLLECT_LIST(
                            CASE
                                WHEN kw.category = 'Legal Gambling Counterparty'
                                 AND TRIM(
                                     COALESCE(kw.sensitive_keywords, '')
                                 ) <> ''
                                THEN kw.sensitive_keywords
                            END
                        )
                    )
                    ELSE NULL
                END AS sens_legal_gmbl_man_cntpty_pattern

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

            INNER JOIN
            (
                SELECT
                    MAX(
                        CONCAT_WS(
                            '-',
                            year,
                            LPAD(month, 2, '0'),
                            LPAD(day, 2, '0')
                        )
                    ) AS max_partition

                FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
            ) latest

                ON kw.year = SUBSTR(latest.max_partition, 1, 4)

               AND LPAD(kw.month, 2, '0') =
                   SUBSTR(latest.max_partition, 6, 2)

               AND LPAD(kw.day, 2, '0') =
                   SUBSTR(latest.max_partition, 9, 2)

            WHERE kw.v_party_class = 'O'

        ) sens_kw

    ) enriched

) base;
```

### compute_CDDC_BRANCH_BUSINESS

- **Files:** `recipes/compute_CDDC_BRANCH_BUSINESS.json`, `recipes/compute_CDDC_BRANCH_BUSINESS.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_BRANCH_BUSINESS_20261028`
- **Outputs:** `CDDC_BRANCH_BUSINESS`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CDDC_FINANCIAL_COMPANY

- **Files:** `recipes/compute_CDDC_FINANCIAL_COMPANY.json`, `recipes/compute_CDDC_FINANCIAL_COMPANY.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_FINANCIAL_COMPANY_20261028`
- **Outputs:** `CDDC_FINANCIAL_COMPANY`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CDDC_INFO_BUSINESS

- **Files:** `recipes/compute_CDDC_INFO_BUSINESS.json`, `recipes/compute_CDDC_INFO_BUSINESS.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_INFO_BUSINESS_20261028`
- **Outputs:** `CDDC_INFO_BUSINESS`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CDDC_INFO_COMPANY

- **Files:** `recipes/compute_CDDC_INFO_COMPANY.json`, `recipes/compute_CDDC_INFO_COMPANY.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_INFO_COMPANY_20261028`
- **Outputs:** `CDDC_INFO_COMPANY`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CDDC_OFFICER_COMPANY

- **Files:** `recipes/compute_CDDC_OFFICER_COMPANY.json`, `recipes/compute_CDDC_OFFICER_COMPANY.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_OFFICER_COMPANY_20261028`
- **Outputs:** `CDDC_OFFICER_COMPANY`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CDDC_OWNER_BUSINESS

- **Files:** `recipes/compute_CDDC_OWNER_BUSINESS.json`, `recipes/compute_CDDC_OWNER_BUSINESS.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_OWNER_BUSINESS_20261028`
- **Outputs:** `CDDC_OWNER_BUSINESS`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CDDC_SHAREHOLDER_COMPANY

- **Files:** `recipes/compute_CDDC_SHAREHOLDER_COMPANY.json`, `recipes/compute_CDDC_SHAREHOLDER_COMPANY.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_SHAREHOLDER_COMPANY_20261028`
- **Outputs:** `CDDC_SHAREHOLDER_COMPANY`

_No code file — sync (copy) recipe configured in JSON only._

### compute_chech

- **Files:** `recipes/compute_chech.hive`, `recipes/compute_chech.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `chech`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year
- **Description:** @00142610

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_chech.hive`

```sql
EXPLAIN
SELECT
    cust_acct.acct_num,
    medtl.tran_src_cd_id

FROM
(
    SELECT
        acct_num,
        CAST(acct_num AS BIGINT) AS acct_num_bigint

    FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      AND ACCT_INCL_IND = 1
) cust_acct

INNER JOIN
(
    SELECT
        tran_src_cd_id,
        acct_number

    FROM my_eprd_tb_si.si100001_cbs_medtl

    WHERE trans_type_code <> 5

      AND (
             (year = '${p12m_fcc_txn_start_year}'
              AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))

          OR (year > '${p12m_fcc_txn_start_year}'
              AND year < '${fcc_txn_end_year}')

          OR (year = '${fcc_txn_end_year}'
              AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
      )
) medtl

ON cust_acct.acct_num_bigint = medtl.acct_number;
```

### compute_country_list_hive

- **Files:** `recipes/compute_country_list_hive.json`, `recipes/compute_country_list_hive.sync`
- **Type / engine:** sync
- **Inputs:** `country_list`
- **Outputs:** `country_list_hive`

_No code file — sync (copy) recipe configured in JSON only._

### compute_CUST_ACCT_REL_DLY_SNAP

- **Files:** `recipes/compute_CUST_ACCT_REL_DLY_SNAP.hive`, `recipes/compute_CUST_ACCT_REL_DLY_SNAP.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `prod_mo_snap`, `cdd_mo_acct_bal`, `acct_mo_snap`, `prod_mo_snap_hive_uat`, `acct_mo_snap_hive_uat`, `mo_acct_bal_hive`, `annual_adb_uat`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `CUST_ACCT_REL_DLY_SNAP`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.hive`

```sql
SELECT
    cust_info.cal_dt
    , acct.me_dt
    , cust_info.gcif -- Unique Key
    , cust_info.ucif -- Unique Key
    , cust_info.wrkf_id  -- Unique Key
    -- , cust_info.cust_id
    , cust_info.RVIEW_PRD
    -- , cust_info.nm
    -- , cust_info.v_prty_clas
    , cust_info.TXN_STRT_DT
    , cust_info.TXN_END_DT
    -- , cust_info.`prior_12m_start_dt`
    -- , cust_info.``prior_12m_end_dt``

    , acct.acct_id
    , acct.acct_num
    , acct.acct_type
    , acct.acct_sub_type
    , acct.acct_sts
    , acct.acct_clsd_ind
    , acct.acct_clsd_dt
    , acct.acct_opnd_dt

    , DATEDIFF(cust_info.txn_end_dt, acct.acct_opnd_dt) as acct_age_days -- For WL3

    , acct.prod_id
    , prod.prod_level4_desc
    , prod.prod_level5_desc
    , bal.BAL_OUTST_GLOBL_AMT as CURR_BAL_AMT
    , adb.ANL_ADB
    , CASE
         WHEN  (prod.prod_level4_desc in ('Savings', 'Current Account', 'OD') AND acct.acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT')
             THEN 'CASA'
         WHEN prod.prod_level4_desc = 'Term Deposits' AND (bal_outst_globl_amt = 0 OR bal_outst_globl_amt is null)
             THEN 'Term Deposits without balance'
         WHEN TRIM(prod.prod_level5_desc) in ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards') OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal.BAL_OUTST_GLOBL_AMT,0) > 0)
             THEN 'Non CASA'
         WHEN acct_num is null
             THEN 'No product holding'
      ELSE 'Other products'
      END AS prod_hldng_type
      , CASE
           WHEN (prod.prod_level4_desc != 'Term Deposits' AND (acct_clsd_dt is null OR acct_clsd_dt > TXN_STRT_DT) )
           OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal_outst_globl_amt, 0) > 0)
               THEN 1
           ELSE 0
       END AS ACCT_INCL_IND

FROM
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_ent_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust_info
LEFT JOIN
(
    SELECT
        acct_id
       , acct_num
       , acct_type
       , acct_sts
       , acct_clsd_ind
       , acct_opnd_dt
       , acct_clsd_dt
       , acct_sub_type
       , prmry_cust_id
       , prod_id
       , '2026-09-31' as me_dt
       -- , me_dt
    -- SM: UAT workaround
    FROM `dataiku_db`.`aar_entities_acct_mo_snap_hive_uat`
    -- FROM `my_eprd_td_hdp_transit`.`acct_mo_snap`


) acct
ON cust_info.cust_id = acct.prmry_cust_id
LEFT JOIN
(
    SELECT
        prod_id
        , prod_level4_desc
        , prod_level5_desc
     -- SM: UAT workaround
    FROM `dataiku_db`.`aar_entities_prod_mo_snap_hive_uat`
    -- FROM my_eprd_td_hdp_transit.prod_mo_snap

) prod
ON acct.prod_id = prod.prod_id
LEFT JOIN
(
    SELECT
        acct_id
        , BAL_OUTST_GLOBL_AMT
    -- SM: UAT WORKAROUND
    FROM `dataiku_db`.`aar_entities_mo_acct_bal_hive`
    -- FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
    -- WHERE year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
    -- AND month =  SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
    -- AND day = SUBSTR('${cdd_mo_bal_latest_partition}', 9, 2)

) bal
ON acct.acct_id = bal.acct_id
LEFT JOIN
(
    SELECT
        acct_id
        , aVG(avg_bal_out_globl_amt) as ANL_ADB
    -- SM: UAT WORKAROUND
    -- FROM `dataiku_db`.`aar_entities_annual_adb_uat`

    FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
    WHERE
    (
      year > SUBSTR(add_months('${cdd_mo_bal_latest_partition}', -11), 1, 4)
      OR (year = SUBSTR(add_months('${cdd_mo_bal_latest_partition}', -11), 1, 4) )
         AND month >= SUBSTR(add_months('${cdd_mo_bal_latest_partition}', -11), 6, 2)
    )
    AND
    (
        year < SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
     OR (year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4))
         AND month <= SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
    )
     GROUP BY acct_id

) adb
ON acct.acct_id = adb.acct_id

;
```

### compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE

- **Files:** `recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`, `recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP`
- **Outputs:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`

```sql
SELECT
    acct.cal_dt
    , acct.me_dt
    , acct.gcif
    , acct.ucif
    , acct.wrkf_id
    , acct.cust_id
    , acct.RVIEW_PRD
    , acct.nm
    , acct.v_prty_clas
    , acct.TXN_STRT_DT
    , acct.TXN_END_DT
    , acct.`prior_12m_strt_dt`
    , acct.`prior_12m_end_dt`


    , acct.acct_id
    , acct.acct_num
    , acct.acct_type
    , acct.acct_sub_type
    , acct.acct_sts
    , acct.acct_clsd_ind
    , acct.acct_clsd_dt
    , acct.acct_opnd_dt

    , acct.acct_age_days

    , acct.prod_id
    , acct.prod_level4_desc
    , acct.prod_level5_desc
    , acct.bal_oust_amt
    , acct.anl_adb
    , acct.prod_hldng_type
    , acct.ACCT_INCL_IND

FROM
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) acct
INNER JOIN
(
    SELECT
        ucif
    FROM `dataiku_db`.`aar_entities_cust_prfl_sample`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust_sample
ON acct.ucif = cust_sample.ucif

;
```

### compute_cust_mo_snap_hive_uat

- **Files:** `recipes/compute_cust_mo_snap_hive_uat.json`, `recipes/compute_cust_mo_snap_hive_uat.sql`
- **Type / engine:** sql_query
- **Inputs:** `CUST_MO_SNAP_UAT`
- **Outputs:** `cust_mo_snap_hive_uat`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.sql`

```sql
SELECT DISTINCT
  CUST_ID
  , GCIF
  , CUST_TYPE
  , OTHER_ID
  , NEW_IC_NUM
  , OTHER_ID_TYPE
  , OTHER_ID_2
  , OTHER_ID_TYPE_2
  , "SPL_MENTION_ACCT_IND"
  , "WATCH_LIST_IND"
  , "BNM_ASGN_NUM"
  , CUST_CLAS
  , CUST_NM
  , ACTIVE_IND
  , CUST_RLTNSHP_STRT_DT
  , MKT_SEGMT
  , SUB_MKT_SEGMT
  , SRVC_CD
  , CUST_SEGMT
  , START_TS
  , START_DATE
  , CTL_ID
-- SM : 13 OCt - change to MO_SNAP from CUST
FROM
  "MY_EPRD2_VR_CDM"."CUST_MO_SNAP"
WHERE me_dt = '2026-09-30'
;
```

### compute_CUST_PRFL_DLY_SNAP

- **Files:** `recipes/compute_CUST_PRFL_DLY_SNAP.hive`, `recipes/compute_CUST_PRFL_DLY_SNAP.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si943002_cddc_aar_case_gcif`, `si553014_trt_party_global`, `si553016_trt_party_local`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL_HIVE`, `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `experian_info`, `gcif_listing`, `cust_mo_snap_hive_uat`, `si943013_ref_cddc_industry_type`, `historical_estr_custlvl`
- **Outputs:** `CUST_PRFL_DLY_SNAP`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.hive`

```sql
SELECT
    '${pipeline_run_dt}' AS cal_dt
    , manual_gcif.TRAN_START_DT AS TXN_STRT_DT
    , manual_gcif.TRAN_END_DT AS TXN_END_DT
    , CONCAT_WS(' - ', CAST(TRAN_START_DT AS STRING), CAST(TRAN_END_DT AS STRING)) AS RVIEW_PRD
    -- , TRUNC(ADD_MONTHS(DATE_ADD(manual_gcif.TRAN_START_DT, -1), -11), 'MM') as prior_12_mo_start_dt
    -- , DATE_ADD(manual_gcif.TRAN_START_DT, -1) as prior_12_mo_end_dt
    , manual_gcif.gcif
    , cast(party_local.v_ucif_id as int) AS ucif
    , cust.cust_id
    , party_global.name AS nm

    , manual_gcif.V_PARTY_CLASS AS prty_clas
    , manual_gcif.WORKFLOW_ID AS wrkf_id
    , manual_gcif.V_WORKFLOW_TYPE AS wrkf_type
    , manual_gcif.WORKFLOW_CREATE_DT AS wrkf_crt_dt
    -- Additional entities cols
    , party_local.v_industry_code AS IDSTRY_CD
    , industry.v_industry_desc AS IDSTRY_DESC
    , industry_type.industry_type AS IDSTRY_TYPE
    , party_local.v_final_al AS FINAL_AL
    , party_global.v_legal_structure AS LEGAL_STRC
    , corp_profile.v_org_size AS ORG_SIZE

    , COALESCE(experian.incorp_dt, party_global.d_incorporation_date) as INC_DT
    , experian.expiry_dt AS EXP_DT
    , experian.update_dt AS EXP_DT_UPDT_DT
    , experian.status AS STS
    , experian.nature_of_business AS NOB
    , experian.financial_year_end as FIN_YE
    , COALESCE(experian.revenue, financials.n_annual_sales_turnover) as AST
    , COALESCE(experian.paidup_capital, financials.n_paid_up_capital)  as PAIDUP_CAP
    , COALESCE(experian.n_directors, party_relationship.n_directors) as N_DRCTRS
    -- , experian.sole_director_id
    -- , experian.shareholder_id
    -- , experian.shareholder_shares_perc
    , COALESCE(experian.single_cp_ind, party_relationship.redw_single_cp_ind) AS SNGL_CP_IND
    -- ESTR info
    -- , estr.`last_rview_dt`
    -- , estr.`rview_dt_list`
    -- , estr.`estr_tagging_list`
    -- , estr.`estr_raised_ind`
FROM
(
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS UCIF,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS GCIF,
        V_PARTY_CLASS,
        WORKFLOW_ID,
        V_WORKFLOW_TYPE,
        WORKFLOW_CREATE_DT,
        TRAN_START_DT,
        TRAN_END_DT
    -- SM: Replace with aar_case_gcif later
    FROM dataiku_db.aar_entities_gcif_listing
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'


) manual_gcif

LEFT JOIN
(
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') as v_ucif_id
        , v_regd_party_name AS name
        , v_legal_structure
        , d_incorporation_date
    FROM `sg_eprd_tb_si`.`si553014_trt_party_global`
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) party_global
ON manual_gcif.UCIF = party_global.v_ucif_id

LEFT JOIN
(
    SELECT
        party_local.v_ucif_id
        , party_local.d_last_review_date
        , v_industry_code
        , v_final_al
    FROM `sg_eprd_tb_si`.`si553016_trt_party_local` party_local
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
)  party_local
ON  manual_gcif.UCIF = party_local.v_ucif_id

LEFT JOIN
(
    SELECT
        cust_id,
        LPAD(gcif, 9, '0') AS gcif
    -- FROM `my_eprd_td_hdp_transit`.`cust_mo_snap`
    -- WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    -- AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    -- AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
    -- sm: workaround for UAT
    FROM `dataiku_db`.`aar_entities_cust_mo_snap_hive_uat`

) cust
ON manual_gcif.gcif = cust.gcif

LEFT JOIN
(
    SELECT
        v_industry_desc
        , v_industry_code
    FROM sg_eprd_vr_si.si553048_trt_industry
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) industry
ON party_local.v_industry_code = industry.v_industry_code

LEFT JOIN
(
    SELECT
        V_INDUSTRY_CODE
        , industry_type
    FROM `my_eprd_tb_si`.`si943013_ref_cddc_industry_type`ind_type
    INNER JOIN
    (
      SELECT
          MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0'))) as max_partition
      FROM  `my_eprd_tb_si`.`si943013_ref_cddc_industry_type`
    ) latest
    -- ON concat_Ws('-', ind_type.year, ind_type.month, ind_type.day) = concat_Ws('-', year, month, day)
    ON ind_type.year = SUBSTR(latest.max_partition, 1, 4)
    AND LPAD(ind_type.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
    AND LPAD(ind_type.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
) industry_type
ON industry_type.v_industry_code = party_local.V_INDUSTRY_CODE

LEFT JOIN
(
    SELECT
        v_ucif_id
        , v_org_size
    fROM sg_eprd_vr_si.si553004_trt_party_corp_profile
     WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) corp_profile
ON manual_gcif.ucif = corp_profile.v_ucif_id

LEFT JOIN
(
    SELECT
        ucif
        , incorp_dt
        , expiry_dt
        , update_dt
        , status
        , nature_of_business
        , n_directors
        , sole_director_id
        , shareholder_id
        , shareholder_shares_perc
        , financial_year_end
        , revenue
        , paidup_capital
        , single_cp_ind
    FROM dataiku_db.${projectKey}_experian_info
    -- SM: Pyspark code to exclude partitioned reading from experian info cte
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) experian
ON manual_gcif.ucif = experian.ucif

LEFT JOIN
(
    SELECT
        v_ucif_id
        , n_annual_sales_turnover
        , n_paid_up_capital
    fROM sg_eprd_vr_si.si553013_trt_party_financials
     WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) financials
ON manual_gcif.ucif = financials.v_ucif_id

LEFT JOIN
(
    SELECT
        a.v_prim_pty_ucif_id as v_ucif_id
        , a.n_directors
        , a.sole_director_ucif_id
        , b.all_positions as sole_director_positions
        , CASE
             WHEN sort_array(all_positions) = array('AUSG', 'EXDR', 'UBOS')
                 THEN 1
             ELSE 0
          END AS redw_single_cp_ind
    FROM
    (
        SELECT
            v_prim_pty_ucif_id
            , count(*) as n_directors
            , CASE
                 WHEN count(*) = 1
                     THEN MAX(v_sec_pty_ucif_id)
                 ELSE null
              END as sole_director_ucif_id
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        AND v_relation_type_cd = 'EXDR'
        GROUP BY v_prim_pty_ucif_id
    ) a
    LEFT JOIN
    (
        SELECT
            v_prim_pty_ucif_id
            , v_sec_pty_ucif_id
            , COLLECT_LIST(v_relation_type_cd) as all_positions
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        GROUP BY v_prim_pty_ucif_id, v_sec_pty_ucif_id
    ) b
    ON a.v_prim_pty_ucif_id = b.v_prim_pty_ucif_id
    AND a.sole_director_ucif_id = b.v_sec_pty_ucif_id
) party_relationship
ON manual_gcif.ucif = party_relationship.v_ucif_id
-- LEFT JOIN
-- (
--     SELECT *
--     FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
--     WHERE year = '${pipeline_run_year}'
--     AND month = '${pipeline_run_month}'
--     AND day = '${pipeline_run_day}'
-- ) estr
-- ON manual_gcif.ucif = estr.ucif
;
```

### compute_cust_prfl_dly_snap_mod

- **Files:** `recipes/compute_cust_prfl_dly_snap_mod.hive`, `recipes/compute_cust_prfl_dly_snap_mod.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP`
- **Outputs:** `cust_prfl_dly_snap_mod`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.hive`

```sql
SELECT
    `cal_dt`,
    `RVIEW_PRD`,
    `gcif`,
    `ucif`,
    `cust_id`,
    `nm`,
    `dob`,
    `age`,
    `v_prty_clas`,
    `wrkf_id`,
    `v_wrkf_type`,
    `wrkf_crt_dt`,
    `tran_strt_dt`,
    `TRAN_END_DT`,
    `incm_rng_desc`,
    `incm_last_updt`,
    `mo_sal`,
    `anl_sal`,
    `mo_sal_blw_20k`,
    `ok_incm_recency`,
    `occp`,
    `occp_sectr`,
    `occp_sectr_cd`,
    `emplr`,
    `emp_type`,
    `mm2h`,
    `prft_mrgn`,
    `busn_occp_ind`,
    `stdnt_ind`,
    `housemaker_ind`,
    `unemployed_ind`,
    `stdnt_ovr_26_age_ind`,
    `chief_exec_ind`,
    `whitelist_salr_ind`
    , n_annual_sales_turnover
    , n_paid_up_capital
    , date_add(tran_strt_dt, -1) as prior_12m_end_dt
    , as prior_12m_start_dt
FROM `dataiku_db`.`aar_indi_test_test_cust_prfl_dly_snap` a
LEFT JOIN
(
    SELECT
        n_annual_sales_turnover
        , n_paid_up_capital
        , v_ucif_id
    FROM trt_financials
    WHERE year
    AND
) b
ON a.v_ucif_id = b.v_ucif_id
LEFT JOIN
(
    SELECT
    FROM party
    WHERE
    GROUP BY
)
)
```

### compute_cust_prfl_sample

- **Files:** `recipes/compute_cust_prfl_sample.hive`, `recipes/compute_cust_prfl_sample.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_PRFL_DLY_SNAP`
- **Outputs:** `cust_prfl_sample`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_cust_prfl_sample.hive`

```sql
SELECT
    `cal_dt`,
    `TXN_STRT_DT`,
    `TXN_END_DT`,
    `RVIEW_PRD`,
    `prior_12m_start_dt`,
    `prior_12m_end_dt`,
    `gcif`,
    `ucif`,
    `cust_id`,
    `nm`,
    `v_prty_clas`,
    `wrkf_id`,
    `v_wrkf_type`,
    `wrkf_crt_dt`,
    `last_review_dt`,
    `v_industry_code`,
    `v_industry_desc`,
    `industry_type`,
    `v_final_al`,
    `v_legal_structure`,
    `v_org_size`,
    `EXPERIAN_INCORP_DT`,
    `REDW_INCORP_DT`,
    `expiry_dt`,
    `update_dt`,
    `status`,
    `nature_of_business`,
    `financial_year_end`,
    `experian_ast`,
    `redw_ast`,
    `experian_paidup_capital`,
    `redw_paidup_capital`,
    `experian_n_directors`,
    `redw_n_directors`,
    `sole_director_id`,
    `shareholder_id`,
    `shareholder_shares_perc`,
    `redw_single_cp_ind`,
    `experian_single_cp_ind`
  FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
ORDER BY RAND()
LIMIT 100;

;
```

### compute_CUST_TAGLEVEL_COMMENT

- **Files:** `recipes/compute_CUST_TAGLEVEL_COMMENT.hive`, `recipes/compute_CUST_TAGLEVEL_COMMENT.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_CUST_RISK_PRFL`, `WRTUP_REF_COPY`
- **Outputs:** `CUST_TAGLEVEL_COMMENT`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.hive`

```sql
SELECT
  gcif
  , ucif
  , wrkf_id
  , rview_prd
  , prod_hldng
  , CONCAT( '[CASA - CUSTOMER LEVEL RED FLAG]' , '\n- ', CONCAT_WS( '\n- ', COLLECT_LIST(piece_text) )) as section_text

FROM
(
  SELECT
     gcif
    , ucif
    , wrkf_id
    , rview_prd
    , prod_hldng
    , comment_tag
    -- , tag_priority
    , TRIGR_COL

    , REGEXP_REPLACE
      (
        CONCAT_WS
        (
          ' '
          , SORT_ARRAY
            (
              COLLECT_LIST
              (
                TRIM
                (
                  CONCAT
                  (
                    LPAD
                    (
                      CAST(id AS STRING), 5, 0
                    ), '#@#', TRIM(generated_script)
                  )
                )
              )
            )
        )
      , '(^| )[0-9]{5}#@#', '$1') as piece_text

    -- , CONCAT_WS(' ', TRANSFORM( SORT_ARRAY( COLLECT_LIST(NAMED_STRUCT('id', id, 'generated_script',generated_script) ) ), x ->x.generated_script) ) as piece_text_mod

  FROM
  (
    SELECT
      cust_risk.gcif
      , cust_risk.ucif
      , cust_risk.wrkf_id
      , cust_risk.rview_prd
      , cust_risk.prod_hldng


      , cust_risk_trigger_col.trigger_col_name
      , cust_risk_trigger_col.trigger_col_value
      , wrtup_ref.ID -- for arrangement purpose
      , wrtup_ref.TRIGR_COL
      , wrtup_ref.TRIGR_VAL
      , wrtup_ref.STS
      , wrtup_ref.PARAM_NM
      , wrtup_ref.FL
      , wrtup_ref.SCRP

      , cust_risk_param_col.param_name
      , cust_risk_param_col.param_value

      , CASE

          WHEN CAT = 'BR'
          AND sts = 'flagged'
            THEN '[CASA - CUSTOMER LEVEL RED FLAG]'
        END AS comment_tag

      , CASE
    			WHEN wrtup_ref.param_nm IS NULL
    				 OR TRIM(wrtup_ref.param_nm) = ''
    				 OR wrtup_ref.scrp NOT LIKE '%<<%'
    				  THEN wrtup_ref.scrp
    			ELSE
    			  REGEXP_REPLACE
      			(
      				wrtup_ref.scrp,
      				CONCAT('<<', wrtup_ref.param_nm, '>>'),
      				CASE
      					WHEN cust_risk_param_col.param_value IS NULL
      						 OR TRIM(cust_risk_param_col.param_value) = ''
      						THEN ''
      					ELSE CAST(cust_risk_param_col.param_value AS STRING)
      				END
      			)
    		END AS generated_script
    FROM
    (
      SELECT
            gcif
          , ucif
          , wrkf_id
          , rview_prd
          , prod_hldng
      FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'

    ) cust_risk
    -- INNER JOIN Keep rows with comment only
    LEFT JOIN
    (
      SELECT
          cal_dt
          , gcif
          , ucif
          , wrkf_id
          , trigger_col_name
          , trigger_col_value
      FROM
      (
        SELECT
          cal_dt
          , gcif
          , ucif
          , wrkf_id
          , FL_2_SUSPC_CNTPTY_CUSTLVL
          , FL_3_ILGL_GMBL_CUSTLVL
          , FL_4_OUTDATED_INFO
          , FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL
          , fl_oos_suspc_cc

        FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
      ) a
      LATERAL VIEW STACK
      (
          5
          , 'FL_2_SUSPC_CNTPTY_CUSTLVL', CAST(FL_2_SUSPC_CNTPTY_CUSTLVL as string)
          , 'FL_3_ILGL_GMBL_CUSTLVL', CAST(FL_3_ILGL_GMBL_CUSTLVL as string)
          , 'FL_4_OUTDATED_INFO', CAST(COALESCE(FL_4_OUTDATED_INFO, 0) AS STRING)


          , 'FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL', CAST(FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL as string)
          , 'fl_oos_suspc_cc', CAST(fl_oos_suspc_cc as string)

      ) s AS trigger_col_name, trigger_col_value

    ) cust_risk_trigger_col
    ON cust_risk.gcif = cust_risk_trigger_col.gcif
    INNER JOIN
    (
      SELECT
            ID -- for arrangement purpose
          , TRIGR_COL
          , TRIGR_VAL
          , STS
          , PARAM_NM
          , FL
          , SCRP
          , cat

      FROM dataiku_db.AAR_ENTITIES_WRTUP_REF_COPY wrtup_ref
      WHERE TRIM(GRNLT) = 'CUST'
    ) wrtup_ref
    ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(cust_risk_trigger_col.trigger_col_name))
    AND CAST(wrtup_ref.TRIGR_VAL AS STRING) = cust_risk_trigger_col.trigger_col_value

    LEFT JOIN
    (
      SELECT
        cal_dt
        , gcif
        , ucif
        , wrkf_id
        , param_name
        , param_value
      FROM
      (
        SELECT
              cal_dt
            , gcif
            , ucif
            , wrkf_id
            , FL_2_SUSPC_CNTPTY_LIST
            , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
            , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
            , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
            , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
            , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
            , FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
            , FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
            , FL_3_SML_GMBL_CR_CNT
            , FL_3_GMBL_KW_LIST
            , FL_4_STS
            , FL_4_EXP_DT
            , FL_7_YRLY_CLEAN_CR_AMT
            , FL_7_YRLY_DR_AMT
        FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL a
          WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
      ) a
      LATERAL VIEW STACK
      (
        14
        , 'FL_2_SUSPC_CNTPTY_LIST' , CAST(FL_2_SUSPC_CNTPTY_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_DR_CNT_LIST' , cAST(FL_2_SUSPC_CNTPTY_DR_CNT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_DR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_DR_AMT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_CR_CNT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_CNT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_CR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_AMT_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST' , CAST(FL_2_SUSPC_CNTPTY_FINAL_AL_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST' , CAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST' , CAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST AS STRING)

        , 'FL_3_SML_GMBL_CR_CNT' , CAST(FL_3_SML_GMBL_CR_CNT AS STRING)
        , 'FL_3_GMBL_KW_LIST' , CAST(FL_3_GMBL_KW_LIST AS STRING)

        , 'FL_4_STS' , CAST(FL_4_STS AS STRING)
        , 'FL_4_EXP_DT' , CAST(FL_4_EXP_DT AS STRING)

        , 'FL_7_YRLY_CLEAN_CR_AMT' , CAST(FL_7_YRLY_CLEAN_CR_AMT AS STRING)
        , 'FL_7_YRLY_DR_AMT ' , CAST(FL_7_YRLY_DR_AMT  AS STRING)

      )s AS param_name, param_value

    ) cust_risk_param_col
    ON cust_risk_param_col.gcif = cust_risk.gcif
    AND wrtup_ref.param_nm = cust_risk_param_col.param_name


    WHERE wrtup_ref.`scrp` IS NOT NULL
      AND TRIM(wrtup_ref.`scrp`) <> ''
      AND wrtup_ref.`cat` IN ('DM', 'BR', 'WL', 'OOS')

  ) generated_rule



  GROUP BY
    gcif
    , ucif
    , wrkf_id
    , rview_prd
    , prod_hldng
    , comment_tag
    , TRIGR_COL
) piece_text
GROUP BY
  gcif
  , ucif
  , wrkf_id
  , rview_prd
  , prod_hldng

;
```

### compute_domestic_monthly_consistent_ind_acctlevel

- **Files:** `recipes/compute_domestic_monthly_consistent_ind_acctlevel.hive`, `recipes/compute_domestic_monthly_consistent_ind_acctlevel.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Outputs:** `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.hive`

```sql
SELECT
    a.acct_num
    , a.gcif
    , a.domestic_no_monthly_outlier_ind
FROM
(
    SELECT
        acct_num
        , gcif
        , CASE WHEN MIN(consistent_domestic_monthly_txn_ind) = 1 THEN 1 ELSE 0 END AS domestic_no_monthly_outlier_ind
    FROM
    (
        SELECT
            a.acct_num
            , a.rview_mo
            , a.gcif
            , a.tot_mo_cr_amt
            , a.tot_mo_dr_amt
            , b.domestic_cr_mo_txn_amt_threshold
            , b.domestic_dr_mo_txn_amt_threshold
            , CASE
                 WHEN (a.tot_mo_cr_amt <= b.domestic_cr_mo_txn_amt_threshold
                   AND a.tot_mo_dr_amt <= b.domestic_dr_mo_txn_amt_threshold)
                     THEN 1
                 ELSE 0
             END AS consistent_domestic_monthly_txn_ind
        FROM
        (
            SELECT
                acct_num
                , gcif
                , rview_mo
                , tot_mo_cr_amt
                , tot_mo_dr_amt
           FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_sum a
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
        ) a
        LEFT JOIN
        (
            SELECT
                acct_num
                , domestic_cr_mo_txn_amt_threshold
                , domestic_dr_mo_txn_amt_threshold
            FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_threshold_acctlevel b
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'

        ) b
        ON CAST(a.acct_num as bigint) = CAST(b.acct_num as bigint)
    ) a1
    GROUP BY
        acct_num
        , gcif
) a
;
```

### compute_DV_TXN_DTL_CA_MOD

- **Files:** `recipes/compute_DV_TXN_DTL_CA_MOD.hive`, `recipes/compute_DV_TXN_DTL_CA_MOD.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`
- **Outputs:** `DV_TXN_DTL_CA_MOD`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_DV_TXN_DTL_CA_MOD.hive`

```sql
SELECT
    cust_acct.cal_dt
    , cust_acct.rview_prd
    , DATE_FORMAT(medtl.process_date, 'yyyy-MM') AS RVIEW_MO
    , medtl.txn_id
    , medtl.process_date as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT_WS(' ',CAST(medtl.process_date AS STRING),LPAD(CAST(medtl.process_time AS STRING),6,'0')),'yyyy-MM-dd HHmmss'),'yyyy-MM-dd HH:mm:ss') AS TIMESTAMP) AS txn_dttm
    , 'CURRENT' as chnl

    , cust_acct.gcif
    , cust_acct.ucif
    , cust_acct.cust_id
    , cust_acct.wrkf_id

    , cust_acct.acct_id
    , cust_acct.acct_num
    , cust_acct.acct_age_days
    , cust_acct.acct_sub_type
    , medtl.cntpty
    , medtl.dr_cr_ind

    , tran_ref.txn_cat
    , medtl.txn_desc
    , medtl.amt
    , CASE
         WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
         OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
         ELSE 0
     END AS STATUTORY_PAY_IND
    , CASE
          WHEN txn_desc RLIKE 'QR CASH REWARDS'
              THEN 1
          ELSE 0
     END AS QR_CASH_IND
    , CASE
          WHEN txn_desc RLIKE 'AMANAH SAHAM'
          OR cntpty RLIKE 'AMANAH SAHAM'
              THEN 1
          ELSE 0
     END AS AMANAH_SAHAM_IND
    , CASE
          WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              THEN 1
          ELSE 0
     END AS FRGN_TXN_IND
    , CASE
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
     END AS SENS_GMBL_MAN_IND

    , CASE
        WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD


    , CASE
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind

    , CASE WHEN amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND

    , CASE
        WHEN bank_origin_cd.tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
    , bank_origin_cd.tran_desc as BANK_INIT_MAN_DESC
    , reversal_code as reversal_cd
    , CASE WHEN reversal_code=0 THEN 0 ELSE 1 END AS REVERSAL_IND
    , trans_type_code -- no need to include in final table
    , CASE WHEN trans_type_code in ('1', '3') THEN 1 ELSE 0 END AS MONETARY_TXN_IND
    , CASE
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND
    , CASE
          WHEN TXN_CAT IN
          (    --CA
              'WITHDRAWAL/FASTCASH'
              , 'ATM WITHDRAWAL'
              , 'CARDLESS WITHDRAWAL'
              , 'CASH WITHDRAWAL'
              , 'MISC CASH WITHDRAWAL'
              , 'TRANSFER FR A/C'
              , 'INWARD CLEARING CHQ DEBIT'
              , 'CDM CASH DEPOSIT'
              , 'TRANSFER TO A/C'
              , 'INTER-BANK PAYMENT INTO A/C'
              , 'CLEARING CHQ DEP'
              , 'HOUSE CHEQUE DEPOSIT'
              , 'CMS - CR PYMT MARS'
              -- SA
              , 'CASH WITHDRAWAL'
              , 'TRANSFER FROM A/C'
              , 'IBK FUND TFR FR A/C'
              , 'FUND TRANSFER TO A/C'
              , 'TRANSFER TO A/C'
              , 'IBK FUND TFR TO A/C'
              , 'CLEARING CHQ DEP'
              , 'HOUSE CHQ DEPOSIT'
          )
            THEN 1
          ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN dr_cr_ind = 'D' --review
        AND
        (
            TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
            OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
        )
           THEN 1
         ELSE 0
     END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
           THEN 1
         ELSE 0
     END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
          WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
          ELSE 0
     END AS CASH_WDRW_IND
    , CASE
          WHEN TXN_CAT = 'CDM CASH DEPOSIT'
              THEN 1
          ELSE 0
     END AS CASH_DEP_IND
    , CASE
          WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
          ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
          THEN 1
        ELSE 0
    END AS INVESTMENT_DESC_IND
    , remt_join_key

FROM
(
    SELECT
        cal_dt
        , rview_prd
        , gcif
        , ucif
        , cust_id
        , nm
        , wrkf_id
        , acct_id
        , acct_num
        , CAST(acct_num AS BIGINT) AS acct_num_bigint
        , acct_sub_type
        , txn_strt_dt
        , txn_end_dt
        , acct_age_days

    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`

    WHERE  year =  '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      AND ACCT_INCL_IND = 1
      -- AND prod_level4_desc = 'Current Account'
) cust_acct

INNER JOIN
(
    SELECT
        tran_src_cd_id as txn_id
        , customer_number -- ?
        , acct_number
        , process_date
        , process_time
        , amount as amt
        , counterparty_name
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
        , TRIM(REGEXP_REPLACE(UPPER(COALESCE(counterparty_name,'')),'\\s+',' ')) AS counterparty_clean
        , trans_type_code -- For monetary_txn_ind
        , desc_1
        , UPPER(CONCAT_WS(' ',oth_pymt_dtls,recipient_ref,serial_number)) AS txn_desc
        , serial_number as remt_join_key
        , trans_source_code
        , external_trans_code
        , product
        , reversal_code
        , CASE
            WHEN trans_type_code IN (1, 2) THEN 'D'
            WHEN trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind

    FROM my_eprd_tb_si.si100001_cbs_medtl

    WHERE trans_type_code <> 5

    AND acct_number in
        (
            SELECT DISTINCT acct_num
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE  year =  '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND prod_hldng_type = 'CASA'
            AND ACCT_INCL_IND = 1
        )

    AND
    (
        (
            '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
            AND year = '${fcc_txn_start_year}'
            AND month >= LPAD('${fcc_txn_start_month}', 2, '0')
            AND month <= LPAD('${fcc_txn_end_month}', 2 , '0')
        )
        OR
        (
            '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
            AND
            (
                (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0') )
                OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0') )
            )
        )
    )
    --(
            -- 1. Full years in between (e.g. all of 2025)
            -- (
            --     year > '${fcc_txn_start_date}'
            --     AND year < '${fcc_txn_end_year}'
            -- )
            -- OR
            -- -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
            -- (
            --     '${fcc_txn_start_date}' < '${fcc_txn_end_year}'
            --     AND
            --     (
            --         (year = '${fcc_txn_start_date}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
            --         OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
            --     )
            --
            -- )
        -- (
        --     year = '${fcc_txn_start_year}'
        --     AND month >=LPAD('${fcc_txn_start_month}', 2, '0')
        -- )
        -- OR
        -- (
        --     year = '${fcc_txn_end_year}'
        --     AND month <=LPAD('${fcc_txn_end_month}', 2, '0')
        -- )

   -- )
) medtl
ON cust_acct.acct_num_bigint = medtl.acct_number
 --medtl acct_number is bigint so we need to cast the smaller dataset
 --which is cust_acct to the same datatype then only it can join
 --or else leading zero account would be excluded

LEFT JOIN
(
    SELECT DISTINCT
        src_chnl_cd
        , tran_cd
        , prod_type
        , tran_desc as txn_cat
    FROM my_eprd_tb_utl.tran_ref_core

) tran_ref
ON medtl.trans_source_code = tran_ref.src_chnl_cd
AND medtl.external_trans_code = tran_ref.tran_cd
AND medtl.product = tran_ref.prod_type




CROSS JOIN
(
   SELECT
        CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Illegal Gambling' THEN sensitive_keywords ELSE NULL END )) as sens_illegal_gmbl_man_ind
        , CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Legal Gambling Counterparty' THEN sensitive_keywords ELSE NULL END)) as sens_legal_gmbl_man_cntpty_ind
        , concat_Ws('-', year, month, day) as kw_partition
    -- FROM dataiku_db.AAR_ENTITIES_Sensitive_Keywords_hive kw
    FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw` kw
    INNER JOIN
    (
      SELECT
          MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw`
       -- FROM dataiku_db.AAR_ENTITIES_Sensitive_Keywords_hive kw
    ) latest_partition
    ON concat_Ws('-', kw.year, kw.month, kw.day) = concat_Ws('-', year, month, day)

    WHERE  v_party_class = 'O'
    GROUP BY v_party_class , concat_Ws('-', year, month, day)
) sens_kw

LEFT JOIN
(
    SELECT tran_cd, tran_desc
    FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
    INNER JOIN
    (
      SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code`
    ) latest_partition
    ON concat_Ws('-', bank_origin_cd.year, bank_origin_cd.month, bank_origin_cd.day) = concat_Ws('-', year, month, day)
    WHERE prod_chnl = 'CA'
) bank_origin_cd
  ON medtl.external_trans_code = bank_origin_cd.tran_cd;
```

### compute_ENT_ACCT_COMMENT

- **Files:** `recipes/compute_ENT_ACCT_COMMENT.hive`, `recipes/compute_ENT_ACCT_COMMENT.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_RULE_PIECE`
- **Outputs:** `ENT_ACCT_COMMENT`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.hive`

```sql
SELECT
  gcif
  , ucif
  , wrkf_id
  , acct_num
  , prod_hldng_type

  , CASE
      WHEN ARRAY_CONTAINS(COLLECT_SET(comment_tag), '[CASA - RED FLAG]')
      OR  ARRAY_CONTAINS(COLLECT_SET(comment_tag), '[NON CASA - REQUIRE FURTHER REVIEW]')
        THEN
        CONCAT
          (
            acct_num
            , ':'
            , '\n'

            , CONCAT_WS
            (
              '\n\n'

             , COLLECT_LIST
              (
                CASE
                  WHEN comment_tag in ('[CASA - RED FLAG]', '[NON CASA - REQUIRE FURTHER REVIEW]')
                    THEN section_text
                  ELSE NULL
                END
              )
            )
          )

      ELSE NULL
    END AS flag_writeup


  , CONCAT
    (
      acct_num
      , ':'
      , '\n'

      , CONCAT_WS
      (
        '\n\n'

       , COLLECT_LIST (section_text)
       )
    )
  AS acct_comment_block



FROM
(
  SELECT
        gcif
      , ucif
      , wrkf_id
      , acct_num
      , prod_hldng_type
      , comment_tag
      , section_text
  FROM dataiku_db.AAR_ENTITIES_ENT_RULE_PIECE a
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a

GROUP BY
  gcif
  , ucif
  , wrkf_id
  , acct_num
  , prod_hldng_type
;
```

### compute_ENT_ACCT_REV_REF

- **Files:** `recipes/compute_ENT_ACCT_REV_REF.hive`, `recipes/compute_ENT_ACCT_REV_REF.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_ACCT_REL_DLY_SNAP`
- **Outputs:** `ENT_ACCT_REV_REF`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.hive`

```sql
SELECT
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , rview_prd
    , acct_id -- for joining with mo_acct_bal & mo_acct_lmt
    , acct_num
    , DATE_FORMAT(me_dt, 'yyyy-MM') AS rview_mo
    , DATE_FORMAT(me_dt, 'yyyy') AS txn_yr -- for joining with mo_acct_bal & mo_acct_lmt
    , DATE_FORMAT(me_dt, 'MM') AS txn_mo -- for joining with mo_acct_bal & mo_acct_lmt
FROM
(
    SELECT
        cal_dt
        , gcif
        , ucif
        , wrkf_id
        , rview_prd
        , acct_id -- for joining with mo_acct_bal & mo_acct_lmt
        , acct_num
        , ADD_MONTHS(
              TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
              m.pos
          ) AS me_dt
    FROM
    (
        SELECT
            acct.cal_dt
            , acct.gcif
            , acct.ucif
            , acct.wrkf_id
            , acct.rview_prd
            , acct.acct_id
            , acct.acct_num
            , acct.txn_strt_dt
            , acct.txn_end_dt
        FROM
        (
            SELECT *
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND prod_hldng_type = 'CASA'
            AND acct_incl_ind = 1
        ) acct
    ) base
    LATERAL VIEW POSEXPLODE
    (
        SPLIT
        (
            SPACE
            (
                CAST(MONTHS_BETWEEN(
                    TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                    TRUNC(CAST(txn_strt_dt AS DATE), 'MM')
                ) AS INT)
            )
            , ''
        )
    ) m AS pos, dummy
) base
;
```

### compute_ENT_ACCT_RISK_PRFL

- **Files:** `recipes/compute_ENT_ACCT_RISK_PRFL.hive`, `recipes/compute_ENT_ACCT_RISK_PRFL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_YR_REV_ACCT_MTRC`, `ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_MO_SUSPC_CC_ASES`, `ENT_MO_SUSPC_LN_HP_ASES`, `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
- **Outputs:** `ENT_ACCT_RISK_PRFL`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.hive`

```sql
SELECT
    CAL_DT
    , GCIF
    , UCIF
    , WRKF_ID
    , RVIEW_PRD
    , ACCT_NUM
    , prod_level4_desc
    , prod_level5_desc
    , PROD_HLDNG_TYPE
    , txn_strt_dt
    , txn_end_dt
    , CURR_BAL_AMT
    , TOT_YRLY_CR_AMT
    , MAX_MO_CR_AMT
    , MAX_MO_DR_AMT
    , ACCT_TXN_CNT
    , AST
    , NM
    , LEGAL_STRC
    , IDSTRY_DESC
    , ORG_SIZE
    , PAIDUP_CAP
    , INC_DT
    , ACCT_OPND_DT
    , ACCT_AGE_DAYS
    , FL_1_CLEAN_CR_AMT
    , FL_1_CLEAN_CR_AST_RATIO
    , FL_2_SUSPC_CNTPTY_LIST
    , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
    , FL_2_SUSPC_CNTPTY_TAG_LIST AS FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
    , FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST AS FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
    , FL_3_SML_GMBL_CR_CNT
    , FL_3_GMBL_KW_LIST
    , FL_5_FGN_CR_AMT
    , FL_5_FRGN_CR_THRESHOLD AS FL_5_FRGN_CR_THRSH
    , br6_dly_clean_cr_thrsh
    , fl_6_yrly_cr_thrsh
    , FL_6_YRLY_CLEAN_CR_AMT
    , FL_6_YRLY_CLEAN_DR_AMT
    , FL_6_YRLY_DR_CR_RATIO
    , FL_6_YRLY_PASSTHROUGH_IND
    , FL_6_ANL_ADB
    , FL_6_N_DAYS_HIT
    , FL_6_T10_HIT_DAYS_LIST
    , FL_6_T10_HIT_CLEAN_CR_LIST
    , FL_6_T10_HIT_CLEAN_DR_LIST
    , FL_6_T10_HIT_DR_CR_RATIO_LIST
    , FL_7_YRLY_CLEAN_CR_AMT
    , FL_7_YRLY_DR_AMT
    , FL_7_DAYS_INCORPORATED
    , FL_7_SNGL_CP_IND
    , FL_8_NEW_INCORP_IND AS FL_8_NEW_INC_IND
    , FL_8_NEW_ACCT_IND
    , FL_8_NEW_ACCT_30D_END_DT
    , FL_8_30D_CLEAN_CR_AMT
    , FL_9_HIT_CASH_DEP_AMT_LIST
    , FL_9_HIT_MONTHS_LIST
    , fl_9_mo_cash_dep_thrsh
    , FL_10_N_DAYS_HIT
    , FL_10_T10_HIT_DAYS_LIST
    , FL_10_T10_HIT_CLEAN_CR_LIST
    , FL_10_T10_HIT_CLEAN_DR_LIST
    , FL_10_T10_HIT_DR_CR_RATIO_LIST
    , FL_10_CASH_WDRW_CNT
    , FL_OOS_LN_BAL_CR_LMT_RATIO_PERC AS FL_OOS_LN_BAL_CR_LMT_REDUC_PCT
    , FL_OOS_LN_CR_LMT
    , FL_BUSN_RULE_ACCT_1_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_1_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_1_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_1_NO

    , FL_BUSN_RULE_ACCT_2_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_2_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_2_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_2_NO
    , FL_BUSN_RULE_ACCT_3_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_3_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_3_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_3_NO
    , FL_BUSN_RULE_ACCT_5_PROFIT_YES
    , FL_BUSN_RULE_ACCT_5_NONPROFIT_YES
    , CASE
         WHEN (FL_BUSN_RULE_ACCT_5_PROFIT_YES = 1 OR FL_BUSN_RULE_ACCT_5_NONPROFIT_YES = 1)
             THEN 0
         WHEN (FL_BUSN_RULE_ACCT_5_PROFIT_YES = 0 AND FL_BUSN_RULE_ACCT_5_NONPROFIT_YES = 0)
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_5_NO

    , FL_BUSN_RULE_ACCT_6_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_6_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_6_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_6_NO
    , FL_BUSN_RULE_ACCT_7_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_7_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_7_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_7_NO
    , FL_BUSN_RULE_ACCT_8_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_8_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_8_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_8_NO
    , FL_BUSN_RULE_ACCT_9_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_9_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_9_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_9_NO
    , FL_BUSN_RULE_ACCT_10_YES
    , CASE
         WHEN FL_BUSN_RULE_ACCT_10_YES = 1
             THEN 0
         WHEN FL_BUSN_RULE_ACCT_10_YES = 0
             THEN 1
         ELSE NULL
      END AS FL_BUSN_RULE_ACCT_10_NO
    , FL_OOS_SUSPC_FD_YES
    , FL_OOS_SUSPC_LN_HP_YES
    , FL_OOS_SUSPC_LN_HP_NO
    , FL_OOS_SUSPC_CR_CH_CRD_YES AS FL_OOS_SUSPC_CC_YES
    , FL_OOS_SUSPC_CR_CH_CRD_NO AS FL_OOS_SUSPC_CC_NO
    , FL_WHITELST_1_NO_TXN_ACCT
    , FL_WHITELST_2_MIN_TXN_ACCT
    , FL_WHITELST_3_BANK_INIT_TXN_ACCT

    -- FINAL ACCT LEVEL CASA WHITELIST IND
    , CASE
         WHEN PROD_HLDNG_TYPE = 'CASA'
         AND
         (
             FL_WHITELST_1_NO_TXN_ACCT = 1
             OR FL_WHITELST_2_MIN_TXN_ACCT = 1
             OR FL_WHITELST_3_BANK_INIT_TXN_ACCT = 1
         )
         AND
         (
             FL_BUSN_RULE_ACCT_1_YES = 0
             AND FL_BUSN_RULE_ACCT_2_YES = 0
             AND FL_BUSN_RULE_ACCT_3_YES = 0
             AND FL_BUSN_RULE_ACCT_5_PROFIT_YES = 0
             AND FL_BUSN_RULE_ACCT_5_NONPROFIT_YES = 0
             AND FL_BUSN_RULE_ACCT_6_YES = 0
             AND FL_BUSN_RULE_ACCT_7_YES = 0
             AND FL_BUSN_RULE_ACCT_8_YES = 0
             AND FL_BUSN_RULE_ACCT_9_YES = 0
             AND FL_BUSN_RULE_ACCT_10_YES = 0
         )
             THEN 1
         WHEN PROD_HLDNG_TYPE = 'CASA'
             THEN 0
         ELSE NULL
      END AS FL_FINAL_WHITELIST_ACCT
FROM
(
    SELECT
      lvl1.cal_dt
      , lvl1.GCIF
      , lvl1.UCIF
      , lvl1.WRKF_ID
      , lvl1.RVIEW_PRD
      , lvl1.ACCT_NUM
      , prod_level4_desc
      , prod_level5_desc
      , PROD_HLDNG_TYPE
      , txn_strt_dt
      , txn_end_dt
      , CURR_BAL_AMT
      , TOT_YRLY_CR_AMT
      , MAX_MO_CR_AMT
      , MAX_MO_DR_AMT
      , acct_txn_cnt
      , AST
      , NM
      , IDSTRY_DESC
      , LEGAL_STRC
      , ORG_SIZE
      , PAIDUP_CAP
      , INC_DT
      , ACCT_OPND_DT
      , ACCT_AGE_DAYS
      , FL_1_CLEAN_CR_AMT
      , FL_1_CLEAN_CR_AST_RATIO
      , FL_2_SUSPC_CNTPTY_LIST
      , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
      , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
      , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
      , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
      , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
      , FL_2_SUSPC_CNTPTY_TAG_LIST
      , FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
      , FL_3_SML_GMBL_CR_CNT
      , FL_3_GMBL_KW_LIST


      , FL_5_FGN_CR_AMT
      , FL_5_FRGN_CR_threshold
      , br6_dly_clean_cr_thrsh
      , fl_6_yrly_cr_thrsh
      , FL_6_YRLY_CLEAN_CR_AMT
      , FL_6_YRLY_CLEAN_DR_AMT
      , FL_6_YRLY_DR_CR_RATIO
      , FL_6_YRLY_PASSTHROUGH_IND
      , FL_6_ANL_ADB
      , FL_6_N_DAYS_HIT
      , FL_6_T10_HIT_DAYS_LIST
      , FL_6_T10_HIT_CLEAN_CR_LIST
      , FL_6_T10_HIT_CLEAN_DR_LIST
      , FL_6_T10_HIT_DR_CR_RATIO_LIST
      , FL_7_YRLY_CLEAN_CR_AMT
      , FL_7_YRLY_DR_AMT
      , FL_7_DAYS_INCORPORATED
      , FL_7_SNGL_CP_IND
      , FL_8_NEW_INCORP_IND
      , FL_8_NEW_ACCT_IND
      , FL_8_NEW_ACCT_30D_END_DT
      , FL_8_30D_CLEAN_CR_AMT
      , FL_9_HIT_CASH_DEP_AMT_LIST
      , FL_9_HIT_MONTHS_LIST
      , fl_9_mo_cash_dep_thrsh
      , FL_10_N_DAYS_HIT
      , FL_10_T10_HIT_DAYS_LIST
      , FL_10_T10_HIT_CLEAN_CR_LIST
      , FL_10_T10_HIT_CLEAN_DR_LIST
      , FL_10_T10_HIT_DR_CR_RATIO_LIST
      , FL_10_CASH_WDRW_CNT
      , FL_OOS_LN_BAL_CR_LMT_RATIO_PERC
      , FL_OOS_LN_CR_LMT
      ,  CASE
          WHEN AST > 0
          AND FL_1_CLEAN_CR_AMT > 0
          AND (FL_1_CLEAN_CR_AMT / AST) > 2
          AND LEGAL_STRC IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
          AND PROD_HLDNG_TYPE = 'CASA'
            THEN 1
          WHEN PROD_HLDNG_TYPE = 'CASA'
          AND
          (
              FL_1_CLEAN_CR_AMT = 0
              OR AST = 0
              OR (FL_1_CLEAN_CR_AMT / AST) <= 2
              OR LEGAL_STRC NOT IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
          )
              THEN 0
          ELSE NULL
        END AS FL_BUSN_RULE_ACCT_1_YES

       , CASE
            WHEN FL_2_SUSPC_CNTPTY_LIST is not null
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND FL_2_SUSPC_CNTPTY_LIST is null
                THEN 0
            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_2_YES

       , CASE
           WHEN FL_3_dly_g10_gmbl_cr_ind_sum >=1
           AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR')
           AND PROD_HLDNG_TYPE = 'CASA'
             THEN 1
           WHEN PROD_HLDNG_TYPE = 'CASA'
           AND
           (
               LEGAL_STRC NOT in ('PVLT', 'SOLE', 'PTNR')
               OR COALESCE(FL_3_dly_g10_gmbl_cr_ind_sum, 0) = 0
           )
               THEN 0
           ELSE NULL
         END AS FL_BUSN_RULE_ACCT_3_YES

       , CASE
            WHEN FL_5_FGN_CR_AMT > FL_5_FRGN_CR_THRESHOLD
			AND AST > 0
            AND LEGAL_STRC in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1

            WHEN PROD_HLDNG_TYPE = 'CASA'
                THEN 0
            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_5_PROFIT_YES

       , CASE
            WHEN FL_5_FGN_CR_AMT > FL_5_FRGN_CR_THRESHOLD
            AND LEGAL_STRC in ('TRUS', 'CLUB', 'COOP')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
                THEN 0

            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_5_NONPROFIT_YES

       , CASE
            WHEN (FL_6_YRLY_PASSTHROUGH_IND = 1 OR FL_6_N_DAYS_HIT >=1)
            AND COALESCE(FL_6_ANL_ADB, 0) <=100
            AND LEGAL_STRC in ('PROF', 'SOLE', 'PTNR')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND
            (
                LEGAL_STRC NOT in ('PROF', 'SOLE', 'PTNR')
                OR COALESCE(FL_6_ANL_ADB, 0) >100
                OR (COALESCE(FL_6_YRLY_PASSTHROUGH_IND, 0) = 0 AND COALESCE(FL_6_N_DAYS_HIT, 0) =0 )
            )
                THEN 0
            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_6_YES

       , CASE
            WHEN LEGAL_STRC = 'PVLT'
            AND COALESCE(PAIDUP_CAP, 0) <=100
            AND DATEDIFF(txn_end_dt, INC_DT)<= 365
            AND FL_7_SNGL_CP_IND = 1
            AND ( FL_7_YRLY_CLEAN_CR_AMT >= 100000 OR FL_7_YRLY_DR_AMT >= 100000 )
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND
            (
                LEGAL_STRC != 'PVLT'
                OR COALESCE(PAIDUP_CAP, 0) > 100
                OR DATEDIFF(txn_end_dt, INC_DT)> 365
                OR COALESCE(FL_7_SNGL_CP_IND, 0) != 1
                OR (FL_7_YRLY_CLEAN_CR_AMT < 100000 AND FL_7_YRLY_DR_AMT < 100000)
            )
                THEN 0
            ELSe NULL
         END AS FL_BUSN_RULE_ACCT_7_YES

       , CASE
            WHEN LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
            AND ORG_SIZE in ('MC', 'MI')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND FL_8_NEW_INCORP_IND = 1
            AND FL_8_NEW_ACCT_IND = 1
            AND FL_8_30D_CLEAN_CR_AMT > 25000
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND
            (
                LEGAL_STRC NOT in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
                OR  ORG_SIZE NOT in ('MC', 'MI')
                OR COALESCE(FL_8_NEW_INCORP_IND, 0) = 0
                OR COALESCE(FL_8_NEW_ACCT_IND, 0)  = 0
                OR FL_8_30D_CLEAN_CR_AMT <= 25000
            )
                THEN 0
            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_8_YES

       , CASE
            WHEN LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND ORG_SIZE in ('MC', 'MI')
            AND TRIM(UPPER(IDSTRY_DESC)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
            AND
            (
               TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%FOOD%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
            )
            AND
            (
               TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%BEVERAGE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%PACKING%'
               OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%GROWING%'
            )
            AND FL_9_HIT_MONTHS_LIST IS NOT NULL
                THEN 1

            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND NOT
            (
                    LEGAL_STRC IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
                AND ORG_SIZE IN ('MC', 'MI')
                AND TRIM(UPPER(IDSTRY_DESC)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
                AND (
                        TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%FOOD%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
                    )
                AND (
                        TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%BEVERAGE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%PACKING%'
                     OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%GROWING%'
                    )
                AND FL_9_HIT_MONTHS_LIST IS NOT NULL
            )
                THEN 0
            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_9_YES
       , CASE
            WHEN ORG_SIZE in ('MC', 'MI')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND  LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
            AND TRIM(UPPER(IDSTRY_DESC)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
            AND
            (
                TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%FOOD%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
            )
            AND
            (
                TRIM(UPPER(IDSTRY_DESC)) NOT LIKE '%BEVERAGE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%MANUFACTURE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%WHOLESALE%'
                OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%PACKING%'
            OR TRIM(UPPER(IDSTRY_DESC)) LIKE '%GROWING%'
            )
            AND (FL_10_N_DAYS_HIT >=1 OR FL_10_CASH_WDRW_CNT >=300)
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
                THEN 0
            ELSE NULL
         END AS FL_BUSN_RULE_ACCT_10_YES

       , CASE
            WHEN prod_level4_desc = 'Term Deposits' AND COALESCE(CURR_BAL_AMT, 0) > 0
                THEN 1
            ELSE NULL
         END AS FL_OOS_SUSPC_FD_YES
       , FL_OOS_SUSPC_LN_HP_YES
       , FL_OOS_SUSPC_LN_HP_NO
       , FL_OOS_SUSPC_CR_CH_CRD_YES
       , FL_OOS_SUSPC_CR_CH_CRD_NO
       , CASE
            WHEN (COALESCE(max_mo_cr_amt, 0) = 0 AND COALESCE(max_mo_dr_amt, 0) =0)
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND (COALESCE(max_mo_cr_amt, 0) > 0 AND COALESCE(max_mo_dr_amt, 0) >0)
                THEN 0
            ELSE NULL
         END AS FL_WHITELST_1_NO_TXN_ACCT
       , CASE
            WHEN (COALESCE(max_mo_cr_amt, 0) < 1000 AND COALESCE(max_mo_dr_amt, 0) < 1000)
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND (COALESCE(max_mo_cr_amt, 0) >= 1000 AND COALESCE(max_mo_dr_amt, 0) >= 1000)
                THEN 0
            ELSE NULL
         END AS FL_WHITELST_2_MIN_TXN_ACCT
       , CASE
            WHEN yrly_bank_init_amt > 0 AND COALESCE(yrly_non_bank_init_amt, 0) = 0
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND COALESCE(yrly_non_bank_init_amt, 0) > 0
                THEN 0
            ELSE NULL
         END AS FL_WHITELST_3_BANK_INIT_TXN_ACCT

    FROM
    (
        SELECT
            acct.cal_dt
            , acct.gcif
            , acct.ucif
            , acct.WRKF_ID
            , acct.RVIEW_PRD
            , acct.ACCT_NUM
            , acct.prod_level4_desc
            , acct.prod_level5_desc
            , acct.PROD_HLDNG_TYPE
            , acct.txn_strt_dt
            , acct.txn_end_dt
            , ROUND(acct.CURR_BAL_AMT, 2) as CURR_BAL_AMT
            , ROUND(tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt
            , yrly_non_bank_init_amt
            , ROUND(MAX_MO_CR_AMT , 2) AS MAX_MO_CR_AMT
            , ROUND(MAX_MO_DR_AMT, 2) AS MAX_MO_DR_AMT
            , COALESCE(tot_yrly_cr_cnt, 0) + COALESCE(tot_yrly_dr_cnt, 0) AS acct_txn_cnt
            , ROUND(CAST(AST AS DOUBLE), 2) AS AST
            , NM
            , LEGAL_STRC
            , IDSTRY_DESC
            , ORG_SIZE
            , ROUND(CAST(PAIDUP_CAP AS DOUBLE) , 2) AS PAIDUP_CAP
            , cust.INC_DT
            , acct.ACCT_OPND_DT
            , ACCT_AGE_DAYS
            , yrly_bank_init_amt
            , fl_1_yrly_clean_cr_amt AS FL_1_CLEAN_CR_AMT
            , CASE
               WHEN fl_1_yrly_clean_cr_amt > 0
               AND AST > 0
                THEN fl_1_yrly_clean_cr_amt / AST
              ELSE 0
             END AS FL_1_CLEAN_CR_AST_RATIO
            , cntpty_list AS FL_2_SUSPC_CNTPTY_LIST
            , cntpty_dr_cnt_list AS FL_2_SUSPC_CNTPTY_DR_CNT_LIST
            , cntpty_cr_cnt_list AS FL_2_SUSPC_CNTPTY_CR_CNT_LIST
            , cntpty_dr_amt_list AS FL_2_SUSPC_CNTPTY_DR_AMT_LIST
            , cntpty_cr_amt_list AS FL_2_SUSPC_CNTPTY_CR_AMT_LIST
            , cntpty_final_al_list AS FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
            , cntpty_mule_mlex_info_source_list AS FL_2_SUSPC_CNTPTY_TAG_LIST
            , cntpty_mule_mlex_resolution_list AS FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
            , dly_g10_gmbl_cr_ind_sum AS FL_3_dly_g10_gmbl_cr_ind_sum
            , FL_3_SML_GMBL_CR_CNT
            , FL_3_GMBL_KW_LIST
            , fl_5_yrly_frgn_cr_amt AS FL_5_FGN_CR_AMT
            , CASE
                WHEN LEGAL_STRC IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
                  THEN 0.5*AST
                WHEN LEGAL_STRC IN ('TRUS', 'CLUB', 'COOP')
                  THEN 25000
                ELSE 0
              END AS FL_5_FRGN_CR_THRESHOLD
            , br6_dly_clean_cr_thrsh AS br6_dly_clean_cr_thrsh
            , fl_6_yrly_cr_thrsh AS fl_6_yrly_cr_thrsh
            , fl_6_yrly_cr_amt AS FL_6_YRLY_CLEAN_CR_AMT
            , fl_6_yrly_dr_amt AS FL_6_YRLY_CLEAN_DR_AMT
            , fl_6_yrly_cr_dr_ratio AS FL_6_YRLY_DR_CR_RATIO
            , CASE
                WHEN fl_6_yrly_cr_thrsh > 0
                AND fl_6_yrly_cr_amt > fl_6_yrly_cr_thrsh
                AND fl_6_yrly_cr_dr_ratio > 0.95
                  THEN 1
                ELSE 0
              END AS FL_6_YRLY_PASSTHROUGH_IND
            , acct.anl_adb as FL_6_ANL_ADB
            , dly_txn.FL_6_N_DAYS_HIT
            , br6_rnk.FL_6_T10_HIT_DAYS_LIST
            , br6_rnk.FL_6_T10_HIT_CLEAN_CR_LIST
            , br6_rnk.FL_6_T10_HIT_CLEAN_DR_LIST
            , br6_rnk.FL_6_T10_HIT_DR_CR_RATIO_LIST
            , yr_txn.fl_7_yrly_cr_amt AS FL_7_YRLY_CLEAN_CR_AMT
            , yr_txn.tot_yrly_dr_cnt AS FL_7_YRLY_DR_AMT
            , DATEDIFF('${fcc_txn_end_date}', INC_DT) AS FL_7_DAYS_INCORPORATED
            , cust.SNGL_CP_IND AS FL_7_SNGL_CP_IND
            , br9_list.FL_9_HIT_CASH_DEP_AMT_LIST
            , br9_list.FL_9_HIT_MONTHS_LIST
            , br9_list.fl_9_mo_cash_dep_thrsh as fl_9_mo_cash_dep_thrsh
            , FL_10_N_DAYS_HIT
            , FL_10_T10_HIT_DAYS_LIST
            , FL_10_T10_HIT_CLEAN_CR_LIST
            , FL_10_T10_HIT_CLEAN_DR_LIST
            , FL_10_T10_HIT_DR_CR_RATIO_LIST
            , yr_txn.fl_10_yrly_cash_wdrw_cnt AS FL_10_CASH_WDRW_CNT
            , BAL_CR_LMT_RATIO_PCT AS FL_OOS_LN_BAL_CR_LMT_RATIO_PERC
            , loan.cr_lmt_amt AS FL_OOS_LN_CR_LMT
            , FL_OOS_SUSPC_LN_HP_YES
            , FL_OOS_SUSPC_LN_HP_NO
            , CASE
                WHEN cards.gcif is not null AND prod_level5_desc in  ('Credit Cards' ,  'Charge Cards')
                    THEN 1
                WHEN cards.gcif is null AND prod_level5_desc in ('Credit Cards' ,  'Charge Cards')
                    THEN 0
            END AS FL_OOS_SUSPC_CR_CH_CRD_YES
           ,  CASE
                WHEN cards.gcif is not null AND prod_level5_desc in  ('Credit Cards' ,  'Charge Cards')
                    THEN 0
                 WHEN cards.gcif is null AND prod_level5_desc in  ('Credit Cards' ,  'Charge Cards')
                     THEN 1
            END AS FL_OOS_SUSPC_CR_CH_CRD_NO

        FROM
        (
            SELECT
                cal_dt
                , gcif
                , ucif
                , WRKF_ID
                , RVIEW_PRD
                , ACCT_NUM
                , prod_level4_desc
                , prod_level5_desc
                , PROD_HLDNG_TYPE
                , `TXN_STRT_DT`
                , `TXN_END_DT`
                , CURR_BAL_AMT
                , ACCT_OPND_DT
                , ACCT_AGE_DAYS
                , anl_adb
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND ACCT_INCL_IND = 1
        ) acct
        LEFT JOIN
        (
            SELECT
                acct_num
                , tot_yrly_cr_cnt
                , tot_yrly_dr_cnt
                , TOT_YRLY_CR_AMT
                , TOT_YRLY_DR_AMT
                , max_mo_cr_amt
                , max_mo_dr_amt
                , fl_1_yrly_clean_cr_amt
                , fl_5_yrly_frgn_cr_amt
                , fl_7_yrly_cr_amt
                , fl_10_yrly_cash_wdrw_cnt
                , fl_6_yrly_cr_thrsh
                , fl_6_yrly_cr_amt
                , fl_6_yrly_dr_amt
                , fl_6_yrly_cr_dr_ratio
                , yrly_non_bank_init_amt
                , yrly_bank_init_amt
            FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_ACCT_MTRC
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) yr_txn
        ON acct.acct_num = yr_txn.acct_num
        LEFT JOIN
        (
            SELECT
                ucif
                , NM
                , AST
                , LEGAL_STRC
                , ORG_SIZE
                , IDSTRY_DESC
                , PAIDUP_CAP
                , INC_DT
                , SNGL_CP_IND
            FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) cust
        ON acct.ucif = cust.ucif
        LEFT JOIN
        (
            SELECT
                acct_num
                , cntpty_list
                , cntpty_dr_cnt_list
                , cntpty_dr_amt_list
                , cntpty_cr_cnt_list
                , cntpty_cr_amt_list
                , cntpty_final_al_list
                , cntpty_mule_mlex_info_source_list
                , cntpty_mule_mlex_resolution_list
            FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_ACCT_CNTPTY_CR_RNK
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) cntpty_rnk
        ON acct.acct_num = cntpty_rnk.acct_num
        LEFT JOIN
        (
            SELECT
                acct_num
                , SUM(dly_g10_gmbl_cr_ind) as dly_g10_gmbl_cr_ind_sum
                , br6_dly_clean_cr_thrsh
                , SUM(CASE WHEN br6_dly_passthrough_ind = 1 THEN 1 ELSE 0 END) AS FL_6_N_DAYS_HIT
                , SUM(CASE WHEN br10_passthrough_ind = 1 THEN 1 ELSE 0 END) AS FL_10_N_DAYS_HIT
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            GROUP BY
                acct_num
                ,br6_dly_clean_cr_thrsh
        ) dly_txn
        ON acct.acct_num = dly_txn.acct_num

        LEFT JOIN
        (
            SELECT
                acct_num
                , SUM(dly_small_gmbl_cr_cnt) AS FL_3_SML_GMBL_CR_CNT
                , COLLECT_SET(sens_gmbl_kywd_list) AS FL_3_GMBL_KW_LIST
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND `dly_g10_gmbl_cr_ind` = 1
            GROUP BY
                acct_num
        ) br3
        ON acct.acct_num = br3.acct_num


        LEFT JOIN
        (
            SELECT
                acct_num
                , COLLECT_LIST(txn_dt) AS FL_6_T10_HIT_DAYS_LIST
                , COLLECT_LIST(FORMAT_NUMBER(br6_dly_clean_cr_amt, 2) ) AS FL_6_T10_HIT_CLEAN_CR_LIST
                , COLLECT_LIST(FORMAT_NUMBER(br6_dly_clean_dr_amt, 2) ) AS FL_6_T10_HIT_CLEAN_DR_LIST
                , COLLECT_LIST(br6_dly_clean_dr_cr_ratio) AS FL_6_T10_HIT_DR_CR_RATIO_LIST
            FROM
            (
                SELECT
                    acct_num
                    , txn_dt
                    , br6_dly_passthrough_ind
                    , br6_dly_clean_cr_amt
                    , br6_dly_clean_dr_amt
                    , ROUND(br6_dly_clean_dr_cr_ratio, 2) AS br6_dly_clean_dr_cr_ratio
                    , ROW_NUMBER() OVER(PARTITION BY ACCT_NUM ORDER BY br6_dly_clean_cr_amt DESC) AS rnk
                FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                AND br6_dly_passthrough_ind = 1
            ) passthrough_rnk
            WHERE rnk<=10
            GROUP BY acct_num
        ) br6_rnk
        ON acct.acct_num = br6_rnk.acct_num

        LEFT JOIN
        (
            SELECT
                acct_num
                , fl_9_mo_cash_dep_thrsh
                , COLLECT_LIST(FORMAT_NUMBER(mo_cash_dep_amt, 2) ) AS FL_9_HIT_CASH_DEP_AMT_LIST
                , COLLECT_LIST(rview_mo) AS FL_9_HIT_MONTHS_LIST
            FROM dataiku_db.AAR_ENTITIES_ENT_MO_REV_ACCT_MTRC
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND mo_cash_dep_amt > fl_9_mo_cash_dep_thrsh
            GROUP BY
                acct_num
                , fl_9_mo_cash_dep_thrsh
        ) br9_list
        ON acct.acct_num = br9_list.acct_num

        LEFT JOIN
        (
            SELECT
                acct_num
                , COLLECT_LIST(txn_dt) AS FL_10_T10_HIT_DAYS_LIST
                , COLLECT_LIST(FORMAT_NUMBER(br10_dly_clean_cr_amt, 2) ) AS FL_10_T10_HIT_CLEAN_CR_LIST
                , COLLECT_LIST(FORMAT_NUMBER(br10_dly_clean_dr_amt, 2) ) AS FL_10_T10_HIT_CLEAN_DR_LIST
                , COLLECT_LIST(br10_dly_clean_dr_cr_ratio) AS FL_10_T10_HIT_DR_CR_RATIO_LIST
            FROM
            (
                SELECT
                    acct_num
                    , txn_dt
                    , br10_passthrough_ind
                    , br10_dly_clean_cr_amt
                    , br10_dly_clean_dr_amt
                    , ROUND(br10_dly_clean_dr_cr_ratio,2) AS br10_dly_clean_dr_cr_ratio
                    , ROW_NUMBER() OVER(PARTITION BY ACCT_NUM ORDER BY br10_dly_clean_cr_amt DESC) AS rnk
                FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM
                WHERE year = '${pipeline_run_year}'
                    AND month = '${pipeline_run_month}'
                    AND day = '${pipeline_run_day}'
                    AND br10_passthrough_ind = 1
            ) passthrough_rnk
            WHERE rnk<=10
            GROUP BY acct_num
        ) br10_rnk
        ON acct.acct_num = br10_rnk.acct_num


        LEFT JOIN
        (
            SELECT
                acct_num
                , cr_lmt_amt
                , curr_bal_amt
                , `bal_cr_lmt_reduc_pct` as BAL_CR_LMT_RATIO_PCT
                , FL_OOS_SUSPC_LN_HP as FL_OOS_SUSPC_LN_HP_YES
                , CASE
                   WHEN FL_OOS_SUSPC_LN_HP = 0
                       THEN 1
                   WHEN FL_OOS_SUSPC_LN_HP = 1
                       THEN 0
                ELSE NULL
                END AS FL_OOS_SUSPC_LN_HP_NO
            FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_LN_HP_ASES
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) loan
        ON acct.acct_num = loan.acct_num
        LEFT JOIN
        (
            SELECT
                distinct ucif
                , gcif
            FROM
            (
                SELECT
                    ucif
                    , gcif
                    , CASE WHEN count(distinct rview_mo) >= 4 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD
                FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_CC_ASES
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                AND fl_oos_suspc_cc_mo_ind = 1
                GROUP BY
                    ucif
                    , gcif

                UNION ALL

                SELECT
                    ucif
                    , gcif
                    , CASE WHEN count(distinct rview_mo) >= 4 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD
                FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_CC_ASES
                WHERE year = '${pipeline_run_year}'
                    AND month = '${pipeline_run_month}'
                    AND day = '${pipeline_run_day}'
                    AND fl_oos_suspc_charge_mo_ind = 1
                GROUP BY
                    ucif
                    , gcif
            ) cards_union
            WHERE FL_OOS_SUSPC_CR_CH_CRD = 1
        ) cards
        ON acct.gcif = cards.gcif
    ) lvl1


    LEFT JOIN
    (
        SELECT
            br8_lvl1.acct_num
            , FL_8_NEW_INCORP_IND
            , FL_8_NEW_ACCT_IND
            , FL_8_NEW_ACCT_30D_END_DT
            , SUM(br8_dly_clean_cr_amt) AS FL_8_30D_CLEAN_CR_AMT
        FROM
        (
            SELECT
                acct_num
                , INC_DT
                , acct_opnd_dt
                , CASE
                  WHEN cust.INC_DT>= cust.txn_strt_dt
                    THEN 1
                  ELSE 0
                END AS FL_8_NEW_INCORP_IND
                , CASE
                  WHEN acct.acct_opnd_dt >=cust.txn_strt_dt
                    THEN 1
                  ELSE 0
                END AS FL_8_NEW_ACCT_IND
                , CASE
                  WHEN cust.INC_DT>= cust.txn_strt_dt
                  AND acct.acct_opnd_dt >=cust.txn_strt_dt
                    THEN DATE_ADD(acct.acct_opnd_dt, 30)
                  ELSE NULL -- NOT APPLICABLE
                END AS FL_8_NEW_ACCT_30D_END_DT
            FROM
            (
                SELECT
                    acct_num
                    , ucif
                    , acct_opnd_dt
                FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            ) acct
            LEFT JOIN
            (
                SELECT
                    ucif
                    , txn_strt_dt
                    , AST
                    , LEGAL_STRC
                    , ORG_SIZE
                    ,  PAIDUP_CAP
                    , INC_DT
                    , SNGL_CP_IND
                FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            ) cust
            ON acct.ucif = cust.ucif
        ) br8_lvl1
        LEFT JOIN
        (
            SELECT
                acct_num
                , txn_dt
                , br8_dly_clean_cr_amt
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) 30d_txn_sum
        ON br8_lvl1.acct_num = 30d_txn_sum.acct_num
        AND 30d_txn_sum.txn_dt <= br8_lvl1.FL_8_NEW_ACCT_30D_END_DT
        AND br8_lvl1.FL_8_NEW_ACCT_IND = 1
        AND br8_lvl1.FL_8_NEW_INCORP_IND = 1
        GROUP BY
            br8_lvl1.acct_num
            , FL_8_NEW_INCORP_IND
            , FL_8_NEW_ACCT_IND
            , FL_8_NEW_ACCT_30D_END_DT
    ) br8_sum
    ON lvl1.acct_num = br8_sum.acct_num
) final_table
;
```

### compute_ENT_CUST_RISK_PRFL

- **Files:** `recipes/compute_ENT_CUST_RISK_PRFL.hive`, `recipes/compute_ENT_CUST_RISK_PRFL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_PRFL_DLY_SNAP`, `ENT_ACCT_RISK_PRFL`, `ENT_YR_REV_CUST_CNTPTY_CR_RNK`, `ENT_DLY_CUST_TXN_SUM`, `ENT_YR_REV_CUST_MTRC`
- **Outputs:** `ENT_CUST_RISK_PRFL`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.hive`

```sql
SELECT
  *
  , COALESCE(FL_1_ABNML_DEP, 0)
      + COALESCE(FL_2_SUSPC_CNTPTY, 0)
      + COALESCE(FL_2_SUSPC_CNTPTY_CUSTLVL, 0)
      + COALESCE(FL_3_ILGL_GMBL, 0)
      + COALESCE(FL_4_OUTDATED_INFO, 0)
      + COALESCE(FL_5_ABNML_FRGN_DEP, 0)
      + COALESCE(FL_6_PASSTHROUGH_LOW_ADB, 0)
      + COALESCE(FL_7_SNGL_CP_ABNML_DEP_WDRW, 0)
      + COALESCE(FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL, 0)
      + COALESCE(FL_8_NEW_INC_ABNML_DEP, 0)
      + COALESCE(FL_9_ABNML_CASH_DEP, 0)
      + COALESCE(FL_10_PASSTHROUGH_CASH_WDRW, 0)
  AS n_casa_rf
  , COALESCE(FL_OOS_FD, 0)
      + COALESCE(FL_OOS_SUSPC_LN_HP, 0)
      + COALESCE(FL_OOS_SUSPC_CC, 0)
  AS n_non_casa_rf
  , CASE
      WHEN n_casa_accts = n_casa_whitelist_accts
      AND FL_2_SUSPC_CNTPTY_CUSTLVL = 0
      AND FL_3_ILGL_GMBL_CUSTLVL = 0
      AND FL_4_OUTDATED_INFO = 0
      AND FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL = 0
        THEN 1
      ELSE 0
    END AS FINAL_CASA_WHITELIST_IND
FROM
(
SELECT
    cust_prfl.cal_dt
    , cust_prfl.GCIF
    , cust_prfl.UCIF
    , cust_prfl.WRKF_ID
    , cust_prfl.CUST_ID
    , cust_prfl.RVIEW_PRD
    , cust_prfl.txn_strt_dt
    , cust_prfl.txn_end_dt
    , cust_prfl.INC_DT
    , ROUND(cust_prfl.AST, 2) AS AST
    , CASE
        WHEN SIZE(PROD_HLDNG_TYPE) = 0
             OR CONCAT_WS(' and ', SORT_ARRAY(PROD_HLDNG_TYPE)) = ''
        THEN 'No product holding'
        ELSE CONCAT_WS(' and ', SORT_ARRAY(PROD_HLDNG_TYPE))
     END AS PROD_HLDNG
    , cust_prfl.NM
    , cust_prfl.`LEGAL_STRC`
    , cust_prfl.`IDSTRY_DESC`
    , COALESCE(n_accts, 0) AS n_accts
    , COALESCE(n_casa_accts, 0) AS n_casa_accts
    , COALESCE(n_non_casa_accts, 0) AS n_non_casa_accts
    , COALESCE(n_other_accts, 0) AS n_other_accts
    , COALESCE(n_casa_whitelist_accts, 0) AS n_casa_whitelist_accts
    , ROUND(tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt

    , COALESCE(FL_1_ABNML_DEP, 0) AS FL_1_ABNML_DEP
    , COALESCE(FL_2_SUSPC_CNTPTY, 0) AS FL_2_SUSPC_CNTPTY
    , CASE WHEN sus_cntpty_custlvl.FL_2_SUSPC_CNTPTY_LIST is not null THEN 1 ELSE 0 END AS FL_2_SUSPC_CNTPTY_CUSTLVL
    , FL_2_SUSPC_CNTPTY_LIST
    , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
    , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
    , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
    , FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
    , FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
    , FL_3_ILLEGAL_GMBL AS FL_3_ILGL_GMBL
    , CASE WHEN br3_custlvl.ucif is not null THEN 1 ELSE 0 END AS FL_3_ILGL_GMBL_CUSTLVL
    , br3_custlvl.FL_3_SML_GMBL_CR_CNT
    , br3_custlvl.FL_3_GMBL_KW_LIST
    , COALESCE(cust_prfl.FL_4_OUTDATED_INFO, 0) AS FL_4_OUTDATED_INFO
    , cust_prfl.sts AS FL_4_STS
    , cust_prfl.`EXP_DT` AS FL_4_EXP_DT
    , COALESCE(FL_5_ABNML_FRGN_DEP, 0) AS FL_5_ABNML_FRGN_DEP
    , COALESCE(FL_6_PASSTHROUGH_LOWADB, 0) AS FL_6_PASSTHROUGH_LOW_ADB
    , COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW, 0) AS FL_7_SNGL_CP_ABNML_DEP_WDRW
    , COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL, 0 ) AS FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL
    , ROUND(FL_7_YRLY_CLEAN_CR_AMT, 2) AS FL_7_YRLY_CLEAN_CR_AMT
    , ROUND(FL_7_YRLY_DR_AMT , 2) AS FL_7_YRLY_DR_AMT

    , COALESCE(FL_8_NEW_INCORP_ABNML_DEP, 0) AS FL_8_NEW_INC_ABNML_DEP
    , COALESCE(FL_9_ABNML_CASH_DEP, 0) AS FL_9_ABNML_CASH_DEP
    , COALESCE(FL_10_PASSTHROUGH_CASH_WDRW, 0) AS FL_10_PASSTHROUGH_CASH_WDRW

    , COALESCE(FL_WHITELST_1_NO_TXN, 0) AS FL_WHITELST_1_NO_TXN
    , COALESCE(FL_WHITELST_2_MIN_TXN, 0) AS FL_WHITELST_2_MIN_TXN
    , COALESCE(FL_WHITELST_3_BANK_INIT_TXN_ONLY, 0) AS FL_WHITELST_3_BANK_INIT_TXN_ONLY
    -- , COALESCE(FL_WHITELST_4_CNSTY, 0) AS FL_WHITELST_4_CNSTY

    , COALESCE(FL_OOS_FD, 0) AS FL_OOS_FD
    , COALESCE(FL_OOS_SUSPC_LN_HP, 0) AS FL_OOS_SUSPC_LN_HP
    , COALESCE(FL_OOS_SUSPC_CR_CH_CRD, 0) AS FL_OOS_SUSPC_CC

  FROM
  (
    SELECT
      CAL_DT
      , GCIF
      , UCIF
      , WRKF_ID
      , CUST_ID
      , RVIEW_PRD
      , txn_strt_dt
      , txn_end_dt
      , NM
      , legal_strc
      , `IDSTRY_DESC`
      , `INC_DT`
      , `AST`
      , sts
      , exp_dt
    , CASE
        WHEN `legal_strc` IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
        AND
        (
          UPPER(TRIM(sts)) in ('DISSOLVED',  'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED')
          OR COALESCE(datediff(`EXP_DT_UPDT_DT`, `EXP_DT`), 0) > 365
        )
          THEN 1
        ELSE 0
      END AS FL_4_OUTDATED_INFO
    FROM dataiku_db.AAR_ENTITIES_CUST_PRFL_DLY_SNAP
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) cust_prfl


  LEFT JOIN
  (
    SELECT
       GCIF
      , UCIF
      , COUNT(acct_num) as n_accts
      , SUM(CASE WHEN  prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) AS n_casa_accts
      , SUM(CASE WHEN prod_hldng_type = 'Non CASA' THEN 1 ELSE 0 END) AS n_non_casa_accts
      , SUM(CASE WHEN prod_hldng_type = 'Other products' THEN 1 ELSE 0 END) AS n_other_accts
      , collect_set(PROD_HLDNG_TYPE) AS PROD_HLDNG_TYPE
      , CASE WHEN SUM( COALESCE(FL_BUSN_RULE_ACCT_1_YES, 0) )>=1 THEN 1 ELSE 0 END AS FL_1_ABNML_DEP
      , CASE WHEN SUM( COALESCE(FL_BUSN_RULE_ACCT_2_YES, 0) ) >=1 THEN 1 ELSE 0 END AS FL_2_SUSPC_CNTPTY
      , CASE WHEN SUM( COALESCE(FL_BUSN_RULE_ACCT_3_YES, 0) ) >=1 THEN 1 ELSE 0 END AS FL_3_ILLEGAL_GMBL
      , CASE WHEN ( SUM( COALESCE(fl_busn_rule_acct_5_profit_yes, 0) ) >=1 OR SUM( COALESCE(fl_busn_rule_acct_5_nonprofit_yes, 0) ) >=1 ) THEN 1 ELSE 0 END AS FL_5_ABNML_FRGN_DEP
      , CASE WHEN SUM( COALESCE(fl_busn_rule_acct_6_yes, 0) ) >=1 THEN 1 ELSE 0 END AS FL_6_PASSTHROUGH_LOWADB
      , CASE WHEN SUM( COALESCE(fl_busn_rule_acct_7_yes, 0) ) >=1 THEN 1 ELSE 0 END AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW
      , CASE WHEN SUM( COALESCE(fl_busn_rule_acct_8_yes, 0) )>=1 THEN 1 ELSE 0 END AS FL_8_NEW_INCORP_ABNML_DEP
      , CASE WHEN SUM(COALESCE(fl_busn_rule_acct_9_yes, 0)) >=1 THEN 1 ELSE 0 END AS FL_9_ABNML_CASH_DEP
      , CASE WHEN SUM(COALESCE(fl_busn_rule_acct_10_yes, 0)) >=1 THEN 1 ELSE 0 END AS FL_10_PASSTHROUGH_CASH_WDRW
      , CASE WHEN SUM( COALESCE(FL_OOS_SUSPC_FD_YES , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_FD
      , CASE WHEN SUM( COALESCE(FL_OOS_SUSPC_LN_HP_YES , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_LN_HP
      , CASE WHEN SUM( COALESCE(fl_oos_suspc_cc_yes , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD

      , CASE WHEN SUM( COALESCE(fl_whitelst_1_no_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_1_NO_TXN

      , CASE WHEN SUM( COALESCE(fl_whitelst_1_no_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS fl_whitelst_1_no_txn_acct
      , CASE WHEN SUM( COALESCE(fl_whitelst_2_min_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_2_MIN_TXN
      , CASE WHEN SUM( COALESCE(fl_whitelst_3_bank_init_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_3_BANK_INIT_TXN_ONLY
      -- , CASE WHEN SUM( COALESCE(FL_WHITELST_4_CNSTY_ACCT, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_4_CNSTY

      , SUM(COALESCE(FL_FINAL_WHITELIST_ACCT, 0) ) as n_casa_whitelist_accts

    FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    GROUP BY
      gcif
      , ucif
  ) acct_risk
  ON cust_prfl.gcif = acct_risk.gcif

  LEFT JOIN
  (
    SELECT
      gcif
      , ucif
      , cntpty_list AS FL_2_SUSPC_CNTPTY_LIST
      , cntpty_dr_cnt_list AS FL_2_SUSPC_CNTPTY_DR_CNT_LIST
      , cntpty_dr_amt_list AS FL_2_SUSPC_CNTPTY_DR_AMT_LIST
      , cntpty_cr_cnt_list AS FL_2_SUSPC_CNTPTY_CR_CNT_LIST
      , cntpty_cr_amt_list AS FL_2_SUSPC_CNTPTY_CR_AMT_LIST
      , cntpty_final_al_list aS FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
      , cntpty_mule_mlex_info_source_list AS FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
      , cntpty_mule_mlex_resolution_list AS FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
    FROM `dataiku_db`.`aar_entities_ent_yr_rev_cust_cntpty_cr_rnk`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) sus_cntpty_custlvl
  ON cust_prfl.gcif = sus_cntpty_custlvl.gcif
  LEFT JOIN
  (
    SELECT
      ucif
      , gcif
      , SUM(`dly_small_gmbl_cr_cnt`) AS FL_3_SML_GMBL_CR_CNT
      , COLLECT_SET(sens_gmbl_kywd_list) AS FL_3_GMBL_KW_LIST

    FROM dataiku_db.AAR_ENTITIES_ENT_DLY_CUST_TXN_SUM
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `dly_g10_gmbl_cr_ind` = 1
    GROUP BY
      ucif
      , gcif
  ) br3_custlvl
  ON cust_prfl.gcif = br3_custlvl.gcif

  LEFT JOIN
  (
    SELECT
      ucif
      , gcif
      , fl_7_yrly_cr_amt AS FL_7_YRLY_CLEAN_CR_AMT
      , tot_yrly_dr_amt AS FL_7_YRLY_DR_AMT
      , CASE WHEN ( FL_7_YRLY_CR_AMT >= 100000 OR TOT_YRLY_DR_AMT >= 100000 ) THEN 1 ELSE 0 END AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL
    FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CUST_MTRC
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `LEGAL_STRC` = 'PVLT'
    AND COALESCE(`PAIDUP_CAP`, 0) <=100
    AND `txn_end_dt_inc_dt_diff`<=365


  ) br7_custlevel
  ON cust_prfl.gcif = br7_custlevel.gcif

  LEFT JOIN
  (
       SELECT
          gcif
          , ucif
          , tot_yrly_cr_amt
      FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CUST_MTRC
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
  ) yrly_txn
  ON cust_prfl.gcif = yrly_txn.gcif

) a
;
```

### compute_ENT_DLY_ACCT_TXN_SUM

- **Files:** `recipes/compute_ENT_DLY_ACCT_TXN_SUM.hive`, `recipes/compute_ENT_DLY_ACCT_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_DV_TXN_DTL`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_DLY_ACCT_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.hive`

```sql
SELECT
  *
  , CASE
      WHEN BR6_DLY_CLEAN_CR_AMT > 0
      AND BR6_DLY_CLEAN_CR_THRSH > 0
      AND BR6_DLY_CLEAN_CR_AMT > BR6_DLY_CLEAN_CR_THRSH
      AND BR6_DLY_CLEAN_DR_CR_RATIO > 0.95
        THEN 1
      ELSE 0
    END AS BR6_DLY_PASSTHROUGH_IND
  , CASE
      WHEN BR10_DLY_CLEAN_CR_THRSH > 0
      AND BR10_DLY_CLEAN_CR_AMT > 0
      AND BR10_DLY_CLEAN_DR_CR_RATIO > 0.9
      AND BR10_DLY_CLEAN_CR_AMT > BR10_DLY_CLEAN_CR_THRSH
        THEN 1
      ELSE 0
    END AS BR10_PASSTHROUGH_IND
FROM
(
  SELECT
    dv_txn.cal_dt
    -- , cust_acct.rview_prd
    -- , DV_TXN.RVIEW_MO
    , DV_TXN.txn_dt
    -- , DV_TXN.CHNL
    , dv_txn.GCIF
    , dv_txn.UCIF
    -- , cust_acct.CUST_ID
    , dv_txn.WRKF_ID
    -- , cust_acct.ACCT_ID
    , dv_txn.ACCT_NUM

    , cust.`IDSTRY_TYPE`
    , cust.`LEGAL_STRC`
    , cust.`ORG_SIZE`

    , DV_TXN.DLY_CR_AMT
    , DLY_CR_CNT
    , DLY_DR_AMT
    , DLY_DR_CNT
    , DV_TXN.DLY_SMALL_GMBL_CR_CNT
    , CASE WHEN DLY_SMALL_GMBL_CR_CNT > 10 then 1 ELSE 0 END AS DLY_G10_GMBL_CR_IND
    , sens_gmbl_kywd_LIST
    , CASE
        WHEN `IDSTRY_TYPE` = 'Services & Other Sectors N.E.C'
          AND LEGAL_STRC in ('PROF', 'SOLE', 'PTNR')
          THEN 8000
        WHEN `IDSTRY_TYPE` = 'Manufacturing.'
          AND LEGAL_STRC in ('PROF', 'SOLE', 'PTNR')
          THEN 41000
        ELSE null -- not applicable
      END AS BR6_DLY_CLEAN_CR_THRSH
    , BR6_DLY_CLEAN_CR_AMT
    , BR6_DLY_CLEAN_DR_AMT
    , CASE
        WHEN COALESCE(BR6_DLY_CLEAN_DR_AMT, 0) >0
        AND COALESCE(BR6_DLY_CLEAN_DR_AMT, 0) >0
          THEN ROUND(BR6_DLY_CLEAN_DR_AMT/BR6_DLY_CLEAN_CR_AMT, 2)
        ELSE NULL
      END AS BR6_DLY_CLEAN_DR_CR_RATIO
    , BR8_DLY_CLEAN_CR_AMT
    , CASE
        WHEN `ORG_SIZE` = 'MC'
        AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
          THEN 25000
        WHEN ORG_SIZE = 'MI'
        AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
          THEN 50000
        ELSE NULL --NOT APPLICABLE
      END AS BR10_DLY_CLEAN_CR_THRSH
    , BR10_DLY_CLEAN_CR_AMT
    , BR10_DLY_CLEAN_DR_AMT
    , CASE
        WHEN COALESCE(BR10_DLY_CLEAN_DR_AMT, 0) > 0
        AND COALESCE(BR10_DLY_CLEAN_DR_AMT, 0) > 0
          THEN ROUND(BR10_DLY_CLEAN_DR_AMT/BR10_DLY_CLEAN_CR_AMT, 2)
        ELSE NULL
      END AS BR10_DLY_CLEAN_DR_CR_RATIO
  FROM
    (
    SELECT
        cal_dt
      ,txn_dt
      , gcif
      , ucif
      , wrkf_id
      , acct_num
      , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) as DLY_CR_AMT
      , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) as DLY_CR_CNT
      , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) as DLY_DR_AMT
      , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) as DLY_DR_CNT
      , SUM
        (
          CASE
            WHEN dr_cr_ind = 'C'
              AND SMALL_TXN_IND = 1
              AND SENS_GMBL_MAN_IND = 1
              AND SENS_LEGAL_GMBL_MAN_CNTPTY_IND = 0
              AND txn_cat in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT')
                THEN 1
            ELSE 0
          END
        ) AS DLY_SMALL_GMBL_CR_CNT
      , COLLECT_SET(sens_gmbl_kywd) AS sens_gmbl_kywd_LIST
      , SUM
        (
          CASE
            WHEN dr_cr_ind = 'C'
            AND `intrnl_tfr_desc_ind` = 0
            AND PASSTHROUGH_TXN_CAT_INCL_IND = 1
              THEN amt
            ELSE 0
          END
        ) AS BR6_DLY_CLEAN_CR_AMT
      , SUM
        (
          CASE WHEN dr_cr_ind = 'D'
          AND `intrnl_tfr_desc_ind` = 0
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1
            THEN amt
          ELSE 0
          END
        ) AS BR6_DLY_CLEAN_DR_AMT
      , SUM
        (
          CASE WHEN dr_cr_ind = 'C'
            AND NEW_ACCT_CR_TXN_CAT_INCL_IND = 1
            THEN AMT
          ELSE 0
          END
        ) AS BR8_DLY_CLEAN_CR_AMT
      ,SUM
        (
          CASE
            WHEN dr_cr_ind = 'C'
            AND STATUTORY_PAY_IND = 0
            AND QR_CASH_IND = 0
            AND AMANAH_SAHAM_IND = 0
              THEN AMT
            ELSE 0
          END
        ) AS BR10_DLY_CLEAN_CR_AMT
      ,SUM
        (
          CASE
            WHEN dr_cr_ind = 'D'
            AND STATUTORY_PAY_IND = 0
            AND QR_CASH_IND = 0
            AND AMANAH_SAHAM_IND = 0
            AND UTIL_DR_IND = 0
            AND BR10_DR_TXN_CAT_INCL_IND = 1
              THEN AMT
            ELSE 0
          END
        ) AS BR10_DLY_CLEAN_DR_AMT

    FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND REVERSAL_IND = 0
      AND MONETARY_TXN_IND = 1
      -- AND TXN_PRD_LBL = 'CUR_12_MO'
    GROUP BY
      cal_dt
      , txn_dt
      , gcif
      , ucif
      , wrkf_id
      , acct_num
  ) DV_TXN

  -- FROM
  -- (
  --     SELECT
  --         cal_dt
  --         , gcif
  --         , ucif
  --         , wrkf_id
  --         , acct_num
  --         , acct_sub_type
  --     FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
  --     WHERE year = '${pipeline_run_year}'
  --     AND month = '${pipeline_run_month}'
  --     AND day = '${pipeline_run_day}'
  -- ) cust_acct
  LEFT JOIN
  (
    SELECT
      ucif
      , `IDSTRY_TYPE`
      , `LEGAL_STRC`
      , `ORG_SIZE`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) cust
  ON dv_txn.ucif = cust.ucif

 -- LEFT JOIN
 -- (
 --   SELECT
 --     chnl
 --     , acct_num
 --     , txn_dt
 --     , rview_mo
 --     , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) as DLY_CR_AMT
 --     , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) as DLY_CR_CNT
 --     , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) as DLY_DR_AMT
 --     , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) as DLY_DR_CNT
 --     , SUM
 --       (
 --         CASE
 --           WHEN dr_cr_ind = 'C'
 --             AND SMALL_TXN_IND = 1
 --             AND SENS_GMBL_MAN_IND = 1
 --             AND SENS_LEGAL_GMBL_MAN_CNTPTY_IND = 0
 --             AND txn_cat in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT')
 --               THEN 1
 --           ELSE 0
 --         END
 --       ) AS DLY_SMALL_GMBL_CR_CNT
 --     , COLLECT_SET(sens_gmbl_kywd) AS sens_gmbl_kywd_LIST
 --     , SUM
 --       (
 --         CASE
 --           WHEN dr_cr_ind = 'C'
 --           AND `intrnl_tfr_desc_ind` = 0
 --           AND PASSTHROUGH_TXN_CAT_INCL_IND = 1
 --             THEN amt
 --           ELSE 0
 --         END
 --       ) AS BR6_DLY_CLEAN_CR_AMT
 --     , SUM
 --       (
 --         CASE WHEN dr_cr_ind = 'D'
 --         AND `intrnl_tfr_desc_ind` = 0
 --         AND PASSTHROUGH_TXN_CAT_INCL_IND = 1
 --           THEN amt
 --         ELSE 0
 --         END
 --       ) AS BR6_DLY_CLEAN_DR_AMT
 --     , SUM
 --       (
 --         CASE WHEN dr_cr_ind = 'C'
 --           AND NEW_ACCT_CR_TXN_CAT_INCL_IND = 1
 --           THEN AMT
 --         ELSE 0
 --         END
 --       ) AS BR8_DLY_CLEAN_CR_AMT
 --     ,SUM
 --       (
 --         CASE
 --           WHEN dr_cr_ind = 'C'
 --           AND STATUTORY_PAY_IND = 0
 --           AND QR_CASH_IND = 0
 --           AND AMANAH_SAHAM_IND = 0
 --             THEN AMT
 --           ELSE 0
 --         END
 --       ) AS BR10_DLY_CLEAN_CR_AMT
 --     ,SUM
 --       (
 --         CASE
 --           WHEN dr_cr_ind = 'D'
 --           AND STATUTORY_PAY_IND = 0
 --           AND QR_CASH_IND = 0
 --           AND AMANAH_SAHAM_IND = 0
 --           AND UTIL_DR_IND = 0
 --           AND BR10_DR_TXN_CAT_INCL_IND = 1
 --             THEN AMT
 --           ELSE 0
 --         END
 --       ) AS BR10_DLY_CLEAN_DR_AMT
 --
 --   FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
 --   WHERE year = '${pipeline_run_year}'
 --     AND month = '${pipeline_run_month}'
 --     AND day = '${pipeline_run_day}'
 --     AND REVERSAL_IND = 0
 --     AND MONETARY_TXN_IND = 1
 --     AND TXN_PRD_LBL = 'CUR_12_MO'
 --   GROUP BY
 --     txn_dt
 --     , chnl
 --     , acct_num
 --     , rview_mo
 -- ) DV_TXN
 -- ON cust_acct.acct_num = DV_TXN.acct_num
) a
;
```

### compute_ENT_DLY_CUST_TXN_SUM

- **Files:** `recipes/compute_ENT_DLY_CUST_TXN_SUM.hive`, `recipes/compute_ENT_DLY_CUST_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_DLY_ACCT_TXN_SUM`
- **Outputs:** `ENT_DLY_CUST_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.hive`

```sql
SELECT
    cal_dt
    , txn_dt
    , GCIF
    , UCIF
    , WRKF_ID
    , DLY_CR_AMT
    , DLY_CR_CNT
    , DLY_DR_AMT
    , DLY_DR_CNT
    , DLY_SMALL_GMBL_CR_CNT
    , sens_gmbl_kywd_LIST
    , CASE WHEN DLY_SMALL_GMBL_CR_CNT > 10 then 1 ELSE 0 END AS DLY_G10_GMBL_CR_IND

FROM

(
    SELECT
        cal_dt
      , txn_dt
      , gcif
      , ucif
      , `wrkf_id`
      , SUM(dly_cr_amt) as DLY_CR_AMT
      , SUM(dly_cr_cnt) as DLY_CR_CNT
      , SUM(dly_dr_amt) as DLY_DR_AMT
      , SUM(dly_dr_cnt) as DLY_DR_CNT
      , SUM(DLY_SMALL_GMBL_CR_CNT) AS DLY_SMALL_GMBL_CR_CNT
      , COLLECT_SET(kw.kywd) AS sens_gmbl_kywd_LIST
    FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM a
     LATERAL VIEW OUTER posexplode(a.sens_gmbl_kywd_list) kw AS pos, kywd
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
    GROUP BY
      txn_dt
      , ucif
      , cal_dt
      , gcif
      , wrkf_id

) DV_TXN

;
```

### compute_ENT_DV_TXN_DTL

- **Files:** `recipes/compute_ENT_DV_TXN_DTL.hive`, `recipes/compute_ENT_DV_TXN_DTL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_DV_TXN_DTL_CA`, `ENT_DV_TXN_DTL_SA`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_DV_TXN_DTL`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.hive`

```sql
SELECT
    cal_dt
    -- , rview_prd
    , rview_mo
    , txn_id
    , txn_dt
    , txn_dttm
    , chnl
    , gcif
    , ucif
    -- , cust_id
    , wrkf_id
    -- , acct_id
    , acct_num
    -- , acct_age_days
    -- , acct_sub_type
    , TRIM(UPPER(regexp_replace(cntpty, '[^a-zA-Z0-9 ]', ''))) as cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amt
    , statutory_pay_ind
    , qr_cash_ind
    , amanah_saham_ind
    , frgn_txn_ind
    , sens_gmbl_man_ind
    , sens_gmbl_kywd
    , sens_legal_gmbl_man_cntpty_ind
    , small_txn_ind
    , bank_init_man_ind
    , bank_init_man_desc
    , reversal_cd
    , reversal_ind
    -- , trans_type_code
    , monetary_txn_ind
    , internal_transfers_desc_ind AS INTRNL_TFR_DESC_IND
    , passthrough_txn_cat_incl_ind
    , new_acct_cr_txn_cat_incl_ind
    , util_dr_ind
    , br10_dr_txn_cat_incl_ind
    , cash_wdrw_ind
    , cash_dep_ind
    , br1_cr_txn_cat_incl_ind AS ABNML_CR_TXN_CAT_INCL_IND
    , investment_desc_ind AS INV_DESC_IND
    , remt_join_key
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl_ca`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'


UNION ALL


SELECT
    cal_dt
    -- , rview_prd
    , rview_mo
    , txn_id
    , CAST(txn_dt as date) as txn_dt
    , txn_dttm
    , chnl
    , gcif
    , ucif
   -- , cust_id
    , wrkf_id
    -- , acct_id
    , acct_num
    , TRIM(UPPER(regexp_replace(cntpty, '[^a-zA-Z0-9 ]', ''))) AS cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amt
    , statutory_pay_ind
    , qr_cash_ind
    , amanah_saham_ind
    , frgn_txn_ind
    , sens_gmbl_man_ind
    , sens_gmbl_kywd
    , sens_legal_gmbl_man_cntpty_ind
    , small_txn_ind
    , bank_init_man_ind
    , bank_init_man_desc
    , CAST(reversal_cd as int) as reversal_cd
    , reversal_ind
    , monetary_txn_ind
    , internal_transfers_desc_ind AS INTRNL_TFR_DESC_IND
    , passthrough_txn_cat_incl_ind
    , new_acct_cr_txn_cat_incl_ind
    , util_dr_ind
    , br10_dr_txn_cat_incl_ind
    , cash_wdrw_ind
    , cash_dep_ind
    , br1_cr_txn_cat_incl_ind AS ABNML_CR_TXN_CAT_INCL_IND
    , investment_desc_ind AS INV_DESC_IND
    , remt_join_key
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl_sa`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

;
```

### compute_ENT_DV_TXN_DTL_CA

- **Files:** `recipes/compute_ENT_DV_TXN_DTL_CA.hive`, `recipes/compute_ENT_DV_TXN_DTL_CA.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `ENT_DV_TXN_DTL_CA`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year
- **Description:** @00142610

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.hive`

```sql
SELECT
    cust_acct.cal_dt
    -- , cust_acct.rview_prd
    , DATE_FORMAT(medtl.process_date, 'yyyy-MM') AS RVIEW_MO
    , medtl.txn_id
    , medtl.process_date as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT_WS(' ',CAST(medtl.process_date AS STRING),LPAD(CAST(medtl.process_time AS STRING),6,'0')),'yyyy-MM-dd HHmmss'),'yyyy-MM-dd HH:mm:ss') AS TIMESTAMP) AS txn_dttm
    , 'CURRENT' as chnl

    , cust_acct.gcif
    , cust_acct.ucif
    --, cust_acct.cust_id
    , cust_acct.wrkf_id

    , cust_acct.acct_id
    , cust_acct.acct_num
    , cust_acct.acct_age_days
    , cust_acct.acct_sub_type
    , medtl.cntpty
    , medtl.dr_cr_ind

    , tran_ref.txn_cat
    , medtl.txn_desc
    , medtl.amt
    , CASE
         WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
         OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
         ELSE 0
     END AS STATUTORY_PAY_IND
    , CASE
          WHEN txn_desc RLIKE 'QR CASH REWARDS'
              THEN 1
          ELSE 0
     END AS QR_CASH_IND
    , CASE
          WHEN txn_desc RLIKE 'AMANAH SAHAM'
          OR cntpty RLIKE 'AMANAH SAHAM'
              THEN 1
          ELSE 0
     END AS AMANAH_SAHAM_IND
    , CASE
          WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              THEN 1
          ELSE 0
     END AS FRGN_TXN_IND
    , CASE
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
     END AS SENS_GMBL_MAN_IND

    , CASE
        WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD


    , CASE
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind

    , CASE WHEN amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND

    , CASE
        WHEN bank_origin_cd.tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
    , bank_origin_cd.tran_desc as BANK_INIT_MAN_DESC
    , reversal_code as reversal_cd
    , CASE WHEN reversal_code=0 THEN 0 ELSE 1 END AS REVERSAL_IND
    , trans_type_code -- no need to include in final table
    , CASE WHEN trans_type_code in ('1', '3') THEN 1 ELSE 0 END AS MONETARY_TXN_IND
    , CASE
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND
    , CASE
          WHEN TXN_CAT IN
          (    --CA
              'WITHDRAWAL/FASTCASH'
              , 'ATM WITHDRAWAL'
              , 'CARDLESS WITHDRAWAL'
              , 'CASH WITHDRAWAL'
              , 'MISC CASH WITHDRAWAL'
              , 'TRANSFER FR A/C'
              , 'INWARD CLEARING CHQ DEBIT'
              , 'CDM CASH DEPOSIT'
              , 'TRANSFER TO A/C'
              , 'INTER-BANK PAYMENT INTO A/C'
              , 'CLEARING CHQ DEP'
              , 'HOUSE CHEQUE DEPOSIT'
              , 'CMS - CR PYMT MARS'
              -- SA
              , 'CASH WITHDRAWAL'
              , 'TRANSFER FROM A/C'
              , 'IBK FUND TFR FR A/C'
              , 'FUND TRANSFER TO A/C'
              , 'TRANSFER TO A/C'
              , 'IBK FUND TFR TO A/C'
              , 'CLEARING CHQ DEP'
              , 'HOUSE CHQ DEPOSIT'
          )
            THEN 1
          ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN dr_cr_ind = 'D' --review
        AND
        (
            TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
            OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
        )
           THEN 1
         ELSE 0
     END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
           THEN 1
         ELSE 0
     END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
          WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
          ELSE 0
     END AS CASH_WDRW_IND
    , CASE
          WHEN TXN_CAT = 'CDM CASH DEPOSIT'
              THEN 1
          ELSE 0
     END AS CASH_DEP_IND
    , CASE
          WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
          ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
          THEN 1
        ELSE 0
    END AS INVESTMENT_DESC_IND
    , remt_join_key

FROM
(
    SELECT
        cal_dt
        -- , rview_prd
        , gcif
        , ucif
        --, cust_id
        --, nm
        , wrkf_id
        , acct_id
        , acct_num
        , CAST(acct_num AS BIGINT) AS acct_num_bigint
        , acct_sub_type
        --, txn_strt_dt
        --, txn_end_dt
        , acct_age_days

    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`

    WHERE  year =  '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      AND ACCT_INCL_IND = 1
) cust_acct

INNER JOIN
(
    SELECT
        tran_src_cd_id as txn_id
        , customer_number
        , acct_number
        , process_date
        , process_time
        , amount as amt
        , counterparty_name
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
        , TRIM(REGEXP_REPLACE(UPPER(COALESCE(counterparty_name,'')),'\\s+',' ')) AS counterparty_clean
        , trans_type_code -- For monetary_txn_ind
        , desc_1
        , UPPER(CONCAT_WS(' ',oth_pymt_dtls,recipient_ref,serial_number)) AS txn_desc
        , serial_number as remt_join_key
        , trans_source_code
        , external_trans_code
        , product
        , reversal_code
        , CASE
            WHEN trans_type_code IN (1, 2) THEN 'D'
            WHEN trans_type_code IN (3, 4) THEN 'C'
            ELSE NULL
        END AS dr_cr_ind

    FROM my_eprd_tb_si.si100001_cbs_medtl

    WHERE trans_type_code <> 5

    AND
    (
        (
            '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
            AND year = '${fcc_txn_start_year}'
            AND month >= LPAD('${fcc_txn_start_month}', 2, '0')
            AND month <= LPAD('${fcc_txn_end_month}', 2 , '0')
        )
        OR
        (
            '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
            AND
            (
                (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0') )
                OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0') )
            )
        )
    )
    --(
            -- 1. Full years in between (e.g. all of 2025)
            -- (
            --     year > '${fcc_txn_start_date}'
            --     AND year < '${fcc_txn_end_year}'
            -- )
            -- OR
            -- -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
            -- (
            --     '${fcc_txn_start_date}' < '${fcc_txn_end_year}'
            --     AND
            --     (
            --         (year = '${fcc_txn_start_date}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
            --         OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
            --     )
            --
            -- )
        -- (
        --     year = '${fcc_txn_start_year}'
        --     AND month >=LPAD('${fcc_txn_start_month}', 2, '0')
        -- )
        -- OR
        -- (
        --     year = '${fcc_txn_end_year}'
        --     AND month <=LPAD('${fcc_txn_end_month}', 2, '0')
        -- )

   -- )
) medtl
ON cust_acct.acct_num_bigint = medtl.acct_number
 --medtl acct_number is bigint so we need to cast the smaller dataset
 --which is cust_acct to the same datatype then only it can join
 --or else leading zero account would be excluded

LEFT JOIN
(
    SELECT DISTINCT
        src_chnl_cd
        , tran_cd
        , prod_type
        , tran_desc as txn_cat
    FROM my_eprd_tb_utl.tran_ref_core

) tran_ref
ON medtl.trans_source_code = tran_ref.src_chnl_cd
AND medtl.external_trans_code = tran_ref.tran_cd
AND medtl.product = tran_ref.prod_type




CROSS JOIN
(
   SELECT
        CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Illegal Gambling' THEN sensitive_keywords ELSE NULL END )) as sens_illegal_gmbl_man_ind
        , CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Legal Gambling Counterparty' THEN sensitive_keywords ELSE NULL END)) as sens_legal_gmbl_man_cntpty_ind
        , concat_Ws('-', year, month, day) as kw_partition
    -- FROM dataiku_db.AAR_ENTITIES_Sensitive_Keywords_hive kw
    FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw` kw
    INNER JOIN
    (
      SELECT
          MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw`
    ) latest_partition
    ON concat_Ws('-', kw.year, kw.month, kw.day) = concat_Ws('-', year, month, day)

    WHERE  v_party_class = 'O'
    GROUP BY v_party_class , concat_Ws('-', year, month, day)
) sens_kw

LEFT JOIN
(
    SELECT tran_cd, tran_desc
    FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
    INNER JOIN
    (
      SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code`
    ) latest_partition
    ON concat_Ws('-', bank_origin_cd.year, bank_origin_cd.month, bank_origin_cd.day) = concat_Ws('-', year, month, day)
    WHERE prod_chnl = 'CA'
) bank_origin_cd
  ON medtl.external_trans_code = bank_origin_cd.tran_cd;
```

### compute_ENT_DV_TXN_DTL_NEW

- **Files:** `recipes/compute_ENT_DV_TXN_DTL_NEW.hive`, `recipes/compute_ENT_DV_TXN_DTL_NEW.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si100001_cbs_medtl`, `si106006_svg_safjrn`, `tran_ref_core`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`
- **Outputs:** `ENT_DV_TXN_DTL_NEW`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_NEW.hive`

```sql
SELECT
    cal_dt
    , DATE_FORMAT(process_date, 'yyyy-MM') AS RVIEW_MO
    , tran_src_cd_id as txn_id
    , process_date as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT_WS(' ',CAST(process_date AS STRING),LPAD(CAST(process_time AS STRING),6,'0')),'yyyy-MM-dd HHmmss'),'yyyy-MM-dd HH:mm:ss') AS TIMESTAMP) AS txn_dttm
    , 'CURRENT' as chnl
    , gcif
    , ucif
    , wrkf_id
    , acct_num
    , cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amount as amt
    , CASE
         WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
         OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
         ELSE 0
     END AS STATUTORY_PAY_IND
    , CASE
          WHEN txn_desc RLIKE 'QR CASH REWARDS'
              THEN 1
          ELSE 0
     END AS QR_CASH_IND
    , CASE
          WHEN txn_desc RLIKE 'AMANAH SAHAM'
          OR cntpty RLIKE 'AMANAH SAHAM'
              THEN 1
          ELSE 0
     END AS AMANAH_SAHAM_IND
    , CASE
          WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
          OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
              THEN 1
          ELSE 0
     END AS FRGN_TXN_IND
    , CASE
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
     END AS SENS_GMBL_MAN_IND
    , CASE
        WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN amount < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE
        WHEN tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
    , tran_desc as BANK_INIT_MAN_DESC
    , reversal_code as reversal_cd
    , CASE WHEN reversal_code=0 THEN 0 ELSE 1 END AS REVERSAL_IND
    , CASE WHEN trans_type_code in ('1', '3') THEN 1 ELSE 0 END AS MONETARY_TXN_IND
    , CASE
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTRNL_TFR_DESC_IND
    , CASE
          WHEN TXN_CAT IN
          (    --CA
              'WITHDRAWAL/FASTCASH'
              , 'ATM WITHDRAWAL'
              , 'CARDLESS WITHDRAWAL'
              , 'CASH WITHDRAWAL'
              , 'MISC CASH WITHDRAWAL'
              , 'TRANSFER FR A/C'
              , 'INWARD CLEARING CHQ DEBIT'
              , 'CDM CASH DEPOSIT'
              , 'TRANSFER TO A/C'
              , 'INTER-BANK PAYMENT INTO A/C'
              , 'CLEARING CHQ DEP'
              , 'HOUSE CHEQUE DEPOSIT'
              , 'CMS - CR PYMT MARS'
              -- SA
              , 'CASH WITHDRAWAL'
              , 'TRANSFER FROM A/C'
              , 'IBK FUND TFR FR A/C'
              , 'FUND TRANSFER TO A/C'
              , 'TRANSFER TO A/C'
              , 'IBK FUND TFR TO A/C'
              , 'CLEARING CHQ DEP'
              , 'HOUSE CHQ DEPOSIT'
          )
            THEN 1
          ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN dr_cr_ind = 'D'
        AND
        (
            TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
            OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
        )
           THEN 1
         ELSE 0
     END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
           THEN 1
         ELSE 0
     END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
          WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
          ELSE 0
     END AS CASH_WDRW_IND
    , CASE
          WHEN TXN_CAT = 'CDM CASH DEPOSIT'
              THEN 1
          ELSE 0
     END AS CASH_DEP_IND
    , CASE
          WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
          ELSE 0
     END AS abnml_cr_txn_cat_incl_ind
    , CASE
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
          THEN 1
        ELSE 0
    END AS inv_desc_ind
    , serial_number AS remt_join_key
FROM
(
    SELECT
        CAL_DT
        , cust_acct.GCIF
        , cust_acct.UCIF
        , cust_acct.WRKF_ID
        , cust_acct.ACCT_NUM
        , tran_src_cd_id
        , PROCESS_DATE
        , process_time
        , 'SAVING' AS CHNL
        , amount
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
        , trans_type_code
        , oth_pymt_dtls
        , recipient_ref
        , serial_number
        , reversal_code
        , CASE
                WHEN trans_type_code IN (1, 2) THEN 'D'
                WHEN trans_type_code IN (3, 4) THEN 'C'
                ELSE NULL
            END AS dr_cr_ind
        , tran_ref.tran_desc as txn_cat
        , UPPER(CONCAT_WS(' ',oth_pymt_dtls,recipient_ref,serial_number)) AS txn_desc
        , sens_illegal_gmbl_man_ind
        , sens_legal_gmbl_man_cntpty_ind
        , bank_origin_cd.tran_cd
        , bank_origin_cd.tran_desc
    FROM
    (
        SELECT
            cal_dt
            -- , rview_prd
            , gcif
            , ucif
            --, cust_id
            , wrkf_id
            , acct_id
            , acct_num
            , CAST(acct_num AS BIGINT) AS acct_num_bigint
            , acct_sub_type
            --, txn_strt_dt
            --, txn_end_dt
            , acct_age_days

        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`

        WHERE  year =  '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND prod_hldng_type = 'CASA'
          AND ACCT_INCL_IND = 1
    ) cust_acct

    INNER JOIN
    (

        SELECT
            tran_src_cd_id
            , acct_number
            , process_date
            , process_time
            , amount
            , counterparty_name
            -- remove later
            -- , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(counterparty_name, '')),'*',''),'\\s+',' ')) AS cntpty
            -- , TRIM(REGEXP_REPLACE(UPPER(COALESCE(counterparty_name,'')),'\\s+',' ')) AS counterparty_clean
            , trans_type_code -- For monetary_txn_ind
            , oth_pymt_dtls
            , recipient_ref
            , serial_number
            , trans_source_code
            , external_trans_code
            , product
            , reversal_code

        FROM my_eprd_tb_si.si100001_cbs_medtl
        WHERE trans_type_code <> 5
        AND
        (
            (
                '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
                AND year = '${fcc_txn_start_year}'
                AND month >= LPAD('${fcc_txn_start_month}', 2, '0')
                AND month <= LPAD('${fcc_txn_end_month}', 2 , '0')
            )
            OR
            (
                '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0') )
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0') )
                )
            )
        )
    ) medtl
    ON cust_acct.acct_num_bigint = medtl.acct_number
     --medtl acct_number is bigint so we need to cast the smaller dataset
     --which is cust_acct to the same datatype then only it can join
     --or else leading zero account would be excluded

    LEFT JOIN
    (
        SELECT DISTINCT
            src_chnl_cd
            , tran_cd
            , prod_type
            , tran_desc
        FROM my_eprd_tb_utl.tran_ref_core

    ) tran_ref
    ON medtl.trans_source_code = tran_ref.src_chnl_cd
    AND medtl.external_trans_code = tran_ref.tran_cd
    AND medtl.product = tran_ref.prod_type


    CROSS JOIN
    (
       SELECT
            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_illegal_gmbl_man_ind,

            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Legal Gambling Counterparty'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_legal_gmbl_man_cntpty_ind

        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

        INNER JOIN
        (
            SELECT
                MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
        ) latest

        ON kw.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(kw.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(kw.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)

        WHERE kw.v_party_class = 'O'
    ) sens_kw


    LEFT JOIN
    (
        SELECT tran_cd, tran_desc
        FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
        INNER JOIN
        (
          SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0'))) as max_partition
          FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code`
        ) latest
        ON bank_origin_cd.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(bank_origin_cd.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(bank_origin_cd.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
        WHERE prod_chnl = 'CA'
    ) bank_origin_cd
      ON medtl.external_trans_code = bank_origin_cd.tran_cd
) medtl_enriched


UNION ALL

SELECT
    cal_dt
    , DATE_FORMAT(jdate, 'yyyy-MM') AS RVIEW_MO
    , tran_src_cd_id AS txn_id
    , CAST(DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as date) as txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(jdate,' ',jtime),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , gcif
    , ucif
    , wrkf_id
    , acct_num
    , cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amt
    , CASE
        WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
        ELSE 0
    END AS STATUTORY_PAY_IND
    , CASE
        WHEN txn_desc RLIKE 'QR CASH REWARDS'
            THEN 1
        ELSE 0
    END AS QR_CASH_IND
    , CASE
        WHEN txn_desc RLIKE 'AMANAH SAHAM'
        OR cntpty RLIKE 'AMANAH SAHAM'
            THEN 1
        ELSE 0
    END AS AMANAH_SAHAM_IND
    , CASE
        WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1
        ELSE 0
     END AS FRGN_TXN_IND

     , CASE
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
       END AS SENS_GMBL_MAN_IND
    , CASE
        WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE
        WHEN tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
     , tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND

    , CASE
        WHEN TXN_CAT IN
            (    --CA
                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'
                -- SA
                , 'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT'
            )
            THEN 1 ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
         WHEN dr_cr_ind = 'D' --review
         AND
         (
             txn_desc RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             OR TXN_CAT RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
             THEN 1
         ELSE 0
      END AS UTIL_DR_IND
    , CASE
         WHEN TXN_CAT RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
             THEN 1
         ELSE 0
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
        WHEN TXN_CAT IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
        ELSE 0
     END AS CASH_WDRW_IND
    , CASE
        WHEN TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1
        ELSE 0
     END AS CASH_DEP_IND
    , CASE
        WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
        ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
            THEN 1
        ELSE 0
     END AS INVESTMENT_DESC_IND
    , jdesc as remt_join_key
FROM
(
    SELECT
        cust_acct.CAL_DT
        , cust_acct.GCIF
        , cust_acct.UCIF
        , cust_acct.WRKF_ID
        , cust_acct.ACCT_NUM
        , tran_src_cd_id
        , jdate
        , jtime
        , jtamt as amt
        , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(jsdrname, '')), '*', ''), '\\s+', ' ')) AS cntpty
        , jdesc
        , jpymtdtl
        , jcustref
        , jtcdesc
        , UPPER(CONCAT_WS(' ', TRIM(jdesc) , TRIM(jpymtdtl) , TRIM(jcustref))) as txn_desc
        , jtcdesc as txn_cat
        , jcid AS dr_cr_ind
        , sens_illegal_gmbl_man_ind
        , sens_legal_gmbl_man_cntpty_ind
        , bank_origin_cd.tran_cd
        , bank_origin_cd.tran_desc
    FROM
    (
        SELECT
            cal_dt
            , gcif
            , ucif
            , wrkf_id
            , acct_id
            , acct_num
            , acct_sub_type
            , acct_age_days
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND `prod_hldng_type` = 'CASA'
        AND ACCT_INCL_IND = 1
    ) cust_acct
    INNER JOIN
    (
        SELECT
            tran_src_cd_id
            , jacct
            , jdate
            -- , DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
            , jtime
            , jtamt
            , jsdrname
            , jcid
            , jtcdesc
            , jcode
            , jdesc
            , jpymtdtl
            , jcustref
            -- , UPPER(CONCAT_WS(' ', TRIM(jdesc) , TRIM(jpymtdtl) , TRIM(jcustref))) as txn_desc
        FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
        WHERE jcid <> 'I'
        AND jacct IN
        (
            SELECT DISTINCT acct_num
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
                AND ACCT_INCL_IND = 1
        )
        AND
        (
            (
                '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
                AND year = '${fcc_txn_start_year}'
                AND month >= '${fcc_txn_start_month}'
                AND month <= '${fcc_txn_end_month}'
            )
            OR
            (
                '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
                )
            )
        )

    ) svg
        ON cust_acct.acct_num = svg.jacct
    CROSS JOIN
    (
       SELECT
            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_illegal_gmbl_man_ind,

            NULLIF(
                CONCAT_WS('|',
                    COLLECT_LIST(
                        CASE
                            WHEN category = 'Legal Gambling Counterparty'
                             AND TRIM(COALESCE(sensitive_keywords, '')) <> ''
                            THEN sensitive_keywords
                        END
                    )
                ), ''
            ) AS sens_legal_gmbl_man_cntpty_ind

        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

        INNER JOIN (
            SELECT
                MAX(CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))) AS max_partition
            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
        ) latest

        ON kw.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(kw.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(kw.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)

        WHERE kw.v_party_class = 'O'
    ) sens_kw
    LEFT JOIN
    (
        SELECT tran_cd, tran_desc
        FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
        INNER JOIN
        (
          SELECT MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0'))) as max_partition
          FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code`
        ) latest
        ON bank_origin_cd.year = SUBSTR(latest.max_partition, 1, 4)
        AND LPAD(bank_origin_cd.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
        AND LPAD(bank_origin_cd.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
        WHERE prod_chnl = 'SA'
    ) bank_origin_cd
    ON svg.jcode = bank_origin_cd.tran_cd
) svg_enriched ;
```

### compute_ENT_DV_TXN_DTL_SA

- **Files:** `recipes/compute_ENT_DV_TXN_DTL_SA.hive`, `recipes/compute_ENT_DV_TXN_DTL_SA.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si106006_svg_safjrn`, `si943001_ref_fcc_bank_origin_txn_code`, `Sensitive_Keywords_hive`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Outputs:** `ENT_DV_TXN_DTL_SA`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.hive`

```sql
SELECT
    cust_acct.cal_dt
    --, rview_prd
    , DATE_FORMAT(svg.txn_dt, 'yyyy-MM') AS RVIEW_MO
    , txn_id
    , txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(txn_dt,' ',txn_time),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , cust_acct.gcif
    , cust_acct.ucif
    --, cust_acct.cust_id
    , cust_acct.wrkf_id

    , cust_acct.acct_id
    , cust_acct.acct_num
    , cust_acct.acct_age_days
    , cust_acct.acct_sub_type
    , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(svg.cntpty, '')), '*', ''), '\\s+', ' ')) AS cntpty
    , svg.dr_cr_ind
    , svg.txn_cat
    , txn_desc
    , txn_cd -- delete later
    , svg.amt

    , CASE
        WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
        ELSE 0
    END AS STATUTORY_PAY_IND
    , CASE
        WHEN txn_desc RLIKE 'QR CASH REWARDS'
            THEN 1
        ELSE 0
    END AS QR_CASH_IND
    , CASE
        WHEN txn_desc RLIKE 'AMANAH SAHAM'
        OR cntpty RLIKE 'AMANAH SAHAM'
            THEN 1
        ELSE 0
    END AS AMANAH_SAHAM_IND
    , CASE
        WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1
        ELSE 0
     END AS FRGN_TXN_IND

     , CASE
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
       END AS SENS_GMBL_MAN_IND
    , CASE
        WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE
        WHEN bank_origin_cd.tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
     , bank_origin_cd.tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND

    , CASE
        WHEN TXN_CAT IN
            (    --CA
                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'
                -- SA
                , 'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT'
            )
            THEN 1 ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
         WHEN dr_cr_ind = 'D' --review
         AND
         (
             TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
             THEN 1
         ELSE 0
      END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
             THEN 1
         ELSE 0
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
        WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
        ELSE 0
     END AS CASH_WDRW_IND
    , CASE
        WHEN TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1
        ELSE 0
     END AS CASH_DEP_IND
    , CASE
        WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
        ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
            THEN 1
        ELSE 0
     END AS INVESTMENT_DESC_IND
    , remt_join_key
FROM
(
    SELECT
        cal_dt
        --, rview_prd
        , gcif
        , ucif
        -- , cust_id
        -- , nm
        , wrkf_id
        , acct_id
        , acct_num
        , acct_sub_type
        --, txn_strt_dt
        --, txn_end_dt
        , acct_age_days
    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `prod_hldng_type` = 'CASA'
    AND ACCT_INCL_IND = 1
) cust_acct
INNER JOIN
(
    SELECT
        tran_src_cd_id as txn_id
        , jacct as acct_num
        , DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
        , jtime as txn_time
        , jtamt as amt
        , jsdrname as cntpty
        , jcid as DR_CR_IND
        , jtcdesc as txn_cat
        , jcode as txn_cd
        , UPPER(CONCAT_WS(' ', TRIM(jdesc) , TRIM(jpymtdtl) , TRIM(jcustref))) as txn_desc
        , jcid
        , jdesc as remt_join_key
    FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
    WHERE jcid <> 'I'
    AND jacct IN
    (
        SELECT DISTINCT acct_num
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND prod_hldng_type = 'CASA'
            AND ACCT_INCL_IND = 1
    )
    AND
    (
        (
            '${fcc_txn_start_year}' = '${fcc_txn_end_year}'
            AND year = '${fcc_txn_start_year}'
            AND month >= '${fcc_txn_start_month}'
            AND month <= '${fcc_txn_end_month}'
        )
        OR
        (
            '${fcc_txn_start_year}' < '${fcc_txn_end_year}'
            AND
            (
                (year = '${fcc_txn_start_year}' AND month >= LPAD('${fcc_txn_start_month}', 2, '0'))
                OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
            )
        )
    )
    -- AND
    -- (
    --     -- 1. Full years in between (e.g. all of 2025)
    --     (
    --         year > '${p12m_fcc_txn_start_year}'
    --         AND year < '${fcc_txn_end_year}'
    --     )
    --     OR
    --     -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
    --     (
    --         '${p12m_fcc_txn_start_year}' < '${fcc_txn_end_year}'
    --         AND
    --         (
    --             (year = '${p12m_fcc_txn_start_year}' AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))
    --             OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
    --         )
    --     )
    -- )
) svg
    ON cust_acct.acct_num = svg.acct_num
CROSS JOIN
(
    SELECT CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Illegal Gambling' THEN sensitive_keywords ELSE NULL END )) as sens_illegal_gmbl_man_ind
        , CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Legal Gambling Counterparty' THEN sensitive_keywords ELSE NULL END)) as sens_legal_gmbl_man_cntpty_ind
    -- FROM dataiku_db.${projectKey}_Sensitive_Keywords_hive  kw
    FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw` kw
    INNER JOIN
    (
      SELECT MAX(concat_Ws('-', year, month, day))
      FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw`
    ) latest_partition
    ON concat_Ws('-', kw.year, kw.month, kw.day) = concat_Ws('-', year, month, day)
    WHERE v_party_class = 'O'
    GROUP BY v_party_class
) sens_kw
LEFT JOIN
(
    SELECT tran_cd, tran_desc
    FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code` bank_origin_cd
    INNER JOIN
    (
      SELECT MAX(concat_Ws('-', year, month, day))
      FROM `my_eprd_tb_si`.`si943001_ref_fcc_bank_origin_txn_code`
    ) latest_partition
    ON concat_Ws('-', bank_origin_cd.year, bank_origin_cd.month, bank_origin_cd.day) = concat_Ws('-', year, month, day)
    AND prod_chnl = 'SA'
) bank_origin_cd
ON svg.txn_cd = bank_origin_cd.tran_cd;
```

### compute_ENT_GENERATED_RULE

- **Files:** `recipes/compute_ENT_GENERATED_RULE.hive`, `recipes/compute_ENT_GENERATED_RULE.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_ACCT_RISK_PRFL`, `WRTUP_REF_COPY`
- **Outputs:** `ENT_GENERATED_RULE`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_GENERATED_RULE.hive`

```sql
SELECT
   gcif
  , ucif
  , wrkf_id
  , acct_num
  , rview_prd
  , prod_level4_desc
  , prod_level5_desc
  , prod_hldng_type
  , comment_tag
  , tag_priority
  , TRIGR_COL

  , REGEXP_REPLACE
    (
      CONCAT_WS
      (
        ' '
        , SORT_ARRAY
          (
            COLLECT_LIST
            (
              TRIM
              (
                CONCAT
                (
                  LPAD
                  (
                    CAST(id AS STRING), 5, 0
                  ), '#@#', TRIM(generated_script)
                )
              )
            )
          )
      )
    , '(^| )[0-9]{5}#@#', '$1') as piece_text

  -- , CONCAT_WS(' ', TRANSFORM( SORT_ARRAY( COLLECT_LIST(NAMED_STRUCT('id', id, 'generated_script',generated_script) ) ), x ->x.generated_script) ) as piece_text_mod

FROM
(
  SELECT
    acct_risk.gcif
    , acct_risk.ucif
    , acct_risk.wrkf_id
    , acct_risk.acct_num
    , acct_risk.rview_prd
    , acct_risk.prod_level4_desc
    , acct_risk.prod_level5_desc
    , acct_risk.prod_hldng_type


    , acct_risk_trigger_col.trigger_col_name
    , acct_risk_trigger_col.trigger_col_value
    , wrtup_ref.ID -- for arrangement purpose
    , wrtup_ref.TRIGR_COL
    , wrtup_ref.TRIGR_VAL
    , wrtup_ref.STS
    , wrtup_ref.PARAM_NM
    , wrtup_ref.FL
    , wrtup_ref.SCRP

    , acct_risk_param_col.param_name
    , acct_risk_param_col.param_value

    , CASE
    		WHEN wrtup_ref.cat = 'WL'
    			 AND wrtup_ref.sts = 'flagged'
    			THEN 1

    		WHEN  wrtup_ref.cat  = 'DM'
    			THEN 2

    		WHEN wrtup_ref.sts = 'flagged'
    			THEN 3

    		WHEN wrtup_ref.sts = 'neutral'
    			THEN 4

    		ELSE 9
    	END AS tag_priority
    , CASE
        WHEN CAT = 'WL'
        AND sts = 'flagged'
          THEN '[CASA - WHITELIST]'

        WHEN CAT = 'BR'
        AND sts = 'flagged'
          THEN '[CASA - RED FLAG]'

        WHEN CAT = 'BR'
        AND sts= 'neutral'
          THEN '[CASA - NORMAL]'

        WHEN CAT = 'OOS'
        AND sts = 'flagged'
          THEN '[NON CASA - REQUIRE FURTHER REVIEW]'

        WHEN CAT = 'OOS'
        AND sts = 'neutral'
          THEN '[NON CASA - Normal]'
      END AS comment_tag

    , CASE
  			WHEN wrtup_ref.param_nm IS NULL
  				 OR TRIM(wrtup_ref.param_nm) = ''
  				 OR wrtup_ref.scrp NOT LIKE '%<<%'
  				THEN wrtup_ref.scrp
  			ELSE REGEXP_REPLACE
  			(
  				wrtup_ref.scrp,
  				CONCAT('<<', wrtup_ref.param_nm, '>>'),
  				CASE
  					WHEN acct_risk_param_col.param_value IS NULL
  						 OR TRIM(acct_risk_param_col.param_value) = ''
  						THEN ''
  					ELSE CAST(acct_risk_param_col.param_value AS STRING)
  				END
  			)
  		END AS generated_script



  FROM
  (
    SELECT
          gcif
        , ucif
        , wrkf_id
        , acct_num
        , rview_prd
        , prod_level4_desc
        , prod_level5_desc
        , prod_hldng_type
    FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'

  ) acct_risk
  -- INNER JOIN Keep rows with comment only
  LEFT JOIN
  (
        SELECT
        cal_dt
        , gcif
        , ucif
        , acct_num
        , wrkf_id
        , trigger_col_name
        , trigger_col_value
        FROM
        (
          SELECT
             cal_dt
            , gcif
            , ucif
            , acct_num
            , wrkf_id
            , fl_busn_rule_acct_1_yes
            , fl_busn_rule_acct_1_no
            , fl_busn_rule_acct_2_yes
            , fl_busn_rule_acct_2_no
            , fl_busn_rule_acct_3_yes
            , fl_busn_rule_acct_3_no
            , fl_busn_rule_acct_5_profit_yes
            , fl_busn_rule_acct_5_nonprofit_yes
            , fl_busn_rule_acct_5_no
            , fl_busn_rule_acct_6_yes
            , fl_busn_rule_acct_6_no
            , fl_busn_rule_acct_7_yes
            , fl_busn_rule_acct_7_no
            , fl_busn_rule_acct_8_yes
            , fl_busn_rule_acct_8_no
            , fl_busn_rule_acct_9_yes
            , fl_busn_rule_acct_9_no
            , fl_busn_rule_acct_10_yes
            , fl_busn_rule_acct_10_no
            , fl_oos_suspc_fd_yes
            , FL_OOS_SUSPC_LN_HP_YES
            , FL_OOS_SUSPC_LN_HP_NO
            , FL_OOS_SUSPC_CC_YES
            , FL_OOS_SUSPC_CC_NO
            , fl_whitelst_1_no_txn_acct
            , fl_whitelst_2_min_txn_acct
            , fl_whitelst_3_bank_init_txn_acct
          FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) a
        LATERAL VIEW STACK
        (
            27
            , 'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes as string)
            , 'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no as string)
            -- , 'fl_busn_rule_acct_1_no_ast', CAST(fl_busn_rule_acct_1_no_ast AS STRING)
            -- , 'FL_1_CLEAN_CR_AMT', CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(FL_1_CLEAN_CR_AMT AS INT), 0) ELSE NULL END AS STRING)


            , 'fl_busn_rule_acct_2_yes', CAST(fl_busn_rule_acct_2_yes as string)
            , 'fl_busn_rule_acct_2_no', CAST(fl_busn_rule_acct_2_no as string)

            , 'fl_busn_rule_acct_3_yes', CAST(fl_busn_rule_acct_3_yes as string)
            , 'fl_busn_rule_acct_3_no', CAST(fl_busn_rule_acct_3_no as string)

            , 'fl_busn_rule_acct_5_profit_yes', CAST(fl_busn_rule_acct_5_profit_yes as string)
            , 'fl_busn_rule_acct_5_nonprofit_yes', CAST(fl_busn_rule_acct_5_nonprofit_yes as string)
            , 'fl_busn_rule_acct_5_no', CAST(fl_busn_rule_acct_5_no as string)
            -- , 'fl_busn_rule_acct_5_no_ast', CAST(fl_busn_rule_acct_1_no_ast as string)

            , 'fl_busn_rule_acct_6_yes', CAST(fl_busn_rule_acct_6_yes as string)
            , 'fl_busn_rule_acct_6_no', CAST(fl_busn_rule_acct_6_no as string)

            , 'fl_busn_rule_acct_7_yes', CAST(fl_busn_rule_acct_7_yes as string)
            , 'fl_busn_rule_acct_7_no', CAST(fl_busn_rule_acct_7_no as string)
            -- , 'PAIDUP_CAPITAL',  CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(PAIDUP_CAPITAL AS INT), 0) ELSE NULL END AS STRING)

            , 'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes as string)
            , 'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no as string)
            , 'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes as string)
            , 'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no as string)
            , 'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes as string)

            , 'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no as string)
            , 'fl_oos_suspc_fd_yes', CAST(fl_oos_suspc_fd_yes as string)
            , 'FL_OOS_SUSPC_LN_HP_YES', CAST(FL_OOS_SUSPC_LN_HP_YES as string)
            , 'FL_OOS_SUSPC_LN_HP_NO', CAST(FL_OOS_SUSPC_LN_HP_NO as string)
            , 'FL_OOS_SUSPC_CC_YES', cAST(FL_OOS_SUSPC_CC_YES as string)
            , 'FL_OOS_SUSPC_CC_NO', cAST(FL_OOS_SUSPC_CC_NO as string)

            , 'fl_whitelst_1_no_txn_acct', CAST(fl_whitelst_1_no_txn_acct as string)
            , 'fl_whitelst_2_min_txn_acct', CAST(fl_whitelst_2_min_txn_acct as string)
            , 'fl_whitelst_3_bank_init_txn_acct', CAST(fl_whitelst_3_bank_init_txn_acct as string)
            -- , 'FL_WHITELST_4_CNSTY_ACCT', CAST(FL_WHITELST_4_CNSTY_ACCT as string)

            -- , 'fl_final_whitelist_acct', CAST(fl_final_whitelist_acct as string)
        ) s AS trigger_col_name, trigger_col_value

  ) acct_risk_trigger_col
  ON acct_risk.gcif = acct_risk_trigger_col.gcif
  AND acct_risk.acct_num = acct_risk_trigger_col.acct_num
  INNER JOIN
  (
      SELECT
         ID
         , TRIGR_COL
         , TRIGR_VAL
         , STS
         , PARAM_NM
         , FL
         , SCRP
         , CAT
      FROM dataiku_db.AAR_ENTITIES_WRTUP_REF_COPY wrtup_ref
      WHERE TRIM(GRNLT) = 'ACCT'
  ) wrtup_ref
  ON UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(acct_risk_trigger_col.trigger_col_name))
  AND wrtup_ref.TRIGR_VAL = acct_risk_trigger_col.trigger_col_value

  LEFT JOIN
  (
    SELECT
      cal_dt
      , gcif
      , ucif
      , acct_num
      , wrkf_id
      , param_name
      , param_value
    FROM
    (
      SELECT
        cal_dt
        , gcif
        , ucif
        , acct_num
        , wrkf_id
        , FL_1_CLEAN_CR_AMT
        , FL_1_CLEAN_CR_AST_RATIO
        , AST
        , FL_2_SUSPC_CNTPTY_LIST
        , FL_2_SUSPC_CNTPTY_DR_CNT_LIST
        , FL_2_SUSPC_CNTPTY_DR_AMT_LIST
        , FL_2_SUSPC_CNTPTY_CR_CNT_LIST
        , FL_2_SUSPC_CNTPTY_CR_AMT_LIST
        , FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
        , FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
        , FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST
        , FL_3_SML_GMBL_CR_CNT
        , FL_3_GMBL_KW_LIST
        , FL_5_FGN_CR_AMT
        , LEGAL_STRC
        , FL_6_N_DAYS_HIT
        , FL_6_T10_HIT_DAYS_LIST
        , FL_6_T10_HIT_CLEAN_CR_LIST
        , FL_6_T10_HIT_CLEAN_DR_LIST
        , FL_6_T10_HIT_DR_CR_RATIO_LIST
        , FL_6_ANL_ADB
        , PAIDUP_CAP
        , FL_7_YRLY_CLEAN_CR_AMT
        , FL_7_YRLY_DR_AMT
        , ACCT_OPND_DT
        , FL_8_30D_CLEAN_CR_AMT
        , FL_9_HIT_CASH_DEP_AMT_LIST
        , FL_9_HIT_MONTHS_LIST
        , FL_9_MO_CASH_DEP_THRSH
        , ORG_SIZE
        , FL_10_N_DAYS_HIT
        , FL_10_T10_HIT_DAYS_LIST
        , FL_10_T10_HIT_CLEAN_CR_LIST
        , FL_10_T10_HIT_CLEAN_DR_LIST
        , FL_10_CASH_WDRW_CNT
        , FL_10_T10_HIT_DR_CR_RATIO_LIST
        , CURR_BAL_AMT
        , FL_OOS_LN_BAL_CR_LMT_REDUC_PCT
        , FL_OOS_LN_CR_LMT

      FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a
    LATERAL VIEW STACK
    (
      39
      , 'FL_1_CLEAN_CR_AMT' , CAST(FORMAT_NUMBER(FL_1_CLEAN_CR_AMT, 2) AS STRING)
      , 'FL_1_CLEAN_CR_AST_RATIO' , cAST(FORMAT_NUMBER(FL_1_CLEAN_CR_AST_RATIO,2) AS STRING)
      , 'AST' , CAST(FORMAT_NUMBER(COALESCE(AST, 0),2) AS STRING)
      , 'FL_2_SUSPC_CNTPTY_LIST' , CAST(FL_2_SUSPC_CNTPTY_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_DR_CNT_LIST' , cAST(FL_2_SUSPC_CNTPTY_DR_CNT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_DR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_DR_AMT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_CR_CNT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_CNT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_CR_AMT_LIST' , cAST(FL_2_SUSPC_CNTPTY_CR_AMT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST' , CAST(FL_2_SUSPC_CNTPTY_FINAL_AL_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST' , cAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST' , CAST(FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST AS STRING)
      , 'FL_3_SML_GMBL_CR_CNT' , CAST(FL_3_SML_GMBL_CR_CNT AS STRING)
      , 'FL_3_GMBL_KW_LIST' , cAST(FL_3_GMBL_KW_LIST AS STRING)
      , 'FL_5_FGN_CR_AMT' , CAST(FORMAT_NUMBER(FL_5_FGN_CR_AMT,2) AS STRING)
      , 'LEGAL_STRC' , CAST(LEGAL_STRC AS STRING)
      , 'FL_6_N_DAYS_HIT' , cAST(FL_6_N_DAYS_HIT AS STRING)
      , 'FL_6_T10_HIT_DAYS_LIST' , CAST(FL_6_T10_HIT_DAYS_LIST AS STRING)
      , 'FL_6_T10_HIT_CLEAN_CR_LIST' , cAST(FL_6_T10_HIT_CLEAN_CR_LIST  AS STRING)
      , 'FL_6_T10_HIT_CLEAN_DR_LIST' , CAST(FL_6_T10_HIT_CLEAN_DR_LIST AS STRING)
      , 'FL_6_T10_HIT_DR_CR_RATIO_LIST' , cAST(FL_6_T10_HIT_DR_CR_RATIO_LIST AS STRING)
      , 'FL_6_ANL_ADB' , CAST(FORMAT_NUMBER(FL_6_ANL_ADB,2) AS STRING)
      , 'PAIDUP_CAP' , cAST(FORMAT_NUMBER(PAIDUP_CAP,2)  AS STRING)
      , 'FL_7_YRLY_CLEAN_CR_AMT' , CAST(FORMAT_NUMBER(FL_7_YRLY_CLEAN_CR_AMT,2) AS STRING)
      , 'FL_7_YRLY_DR_AMT' , CAST(FORMAT_NUMBER(FL_7_YRLY_DR_AMT,2)  AS STRING)
      , 'ACCT_OPND_DT' , cAST(ACCT_OPND_DT  AS STRING)
      , 'FL_8_30D_CLEAN_CR_AMT' , CAST(FORMAT_NUMBER(FL_8_30D_CLEAN_CR_AMT,2) AS STRING)
      , 'FL_9_HIT_CASH_DEP_AMT_LIST' , CAST(FL_9_HIT_CASH_DEP_AMT_LIST  AS STRING)
      , 'FL_9_HIT_MONTHS_LIST' , CAST(FL_9_HIT_MONTHS_LIST  AS STRING)
      , 'FL_9_MO_CASH_DEP_THRSH' , CAST(FORMAT_NUMBER(FL_9_MO_CASH_DEP_THRSH,0)  AS STRING)
      , 'ORG_SIZE' , CAST(ORG_SIZE  AS STRING)
      , 'FL_10_N_DAYS_HIT' , CAST(FL_10_N_DAYS_HIT  AS STRING)
      , 'FL_10_T10_HIT_DAYS_LIST' , CAST(FL_10_T10_HIT_DAYS_LIST AS STRING)
      , 'FL_10_T10_HIT_CLEAN_CR_LIST' , CAST(FL_10_T10_HIT_CLEAN_CR_LIST AS STRING)
      , 'FL_10_T10_HIT_CLEAN_DR_LIST' , CAST(FL_10_T10_HIT_CLEAN_DR_LIST AS STRING)
      , 'FL_10_T10_HIT_DR_CR_RATIO_LIST' , cAST(FL_10_T10_HIT_DR_CR_RATIO_LIST AS STRING)
      , 'FL_10_CASH_WDRW_CNT' , CAST(FL_10_CASH_WDRW_CNT AS STRING)

      , 'CURR_BAL_AMT' , CAST(FORMAT_NUMBER(CURR_BAL_AMT,2) AS STRING)
      , 'FL_OOS_LN_BAL_CR_LMT_REDUC_PCT' , CAST(FORMAT_NUMBER(FL_OOS_LN_BAL_CR_LMT_REDUC_PCT,2) AS STRING)
      , 'FL_OOS_LN_CR_LMT' , cAST(FORMAT_NUMBER(FL_OOS_LN_CR_LMT,2)   AS STRING)


    )s AS param_name, param_value

  ) acct_risk_param_col
  ON acct_risk_param_col.gcif = acct_risk.gcif
  AND acct_risk_param_col.acct_num = acct_risk.acct_num
  AND TRIM(UPPER(wrtup_ref.param_nm)) = TRIM(UPPER(acct_risk_param_col.param_name))


  WHERE wrtup_ref.`scrp` IS NOT NULL
    AND TRIM(wrtup_ref.`scrp`) <> ''
    AND wrtup_ref.`cat` IN ('DM', 'BR', 'WL', 'OOS')

) generated_rule

GROUP BY
  gcif
  , ucif
  , wrkf_id
  , acct_num
  , rview_prd
  , prod_level4_desc
  , prod_level5_desc
  , prod_hldng_type
  , comment_tag
  , TRIGR_COL
  , tag_priority

;
```

### compute_ENT_MO_ACCT_ACTV_SUM

- **Files:** `recipes/compute_ENT_MO_ACCT_ACTV_SUM.hive`, `recipes/compute_ENT_MO_ACCT_ACTV_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_DV_TXN_DTL`, `ENT_ACCT_REV_REF`
- **Outputs:** `ENT_MO_ACCT_ACTV_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.hive`

```sql
-- SELECT
--   acct_ref.WRKF_ID
--   , acct_ref.GCIF
--   , acct_ref.UCIF
--   , acct_ref.ACCT_NUM
--   , acct_ref.RVIEW_MO
--   , COALESCE(DEP_AMT, 0) AS DEP_AMT
--   , COALESCE(DEP_CNT, 0) AS DEP_CNT
--   , COALESCE(WDRW_AMT, 0) AS WDRW_AMT
--   , COALESCE(WDRW_CNT, 0) AS WDRW_CNT
--   , CNTPTY
--   , TXN_DESC AS `DESC`
--   , COALESCE(TOT_CNT, 0) AS TOT_CNT
--   , COALESCE(TOT_AMT, 0) AS TOT_AMT
--   , TXN_CAT AS CAT
-- FROM
-- (
--   SELECT *
--   FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF
--   WHERE year = '${pipeline_run_year}'
--   AND month = '${pipeline_run_month}'
--   AND day = '${pipeline_run_day}'
-- ) acct_ref
-- LEFT JOIN
-- (
--   SELECT
--     CAL_DT
--     , WRKF_ID
--     , GCIF
--     , UCIF
--     , ACCT_NUM
--     , RVIEW_MO
--     , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) AS DEP_AMT
--     , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END ) AS DEP_CNT
--     , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) AS WDRW_AMT
--     , SUM(CASE WHEN dr_Cr_ind = 'D' THEN 1 ELSE 0 END) AS WDRW_CNT
--     , CNTPTY
--     , TXN_DESC
--     , SUM(AMT) AS TOT_AMT
--     , COUNT(*) AS TOT_CNT
--     , TXN_CAT
--   FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
--   WHERE year = '${pipeline_run_year}'
--   AND month = '${pipeline_run_month}'
--   AND day = '${pipeline_run_day}'
--   GROUP BY
--     CAL_DT
--     , WRKF_ID
--     , GCIF
--     , UCIF
--     , ACCT_NUM
--     , RVIEW_MO
--     , CNTPTY
--     , TXN_DESC
--     , TXN_CAT
-- ) txn
-- ON acct_ref.ACCT_NUM = txn.acct_num
-- AND acct_ref.RVIEW_MO = txn.RVIEW_MO
-- ;

-- cntpty debit
SELECT
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , cntpty
    , NULL AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'debit' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
AND dr_cr_ind = 'D'
GROUP BY
    wrkf_id
    , ucif
    , gcif
    , acct_num
    , cntpty
    -- , txn_cat
-- cntpty credit

UNION ALL
SELECT
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , cntpty
    , NULL AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'credit' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND dr_cr_ind = 'C'
GROUP BY
    cal_dt
    , wrkf_id
    , ucif
    , gcif
    , acct_num
    , cntpty
    -- txn_cat

-- TXN DESC DEBIT
UNION ALL
SELECT
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , NULL AS cntpty
    , txn_cat AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'withdrawal' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
AND dr_cr_ind = 'D'
GROUP BY
    cal_dt
    , wrkf_id
    , ucif
    , gcif
    , acct_num
    , txn_cat

-- TXN DESC CREDIT
UNION ALL
SELECT
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , NULL AS cntpty
    , txn_cat AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'deposit' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND dr_cr_ind = 'C'
GROUP BY
    cal_dt
    , wrkf_id
    , ucif
    , gcif
    , acct_num
    , txn_cat

-- TTL monthly txn sum
UNION ALL
SELECT
  acct_ref.WRKF_ID
  , acct_ref.GCIF
  , acct_ref.UCIF
  , acct_ref.ACCT_NUM
  , acct_ref.RVIEW_MO
  , COALESCE(DEP_AMT, 0) AS DEP_AMT
  , COALESCE(DEP_CNT, 0) AS DEP_CNT
  , COALESCE(WDRW_AMT, 0) AS WDRW_AMT
  , COALESCE(WDRW_CNT, 0) AS WDRW_CNT
  , CNTPTY
  , TXN_CAT AS `DESC`
  , COALESCE(TOT_CNT, 0) AS TOT_CNT
  , COALESCE(TOT_AMT, 0) AS TOT_AMT
  , 'acct_summ' AS CAT
FROM
(
  SELECT
       WRKF_ID
      , GCIF
      , UCIF
      , ACCT_NUM
      , RVIEW_MO
  FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) acct_ref
LEFT JOIN
(
  SELECT
    CAL_DT
    , WRKF_ID
    , GCIF
    , UCIF
    , ACCT_NUM
    , RVIEW_MO
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) AS DEP_AMT
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END ) AS DEP_CNT
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) AS WDRW_AMT
    , SUM(CASE WHEN dr_Cr_ind = 'D' THEN 1 ELSE 0 END) AS WDRW_CNT
    , CNTPTY
    , SUM(AMT) AS TOT_AMT
    , COUNT(*) AS TOT_CNT
    , TXN_CAT
  FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  GROUP BY
    CAL_DT
    , WRKF_ID
    , GCIF
    , UCIF
    , ACCT_NUM
    , RVIEW_MO
    , CNTPTY
    , TXN_CAT
) txn
ON acct_ref.ACCT_NUM = txn.acct_num
AND acct_ref.RVIEW_MO = txn.RVIEW_MO
;






;
```

### compute_ENT_MO_DOM_CNSTY

- **Files:** `recipes/compute_ENT_MO_DOM_CNSTY.hive`, `recipes/compute_ENT_MO_DOM_CNSTY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOM_TXN_SUM`, `ENT_ACCT_REV_REF`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_MO_DOM_CNSTY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOM_CNSTY.hive`

```sql
SELECT
  domestic_txn.cal_dt
  , domestic_txn.wrkf_id
  , domestic_txn.gcif
  , domestic_txn.ucif
  , domestic_txn.acct_num
  -- , domestic_txn.rview_prd
  -- , domestic_txn.txn_strt_dt
  -- , domestic_txn.txn_end_dt
  -- , domestic_txn.PRIOR_12m_strt_dt
  -- , domestic_txn.PRIOR_12m_end_dt
  -- , domestic_txn.acct_opnd_dt
  -- , domestic_txn.acct_age_days

  , domestic_txn.rview_mo
  , domestic_txn.mo_cr_amt
  , domestic_txn.mo_dr_amt
  , mo_threshold.mo_do_cr_amt_q1
  , mo_threshold.mo_dom_cr_amt_q3
  , mo_threshold.mo_dom_cr_amt_iqr
  , mo_threshold.mo_dom_dr_amt_q1
  , mo_threshold.mo_dom_dr_amt_q3
  , mo_threshold.mo_dom_dr_amt_iqr
  , mo_threshold.domestic_mo_cr_amt_threshold AS dom_mo_cr_amt_thrsh
  , mo_threshold.domestic_mo_dr_amt_threshold AS dom_mo_dr_amt_thrsh
  , `estr_raised_ind`
  , CASE
      WHEN domestic_txn.mo_cr_amt <= mo_threshold.domestic_mo_cr_amt_threshold
      AND rview_dt_list is not null
      AND estr_raised_ind = 0
        THEN 1
      ELSE 0
    END AS whitelist_dom_no_outlier_ind
  -- ROLL up at ACCT_RISK_PRFL IF MIN(COALESCE(whitelist_domestic_no_outlier_ind, 1)) = 1 THEN whitelist
  -- (if null, no domestic txn, CASA account automatically whitelisted)
FROM
(
  SELECT *
  FROM `dataiku_db`.`aar_entities_ent_mo_dom_txn_sum`
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `txn_prd_lbl` = 'CUR_12_MO'
) domestic_txn
LEFT JOIN
(
  SELECT
    cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num


    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25) AS mo_do_cr_amt_q1

    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) AS mo_dom_cr_amt_q3

    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25) AS mo_dom_cr_amt_iqr

    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25) AS mo_dom_dr_amt_q1

    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) AS mo_dom_dr_amt_q3

    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25) AS mo_dom_dr_amt_iqr

    , CASE
         WHEN PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25)))
      END AS domestic_mo_cr_amt_threshold

    , CASE
         WHEN PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25)))
      END AS domestic_mo_dr_amt_threshold

  FROM
  (
    SELECT
      ref.cal_dt
      , ref.wrkf_id
      , ref.gcif
      , ref.ucif
      , ref.acct_num
      , ref.rview_mo
      , COALESCE(domestic_txn.mo_cr_amt, 0) AS mo_cr_amt
      , COALESCE(domestic_txn.mo_dr_amt, 0) AS mo_dr_amt
    FROM
    (
      SELECT *
      fROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF a
       WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) ref
    LEFT JOIN
    (
      SELECT *
      FROM `dataiku_db`.`aar_entities_ent_mo_dom_txn_sum`
      WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
         AND `txn_prd_lbl` = 'CUR_12_MO'
    ) domestic_txn
    ON ref.acct_num = domestic_txn.acct_num
  ) mo_txn
  GROUP BY
     cal_dt
      , wrkf_id
      , gcif
      , ucif
      , acct_num
      , rview_mo
) mo_threshold
ON domestic_txn.acct_num = mo_threshold.acct_num

LEFT JOIN
(
    SELECT
        gcif
        , `last_rview_dt`
        , `rview_dt_list`
        , `estr_tagging_list`
        , `estr_raised_ind`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) estr
ON domestic_txn.gcif = estr.gcif
;
```

### compute_ENT_MO_DOM_TXN_SUM

- **Files:** `recipes/compute_ENT_MO_DOM_TXN_SUM.hive`, `recipes/compute_ENT_MO_DOM_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_DV_TXN_DTL`, `ENT_REMT_TXN_DTL`
- **Outputs:** `ENT_MO_DOM_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOM_TXN_SUM.hive`

```sql
SELECT
    cal_Dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_mo
    , txn_prd_lbl
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS mo_dr_amt
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS mo_cr_amt
FROM
(
    SELECT
        txn.cal_dt
        , txn.ucif
        , txn.gcif
        , txn.wrkf_id
        , txn.acct_num
        , txn.rview_mo
        , txn.txn_prd_lbl
        , txn.dr_cr_ind
        , txn.amt
        , CASE
             WHEN remt.acct_num IS NULL THEN 1
             ELSE 0
          END AS dom_txn_ind
    FROM
    (
        SELECT
            cal_dt
            , ucif
            , gcif
            , wrkf_id
            , acct_num
            , rview_mo
            , txn_prd_lbl
            , remt_join_key
            , dr_cr_ind
            , amt
        FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND REVERSAL_IND = 0
        AND MONETARY_TXN_IND = 1
    ) txn
    LEFT JOIN
    (
        SELECT DISTINCT
            acct_num
            , txn_ref
        FROM `dataiku_db`.`aar_entities_ent_remt_txn_dtl`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) remt
    ON txn.remt_join_key = remt.txn_ref
) txn
WHERE txn.dom_txn_ind = 1
GROUP BY
     cal_Dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_mo
    , txn_prd_lbl
;
```

### compute_ENT_MO_DOMESTIC_CA_TXN_SUM

- **Files:** `recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`, `recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_REMT_TXN_DTL`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_DV_TXN_DTL`
- **Outputs:** `ENT_MO_DOMESTIC_CA_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`

```sql
SELECT
    cal_Dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    --,  acct.acct_opnd_dt
    -- , acct.acct_age_days
    , rview_mo
    , txn_prd_lbl
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS mo_dr_amt
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS mo_cr_amt
FROM
(
    SELECT
        txn.cal_dt
        , txn.ucif
        , txn.gcif
        , txn.wrkf_id
        , txn.acct_num
        , txn.rview_mo
        , txn.txn_prd_lbl
        , txn.dr_cr_ind
        , txn.amt
        , CASE
             WHEN remt.acct_num IS NULL THEN 1
             ELSE 0
          END AS dom_txn_ind
    FROM
    (
        SELECT
            cal_dt
            , ucif
            , gcif
            , wrkf_id
            , acct_num
            , rview_mo
            , txn_prd_lbl
            , remt_join_key
            , dr_cr_ind
            , amt
        FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND REVERSAL_IND = 0
        AND MONETARY_TXN_IND = 1
    ) txn
    LEFT JOIN
    (
        SELECT DISTINCT
            acct_num
            , transaction_ref
        FROM `dataiku_db`.`aar_entities_ent_remt_txn_dtl`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) remt
    ON txn.remt_join_key = remt.transaction_ref
) txn
WHERE txn.dom_txn_ind = 1
GROUP BY
     cal_Dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_mo
    , txn_prd_lbl
;
```

### compute_ENT_MO_DOMESTIC_CASA_TXN_SUM

- **Files:** `recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`, `recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM`
- **Outputs:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`

```sql
SELECT
    CAST(acct_num AS STRING) AS acct_num
    , cal_dt
    , gcif
    , ucif
    , cust_id
    , wrkf_id
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , p12m_txn_strt_dt
    , p12m_txn_end_dt
    , acct_opnd_dt
    , rview_mo
    , period_label
    , tot_mo_dr_amt
    , tot_mo_cr_amt
    , 'Current Account' AS account_type
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_ca_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'

UNION ALL

SELECT
    acct_num
    , cal_dt
    , gcif
    , ucif
    , cust_id
    , wrkf_id
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , p12m_txn_strt_dt
    , p12m_txn_end_dt
    , acct_opnd_dt
    , rview_mo
    , period_label
    , tot_mo_dr_amt
    , tot_mo_cr_amt
    , 'Saving Account' AS account_type
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'
;
```

### compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL

- **Files:** `recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`, `recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Outputs:** `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`

```sql
SELECT
    acct_num
    , gcif
    , PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25) AS tot_domestic_cr_txn_amt_q1
    , PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) AS tot_domestic_cr_txn_amt_q3
    , PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25) AS tot_domestic_cr_txn_amt_iqr
    , PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25) AS tot_domestic_dr_txn_amt_q1
    , PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) AS tot_domestic_dr_txn_amt_q3
    , PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25) AS tot_domestic_dr_txn_amt_iqr
    , CASE
         WHEN PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25)))
      END AS domestic_cr_mo_txn_amt_threshold
    , CASE
         WHEN PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25)))
      END AS domestic_dr_mo_txn_amt_threshold
FROM
(
    SELECT
        b.acct_num
        , b.gcif
        , b.target_month AS rview_mo
        , COALESCE(a.tot_mo_cr_txn, 0) AS tot_domestic_cr_txn_amt
        , COALESCE(a.tot_mo_dr_txn, 0) AS tot_domestic_dr_txn_amt
    FROM
    (
        SELECT
            acct_num
            , gcif
            , CAST(TRUNC(add_months(CAST(txn_strt_dt AS date), m.month_offset), 'MM') AS date) AS target_month
        FROM
        (
            SELECT acct_num, gcif, txn_strt_dt
            FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_sum
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND period_label = 'c12m'
            GROUP BY acct_num, gcif, txn_strt_dt
        ) b1
        LATERAL VIEW explode(array(0,1,2,3,4,5,6,7,8,9,10,11)) m AS month_offset
    ) b
    LEFT JOIN
    (
        SELECT
            acct_num
            , rview_mo
            , SUM(tot_mo_cr_amt) AS tot_mo_cr_txn
            , SUM(tot_mo_dr_amt) AS tot_mo_dr_txn
        FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_sum
        WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND period_label = 'c12m'
        GROUP BY acct_num, rview_mo
    ) a
    ON CAST(a.acct_num AS bigint) = CAST(b.acct_num AS bigint)
   AND CAST(a.rview_mo AS date) = b.target_month
) base
GROUP BY
    acct_num
    , gcif
```

### compute_ENT_MO_DOMESTIC_CNSTY

- **Files:** `recipes/compute_ENT_MO_DOMESTIC_CNSTY.hive`, `recipes/compute_ENT_MO_DOMESTIC_CNSTY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_ACCT_REV_REF`, `historical_estr_custlvl`
- **Outputs:** `ENT_MO_DOMESTIC_CNSTY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.hive`

```sql
SELECT
  domestic_txn.cal_dt
  , domestic_txn.wrkf_id
  , domestic_txn.gcif
  , domestic_txn.ucif
  , domestic_txn.acct_num
  , domestic_txn.rview_prd
  , domestic_txn.txn_strt_dt
  , domestic_txn.txn_end_dt
  , domestic_txn.PRIOR_12m_strt_dt
  , domestic_txn.PRIOR_12m_end_dt
  , domestic_txn.acct_opnd_dt
  , domestic_txn.acct_age_days

  , domestic_txn.rview_mo
  , domestic_txn.mo_cr_amt
  , domestic_txn.mo_dr_amt
  , mo_threshold.mo_domestic_cr_amt_q1
  , mo_threshold.mo_domestic_cr_amt_q3
  , mo_threshold.mo_domestic_cr_amt_iqr
  , mo_threshold.mo_domestic_dr_amt_q1
  , mo_threshold.mo_domestic_dr_amt_q3
  , mo_threshold.mo_domestic_dr_amt_iqr
  , mo_threshold.domestic_mo_cr_amt_threshold
  , mo_threshold.domestic_mo_dr_amt_threshold
  , `review_dates_list`
  , `estr_tagging_list`
  , `estr_raised_ind`
  , CASE
      WHEN domestic_txn.mo_cr_amt <= mo_threshold.domestic_mo_cr_amt_threshold
      AND review_dates_list is not null
      AND estr_raised_ind = 0
        THEN 1
      ELSE 0
    END AS whitelist_domestic_no_outlier_ind
  -- ROLL up at ACCT_RISK_PRFL IF MIN(COALESCE(whitelist_domestic_no_outlier_ind, 1)) = 1 THEN whitelist
  -- (if null, no domestic txn, CASA account automatically whitelisted)
FROM
(
  SELECT *
  FROM dataiku_db.AAR_ENTITIES_ENT_MO_DOMESTIC_TXN_SUM
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND period_label = 'c12m'
) domestic_txn
LEFT JOIN
(
  SELECT
    cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , PRIOR_12m_strt_dt
    , PRIOR_12m_end_dt
    , acct_opnd_dt
    , acct_age_days

    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25) AS mo_domestic_cr_amt_q1

    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) AS mo_domestic_cr_amt_q3

    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25) AS mo_domestic_cr_amt_iqr

    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25) AS mo_domestic_dr_amt_q1

    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) AS mo_domestic_dr_amt_q3

    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25) AS mo_domestic_dr_amt_iqr

    , CASE
         WHEN PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25)))
      END AS domestic_mo_cr_amt_threshold

    , CASE
         WHEN PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25)))
      END AS domestic_mo_dr_amt_threshold

  FROM
  (
    SELECT
      ref.cal_dt
      , ref.wrkf_id
      , ref.gcif
      , ref.ucif
      , ref.acct_num
      , ref.rview_prd
      , domestic_txn.txn_strt_dt
      , domestic_txn.txn_end_dt
      , domestic_txn.PRIOR_12m_strt_dt
      , domestic_txn.PRIOR_12m_end_dt
      , domestic_txn.acct_opnd_dt
      , domestic_txn.acct_age_days
      , COALESCE(domestic_txn.mo_cr_amt, 0) AS mo_cr_amt
      , COALESCE(domestic_txn.mo_dr_amt, 0) AS mo_dr_amt
    FROM
    (
      SELECT *
      fROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF a
       WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) ref
    LEFT JOIN
    (
      SELECT *
      FROM dataiku_db.AAR_ENTITIES_ENT_MO_DOMESTIC_TXN_SUM
      WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) domestic_txn
    ON ref.acct_num = domestic_txn.acct_num
  ) mo_txn
  GROUP BY
    cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , PRIOR_12m_strt_dt
    , PRIOR_12m_end_dt
    , acct_opnd_dt
    , acct_age_days
) mo_threshold
ON domestic_txn.acct_num = mo_threshold.acct_num

LEFT JOIN
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) estr
ON domestic_txn.gcif = estr.gcif

;
```

### compute_ENT_MO_DOMESTIC_SA_TXN_SUM

- **Files:** `recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`, `recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_REMT_TXN_DTL`, `si106006_svg_safjrn`, `CUST_ACCT_REL_DLY_SNAP`
- **Outputs:** `ENT_MO_DOMESTIC_SA_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`

```sql
SELECT
    b.cal_dt
    , b.wrkf_id
    , b.gcif
    , b.ucif
    , b.acct_num
    , b.rview_prd
    , b.txn_strt_dt
    , b.txn_end_dt
    , b.prior_12m_strt_dt
    , b.prior_12m_end_dt
    , b.acct_opnd_dt
    , b.acct_age_days
    , 'SAVING' as CHNL
    , a.rview_mo
    , CASE
        WHEN a.txn_date BETWEEN b.prior_12m_strt_dt AND b.prior_12m_end_dt THEN 'p12m'
        WHEN a.txn_date BETWEEN b.txn_strt_dt        AND b.txn_end_dt       THEN 'c12m'
        ELSE NULL
      END AS period_label
    , SUM(CASE WHEN a.transaction_type = 'D' THEN a.jtamt ELSE 0 END) AS mo_dr_amt
    , SUM(CASE WHEN a.transaction_type = 'C' THEN a.jtamt ELSE 0 END) AS mo_cr_amt
FROM
(
    SELECT
          a1.acct_number
        , a1.transaction_type
        , a1.jdesc
        , a1.jtamt
        , a1.txn_date
        , a1.rview_mo
        , CASE
             WHEN a2.acct_num IS NULL THEN 1
             ELSE 0
          END AS domestic_txn_ind
    FROM
    (
        -- Journal transactions
        SELECT
              jacct AS acct_number
            , jcid AS transaction_type
            , jtamt
            , jdesc
            , DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') AS txn_date
            , from_unixtime(unix_timestamp(jdate, 'ddMMyy'), 'yyyy-MM') AS rview_mo
        FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
        WHERE
        (
            -- 1. Full years in between (e.g. all of 2025)
            (
                year > '${p12m_fcc_txn_start_year}'
                AND year < '${fcc_txn_end_year}'
            )
            OR
            -- 2. Start and end in the same year
            -- SM: Same comment, can remove this clause, no scenario where '${p12m_fcc_txn_start_year}' = '${fcc_txn_end_year}'
            -- (
            --     '${p12m_fcc_txn_start_year}' = '${fcc_txn_end_year}'
            --     AND year = '${p12m_fcc_txn_start_year}'
            --     AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0')
            --     AND month <= LPAD('${fcc_txn_end_month}', 2, '0')
            -- )
            -- OR
            -- 3. Start year from start month + end year up to end month
            (
                '${p12m_fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${p12m_fcc_txn_start_year}' AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
                )
            )
        )
          AND jcid <> 'I'
          AND TRIM(jacct) IN
          (
              SELECT DISTINCT TRIM(acct_num)
              FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
              WHERE year  = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day   = '${pipeline_run_day}'
                AND prod_hldng_type = 'CASA'
                -- AND months_between(txn_end_dt, acct_opnd_dt) >= 24
          )
    ) a1
    LEFT JOIN
    (
        -- Accounts with any remittance
        SELECT DISTINCT
              acct_num
            , transaction_ref
        FROM `dataiku_db`.`aar_entities_ent_remt_txn_dtl`
    ) a2
    ON a1.jdesc = a2.transaction_ref
) a

LEFT JOIN
(
    -- Accounts under review
    SELECT
         acct_num
        , cal_dt
        , gcif
        , ucif
        , wrkf_id
        , cust_id
        , rview_prd
        , txn_strt_dt
        , txn_end_dt
        , prior_12m_strt_dt
        , prior_12m_end_dt
        , acct_opnd_dt
        , acct_age_days
    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
    WHERE year  = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day   = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      -- AND months_between(txn_end_dt, acct_opnd_dt) >= 24
) b
ON a.acct_number = b.acct_num
WHERE a.domestic_txn_ind = 1
GROUP BY
     b.cal_dt
    , b.wrkf_id
    , b.gcif
    , b.ucif
    , b.acct_num
    , b.rview_prd
    , b.txn_strt_dt
    , b.txn_end_dt
    , b.prior_12m_strt_dt
    , b.prior_12m_end_dt
    , b.acct_opnd_dt
    , b.acct_age_days
    , a.rview_mo
    , CASE
        WHEN a.txn_date BETWEEN b.prior_12m_strt_dt AND b.prior_12m_end_dt THEN 'p12m'
        WHEN a.txn_date BETWEEN b.txn_strt_dt        AND b.txn_end_dt       THEN 'c12m'
        ELSE NULL
      END
    , a.domestic_txn_ind
;
```

### compute_ENT_MO_DOMESTIC_TXN_SUM

- **Files:** `recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.hive`, `recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM`
- **Outputs:** `ENT_MO_DOMESTIC_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.hive`

```sql
SELECT
    cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , prior_12m_strt_dt
    , prior_12m_end_dt
    , acct_opnd_dt
    , acct_age_days
    , CHNL
    , rview_mo
    , period_label
    , mo_dr_amt
    , mo_cr_amt
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_ca_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'

UNION ALL

SELECT
     cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , prior_12m_strt_dt
    , prior_12m_end_dt
    , acct_opnd_dt
    , acct_age_days
    , CHNL
    , rview_mo
    , period_label
    , mo_dr_amt
    , mo_cr_amt
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_sa_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'
;
```

### compute_ENT_MO_REV_ACCT_MTRC

- **Files:** `recipes/compute_ENT_MO_REV_ACCT_MTRC.hive`, `recipes/compute_ENT_MO_REV_ACCT_MTRC.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_ACCT_REV_REF`, `ENT_DV_TXN_DTL`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_MO_REV_ACCT_MTRC`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.hive`

```sql
SELECT
  acct.cal_dt
  , acct.gcif
  , acct.ucif
  , acct.WRKF_ID

  , acct.ACCT_NUM
  , acct.rview_mo
  , cust.IDSTRY_TYPE
  , cust.LEGAL_STRC
  , cust.ORG_SIZE
  , COALESCE(txn.BANK_INIT_AMT , 0) AS MO_BANK_INIT_AMT
  , COALESCE(txn.NON_BANK_INIT_AMT , 0) AS MO_NON_BANK_INIT_AMT
  , COALESCE(txn.TOT_MO_CR_AMT, 0) AS TOT_MO_CR_AMT
  , COALESCE(txn.TOT_MO_DR_AMT , 0) AS TOT_MO_DR_AMT
  , COALESCE(txn.TOT_AMT, 0) AS TOT_AMT
  , COALESCE(txn.TOT_MO_CR_CNT, 0) AS TOT_MO_CR_CNT
  , COALESCE(txn.TOT_MO_DR_CNT, 0) AS TOT_MO_DR_CNT
  , COALESCE(txn.TOT_TXN_CNT, 0) AS TOT_TXN_CNT
  , COALESCE(txn.MO_EXCESSIVE_DEP_CLEAN_CR_AMT, 0) AS FL_1_MO_CLEAN_CR_AMT
      , COALESCE(txn.MO_FRGN_CR_AMT, 0) AS FL_5_MO_FRGN_CR_AMT
  , COALESCE(txn.MO_PASSTHROUGH_CR_AMT, 0) AS FL_6_MO_PASSTHROUGH_CR_AMT
  , COALESCE(txn.MO_PASSTHROUGH_DR_AMT, 0) AS FL_6_MO_PASSTHROUGH_DR_AMT
  , COALESCE(txn.MO_SINGLE_CP_CR_AMT , 0) AS FL_7_MO_SNGL_CP_CR_AMT
  , CASE
      WHEN IDSTRY_TYPE = 'Services & Other Sectors N.E.C'
      AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR')
      AND ORG_SIZE in ('MC', 'MI')
        THEN 240000
      WHEN IDSTRY_TYPE ='Manufacturing.'
      AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR')
      AND ORG_SIZE in ('MC', 'MI')
        THEN 1230000
      ELSE NULL -- NOT APPLICABLE
    END AS FL_9_MO_CASH_DEP_THRSH
   , COALESCE(MO_CASH_DEP_AMT, 0) AS MO_CASH_DEP_AMT
   , COALESCE(MO_CASH_WDRW_CNT, 0) AS MO_CASH_WDRW_CNT
FROM
(
  SELECT
    call_dt
    , gcif
    , ucif
    , WRKF_ID
    , rview_mo

  FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) acct
LEFT JOIN
(

  SELECT
    ucif
    , `IDSTRY_TYPE`
    , `LEGAL_STRC`
    , `ORG_SIZE`
  FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) cust
ON acct.ucif = cust.ucif
LEFT JOIN
(
  SELECT
    ucif
    , acct_num
    , rview_mo
    , SUM(CASE WHEN bank_init_man_ind=1 THEN AMT ELSE 0 END) as BANK_INIT_AMT
    , SUM(CASE WHEN bank_init_man_ind = 0 THEN AMT ELSE 0 END) AS NON_BANK_INIT_AMT
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) as TOT_MO_CR_AMT
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS TOT_MO_DR_AMT
    , SUM(AMT) AS TOT_AMT
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) as TOT_MO_CR_CNT
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) as TOT_MO_DR_CNT
    , COUNT(*) AS TOT_TXN_CNT
    , SUM
      (
        CASE
          WHEN DR_CR_IND = 'C'
          AND `abnml_cr_txn_cat_incl_ind` = 1
          AND `inv_desc_ind` = 0
          AND STATUTORY_PAY_IND = 0
          AND QR_CASH_IND = 0
          AND AMANAH_SAHAM_IND = 0
            THEN AMT
          ELSE 0
        END
      ) AS MO_EXCESSIVE_DEP_CLEAN_CR_AMT
    , SUM
      (
        CASE
          WHEN DR_CR_IND = 'C'
          AND FRGN_TXN_IND = 1
            THEN AMT
          ELSE 0
        END
      ) AS MO_FRGN_CR_AMT
    , SUM
      (
        CASE
          WHEN DR_CR_IND = 'C'
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1
          AND `intrnl_tfr_desc_ind` = 0
            THEN AMT
          ELSE 0
        END
      ) AS MO_PASSTHROUGH_CR_AMT
    , SUM
      (
        CASE
          WHEN DR_CR_IND = 'D'
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1
          AND `intrnl_tfr_desc_ind` = 0
            THEN AMT
          ELSE 0
        END
      ) AS MO_PASSTHROUGH_DR_AMT
    , SUM
      (
        CASE
          WHEN DR_CR_IND = 'C'
          AND `inv_desc_ind`= 0
          AND STATUTORY_PAY_IND= 0
          AND QR_CASH_IND = 0
          AND AMANAH_SAHAM_IND = 0
            THEN AMT
          ELSE 0
        END
      ) AS MO_SINGLE_CP_CR_AMT
    , SUM(CASE WHEN CASH_DEP_IND = 1 THEN AMT ELSE 0 END) AS MO_CASH_DEP_AMT
    , SUM(CASE WHEN CASH_WDRW_IND = 1 THEN 1 ELSE 0 END) AS MO_CASH_WDRW_CNT
  fROM Dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND monetary_txn_ind = 1
  AND reversal_ind = 0
  -- AND TXN_PRD_LBL = 'CUR_12_MO'
  GROUP BY
    ucif
    , acct_num
    , rview_mo
  -- ORDER BY acct_num, rview_mo
) txn
ON acct.acct_num = txn.acct_num
AND acct.rview_mo = txn.rview_mo
;
```

### compute_ENT_MO_SUSPC_CARD_ASES

- **Files:** `recipes/compute_ENT_MO_SUSPC_CARD_ASES.hive`, `recipes/compute_ENT_MO_SUSPC_CARD_ASES.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_ACCT_REL_DLY_SNAP`, `si640012_d_cpdstmt`, `si640006_d_cpdcrd`
- **Outputs:** `ENT_MO_SUSPC_CC_ASES`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.hive`

```sql
SELECT
 cust_acct.cal_dt
  , cust_acct.gcif
  , cust_acct.ucif
  , cust_acct.wrkf_id
  , cust_acct.acct_num
  , cards.txn_month as rview_mo
  , cards.amt
  , cards.cr_lmt AS CR_LMT_AMT
  , CASE
      WHEN i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099')
        THEN 1
      ELSE 0
    END AS cc_ind
  , CASE
      WHEN  i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604')
        THEN 1
      ELSE 0
    END AS charge_ind

  , CASE
      WHEN cards.cr_lmt >= 50000 AND cards.amt >=50000 AND i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099')
        THEN 1
      ELSE 0
    END AS FL_OOS_SUSPC_CC_MO_IND
  , CASE
      WHEN amt >=50000 AND i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604')
        THEN 1
      ELSE 0
    END AS FL_OOS_SUSPC_CHARGE_MO_IND


FROM
(
  SELECT
      cal_dt,
      wrkf_id,
      gcif,
      ucif,
      acct_num,
    acct_sub_type
  FROM dataiku_db.aar_entities_CUST_ACCT_REL_DLY_SNAP
  WHERE year='${pipeline_run_year}'
    AND month='${pipeline_run_month}'
    AND day='${pipeline_run_day}'
) cust_acct
INNER JOIN
(
    SELECT
      col_cardno
      , txn_month
      , amt
      , I_GCIF
      , I_CARDHOLDER
      , i_type
      , cr_lmt
      -- , 1 as is_credit_card
    FROM
    (
        SELECT
            COL_CARDNO
            , date_format(COL_TRAN_JDATE, 'yyyyMM') AS txn_month
            , SUM(COL_TRN_AMOUNT/100) as amt
        fROM `my_eprd_tb_si`.`si640012_d_cpdstmt`
        WHERE concat_ws('-', year, month, day) BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}'
        AND (COL_TRAN_JDATE BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}')
        AND COL_TRN_CODE IN ('19','20','21','22','23','30','35','40','65','67')
        GROUP BY
            COL_CARDNO
            , date_format(COL_TRAN_JDATE, 'yyyyMM')
    ) a
    INNER JOIN
    (
        SELECT
            I_GCIF
            , I_CARDHOLDER
            , i_type
            , I_CRLIMIT as cr_lmt
        FROM `my_eprd_tb_si`.`si640006_d_cpdcrd`
        WHERE concat_ws('-', year, month, day) = '${fcc_txn_end_date}'
        AND i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099')
    ) b
    ON a.COL_CARDNO = CAST(b.I_CARDHOLDER AS BIGINT)

    UNION ALL

    SELECT
     col_cardno
      , txn_month
      , amt
      , I_GCIF
      , I_CARDHOLDER
      , i_type
      , cr_lmt
      -- , 1 as is_charge_card

    FROM
    (
      SELECT
        COL_CARDNO
        , date_format(COL_TRAN_JDATE, 'yyyyMM') AS txn_month
        , SUM(COL_TRN_AMOUNT/100) as amt
      FROM `my_eprd_tb_si`.`si640012_d_cpdstmt`
      WHERE concat_ws('-', year, month, day) BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}'
        AND (COL_TRAN_JDATE BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}')
        AND COL_TRN_CODE IN ('19','20','21','22','23','67')
      GROUP BY
        COL_CARDNO
        , date_format(COL_TRAN_JDATE, 'yyyyMM')
    ) a
    INNER JOIN
    (
      SELECT
          I_GCIF
          , I_CARDHOLDER
          , i_type
          , I_CRLIMIT as cr_lmt
      FROM `my_eprd_tb_si`.`si640006_d_cpdcrd`
      WHERE concat_ws('-', year, month, day) = '${fcc_txn_end_date}'
      AND i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604')
    ) b
    ON a.COL_CARDNO = CAST(b.I_CARDHOLDER AS BIGINT)

) cards
ON cust_acct.acct_num = cards.I_CARDHOLDER

;
```

### compute_ENT_MO_SUSPC_LN_HP_ASES

- **Files:** `recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.hive`, `recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `CUST_ACCT_REL_DLY_SNAP`, `mo_acct_bal_hive`, `mo_acct_lmt_hive`, `cdd_mo_acct_bal`
- **Outputs:** `ENT_MO_SUSPC_LN_HP_ASES`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.hive`

```sql
SELECT
    *
    , CASE
        WHEN acct_age_days between 0 and 730 AND COALESCE(BAL_CR_LMT_REDUC_PCT,0) >50
          THEN 1
        ELSE 0
      END AS FL_OOS_SUSPC_LN_HP
FROM
(
    SELECT
       cal_dt
        , gcif
        , ucif
        , wrkf_id
        -- , cust_id
        -- , rview_prd
        , acct_num
        -- , acct_sub_type
        , acct_age_days
        , CR_LMT_AMT
        , CURR_BAL_AMT
        , cr_lmt_amt - curr_bal_amt as VAR_AMT
        , CASE
            WHEN COALESCE(cr_lmt_amt, 0) > 0
            AND COALESCE(cr_lmt_amt, 0) > 0
              THEN ((cr_lmt_amt - curr_bal_amt) / cr_lmt_amt)* 100
            ELSE NULL
          END AS BAL_CR_LMT_REDUC_PCT
    FROM
    (
        SELECT
            cal_dt
            , gcif
            , ucif
            , wrkf_id
            , acct_num
            , ACCT_AGE_DAYS
            , acct_id
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        AND TRIM(PROD_LEVEL5_DESC) in ('Floor Stocking', 'Hire Purchase', 'Mortgage')
    ) a
    LEFT JOIN
    (
        SELECT
            acct_id
            , me_dt as bal_cal_dt
            , bal_outst_globl_amt as CURR_BAL_AMT
            -- , record_deleted_flag
        -- SM: UAT WORKAROUND
        --  FROM `dataiku_db`.`aar_entities_mo_acct_bal_hive`
        FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
        WHERE year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
        AND month =  SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
        AND day = SUBSTR('${cdd_mo_bal_latest_partition}', 9, 2)

    ) b
    ON a.acct_id = b.acct_id

    LEFT JOIN
    (
        SELECT
            acct_id
            , cal_dt as credit_lmt_cal_dt
            , CR_LMT_UTILISED_GLOBL_AMT as CR_LMT_AMT
        -- SM: UAT WORKAROUND
        -- FROM `dataiku_db`.`aar_entities_mo_acct_lmt_hive`
        FROM `my_eprd_td_hdp_transit`.`mo_acct_lmt`
        -- WHERE year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
        -- AND month =  SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
        -- AND day = SUBSTR('${cdd_mo_bal_latest_partition}', 9, 2)

    ) c
    ON a.acct_id = c.acct_id
) sub_table
 ;
```

### compute_ENT_REMT_CTRY_CNSTY

- **Files:** `recipes/compute_ENT_REMT_CTRY_CNSTY.hive`, `recipes/compute_ENT_REMT_CTRY_CNSTY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_REMT_TXN_DTL`, `historical_estr_custlvl`
- **Outputs:** `ENT_REMT_CTRY_CNSTY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.hive`

```sql
-- =====================================================================
-- NON-DOMESTIC CONSISTENCY RULE 1
-- 1 = No new country in current 12 months
-- 0 = New country detected
-- =====================================================================

SELECT
    a.CAL_DT
    , wrkf_id
    , a.GCIF
    , a.UCIF
    , a.ACCT_NUM
    , a.prior_12_mo_cr_ctry
    , a.cur_12_mo_cr_ctry
    , a.prior_12_mo_dr_ctry
    , a.cur_12_mo_dr_ctry
    , COALESCE(cr.credit_country_consistent_ind, 1) AS cr_ctry_cnsty_ind
    , COALESCE(dr.debit_country_consistent_ind, 1) AS dr_ctry_cnsty_ind
    , `estr_raised_ind`
    , UNID_CTRY_IND
    , CASE
        WHEN COALESCE(cr.credit_country_consistent_ind, 1) = 1
        AND COALESCE(dr.debit_country_consistent_ind, 1) = 1
        AND `rview_dt_list` is not null
        AND estr_raised_ind = 0
        AND UNID_CTRY_IND = 0
            THEN 1
        ELSE 0
      END AS WHITELIST_FRGN_CTRY_CNSTY_IND
-- ROLL UP AT ACCT_RISK_PRFL 1 only if acct_age_days > than 730 days , COALESCE 730 days CASA account with 1 as no foreign txn
-- Cannot identify inward country... handle scenario

FROM
(
    -- Create prior/current country lists for Credit and Debit
    SELECT
        CAL_DT
        , wrkf_id
        , GCIF
        , UCIF
        , ACCT_NUM
        , MAX(CASE WHEN TXN_PRD_LBL = 'PRIOR_12_MO' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12_mo_cr_ctry
        , MAX(CASE WHEN TXN_PRD_LBL = 'CUR_12_MO' AND dr_cr_ind = 'C' THEN country_array END) AS cur_12_mo_cr_ctry
        , MAX(CASE WHEN TXN_PRD_LBL = 'PRIOR_12_MO' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12_mo_dr_ctry
        , MAX(CASE WHEN TXN_PRD_LBL = 'CUR_12_MO' AND dr_cr_ind = 'D' THEN country_array END) AS cur_12_mo_dr_ctry
    FROM
    (
        SELECT
            CAL_DT
            , wrkf_id
            , GCIF
            , UCIF
            , ACCT_NUM
            , dr_cr_ind
            , TXN_PRD_LBL
            , COLLECT_SET(ctry_cd) AS country_array
        FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
             CAL_DT
            , wrkf_id
            , GCIF
            , UCIF
            , ACCT_NUM
            , dr_cr_ind
            , TXN_PRD_LBL -- change to txn_prd_lbl
    ) x
    GROUP BY
        CAL_DT
        , wrkf_id
        , GCIF
        , UCIF
        , ACCT_NUM
) a


-- Credit / Inward: check current countries exist in prior countries
LEFT JOIN
(
    SELECT
        acct_num
        , CASE
            WHEN SUM(CASE WHEN array_contains(prior_12m_cr_ctry, current_country) THEN 1 ELSE 0 END)
                 = SIZE(current_12m_cr_ctry)
            THEN 1
            ELSE 0
          END AS credit_country_consistent_ind
    FROM
    (
        SELECT
            acct_num
            , MAX(CASE WHEN TXN_PRD_LBL = 'p12m' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12m_cr_ctry
            , MAX(CASE WHEN TXN_PRD_LBL = 'c12m' AND dr_cr_ind = 'C' THEN country_array END) AS current_12m_cr_ctry
        FROM
        (
            SELECT
                acct_num
                , dr_cr_ind
                , TXN_PRD_LBL
                , COLLECT_SET(ctry_cd) AS country_array
            FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            GROUP BY acct_num, dr_cr_ind, TXN_PRD_LBL
        ) x
        GROUP BY acct_num
    ) b

    LATERAL VIEW EXPLODE(COALESCE(current_12m_cr_ctry, ARRAY())) e AS current_country

    GROUP BY acct_num, prior_12m_cr_ctry, current_12m_cr_ctry
) cr
    ON a.acct_num = cr.acct_num


-- Debit / Outward: check current countries exist in prior countries
LEFT JOIN
(
    SELECT
        acct_num
        , CASE
            WHEN SUM(CASE WHEN array_contains(prior_12m_dr_ctry, current_country) THEN 1 ELSE 0 END)
                 = SIZE(current_12m_dr_ctry)
            THEN 1
            ELSE 0
          END AS debit_country_consistent_ind
    FROM
    (
        SELECT
            acct_num
            , MAX(CASE WHEN TXN_PRD_LBL = 'p12m' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12m_dr_ctry
            , MAX(CASE WHEN TXN_PRD_LBL = 'c12m' AND dr_cr_ind = 'D' THEN country_array END) AS current_12m_dr_ctry
        FROM
        (
            SELECT
                acct_num
                , dr_cr_ind
                , TXN_PRD_LBL
                , COLLECT_SET(ctry_cd) AS country_array
            FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            GROUP BY acct_num, dr_cr_ind, TXN_PRD_LBL
        ) x
        GROUP BY acct_num
    ) c

    LATERAL VIEW EXPLODE(COALESCE(current_12m_dr_ctry, ARRAY())) e AS current_country

    GROUP BY acct_num, prior_12m_dr_ctry, current_12m_dr_ctry
) dr
    ON a.acct_num = dr.acct_num

LEFT JOIN
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) estr
ON a.gcif = estr.gcif

LEFT JOIN
(
    SELECT
        acct_num

        , CASE
            WHEN ARRAY_CONTAINS(COLLECT_SET(ctry_cd) , 'no_match')
              THEN 1
            ELSE 0
         END AS UNID_CTRY_IND
    FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    GROUP BY acct_num
) no_cntry_cd
ON a.acct_num = no_cntry_cd.acct_num

;
```

### compute_ENT_REMT_CTRY_DIST_CNSTY

- **Files:** `recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.hive`, `recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_REMT_TXN_DTL`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_REMT_CTRY_DIST_CNSTY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.hive`

```sql
SELECT
    cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , dr_cr_ind
    , ctry_cd
    , PRIOR_12_MO_CTRY_AMT
    , PRIOR_12_MO_TTL_TXN_AMT
    , PRIOR_12_MO_CTRY_DIST
    , CUR_12_MO_CTRY_AMT
    , CUR_12_MO_TTL_TXN_AMT
    , CUR_12_MO_CTRY_DIST
    , `estr_raised_ind`
    , UNID_CTRY_IND
    , CTRY_DIST_DIFF_PCT

    , CASE
        WHEN ABS(CTRY_DIST_DIFF_PCT) < 25
        AND `rview_dt_list` is not null
        AND estr_raised_ind = 0
        AND UNID_CTRY_IND = 0
            THEN 1
        ELSE 0
    END AS WHITELIST_FRGN_CTRY_DIST_CNSTY_IND
FROM
(
    SELECT
        cntry.cal_dt
        , cntry.wrkf_id
        , cntry.gcif
        , cntry.ucif
        , cntry.acct_num
        , cntry.dr_cr_ind
        , cntry.ctry_cd
        , cntry.PRIOR_12_MO_CTRY_AMT
        , cntry.PRIOR_12_MO_TTL_TXN_AMT
        , cntry.PRIOR_12_MO_CTRY_DIST
        , cntry.CUR_12_MO_CTRY_AMT
        , cntry.CUR_12_MO_TTL_TXN_AMT
        , cntry.CUR_12_MO_CTRY_DIST

        , ROUND(((CUR_12_MO_CTRY_DIST - PRIOR_12_MO_CTRY_DIST) / (PRIOR_12_MO_CTRY_DIST + 1)) * 100, 2) AS CTRY_DIST_DIFF_PCT
        , `rview_dt_list`
        , estr_raised_ind
        , UNID_CTRY_IND
    FROM
    (
        -- Separate prior and current country distributions
        SELECT
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num
            -- , rview_prd
            -- , TXN_STRT_DT
            -- , TXN_END_DT
            -- , PRIOR_12M_STRT_DT
            -- , PRIOR_12M_END_DT
            -- , ACCT_OPND_DT
            -- , acct_age_days
            , dr_cr_ind
            , ctry_cd
            , SUM(CASE WHEN txn_prd_lbl = 'PRIOR_12_MO' THEN ttl_txn_amt ELSE 0 END) AS prior_12_mo_ctry_amt
            , MAX(CASE WHEN txn_prd_lbl = 'PRIOR_12_MOvc' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS prior_12_mo_ttl_txn_amt
            , MAX(CASE WHEN txn_prd_lbl = 'PRIOR_12_MO' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS prior_12_mo_ctry_dist
            , SUM(CASE WHEN txn_prd_lbl = 'CUR_12_MO' THEN ttl_txn_amt ELSE 0 END) AS cur_12_mo_ctry_amt
            , MAX(CASE WHEN txn_prd_lbl = 'CUR_12_MO' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS cur_12_mo_ttl_txn_amt
            , MAX(CASE WHEN txn_prd_lbl = 'CUR_12_MO' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS cur_12_mo_ctry_dist

        FROM
        (
            -- Calculate each country's distribution within its period
            SELECT
                cal_dt
                , wrkf_id
                , gcif
                , ucif
                , acct_num
                , dr_cr_ind
                , ctry_cd
                , txn_prd_lbl
                , ttl_txn_amt
                , SUM(ttl_txn_amt) OVER(PARTITION BY acct_num, txn_prd_lbl, dr_cr_ind) AS ttl_txn_amt_acct_ctry_period_level
                , ROUND(ttl_txn_amt / SUM(ttl_txn_amt) OVER(PARTITION BY acct_num, txn_prd_lbl, dr_cr_ind), 2) * 100 AS ctry_txn_amt_dist_perc
            FROM
            (
                -- Total Credit and Debit amount by account, country and period
                SELECT
                    cal_dt
                    , wrkf_id
                    , gcif
                    , ucif
                    , acct_num


                    , dr_cr_ind
                    , ctry_cd
                    , txn_prd_lbl
                    , ROUND(SUM(amt), 2) AS ttl_txn_amt
                FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                  AND dr_cr_ind IN ('C', 'D')
                GROUP BY
                  cal_dt
                    , wrkf_id
                    , gcif
                    , ucif
                    , acct_num
                    , dr_cr_ind
                    , ctry_cd
                    , txn_prd_lbl
            ) remt
        ) remt_agg
        GROUP BY
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num
            , dr_cr_ind
            , ctry_cd
    ) cntry
    LEFT JOIN
    (
        SELECT
            ucif
            , `rview_dt_list`
            , `estr_raised_ind`
        FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) estr
    ON cntry.ucif = estr.ucif
    LEFT JOIN
    (
      SELECT
          acct_num

          , CASE
            WHEN ARRAY_CONTAINS(COLLECT_SET(ctry_cd) , 'no_match')
              THEN 1
          ELSE 0
        END AS UNID_CTRY_IND
      FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
      WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
      GROUP BY acct_num
    ) no_cntry_cd
    ON cntry.acct_num = no_cntry_cd.acct_num
) b

;
```

### compute_ENT_REMT_TXN_DTL

- **Files:** `recipes/compute_ENT_REMT_TXN_DTL.hive`, `recipes/compute_ENT_REMT_TXN_DTL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si115002_remt_fttext`, `si115004_remt_iwttext`, `country_list_hive`, `CUST_ACCT_REL_DLY_SNAP`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_REMT_TXN_DTL`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.hive`

```sql
-- =====================================================================
-- ENT 24M FOREIGN CASA TXN
-- Logic : any remittance (inward IWTT or outward FTT) = foreign txn
-- Period: prior_12m_start_dt to txn_end_dt (24 months)
-- =====================================================================

SELECT
    remt.cal_dt
    , remt.wrkf_id
    , remt.gcif
    , remt.ucif
    , remt.acct_num
    , remt.txn_dt
    , CASE
        WHEN remt.txn_dt BETWEEN cust.`PRIOR_12_MO_STRT_DT` AND cust.`PRIOR_12_MO_END_DT` THEN 'PRIOR_12_MO'
        WHEN remt.txn_dt BETWEEN cust.`TXN_STRT_DT` AND cust.`TXN_END_DT`  THEN 'CUR_12_MO'
        ELSE NULL
      END AS TXN_PRD_LBL

    , remt.transaction_ref AS TXN_REF
    , remt.currency AS CURY
    , remt.amt
    , remt.ctry_cd
    , remt.DR_CR_IND
FROM
(

    SELECT
       cal_dt
        , wrkf_id
        , gcif
        , ucif
        , acct_num
        , TO_DATE(inward_filtered.exec_date) AS txn_dt
        , inward_filtered.payref AS transaction_ref
        , inward_filtered.pymtccy AS currency
        , inward_filtered.pymtamt1myr AS amt
        , COALESCE(country_match_final.country_code, 'no_match') AS CTRY_CD
        , 'C' AS DR_CR_IND
    FROM
    (
        -- B. Inward remittances for accounts under review -- [2]
        SELECT
            accts.cal_dt
            , accts.wrkf_id
            , accts.gcif
            , accts.ucif
            , accts.acct_num
            , inward.exec_date
            , inward.payref
            , inward.pymtccy
            , inward.pymtamt1myr
            , inward.src_beneacc
            , regexp_replace
              (
                    concat_ws
                    (
                        ' '
                        , NULLIF(TRIM(inward.odrcusadd1), ' ')
                        , NULLIF(TRIM(inward.odrcusadd2), ' ')
                        , NULLIF(TRIM(inward.odrcusadd3), ' ')
                    )
                , '[^A-Za-z0-9/]+'
                , ' '
              ) AS odrcusadd_cleaned
        FROM
        (
            SELECT *
            FROM my_eprd_vr_si.si115004_remt_iwttext
            WHERE concat_ws('-', year, month, day)
            BETWEEN '${p12m_fcc_txn_start_date}' AND '${fcc_txn_end_date}'
        ) inward
        INNER JOIN
        (
            SELECT DISTINCT
                cal_dt
                , wrkf_id
                , gcif
                , ucif
                , acct_num

            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND `prod_hldng_type` = 'CASA'
              AND acct_incl_ind = 1
        ) accts
        ON accts.acct_num = inward.src_beneacc
    ) inward_filtered
    -- Get country code from inward address
    LEFT JOIN
    (

        SELECT
            country_match.odrcusadd_cleaned
            , CASE
                WHEN SIZE(country_match.matched_country_code) = 1 THEN country_match.matched_country_code[0]
                WHEN SIZE(country_match.matched_iso2_priority1) = 1 THEN country_match.matched_iso2_priority1[0]
                WHEN SIZE(country_match.matched_iso2_priority2) = 1 THEN country_match.matched_iso2_priority2[0]
                WHEN SIZE(country_match.matched_iso3_code) = 1 THEN country_match.matched_iso3_code[0]
                WHEN SIZE(country_match.matched_iso2) = 1 THEN country_match.matched_iso2[0]
                WHEN SIZE(country_match.matched_admin_code) = 1 THEN country_match.matched_admin_code[0]
                ELSE NULL
              END AS country_code
        FROM
        (
            SELECT
                ad.odrcusadd_cleaned
                , COLLECT_SET(b.country) AS matched_country
                , COLLECT_SET(b.iso2) AS matched_country_code
                , COLLECT_SET(c.iso2) AS matched_iso2_priority1
                , COLLECT_SET(d.iso2) AS matched_iso2_priority2
                , COLLECT_SET(e.iso3) AS matched_iso3
                , COLLECT_SET(e.iso2) AS matched_iso3_code
                , COLLECT_SET(f.iso2) AS matched_iso2
                , COLLECT_SET(g.admin_name_cleaned) AS matched_admin
                , COLLECT_SET(g.iso2) AS matched_admin_code
                , COLLECT_SET(h.city_ascii_cleaned) AS matched_city
                , COLLECT_SET(h.iso2) AS matched_city_code
            FROM
            (
                -- C. Unique cleaned addresses -- [3]
                SELECT DISTINCT
                    regexp_replace
                    (
                        concat_ws
                        (
                            ' '
                            , NULLIF(TRIM(inward.odrcusadd1), ' ')
                            , NULLIF(TRIM(inward.odrcusadd2), ' ')
                            , NULLIF(TRIM(inward.odrcusadd3), ' ')
                        )
                        , '[^A-Za-z0-9/]+'
                        , ' '
                    ) AS odrcusadd_cleaned
                FROM
                (
                    SELECT *
                    FROM my_eprd_vr_si.si115004_remt_iwttext
                    WHERE concat_ws('-', year, month, day)
                        BETWEEN '${p12m_fcc_txn_start_date}' AND '${fcc_txn_end_date}'
                ) inward
                INNER JOIN
                (
                    SELECT
                        acct_num
                    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
                    WHERE year = '${pipeline_run_year}'
                      AND month = '${pipeline_run_month}'
                      AND day = '${pipeline_run_day}'
                      AND `prod_hldng_type` = 'CASA'
                ) accts
                ON accts.acct_num = inward.src_beneacc
            ) ad

            -- B. Country name
            LEFT JOIN
            (
                SELECT
                    country
                    , iso2
                FROM dataiku_db.AAR_ENTITIES_country_list_hive
                GROUP BY
                    country
                    , iso2
            ) b
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(b.country), '(\\W|$)')

            -- C. ISO2 1st priority
            LEFT JOIN
            (
                SELECT DISTINCT iso2
                FROM dataiku_db.${projectKey}_country_list_hive
            ) c
            ON TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('/', LOWER(c.iso2), '/')
            OR TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('(^|\\W)', LOWER(c.iso2), '$')

            -- D. ISO2 2nd priority
            LEFT JOIN
            (
                SELECT DISTINCT iso2
                FROM dataiku_db.${projectKey}_country_list_hive
            ) d
            ON TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('(\\W|$)', LOWER(d.iso2), '/')
            OR TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('/', LOWER(d.iso2), '(\\W|$)')

            -- E. ISO3
            LEFT JOIN
            (
                SELECT
                    iso2
                    , iso3
                FROM dataiku_db.${projectKey}_country_list_hive
                GROUP BY
                    iso2
                    , iso3
            ) e
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(e.iso3), '(\\W|$)')

            -- F. ISO2 normal
            LEFT JOIN
            (
                SELECT DISTINCT iso2
                FROM dataiku_db.${projectKey}_country_list_hive
            ) f
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(f.iso2), '(\\W|$)')

            -- G. Admin name (state/province)
            LEFT JOIN
            (
                SELECT iso2, regexp_replace(admin_name, '[^A-Za-z0-9]+', '') AS admin_name_cleaned
                FROM dataiku_db.${projectKey}_country_list_hive
                GROUP BY regexp_replace(admin_name, '[^A-Za-z0-9]+', ''), iso2
            ) g
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(g.admin_name_cleaned), '(\\W|$)')

            -- H. City name (more than 3 characters)
            LEFT JOIN
            (
                SELECT iso2, regexp_replace(city_ascii, '[^A-Za-z0-9]+', '') AS city_ascii_cleaned
                FROM dataiku_db.${projectKey}_country_list_hive
                WHERE LENGTH(regexp_replace(city_ascii, '[^A-Za-z0-9]+', '')) > 3
                GROUP BY regexp_replace(city_ascii, '[^A-Za-z0-9]+', ''), iso2
            ) h
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(h.city_ascii_cleaned), '(\\W|$)')

            GROUP BY ad.odrcusadd_cleaned
        ) country_match
    ) country_match_final
    ON inward_filtered.odrcusadd_cleaned = country_match_final.odrcusadd_cleaned

    UNION ALL

    SELECT
        accts.cal_dt
        , accts.wrkf_id
        , accts.gcif
        , accts.ucif
        , accts.acct_num

        , TO_DATE(outward.wi_trans_date) AS txn_date
        , outward.tran_ref_no AS transaction_ref
        , outward.currency
        , outward.ringgit_amount as amt
        , COALESCE(outward.dest_country, 'no_match') AS CTRY_CD
        , 'D' AS DR_CR_IND

    FROM
    (
        SELECT *
        FROM my_eprd_vr_si.si115002_remt_fttext outward
        WHERE concat_ws('-', year, month, day)
        BETWEEN '${p12m_fcc_txn_start_date}' AND '${fcc_txn_end_date}'
    ) outward

    INNER JOIN
    (
        SELECT DISTINCT
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num

        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND `prod_hldng_type` = 'CASA'
          AND acct_incl_ind = 1
    ) accts
    ON CAST(outward.debit_account_no AS STRING) = accts.acct_num

) remt
LEFT JOIN
(
    SELECT
        ucif
        , `PRIOR_12_MO_STRT_DT`
        , `PRIOR_12_MO_END_DT`
        , `TXN_STRT_DT`
        , `TXN_END_DT`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
) cust
ON remt.ucif = cust.ucif
;
```

### compute_ENT_RULE_PIECE

- **Files:** `recipes/compute_ENT_RULE_PIECE.hive`, `recipes/compute_ENT_RULE_PIECE.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_GENERATED_RULE`
- **Outputs:** `ENT_RULE_PIECE`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_RULE_PIECE.hive`

```sql
SELECT
  gcif
  , ucif
  , wrkf_id
  , acct_num
  , comment_tag
  , tag_priority
  , prod_hldng_type
  , CONCAT
    ( comment_tag, '\n- ',
      REGEXP_REPLACE
      (
          CONCAT_WS
          (
              '\n- ',

              SORT_ARRAY
              (
                  COLLECT_LIST
                  (
                      CONCAT
                      (
                          LPAD
                          (
                              CAST(rule_piece.tag_priority AS STRING),
                              5,
                              '0'
                          ),
                          '#@#',
                          rule_piece.piece_text
                      )
                  )
              )
          ),

          '(^|\n- )[0-9]{5}#@#',
          '$1'
      )
    )
    AS section_text
FROM
(
  SELECT
        gcif
      , ucif
      , wrkf_id
      , acct_num
      , comment_tag
      , tag_priority
      , prod_hldng_type
      , piece_text
  FROM dataiku_db.AAR_ENTITIES_ENT_GENERATED_RULE a
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) rule_piece
GROUP BY
  gcif
  , ucif
  , wrkf_id
  , acct_num
  , comment_tag
  , tag_priority
  , prod_hldng_type
;
```

### compute_ENT_YR_DOM_CNSTY

- **Files:** `recipes/compute_ENT_YR_DOM_CNSTY.hive`, `recipes/compute_ENT_YR_DOM_CNSTY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOM_TXN_SUM`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_YR_DOM_CNSTY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOM_CNSTY.hive`

```sql
SELECT
      b.*
    , estr_raised_ind
    , CASE
        WHEN (avg_dr_var_pct IS NOT NULL AND avg_dr_var_pct <= 10)
        AND rview_dt_list is not null
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_dom_dr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_pct IS NOT NULL AND avg_cr_var_pct <= 10)
        AND rview_dt_list is not null
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_dom_cr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_pct IS NOT NULL AND avg_cr_var_pct <= 10)
        AND (avg_dr_var_pct IS NOT NULL AND avg_dr_var_pct <= 10)
        AND rview_dt_list is not null
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_yrly_dom_cnsty_ind
FROM (
    SELECT
          a.*
        -- , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_amt_var
        -- , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_amt_var
        , ( ((cur_12_mo_dr_avg +1) - (prior_12_mo_dr_avg +1)  ) / (prior_12_mo_dr_avg +1) ) * 100 AS avg_dr_var_pct
        , ( ((cur_12_mo_cr_avg +1) - (prior_12_mo_cr_avg +1)  ) / (prior_12_mo_cr_avg +1) ) * 100 AS avg_cr_var_pct
    FROM (
        SELECT
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_dr_amt`  ELSE 0 END), 2) AS prior_12_mo_dr_amt
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_dr_amt`  ELSE 0 END), 2) AS cur_12_mo_dr_amt
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_cr_amt` ELSE 0 END), 2) AS prior_12_mo_cr_amt
            , ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_cr_amt` ELSE 0 END), 2) AS cur_12_mo_cr_amt
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_dr_amt`  END) / 12, 2), 0) AS prior_12_mo_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_dr_amt`  END) / 12, 2), 0) AS cur_12_mo_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'PRIOR_12_MO' THEN `mo_cr_amt` END) / 12, 2), 0) AS prior_12_mo_cr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `txn_prd_lbl` = 'CUR_12_MO' THEN `mo_cr_amt` END) / 12, 2), 0) AS cur_12_mo_cr_avg
        FROM `dataiku_db`.`aar_entities_ent_mo_dom_txn_sum`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num

    ) a
) b
LEFT JOIN
(
    SELECT
        gcif
        , `last_rview_dt`
        , `rview_dt_list`
        , `estr_tagging_list`
        , `estr_raised_ind`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) estr
ON b.gcif = estr.gcif


;
```

### compute_ENT_YR_DOMESTIC_CASA_TXN_SUM

- **Files:** `recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`, `recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Outputs:** `ENT_YR_DOMESTIC_CASA_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`

```sql
SELECT
      b.*
    , CASE
        WHEN dr_diff_perc IS NULL THEN 0
        WHEN dr_diff_perc > 10    THEN 0
        ELSE 1
      END AS whitelist_dr_ind
    , CASE
        WHEN cr_diff_perc IS NULL THEN 0
        WHEN cr_diff_perc > 10    THEN 0
        ELSE 1
      END AS whitelist_cr_ind
    , CASE
        WHEN dr_diff_perc <= 10 AND cr_diff_perc <= 10 THEN 1
        ELSE 0
      END AS domestic_whitelist_ind
FROM (
    SELECT
          a.*
        , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_var
        , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_var
        , ROUND((current_12m_dr_avg  - prior_12m_dr_avg)  / NULLIF(prior_12m_dr_avg, 0)  * 100, 0) AS dr_diff_perc
        , ROUND((current_12m_cr_avg - prior_12m_cr_avg) / NULLIF(prior_12m_cr_avg, 0) * 100, 0) AS cr_diff_perc
    FROM (
        SELECT
              `acct_num`
            , `gcif`
            , `ucif`
            , `wrkf_id`
            , `cust_id`
            , `rview_prd`
            , `txn_strt_dt`
            , `txn_end_dt`
            , `p12m_txn_strt_dt`
            , `p12m_txn_end_dt`
            , `acct_opnd_dt`
            , `account_type`
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_dr_amt`  ELSE 0 END), 2) AS prior_12m_dr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_dr_amt`  ELSE 0 END), 2) AS current_12m_dr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_cr_amt` ELSE 0 END), 2) AS prior_12m_cr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_cr_amt` ELSE 0 END), 2) AS current_12m_cr_tot
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_dr_amt`  END) / 12, 2) AS prior_12m_dr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_dr_amt`  END) / 12, 2) AS current_12m_dr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `tot_mo_cr_amt` END) / 12, 2) AS prior_12m_cr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `tot_mo_cr_amt` END) / 12, 2) AS current_12m_cr_avg
        FROM `dataiku_db`.`aar_entities_ent_mo_domestic_casa_txn_sum`
        GROUP BY
              `acct_num`
            , `gcif`
            , `ucif`
            , `wrkf_id`
            , `cust_id`
            , `rview_prd`
            , `txn_strt_dt`
            , `txn_end_dt`
            , `p12m_txn_strt_dt`
            , `p12m_txn_end_dt`
            , `acct_opnd_dt`
            , `account_type`
    ) a
) b
```

### compute_ENT_YR_DOMESTIC_CNSTY

- **Files:** `recipes/compute_ENT_YR_DOMESTIC_CNSTY.hive`, `recipes/compute_ENT_YR_DOMESTIC_CNSTY.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_DOMESTIC_TXN_SUM`, `historical_estr_custlvl`
- **Outputs:** `ENT_YR_DOMESTIC_CNSTY`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.hive`

```sql
SELECT
      b.*
    , review_dates_list
    , estr_tagging_list
    , estr_raised_ind
    , CASE
        WHEN (avg_dr_var_perc IS NOT NULL AND avg_dr_var_perc <= 10)
        AND review_dates_list is not null
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_domestic_dr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_perc IS NOT NULL AND avg_cr_var_perc <= 10)
        AND review_dates_list is not null
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_domestic_cr_cnsty_ind
    , CASE
        WHEN (avg_cr_var_perc IS NOT NULL AND avg_cr_var_perc <= 10)
        AND (avg_dr_var_perc IS NOT NULL AND avg_dr_var_perc <= 10)
        AND review_dates_list is not null
        AND estr_raised_ind = 0
            THEN 1
        ELSE 0
      END AS whitelist_yrly_domestic_cnsty_ind
FROM (
    SELECT
          a.*
        , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_amt_var
        , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_amt_var
        , ( ((current_12m_dr_avg +1) - (prior_12m_dr_avg +1)  ) / (prior_12m_dr_avg +1) ) * 100 AS avg_dr_var_perc
        , ( ((current_12m_cr_avg +1) - (prior_12m_cr_avg +1)  ) / (prior_12m_cr_avg +1) ) * 100 AS avg_cr_var_perc
    FROM (
        SELECT
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num
            , rview_prd
            , txn_strt_dt
            , txn_end_dt
            , PRIOR_12m_strt_dt
            , PRIOR_12m_end_dt
            , acct_opnd_dt
            , acct_age_days
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_dr_amt`  ELSE 0 END), 2) AS prior_12m_dr_amt
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_dr_amt`  ELSE 0 END), 2) AS current_12m_dr_amt
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_cr_amt` ELSE 0 END), 2) AS prior_12m_cr_amt
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_cr_amt` ELSE 0 END), 2) AS current_12m_cr_amt
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_dr_amt`  END) / 12, 2), 0) AS prior_12m_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_dr_amt`  END) / 12, 2), 0) AS current_12m_dr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_cr_amt` END) / 12, 2), 0) AS prior_12m_cr_avg
            , COALESCE(ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_cr_amt` END) / 12, 2), 0) AS current_12m_cr_avg
        FROM `dataiku_db`.`aar_entities_ent_mo_domestic_txn_sum`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        GROUP BY
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num
            , rview_prd
            , txn_strt_dt
            , txn_end_dt
            , PRIOR_12m_strt_dt
            , PRIOR_12m_end_dt
            , acct_opnd_dt
            , acct_age_days
    ) a
) b
LEFT JOIN
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) estr
ON b.gcif = estr.gcif


;
```

### compute_ENT_YR_REV_ACCT_MTRC

- **Files:** `recipes/compute_ENT_YR_REV_ACCT_MTRC.hive`, `recipes/compute_ENT_YR_REV_ACCT_MTRC.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_MO_REV_ACCT_MTRC`
- **Outputs:** `ENT_YR_REV_ACCT_MTRC`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.hive`

```sql
SELECT
  cal_dt
      , gcif
      , ucif
      , wrkf_id
      , acct_num
      , idstry_type
      , legal_strc
      , org_size
      , TOT_YRLY_CR_AMT
      , TOT_YRLY_DR_AMT
      , TOT_YRLY_CR_CNT
      , TOT_YRLY_DR_CNT
      , MAX_MO_CR_AMT
      , MAX_MO_DR_AMT
      , YRLY_BANK_INIT_AMT
      , YRLY_NON_BANK_INIT_AMT
      , FL_1_YRLY_CLEAN_CR_AMT
      , FL_5_YRLY_FRGN_CR_AMT
      , CASE
          WHEN idstry_type = 'Services & Other Sectors N.E.C'
          AND legal_strc in ('PROF', 'SOLE', 'PTNR')
            THEN 2880000
          WHEN idstry_type = 'Manufacturing.'
          AND legal_strc in ('PROF', 'SOLE', 'PTNR')
            THEN 14760000
          ELSE NULL
        END AS FL_6_YRLY_CR_THRSH
      , FL_6_YRLY_CR_AMT
      , FL_6_YRLY_DR_AMT
      , CASE
          WHEN COALESCE(FL_6_YRLY_CR_AMT, 0) > 0
          AND COALESCE(FL_6_YRLY_DR_AMT, 0) > 0
            THEN ROUND(FL_6_YRLY_DR_AMT / FL_6_YRLY_CR_AMT, 2)
          ELSE NULL
        END AS FL_6_YRLY_CR_DR_RATIO
      , FL_7_YRLY_CR_AMT
      , FL_10_YRLY_CASH_WDRW_CNT
FROM
(
  SELECT
      cal_dt
      , gcif
      , ucif
      , wrkf_id
      , acct_num
      , `idstry_type`
      , `legal_strc`
      , `org_size`
      , SUM(TOT_MO_CR_AMT) AS TOT_YRLY_CR_AMT
      , SUM(TOT_MO_DR_AMT) AS TOT_YRLY_DR_AMT
      , SUM(tot_mo_cr_cnt) AS TOT_YRLY_CR_CNT
      , SUM(tot_mo_dr_cnt) AS TOT_YRLY_DR_CNT
      , MAX(TOT_MO_CR_AMT) AS MAX_MO_CR_AMT
      , MAX(TOT_MO_DR_AMT) AS MAX_MO_DR_AMT
      , SUM(MO_BANK_INIT_AMT) AS YRLY_BANK_INIT_AMT
      , SUM(MO_NON_BANK_INIT_AMT) AS YRLY_NON_BANK_INIT_AMT
      , SUM(`fl_1_mo_clean_cr_amt`) AS FL_1_YRLY_CLEAN_CR_AMT
      , SUM(`fl_5_mo_frgn_cr_amt`) AS FL_5_YRLY_FRGN_CR_AMT
      , SUM(`fl_6_mo_passthrough_cr_amt`) AS FL_6_YRLY_CR_AMT
      , SUM(`fl_6_mo_passthrough_dr_amt`) AS FL_6_YRLY_DR_AMT
      , SUM(`fl_7_mo_sngl_cp_cr_amt`) AS FL_7_YRLY_CR_AMT
      , SUM(`mo_cash_wdrw_cnt`) AS FL_10_YRLY_CASH_WDRW_CNT

  FROM dataiku_db.aar_entities_ENT_MO_REV_ACCT_MTRC a
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  GROUP BY
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , acct_num
    , idstry_type
    , legal_strc
    , org_size
) a
;
```

### compute_ENT_YR_REV_CNTPTY_CR_RNK

- **Files:** `recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`, `recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_YR_REV_CNTPTY_TXN_SUM`
- **Outputs:** `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`

```sql
SELECT
  cal_dt
  , gcif
  , ucif
  , wrkf_id
  , acct_num
  , COLLECT_LIST(cntpty) AS CNTPTY_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_AMT, 0)) AS CNTPTY_DR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_CNT, 0)) AS CNTPTY_DR_CNT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_AMT, 0)) AS CNTPTY_CR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_CNT, 0)) AS CNTPTY_CR_CNT_LIST
  , COLLECT_LIST(`CNTPTY_FINAL_AL`) AS CNTPTY_FINAL_AL_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_INFO_SOURCE) AS CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_RESOLUTION) AS CNTPTY_MULE_MLEX_RESOLUTION_LIST
FROM
(
  SELECT
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , acct_num
    , cntpty
    , YRLY_CNTPTY_DR_AMT
    , YRLY_CNTPTY_DR_CNT
    , YRLY_CNTPTY_CR_AMT
    , YRLY_CNTPTY_CR_CNT
    , `CNTPTY_FINAL_AL`
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
    , ROW_NUMBER() OVER(PARTITION BY ucif ORDER BY YRLY_CNTPTY_CR_AMT DESC) as rnk
  FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CNTPTY_TXN_SUM txn_cntpty
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND FL_2_SUSPC_CNTPTY = 1
) sub
WHERE rnk <=10
GROUP BY
  cal_dt
  , gcif
  , ucif
  , wrkf_id
  , acct_num
;
```

### compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL

- **Files:** `recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`, `recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
- **Outputs:** `ENT_YR_REV_CUST_CNTPTY_CR_RNK`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`

```sql
SELECT
  cal_dt
  , gcif
  , ucif
  , wrkf_id
  , COLLECT_LIST(cntpty) AS CNTPTY_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_AMT, 0)) AS CNTPTY_DR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_CNT, 0)) AS CNTPTY_DR_CNT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_AMT, 0)) AS CNTPTY_CR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_CNT, 0)) AS CNTPTY_CR_CNT_LIST
  , COLLECT_LIST(CNTPTY_FINAL_AL) AS CNTPTY_FINAL_AL_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_INFO_SOURCE) AS CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_RESOLUTION) AS CNTPTY_MULE_MLEX_RESOLUTION_LIST
FROM
(
  SELECT
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , cntpty
    , YRLY_CNTPTY_DR_AMT
    , YRLY_CNTPTY_DR_CNT
    , YRLY_CNTPTY_CR_AMT
    , YRLY_CNTPTY_CR_CNT
    , CNTPTY_FINAL_AL
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
    , ROW_NUMBER() OVER(PARTITION BY ucif ORDER BY YRLY_CNTPTY_CR_AMT DESC) as rnk
  FROM `dataiku_db`.`aar_entities_ent_yr_rev_cust_cntpty_txn_sum`
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND FL_2_SUSPC_CNTPTY = 1
) sub
WHERE rnk <=10
GROUP BY
  cal_dt
  , gcif
  , ucif
  , wrkf_id
;
```

### compute_ENT_YR_REV_CNTPTY_TXN_SUM

- **Files:** `recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`, `recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_DV_TXN_DTL`, `cust_mo_snap`, `si553016_trt_party_local`, `si553048_trt_industry`, `si553022_trt_party_watchlist_match`, `cust_mo_snap_hive_uat`
- **Outputs:** `ENT_YR_REV_CNTPTY_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`

```sql
SELECT
  txn_cntpty_level2.cal_dt
  , txn_cntpty_level2.gcif
  , txn_cntpty_level2.ucif
  , txn_cntpty_level2.wrkf_id
 -- , txn_cntpty_level2.cust_id
 -- , txn_cntpty_level2.rview_prd
  , txn_cntpty_level2.acct_num
  , txn_cntpty_level2.cntpty
  , txn_cntpty_level2.YRLY_CNTPTY_DR_AMT
  , txn_cntpty_level2.YRLY_CNTPTY_DR_CNT
  , txn_cntpty_level2.YRLY_CNTPTY_CR_AMT
  , txn_cntpty_level2.YRLY_CNTPTY_CR_CNT
  , txn_cntpty_level2.n_cntpty_nm_match
  , CASE WHEN txn_cntpty_level2.n_cntpty_nm_match = 1 THEN 1 ELSE 0 END AS CNTPTY_CUST_NM_MATCH_IND
  , cross_ref.v_ucif_id as cntpty_ucif
  , txn_cntpty_level2.CNTPTY_GCIF
  , industry.v_industry_desc as CNTPTY_IDSTRY_DESC
  , COALESCE(NULLIF(TRIM(party_local.v_final_al), ''), 'NA') as CNTPTY_FINAL_AL
  , COALESCE(watchlist.v_info_source, 'NA') as CNTPTY_MULE_MLEX_INFO_SOURCE
  , COALESCE(watchlist.v_resolution, 'NA') as CNTPTY_MULE_MLEX_RESOLUTION

  , CASE
    WHEN (txn_cntpty_level2.YRLY_CNTPTY_DR_CNT > 150 OR txn_cntpty_level2.YRLY_CNTPTY_CR_CNT > 150)
    AND COALESCE(TRIM(party_local.v_final_al), '') != ''
      THEN 1
    WHEN txn_cntpty_level2.YRLY_CNTPTY_CR_AMT > 25000
    AND watchlist.v_info_source in ('MULE', 'MLEX')
    AND watchlist.v_resolution = 'TH'
    AND COALESCE(TRIM(party_local.v_final_al), '') != ''
      THEN 1
    ELSE 0
  END AS FL_2_SUSPC_CNTPTY
FROM
(
  SELECT
    *
    , CASE
        WHEN n_cntpty_nm_match = 1
          THEN match_gcif_list[0]
        ELSE NULL
      END AS CNTPTY_GCIF
  FROM
  (
    SELECT
      txn.cal_dt
      , txn.gcif
      , txn.ucif
      , txn.wrkf_id

      , txn.acct_num
      , txn.cntpty
      , txn.YRLY_CNTPTY_DR_AMT
      , txn.YRLY_CNTPTY_DR_CNT
      , txn.YRLY_CNTPTY_CR_AMT
      , txn.YRLY_CNTPTY_CR_CNT
      , SIZE(COLLECT_LIST(cust.gcif)) as n_cntpty_nm_match
      , COLLECT_LIST(cust.gcif) as match_gcif_list
  FROM
    (
      SELECT
        cal_dt
        , gcif
        , ucif
        , wrkf_id
        , acct_num
        , cntpty
        , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) AS YRLY_CNTPTY_DR_AMT
        , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS YRLY_CNTPTY_DR_CNT
        , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) AS YRLY_CNTPTY_CR_AMT
        , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS YRLY_CNTPTY_CR_CNT
      FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL txn
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND reversal_ind = 0
      AND monetary_txn_ind = 1
      -- AND TXN_PRD_LBL = 'CUR_12_MO'
      GROUP BY
         cal_dt
        , gcif
        , ucif
        , wrkf_id
        , acct_num
        , cntpty
    ) txn
    LEFT JOIN
    (
      SELECT
        SUBSTR(TRIM(UPPER(regexp_replace(cust_nm, '[^a-zA-Z0-9 ]', ''))), 1,19) AS cust_nm
        , gcif
      -- SM: UAT WORKAROUND
      -- FROM my_eprd_td_hdp_transit.cust_mo_snap
        FROM `dataiku_db`.`aar_entities_cust_mo_snap_hive_uat`
    ) cust
    ON txn.cntpty = cust.cust_nm

    GROUP BY
      txn.cal_dt
      , txn.gcif
      , txn.ucif
      , txn.wrkf_id
      , txn.acct_num
      , txn.cntpty
      , txn.YRLY_CNTPTY_DR_AMT
      , txn.YRLY_CNTPTY_DR_CNT
      , txn.YRLY_CNTPTY_CR_AMT
      , txn.YRLY_CNTPTY_CR_CNT

  ) txn_cntpty_level1
) txn_cntpty_level2
LEFT JOIN
(
  SELECT
      v_ucif_id
      , CAST(v_cust_cif_id as int) as gcif
  FROM sg_eprd_vr_si.si553001_trt_cross_reference
  WHERE year = '${fcc_txn_end_year}'
  AND month = '${fcc_txn_end_month}'
  AND day = '${fcc_txn_end_day}'
) cross_ref
ON txn_cntpty_level2.CNTPTY_GCIF = cross_ref.gcif
AND txn_cntpty_level2.n_cntpty_nm_match = 1
LEFT JOIN
(
  SELECT
      v_ucif_id
      , v_industry_code
      , v_final_al
  FROM sg_eprd_vr_si.si553016_trt_party_local
  WHERE year = '${fcc_txn_end_year}'
  AND month = '${fcc_txn_end_month}'
  AND day = '${fcc_txn_end_day}'
) party_local
ON cross_ref.v_ucif_id = party_local.v_ucif_id
LEFT JOIN
(
  SELECT
      v_industry_desc
      , v_industry_code
  FROM sg_eprd_vr_si.si553048_trt_industry
  WHERE year = '${fcc_txn_end_year}'
  AND month = '${fcc_txn_end_month}'
  AND day = '${fcc_txn_end_day}'
) industry
ON party_local.v_industry_code = industry.v_industry_code
LEFT JOIN
(
    SELECT DISTINCT
        v_ucif_id
        , v_info_source
        , v_resolution
    FROM sg_eprd_vr_si.si553022_trt_party_watchlist_match
    WHERE year = '${fcc_txn_end_year}'
    AND month = '${fcc_txn_end_month}'
    AND day = '${fcc_txn_end_day}'
    AND V_INFO_SOURCE in ('MULE', 'MLEX')
    AND V_RESOLUTION = 'TH'
) watchlist
ON cross_ref.v_ucif_id = watchlist.v_ucif_id
;
```

### compute_ENT_YR_REV_CUST_MTRC

- **Files:** `recipes/compute_ENT_YR_REV_CUST_MTRC.hive`, `recipes/compute_ENT_YR_REV_CUST_MTRC.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_YR_REV_ACCT_MTRC`, `CUST_PRFL_DLY_SNAP`
- **Outputs:** `ENT_YR_REV_CUST_MTRC`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.hive`

```sql
SELECT
  yr_txn.cal_dt
  , yr_txn.gcif
  , yr_txn.ucif
  , yr_txn.wrkf_id
  , yr_txn.LEGAL_STRC
  , cust.PAIDUP_CAP
  , DATEDIFF(TXN_END_DT, INC_DT) AS TXN_END_DT_INC_DT_DIFF
  , cust.`SNGL_CP_IND`
  , yr_txn.TOT_YRLY_CR_AMT
  , yr_txn.TOT_YRLY_DR_AMT
  , yr_txn.TOT_YRLY_CR_CNT
  , yr_txn.TOT_YRLY_DR_CNT
  , yr_txn.FL_7_YRLY_CR_AMT

FROM
(
  SELECT
      cal_dt
      , gcif
      , ucif
      , wrkf_id
      , LEGAL_STRC
      , SUM(TOT_YRLY_CR_AMT) AS TOT_YRLY_CR_AMT
      , SUM(TOT_YRLY_DR_AMT) AS TOT_YRLY_DR_AMT
      , SUM(tot_YRLY_cr_cnt) AS TOT_YRLY_CR_CNT
      , SUM(tot_YRLY_dr_cnt) AS TOT_YRLY_DR_CNT
      , SUM(FL_7_YRLY_CR_AMT) AS FL_7_YRLY_CR_AMT
  FROM dataiku_db.aar_entities_ent_yr_rev_acct_mtrc
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  GROUP BY
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , LEGAL_STRC

) yr_txn
LEFT JOIN
(
    SELECT
      ucif
      , `ORG_SIZE`
      , `LEGAL_STRC`
      , `PAIDUP_CAP`
      , `INC_DT`
      , `SNGL_CP_IND`
      , `TXN_END_DT`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust
ON yr_txn.ucif = cust.ucif
;
```

### compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL

- **Files:** `recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`, `recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `ENT_YR_REV_CNTPTY_TXN_SUM`
- **Outputs:** `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`

```sql
SELECT
  *
  , CASE
    WHEN (YRLY_CNTPTY_DR_CNT > 150 OR YRLY_CNTPTY_CR_CNT > 150)
    AND TRIM(`CNTPTY_FINAL_AL`) != 'NA'
      THEN 1
    WHEN YRLY_CNTPTY_CR_AMT > 25000
    AND CNTPTY_MULE_MLEX_INFO_SOURCE in ('MULE', 'MLEX')
    AND CNTPTY_MULE_MLEX_RESOLUTION = 'TH'
    AND TRIM(`CNTPTY_FINAL_AL`) != 'NA'
      THEN 1
    ELSE 0
  END AS FL_2_SUSPC_CNTPTY
FROM
(
  SELECT
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , cntpty
    , SUM(YRLY_CNTPTY_DR_AMT) AS YRLY_CNTPTY_DR_AMT
    , SUM(YRLY_CNTPTY_DR_CNT) AS YRLY_CNTPTY_DR_CNT
    , SUM(YRLY_CNTPTY_CR_AMT) AS YRLY_CNTPTY_CR_AMT
    , SUM(YRLY_CNTPTY_CR_CNT) AS YRLY_CNTPTY_CR_CNT
    , n_cntpty_nm_match
    , CNTPTY_CUST_NM_MATCH_IND
    , cntpty_ucif
    , CNTPTY_GCIF
    , `CNTPTY_IDSTRY_DESC`
    , `CNTPTY_FINAL_AL`
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
  FROM
  (
    SELECT
       cal_dt
        , gcif
        , ucif
        , wrkf_id
        , cntpty
        , SUM(YRLY_CNTPTY_DR_AMT) AS YRLY_CNTPTY_DR_AMT
        , SUM(YRLY_CNTPTY_DR_CNT) AS YRLY_CNTPTY_DR_CNT
        , SUM(YRLY_CNTPTY_CR_AMT) AS YRLY_CNTPTY_CR_AMT
        , SUM(YRLY_CNTPTY_CR_CNT) AS YRLY_CNTPTY_CR_CNT
        , n_cntpty_nm_match
        , CNTPTY_CUST_NM_MATCH_IND
        , cntpty_ucif
        , CNTPTY_GCIF
        , `CNTPTY_IDSTRY_DESC`
        , `CNTPTY_FINAL_AL`
        , CNTPTY_MULE_MLEX_INFO_SOURCE
        , CNTPTY_MULE_MLEX_RESOLUTION
    FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CNTPTY_TXN_SUM
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) txn_cntpty
  GROUP BY
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , cntpty
    , n_cntpty_nm_match
    , CNTPTY_CUST_NM_MATCH_IND
    , cntpty_ucif
    , CNTPTY_GCIF
    , `CNTPTY_IDSTRY_DESC`
    , `CNTPTY_FINAL_AL`
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
) sub ;
```

### compute_eSTR_tagging_copy

- **Files:** `recipes/compute_eSTR_tagging_copy.json`, `recipes/compute_eSTR_tagging_copy.sync`
- **Type / engine:** sync
- **Inputs:** `eSTR_tagging`
- **Outputs:** `eSTR_tagging_copy`

_No code file — sync (copy) recipe configured in JSON only._

### compute_experian_info

- **Files:** `recipes/compute_experian_info.hive`, `recipes/compute_experian_info.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CDDC_FINANCIAL_COMPANY`, `CDDC_INFO_COMPANY`, `CDDC_OFFICER_COMPANY`, `CDDC_SHAREHOLDER_COMPANY`, `CDDC_BRANCH_BUSINESS`, `CDDC_INFO_BUSINESS`, `CDDC_OWNER_BUSINESS`
- **Outputs:** `experian_info`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_experian_info.hive`

```sql
SELECT
    '${pipeline_run_dt}' as cal_dt
    , base_table.ucif
    , base_table.incorp_dt
    , base_table.expiry_dt
    , base_table.update_dt
    , base_table.status
    , base_table.nature_of_business
    , b.n_directors
    -- , b.sole_director_name
    , b.sole_director_id
    , c.shareholder_id
    , c.shareholder_shares_perc
    , d.financial_year_end
    , d.revenue
    , d.paidup_capital
    , CASE WHEN shareholder_shares_perc = 100 THEN 1 ELSE 0 END AS single_cp_ind

FROM
(
    SELECT
        v_ucif_id as ucif,
        date_incorporated as incorp_dt,
        NULL  as expiry_dt,
        update_date as update_dt,
        status,
        nature_of_business
    FROM dataiku_db.${projectKey}_cddc_info_company

    UNION ALL

    SELECT
        v_ucif_id,
        registration_date AS date_incorporated,
        expiry_date,
        update_date,
        status,
        nature_of_business
    FROM dataiku_db.${projectKey}_cddc_info_business
) base_table
LEFT JOIN
(
    SELECT
        v_ucif_id,
        COUNT(*) AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(COALESCE(officer_nric, officer_old_ic)) END AS sole_director_id
    FROM dataiku_db.${projectKey}_cddc_officer_company
    WHERE officer_position = 'DIRECTOR'
    GROUP BY v_ucif_id
) b
    ON base_table.ucif = b.v_ucif_id
LEFT JOIN
(
    SELECT
        v_ucif_id,
        shareholder_name AS director_shareholder_name,
        COALESCE(shareholder_nric, shareholder_old_ic) AS shareholder_id,
        perc_of_shares AS shareholder_shares_perc
    FROM dataiku_db.${projectKey}_cddc_shareholder_company
) c
    ON b.v_ucif_id = c.v_ucif_id
    AND b.sole_director_id = c.shareholder_id
LEFT JOIN
(
    SELECT
        v_ucif_id,
        financial_year_end,
        revenue,
        paidup_capital
    FROM
    (
        SELECT
            v_ucif_id,
            financial_year_end,
            revenue,
            paidup_capital,
            ROW_NUMBER() OVER (PARTITION BY v_ucif_id ORDER BY financial_year_end DESC) AS rnk
        FROM dataiku_db.${projectKey}_cddc_financial_company
        WHERE financial_year_end IS NOT NULL
    ) d1
    WHERE rnk = 1
) d
    ON base_table.ucif = d.v_ucif_id
;
```

### compute_EXPERIAN_INFO_PROD_TEST

- **Files:** `recipes/compute_EXPERIAN_INFO_PROD_TEST.hive`, `recipes/compute_EXPERIAN_INFO_PROD_TEST.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si943006_cddc_info_company`, `si943010_cddc_info_business`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company`, `si943009_cddc_financial_company`
- **Outputs:** `EXPERIAN_INFO_PROD_TEST`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_EXPERIAN_INFO_PROD_TEST.hive`

```sql

SELECT
    '${pipeline_run_dt}' as cal_dt
    , base_table.ucif
    , base_table.incorp_dt
    , base_table.expiry_dt
    , base_table.update_dt
    , base_table.status
    , base_table.nature_of_business
    , b.n_directors
    -- , b.sole_director_name
    , b.sole_director_id
    , c.shareholder_id
    , c.shareholder_shares_perc
    , d.financial_year_end
    , d.revenue
    , d.paidup_capital
    , CASE WHEN shareholder_shares_perc = 100 THEN 1 ELSE 0 END AS single_cp_ind

FROM
(
    SELECT
        v_ucif_id as ucif,
        date_incorporated as incorp_dt,
        NULL  as expiry_dt,
        update_date as update_dt,
        status,
        nature_of_business
    FROM
    (
        SELECT
            v_ucif_id
            , date_incorporated
            , update_date
            , status
            , nature_of_business
            , ROW_NUMBER() OVER (PARTITION BY V_UCIF_ID ORDER BY year DESC, month DESC, day DESC) AS RNK
        FROM my_eprd_tb_si.si943006_cddc_info_company
    ) company_info
    WHERE rnk = 1

    UNION ALL

    SELECT
        v_ucif_id,
        registration_date AS date_incorporated,
        expiry_date,
        update_date,
        status,
        nature_of_business
    FROM
    (
        SELECT
            v_ucif_id
            , registration_date
            , expiry_date
            , update_date
            , status
            , nature_of_business
            , ROW_NUMBER() OVER(PARTITION BY v_ucif_id ORDER BY year desc, month DESC, day DESC) as rnk
        FROM `my_eprd_tb_si`.`si943010_cddc_info_business`
    ) business_info
    WHERE rnk = 1
) base_table
LEFT JOIN
(
    SELECT
        v_ucif_id,
        COUNT(*) AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_id) END AS sole_director_id
    FROM
    (
        SELECT
            v_ucif_id
            , officer_name
            , COALESCE(NULLIF(TRIM(officer_nric) ,  ''), officer_old_ic) as officer_id
            , ROW_NUMBER() OVER(PARTITION BY v_ucif_id, COALESCE(NULLIF(TRIM(officer_nric) ,  ''), officer_old_ic) ORDER BY year DESC, month DESC, day DESC) as RNK
        FROM `my_eprd_tb_si`.`si943007_cddc_officer_company` a
        WHERE officer_position = 'DIRECTOR'
    ) b1
    WHERE rnk = 1
    GROUP BY v_ucif_id
) b
    ON base_table.ucif = b.v_ucif_id
LEFT JOIN
(
    SELECT
        v_ucif_id
        , director_shareholder_name
        , shareholder_id
        , shareholder_shares_perc
    FROM
    (
        SELECT
            v_ucif_id
            , shareholder_name AS director_shareholder_name
            , COALESCE(shareholder_nric, shareholder_old_ic) AS shareholder_id
            , perc_of_shares AS shareholder_shares_perc
            , ROW_NUMBER() OVER(PARTITION BY v_ucif_id, COALESCE(NULLIF(TRIM(shareholder_nric), ''), shareholder_old_ic) ORDER BY year dESC, month DESC, day DESC) AS RNK
        FROM `my_eprd_tb_si`.`si943008_cddc_shareholder_company`
    ) c1
    WHERE rnk = 1
) c
    ON b.v_ucif_id = c.v_ucif_id
    AND b.sole_director_id = c.shareholder_id
LEFT JOIN
(
    SELECT
        v_ucif_id,
        financial_year_end,
        revenue,
        paidup_capital
    FROM
    (
        SELECT
            v_ucif_id,
            financial_year_end,
            revenue,
            paidup_capital,
            ROW_NUMBER() OVER (PARTITION BY v_ucif_id ORDER BY financial_year_end, year DESC, month DESC, day DESC) AS rnk
        FROM `my_eprd_tb_si`.`si943009_cddc_financial_company`
        WHERE financial_year_end IS NOT NULL
    ) d1
    WHERE rnk = 1
) d
    ON base_table.ucif = d.v_ucif_id
;
```

### compute_gcif_listing

- **Files:** `recipes/compute_gcif_listing.json`, `recipes/compute_gcif_listing.sync`
- **Type / engine:** sync
- **Inputs:** `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`
- **Outputs:** `gcif_listing`

_No code file — sync (copy) recipe configured in JSON only._

### compute_historical_estr_custlvl

- **Files:** `recipes/compute_historical_estr_custlvl.hive`, `recipes/compute_historical_estr_custlvl.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `eSTR_tagging_copy`
- **Outputs:** `historical_estr_custlvl`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_historical_estr_custlvl.hive`

```sql
SELECT
    gcif
    , ucif
    , MAX(review_date)  AS LAST_RVIEW_DT
    , COLLECT_LIST(review_date)  AS RVIEW_DT_LIST
    , COLLECT_LIST(RAISE_ESTR) AS ESTR_TAGGING_LIST
    , CASE
         WHEN ARRAY_CONTAINS(COLLECT_LIST(RAISE_ESTR), 'Y')
             THEN 1
         ELSE 0
      END  AS ESTR_RAISED_IND
FROM
(
    SELECT
        *
        , CAST(from_unixtime(unix_timestamp(date_1, 'dd-MMM-yy'), 'yyyy-MM-dd') AS DATE) AS review_date
    FROM `dataiku_db`.`aar_entities_estr_tagging_copy`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) a

GROUP BY gcif, ucif;
```

### compute_MISSING_CA_TXN

- **Files:** `recipes/compute_MISSING_CA_TXN.hive`, `recipes/compute_MISSING_CA_TXN.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_ACCT_REL_DLY_SNAP`
- **Outputs:** `MISSING_CA_TXN`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_MISSING_CA_TXN.hive`

```sql
SELECT
    `cal_dt`,
    `me_dt`,
    `gcif`,
    `ucif`,
    `wrkf_id`,
    `cust_id`,
    `rview_prd`,
    `nm`,
    `v_prty_clas`,
    `txn_strt_dt`,
    `txn_end_dt`,
    `prior_12m_strt_dt`,
    `prior_12m_end_dt`,
    `acct_id`,
    `acct_num`,
    `acct_type`,
    `acct_sub_type`,
    `acct_sts`,
    `acct_clsd_ind`,
    `acct_clsd_dt`,
    `acct_opnd_dt`,
    `acct_age_days`,
    `prod_id`,
    `prod_level4_desc`,
    `prod_level5_desc`,
    `bal_oust_amt`,
    `anl_adb`,
    `prod_hldng_type`,
    `acct_incl_ind`
  FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
WHERE ${DKU_PARTITION_FILTER_CUST_ACCT_REL_DLY_SNAP}
and acct_num in ('562076531355',
'560193100454',
'564128683307',
'557223116148',
'552077459099',
'514244121293',
'560072639650',
'512884006614',
'506221441258',
'560166004676',
'501208083131',
'556114516267',
'512398040470',
'562674210669',
'556093315510',
'8074190060',
'561127207120',
'501628314774',
'556039082415',
'508056668286',
'554053655598',
'564128672979',
'501048339691',
'512978020027',
'558145000461',
'551427130552',
'12110113945',
'514075625809',
'554110520201',
'561051282591',
'512772310514',
'512240621256',
'4021460636',
'556226401177',
'507246230149',
'512268568457',
'553104626278',
'512398030051',
'552095299125',
'512473103767',
'12222412135',
'558211300343',
'551463109713',
'557380453003',
'553104201666',
'558097054825',
'512718100128',
'551212658310',
'558257001032',
'512307621420',
'562339419862',
'556093329565',
'510161023496',
'508029133369',
'559021605009',
'514253407862',
'501422220405',
'556114531493',
'554035300414',
'558060503898',
'14404600025',
'556039055401',
'562375405231',
'562263540950',
'564070635535',
'562508565900',
'562666064757',
'508467101251',
'552107710047',
'564397163108',
'569963001534',
'505019828089',
'562982037892',
'556011172648',
'554110564257',
'564191021462',
'564481439045',
'562237027598',
'561284080355',
'512464607768',
'562889156640',
'556123527428',
'511289079651',
'562188339846',
'11056403095',
'561118058068',
'562188354098',
'562496116601',
'501132135371',
'514392514376',
'12316200449',
'562188311078',
'562384578952',
'564221635027',
'551276073462',
'562393511789',
'501208660304',
'557223118959',
'1066682220',
'13014414804',
'552219004691',
'507303672115',
'558033611176',
'558293718917',
'554053613714',
'2120361561',
'551276099680',
'560139310323',
'508207406970',
'501413100154',
'508113801811',
'555135111202',
'513014018306',
'562843505757',
'554110520196',
'564324610591',
'702090000209',
'557223108106',
'514392205133',
'552077409168',
'558417512125',
'558136009403',
'512192033875',
'564119456486')
```

### compute_mo_acct_bal_hive

- **Files:** `recipes/compute_mo_acct_bal_hive.json`, `recipes/compute_mo_acct_bal_hive.sql`
- **Type / engine:** sql_query
- **Inputs:** `MO_ACCT_BAL`
- **Outputs:** `mo_acct_bal_hive`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_mo_acct_bal_hive.sql`

```sql
SELECT
    "me_dt",
    "ACCT_ID",
    "ME_DT",
    "BUSN_SEGMT_ID",
    "LN_OF_BUS_ID",
    "PROD_ID",
    "CURY_CD",
    "PRMRY_CUST_ID",
    "BAL_OUTST_AMT",
    "BAL_OUTST_GLOBL_AMT",
    "DR_CR_IND",
    "RECORD_DELETED_FLAG"

  FROM "MY_EPRD2_VR_CDM"."MO_ACCT_BAL"
  WHERE me_dt = '${fcc_txn_end_date}' ;
```

### compute_mo_acct_lmt_hive

- **Files:** `recipes/compute_mo_acct_lmt_hive.json`, `recipes/compute_mo_acct_lmt_hive.sql`
- **Type / engine:** sql_query
- **Inputs:** `MO_ACCT_LMT`
- **Outputs:** `mo_acct_lmt_hive`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_mo_acct_lmt_hive.sql`

```sql
SELECT
    cal_dt
    , acct_id
    , cury_cd
    , shr_lmt_ind
    , prod_id
    , prmry_cust_id
    , CR_LMT_APPR_AMT
    , CR_LMT_APPR_GLOBL_AMT
    , CR_LMT_UTILISED_AMT
    , CR_LMT_UTILISED_GLOBL_AMT
    , RECORD_DELETED_FLAG
FROM MY_EPRD2_VR_CDM.MO_ACCT_LMT
WHERE cal_dt = '${fcc_txn_end_date}'
;
```

### compute_prod_mo_snap_hive_uat

- **Files:** `recipes/compute_prod_mo_snap_hive_uat.json`, `recipes/compute_prod_mo_snap_hive_uat.sql`
- **Type / engine:** sql_query
- **Inputs:** `PROD_MO_SNAP_UAT`
- **Outputs:** `prod_mo_snap_hive_uat`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.sql`

```sql
SELECT
  *
FROM
(
  SELECT DISTINCT
    PROD_ID
    , HIERY_TYPE
    , PROD_CD
    , PROD_DESC
    , PROD_LEVEL5_DESC
    , PROD_CD_LEVEL5
    , PROD_LEVEL4_DESC
    , PROD_CD_LEVEL4
    , PROD_LEVEL3_DESC
    , PROD_CD_LEVEL3
    , PROD_LEVEL2_DESC
    , PROD_CD_LEVEL2
    , PROD_LEVEL1_DESC
    , PROD_CD_LEVEL1
    , PROD_LEVEL0_DESC
    , PROD_CD_LEVEL0
    , START_TS
    , END_TS
    , START_DATE
    , END_DATE
    , ROW_NUMBER() OVER (PARTITION BY PROD_ID ORDER BY START_DATE DESC, END_DATE DESC) AS RN
  FROM
    "MY_EPRD2_VR_CDM"."PROD_MO_SNAP"
  WHERE me_dt= '2026-09-30'
) a
WHERE
  RN = 1
  -- AND PRODUCT_HOLDING_CATEGORY IS NOT NULL
-- The prod_id is a unique key, so why are we doing row_num and parititons. This is additional processing overhead for no reason.
```

### compute_review_acct_uat

- **Files:** `recipes/compute_review_acct_uat.hive`, `recipes/compute_review_acct_uat.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_PRFL_DLY_SNAP`, `acct_mo_snap_hive_uat`
- **Outputs:** `review_acct_uat`
- **Partition dependencies:** all_available day→None; all_available month→None; all_available year→None

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_review_acct_uat.hive`

```sql
SELECT
    cust_info.cal_dt
    , cust_info.`TXN_STRT_DT`
    , cust_info.`TXN_END_DT`
    , cust_info.`gcif`
    , cust_info.`ucif`
    , cust_info.`cust_id`
    , cust_info.`nm`
    , acct.acct_id
   , acct.acct_num
   , acct.acct_type
   , acct.acct_sts
   , acct.acct_clsd_ind
   , acct.acct_opnd_dt
   , acct.acct_clsd_dt
   , acct.acct_sub_type
   , acct.prmry_cust_id
   , acct.prod_id
FROM
(
    SELECT *
    FROM dataiku_db.${projectKey}_CUST_PRFL_DLY_SNAP
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust_info
LEFT JOIN
(
    SELECT
        acct_id
       , acct_num
       , acct_type
       , acct_sts
       , acct_clsd_ind
       , acct_opnd_dt
       , acct_clsd_dt
       , acct_sub_type
       , prmry_cust_id
       , prod_id
    -- SM: UAT workaround
    -- FROM `my_eprd_td_hdp_transit`.`acct_mo_snap`
    FROM `dataiku_db`.`aar_entities_acct_mo_snap_hive_uat`
) acct
ON cust_info.cust_id = acct.prmry_cust_id
```

### compute_review_acct_uat_teradata

- **Files:** `recipes/compute_review_acct_uat_teradata.json`, `recipes/compute_review_acct_uat_teradata.py`
- **Type / engine:** python
- **Inputs:** `review_acct_uat`
- **Outputs:** `review_acct_uat_teradata`

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_review_acct_uat_teradata.py`

```python
# -*- coding: utf-8 -*-

import dataiku
import pandas as pd, numpy as np
from dataiku import pandasutils as pdu

# Read recipe inputs

review_acct_uat = dataiku.Dataset("review_acct_uat")
review_acct_uat_df = review_acct_uat.get_dataframe()


# Write recipe outputs

review_acct_uat_teradata = dataiku.Dataset("review_acct_uat_teradata")
review_acct_uat_teradata.write_with_schema(review_acct_uat_df)
```

### compute_SA1_Test

- **Files:** `recipes/compute_SA1_Test.hive`, `recipes/compute_SA1_Test.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_ACCT_REL_DLY_SNAP`, `si106006_svg_safjrn`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`
- **Outputs:** `SA1_Test`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_SA1_Test.hive`

```sql
SELECT
    cust_acct.cal_dt
    , rview_prd
    , DATE_FORMAT(svg.txn_dt, 'yyyy-MM') AS RVIEW_MO
    , txn_id
    , txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(txn_dt,' ',txn_time),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , cust_acct.gcif
    , cust_acct.ucif
    , cust_acct.cust_id
    , cust_acct.wrkf_id

    , cust_acct.acct_id
    , cust_acct.acct_num
    , cust_acct.acct_age_days
    , cust_acct.acct_sub_type
    , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(svg.cntpty, '')), '*', ''), '\\s+', ' ')) AS cntpty
    , svg.dr_cr_ind
    , svg.txn_cat
    , txn_desc
    , txn_cd -- delete later
    , svg.amt

    , CASE
        WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
        ELSE 0
    END AS STATUTORY_PAY_IND
    , CASE
        WHEN txn_desc RLIKE 'QR CASH REWARDS'
            THEN 1
        ELSE 0
    END AS QR_CASH_IND
    , CASE
        WHEN txn_desc RLIKE 'AMANAH SAHAM'
        OR cntpty RLIKE 'AMANAH SAHAM'
            THEN 1
        ELSE 0
    END AS AMANAH_SAHAM_IND
    , CASE
        WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1
        ELSE 0
     END AS FRGN_TXN_IND

     , CASE
          WHEN txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
       END AS SENS_GMBL_MAN_IND
    , CASE
        WHEN txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE
         WHEN cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE
        WHEN bank_origin_cd.tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
     , bank_origin_cd.tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE
         WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND

    , CASE
        WHEN TXN_CAT IN
            (    --CA
                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'
                -- SA
                , 'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT'
            )
            THEN 1 ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
         WHEN dr_cr_ind = 'D' --review
         AND
         (
             TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
             THEN 1
         ELSE 0
      END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
             THEN 1
         ELSE 0
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
        WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
        ELSE 0
     END AS CASH_WDRW_IND
    , CASE
        WHEN TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1
        ELSE 0
     END AS CASH_DEP_IND
    , CASE
        WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
        ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
            THEN 1
        ELSE 0
     END AS INVESTMENT_DESC_IND
    , remt_join_key
FROM
(
    SELECT
        cal_dt
        , rview_prd
        , gcif
        , ucif
        , cust_id
        , nm
        , wrkf_id
        , acct_id
        , acct_num
        , acct_sub_type
        , txn_strt_dt
        , txn_end_dt
        , acct_age_days
    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND `prod_hldng_type` = 'CASA'
    AND ACCT_INCL_IND = 1
    AND prod_level4_desc = 'Savings'
) cust_acct

INNER JOIN
    (
        SELECT
            tran_src_cd_id as txn_id
            , jacct as acct_num
            , DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
            , jtime as txn_time
            , jtamt as amt
            , jsdrname as cntpty
            , jcid as DR_CR_IND
            , jtcdesc as txn_cat
            , jcode as txn_cd
            , UPPER(CONCAT_WS(' ', TRIM(jdesc) , TRIM(jpymtdtl) , TRIM(jcustref))) as txn_desc
            , jcid
            , jdesc as remt_join_key
        FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
        WHERE jcid <> 'I'
        AND
            -- 1. Full years in between (e.g. all of 2025)
            (
                year > '${p12m_fcc_txn_start_year}'
                AND year < '${fcc_txn_end_year}'
            )
            OR
            -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
            (
                '${p12m_fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${p12m_fcc_txn_start_year}' AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
                )
            )
    ) svg
    ON cust_acct.acct_num = svg.acct_num

CROSS JOIN
(
    SELECT
        CASE
            WHEN COUNT(
                CASE
                    WHEN kw.category = 'Illegal Gambling'
                     AND TRIM(
                         COALESCE(kw.sensitive_keywords, '')
                     ) <> ''
                    THEN 1
                END
            ) > 0

            THEN CONCAT_WS(
                '|',
                COLLECT_LIST(
                    CASE
                        WHEN kw.category = 'Illegal Gambling'
                         AND TRIM(
                             COALESCE(kw.sensitive_keywords, '')
                         ) <> ''
                        THEN kw.sensitive_keywords
                    END
                )
            )
            ELSE NULL
        END AS sens_illegal_gmbl_man_ind,

        CASE
            WHEN COUNT(
                CASE
                    WHEN kw.category = 'Legal Gambling Counterparty'
                     AND TRIM(
                         COALESCE(kw.sensitive_keywords, '')
                     ) <> ''
                    THEN 1
                END
            ) > 0

            THEN CONCAT_WS(
                '|',
                COLLECT_LIST(
                    CASE
                        WHEN kw.category = 'Legal Gambling Counterparty'
                         AND TRIM(
                             COALESCE(kw.sensitive_keywords, '')
                         ) <> ''
                        THEN kw.sensitive_keywords
                    END
                )
            )
            ELSE NULL
        END AS sens_legal_gmbl_man_cntpty_ind

    FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

    INNER JOIN
    (
        SELECT
            MAX(
                CONCAT_WS(
                    '-',
                    year,
                    LPAD(month, 2, '0'),
                    LPAD(day, 2, '0')
                )
            ) AS max_partition

        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
    ) latest

        ON kw.year = SUBSTR(latest.max_partition, 1, 4)

       AND LPAD(kw.month, 2, '0') =
           SUBSTR(latest.max_partition, 6, 2)

       AND LPAD(kw.day, 2, '0') =
           SUBSTR(latest.max_partition, 9, 2)

    WHERE kw.v_party_class = 'O'

) sens_kw

LEFT JOIN
(
    SELECT
        bank_origin_cd.tran_cd,
        bank_origin_cd.tran_desc

    FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
         bank_origin_cd
    INNER JOIN
    (
        SELECT
            MAX(
                CONCAT_WS(
                    '-',
                    year,
                    LPAD(month, 2, '0'),
                    LPAD(day, 2, '0')
                )
            ) AS max_partition

        FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
    ) latest
        ON bank_origin_cd.year =
           SUBSTR(latest.max_partition, 1, 4)

       AND LPAD(bank_origin_cd.month, 2, '0') =
           SUBSTR(latest.max_partition, 6, 2)

       AND LPAD(bank_origin_cd.day, 2, '0') =
           SUBSTR(latest.max_partition, 9, 2)
    WHERE bank_origin_cd.prod_chnl = 'SA'

) bank_origin_cd
ON svg.txn_cd = bank_origin_cd.tran_cd;
```

### compute_SA2_Test

- **Files:** `recipes/compute_SA2_Test.hive`, `recipes/compute_SA2_Test.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `si943001_ref_fcc_bank_origin_txn_code`, `si943004_ref_fcc_sensitive_kw`, `si106006_svg_safjrn`, `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`
- **Outputs:** `SA2_Test`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_SA2_Test.hive`

```sql
SELECT
    core.cal_dt
    --, core.rview_prd
    , DATE_FORMAT(core.txn_dt, 'yyyy-MM') AS RVIEW_MO
    , core.txn_id
    , core.txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(core.txn_dt,' ',txn_time),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , core.gcif
    , core.ucif
    , core.cust_id
    , core.wrkf_id
    , core.acct_id
    , core.acct_num
    , core.acct_age_days
    , core.acct_sub_type
    , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(core.cntpty, '')), '*', ''), '\\s+', ' ')) AS cntpty
    , core.dr_cr_ind
    , core.txn_cat
    , core.txn_desc
    , core.txn_cd -- delete later
    , core.amt

    , CASE
        WHEN core.txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        OR core.cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
        ELSE 0
    END AS STATUTORY_PAY_IND
    , CASE
        WHEN core.txn_desc RLIKE 'QR CASH REWARDS'
            THEN 1
        ELSE 0
    END AS QR_CASH_IND
    , CASE
        WHEN core.txn_desc RLIKE 'AMANAH SAHAM'
        OR core.cntpty RLIKE 'AMANAH SAHAM'
            THEN 1
        ELSE 0
    END AS AMANAH_SAHAM_IND
    , CASE
        WHEN core.txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR core.txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR core.cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1
        ELSE 0
     END AS FRGN_TXN_IND

     , CASE
          WHEN core.txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
       END AS SENS_GMBL_MAN_IND
    , CASE
        WHEN core.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN core.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN core.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN core.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN core.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN core.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN core.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN core.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN core.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN core.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN core.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN core.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN core.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN core.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN core.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN core.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN core.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN core.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN core.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE
         WHEN core.cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN core.amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE
        WHEN core.tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
     , core.tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE
         WHEN core.txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND

    , CASE
        WHEN core.TXN_CAT IN
            (    --CA
                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'
                -- SA
                , 'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT'
            )
            THEN 1 ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN core.txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
         WHEN core.dr_cr_ind = 'D' --review
         AND
         (
             TRIM(UPPER(core.txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             OR TRIM(UPPER(core.TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
             THEN 1
         ELSE 0
      END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(core.TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
             THEN 1
         ELSE 0
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
        WHEN TRIM(UPPER(core.txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
        ELSE 0
     END AS CASH_WDRW_IND
    , CASE
        WHEN core.TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1
        ELSE 0
     END AS CASH_DEP_IND
    , CASE
        WHEN core.TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
        ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN core.TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
            THEN 1
        ELSE 0
     END AS INVESTMENT_DESC_IND
    , core.remt_join_key
FROM
(SELECT
    cust_acct.cal_dt
    --,cust_acct.rview_prd
    ,cust_acct.gcif
    ,cust_acct.ucif
    ,cust_acct.cust_id
    --,cust_acct.nm
    ,cust_acct.wrkf_id
    ,cust_acct.acct_id
    ,cust_acct.acct_num
    ,cust_acct.acct_sub_type
    --,cust_acct.txn_strt_dt
    --,cust_acct.txn_end_dt
    ,cust_acct.acct_age_days
    ,svg.tran_src_cd_id as txn_id
    ,DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(svg.jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
    ,svg.jtime as txn_time
    ,svg.jtamt as amt
    ,svg.jsdrname as cntpty
    ,svg.jcid as DR_CR_IND
    ,svg.jtcdesc as txn_cat
    ,svg.jcode as txn_cd
    ,UPPER(CONCAT_WS(' ', TRIM(svg.jdesc) , TRIM(svg.jpymtdtl) , TRIM(svg.jcustref))) as txn_desc
    ,svg.jcid
    ,svg.jdesc as remt_join_key
    ,sens_kw.sens_illegal_gmbl_man_ind
    ,sens_kw.sens_legal_gmbl_man_cntpty_ind
    ,bank_origin_cd.tran_cd
    ,bank_origin_cd.tran_desc
FROM
    (
        SELECT
            cal_dt
            --,rview_prd
            ,gcif
            ,ucif
            ,wrkf_id as cust_id
            --,nm
            ,wrkf_id
            ,acct_id
            ,acct_num
            ,acct_sub_type
            --,txn_strt_dt
            --,txn_end_dt
            ,acct_age_days
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND `prod_hldng_type` = 'CASA'
        AND ACCT_INCL_IND = 1
        --AND prod_level4_desc = 'Savings'
    ) cust_acct

    INNER JOIN
        (
            SELECT
                tran_src_cd_id
                ,jacct
                ,jdate
                ,jtime
                ,jtamt
                ,jsdrname
                ,jcid
                ,jtcdesc
                ,jcode
                ,jpymtdtl
                ,jcustref
                ,jdesc
            FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
            WHERE jcid <> 'I'
            AND
            (
                -- 1. Full years in between (e.g. all of 2025)
                (
                    year > '${p12m_fcc_txn_start_year}'
                    AND year < '${fcc_txn_end_year}'
                )
                OR
                -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
                (
                    '${p12m_fcc_txn_start_year}' < '${fcc_txn_end_year}'
                    AND
                    (
                        (
                            year = '${p12m_fcc_txn_start_year}'
                            AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0')
                        )
                        OR
                        (
                            year = '${fcc_txn_end_year}'
                            AND month <= LPAD('${fcc_txn_end_month}', 2, '0')
                        )
                    )
                )
            )
        ) svg
        ON cust_acct.acct_num = svg.jacct

    CROSS JOIN
    (
        SELECT
            CASE
                WHEN COUNT(
                    CASE
                        WHEN kw.category = 'Illegal Gambling'
                         AND TRIM(
                             COALESCE(kw.sensitive_keywords, '')
                         ) <> ''
                        THEN 1
                    END
                ) > 0

                THEN CONCAT_WS(
                    '|',
                    COLLECT_LIST(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN kw.sensitive_keywords
                        END
                    )
                )
                ELSE NULL
            END AS sens_illegal_gmbl_man_ind,

            CASE
                WHEN COUNT(
                    CASE
                        WHEN kw.category = 'Legal Gambling Counterparty'
                         AND TRIM(
                             COALESCE(kw.sensitive_keywords, '')
                         ) <> ''
                        THEN 1
                    END
                ) > 0

                THEN CONCAT_WS(
                    '|',
                    COLLECT_LIST(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN kw.sensitive_keywords
                        END
                    )
                )
                ELSE NULL
            END AS sens_legal_gmbl_man_cntpty_ind

        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

        INNER JOIN
        (
            SELECT
                MAX(
                    CONCAT_WS(
                        '-',
                        year,
                        LPAD(month, 2, '0'),
                        LPAD(day, 2, '0')
                    )
                ) AS max_partition

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
        ) latest

            ON kw.year = SUBSTR(latest.max_partition, 1, 4)

           AND LPAD(kw.month, 2, '0') =
               SUBSTR(latest.max_partition, 6, 2)

           AND LPAD(kw.day, 2, '0') =
               SUBSTR(latest.max_partition, 9, 2)

        WHERE kw.v_party_class = 'O'

    ) sens_kw

    LEFT JOIN
    (
        SELECT
            bank_origin_cd.tran_cd,
            bank_origin_cd.tran_desc

        FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
             bank_origin_cd
        INNER JOIN
        (
            SELECT
                MAX(
                    CONCAT_WS(
                        '-',
                        year,
                        LPAD(month, 2, '0'),
                        LPAD(day, 2, '0')
                    )
                ) AS max_partition

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
        ) latest
            ON bank_origin_cd.year =
               SUBSTR(latest.max_partition, 1, 4)

           AND LPAD(bank_origin_cd.month, 2, '0') =
               SUBSTR(latest.max_partition, 6, 2)

           AND LPAD(bank_origin_cd.day, 2, '0') =
               SUBSTR(latest.max_partition, 9, 2)
        WHERE bank_origin_cd.prod_chnl = 'SA'

    ) bank_origin_cd
    ON svg.jcode = bank_origin_cd.tran_cd
)core;
```

### compute_SA3_Test

- **Files:** `recipes/compute_SA3_Test.hive`, `recipes/compute_SA3_Test.json`
- **Type / engine:** hive / HIVESERVER2
- **Inputs:** `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`, `si106006_svg_safjrn`
- **Outputs:** `SA3_Test`
- **Partition dependencies:** equals day→day; equals month→month; equals year→year

**File:** `Documents/aar_project/aar_entities/production/recipes/compute_SA3_Test.hive`

```sql
SELECT
    core.cal_dt
    --, core.rview_prd
    , DATE_FORMAT(core.txn_dt, 'yyyy-MM') AS RVIEW_MO
    , core.txn_id
    , core.txn_dt
    , CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(core.txn_dt,' ',txn_time),'ddMMyy HHmmss')) AS TIMESTAMP) AS TXN_DTTM
    , 'SAVING' as chnl
    , core.gcif
    , core.ucif
    , core.cust_id
    , core.wrkf_id
    , core.acct_id
    , core.acct_num
    , core.acct_age_days
    , core.acct_sub_type
    , TRIM(REGEXP_REPLACE(REPLACE(UPPER(COALESCE(core.cntpty, '')), '*', ''), '\\s+', ' ')) AS cntpty
    , core.dr_cr_ind
    , core.txn_cat
    , core.txn_desc
    , core.txn_cd -- delete later
    , core.amt

    , CASE
        WHEN core.txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
        OR core.cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'
            THEN 1
        ELSE 0
    END AS STATUTORY_PAY_IND
    , CASE
        WHEN core.txn_desc RLIKE 'QR CASH REWARDS'
            THEN 1
        ELSE 0
    END AS QR_CASH_IND
    , CASE
        WHEN core.txn_desc RLIKE 'AMANAH SAHAM'
        OR core.cntpty RLIKE 'AMANAH SAHAM'
            THEN 1
        ELSE 0
    END AS AMANAH_SAHAM_IND
    , CASE
        WHEN core.txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR core.txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
        OR core.cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b'
            THEN 1
        ELSE 0
     END AS FRGN_TXN_IND

     , CASE
          WHEN core.txn_desc RLIKE CONCAT('\\b(', sens_illegal_gmbl_man_ind, ')\\b')
              THEN 1
          ELSE 0
       END AS SENS_GMBL_MAN_IND
    , CASE
        WHEN core.txn_desc RLIKE '\\bBAJU\\b' THEN 'BAJU'
        WHEN core.txn_desc RLIKE '\\bONG\\b' THEN 'ONG'
        WHEN core.txn_desc RLIKE '\\bLUCK\\b' THEN 'LUCK'
        WHEN core.txn_desc RLIKE '\\b888\\b' THEN '888'
        WHEN core.txn_desc RLIKE '\\bKASUT\\b' THEN 'KASUT'
        WHEN core.txn_desc RLIKE '\\bAYAM\\b' THEN 'AYAM'
        WHEN core.txn_desc RLIKE '\\bOK\\b' THEN 'OK'
        WHEN core.txn_desc RLIKE '\\bWINNER\\b' THEN 'WINNER'
        WHEN core.txn_desc RLIKE '\\bCOIN\\b' THEN 'COIN'
        WHEN core.txn_desc RLIKE '\\bREZEKI\\b' THEN 'REZEKI'
        WHEN core.txn_desc RLIKE '\\bBOLA\\b' THEN 'BOLA'
        WHEN core.txn_desc RLIKE '\\bWIN\\b' THEN 'WIN'
        WHEN core.txn_desc RLIKE '\\bBABI\\b' THEN 'BABI'
        WHEN core.txn_desc RLIKE '\\bABC\\b' THEN 'ABC'
        WHEN core.txn_desc RLIKE '\\b123\\b' THEN '123'
        WHEN core.txn_desc RLIKE '\\bSIAL\\b' THEN 'SIAL'
        WHEN core.txn_desc RLIKE '\\bIN\\b' THEN 'IN'
        WHEN core.txn_desc RLIKE '\\bCUCI\\b' THEN 'CUCI'
        WHEN core.txn_desc RLIKE '\\bLUCKY\\b' THEN 'LUCKY'
     END AS SENS_GMBL_KYWD
    , CASE
         WHEN core.cntpty RLIKE CONCAT('\\b(', sens_legal_gmbl_man_cntpty_ind, ')\\b')
             THEN 1
         ELSE 0
     END AS sens_legal_gmbl_man_cntpty_ind
    , CASE WHEN core.amt < 100 THEN 1 ELSE 0 END AS SMALL_TXN_IND
    , CASE
        WHEN core.tran_cd IS NOT NULL
            THEN 1
        ELSE 0
     END AS BANK_INIT_MAN_IND
     , core.tran_desc as BANK_INIT_MAN_DESC
     , NULL AS REVERSAL_CD
     , 0 AS REVERSAL_IND
     , 1 AS MONETARY_TXN_IND
     , CASE
         WHEN core.txn_desc RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
             THEN 1
         ELSE 0
      END AS INTERNAL_TRANSFERS_DESC_IND

    , CASE
        WHEN core.TXN_CAT IN
            (    --CA
                'WITHDRAWAL/FASTCASH'
                , 'ATM WITHDRAWAL'
                , 'CARDLESS WITHDRAWAL'
                , 'CASH WITHDRAWAL'
                , 'MISC CASH WITHDRAWAL'
                , 'TRANSFER FR A/C'
                , 'INWARD CLEARING CHQ DEBIT'
                , 'CDM CASH DEPOSIT'
                , 'TRANSFER TO A/C'
                , 'INTER-BANK PAYMENT INTO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHEQUE DEPOSIT'
                , 'CMS - CR PYMT MARS'
                -- SA
                , 'CASH WITHDRAWAL'
                , 'TRANSFER FROM A/C'
                , 'IBK FUND TFR FR A/C'
                , 'FUND TRANSFER TO A/C'
                , 'TRANSFER TO A/C'
                , 'IBK FUND TFR TO A/C'
                , 'CLEARING CHQ DEP'
                , 'HOUSE CHQ DEPOSIT'
            )
            THEN 1 ELSE 0
     END AS PASSTHROUGH_TXN_CAT_INCL_IND
    , CASE
        WHEN core.txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS')
            THEN 1
        ELSE 0
     END AS NEW_ACCT_CR_TXN_CAT_INCL_IND
    , CASE
         WHEN core.dr_cr_ind = 'D' --review
         AND
         (
             TRIM(UPPER(core.txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
             OR TRIM(UPPER(core.TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'
         )
             THEN 1
         ELSE 0
      END AS UTIL_DR_IND
    , CASE
         WHEN TRIM(UPPER(core.TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b'
             THEN 1
         ELSE 0
      END AS BR10_DR_TXN_CAT_INCL_IND
    , CASE
        WHEN TRIM(UPPER(core.txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL')
            THEN 1
        ELSE 0
     END AS CASH_WDRW_IND
    , CASE
        WHEN core.TXN_CAT = 'CDM CASH DEPOSIT'
            THEN 1
        ELSE 0
     END AS CASH_DEP_IND
    , CASE
        WHEN core.TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS')
            THEN 1
        ELSE 0
     END AS BR1_CR_TXN_CAT_INCL_IND
    , CASE
        WHEN core.TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'
            THEN 1
        ELSE 0
     END AS INVESTMENT_DESC_IND
    , core.remt_join_key
FROM
(SELECT
    cust_acct.cal_dt
    --,cust_acct.rview_prd
    ,cust_acct.gcif
    ,cust_acct.ucif
    ,cust_acct.cust_id
    --,cust_acct.nm
    ,cust_acct.wrkf_id
    ,cust_acct.acct_id
    ,cust_acct.acct_num
    ,cust_acct.acct_sub_type
    --,cust_acct.txn_strt_dt
    --,cust_acct.txn_end_dt
    ,cust_acct.acct_age_days
    ,svg.tran_src_cd_id as txn_id
    ,DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(svg.jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') as txn_dt
    ,svg.jtime as txn_time
    ,svg.jtamt as amt
    ,svg.jsdrname as cntpty
    ,svg.jcid as DR_CR_IND
    ,svg.jtcdesc as txn_cat
    ,svg.jcode as txn_cd
    ,UPPER(CONCAT_WS(' ', TRIM(svg.jdesc) , TRIM(svg.jpymtdtl) , TRIM(svg.jcustref))) as txn_desc
    ,svg.jcid
    ,svg.jdesc as remt_join_key
    ,sens_kw.sens_illegal_gmbl_man_ind
    ,sens_kw.sens_legal_gmbl_man_cntpty_ind
    ,bank_origin_cd.tran_cd
    ,bank_origin_cd.tran_desc
FROM
    (
        SELECT
            cal_dt
            --,rview_prd
            ,gcif
            ,ucif
            ,wrkf_id as cust_id
            --,nm
            ,wrkf_id
            ,acct_id
            ,acct_num
            ,acct_sub_type
            --,txn_strt_dt
            --,txn_end_dt
            ,acct_age_days
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND `prod_hldng_type` = 'CASA'
        AND ACCT_INCL_IND = 1
        --AND prod_level4_desc = 'Savings'
    ) cust_acct

    INNER JOIN
        (
            SELECT
                tran_src_cd_id
                ,jacct
                ,jdate
                ,jtime
                ,jtamt
                ,jsdrname
                ,jcid
                ,jtcdesc
                ,jcode
                ,jpymtdtl
                ,jcustref
                ,jdesc
            FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
            WHERE jcid <> 'I'
            AND
            (
                -- 1. Full years in between (e.g. all of 2025)
                (
                    year > '2025'
                    AND year < '2026'
                )
                OR
                -- 3. Start year from start month + end year up to end month SM: COVERS 2024 & 2026
                (
                    '2025' < '2026'
                    AND
                    (
                        (
                            year = '2025'
                            AND month >= LPAD('08', 2, '0')
                        )
                        OR
                        (
                            year = '$2026'
                            AND month <= LPAD('07', 2, '0')
                        )
                    )
                )
            )
        ) svg
        ON cust_acct.acct_num = svg.jacct

    CROSS JOIN
    (
        SELECT
            CASE
                WHEN COUNT(
                    CASE
                        WHEN kw.category = 'Illegal Gambling'
                         AND TRIM(
                             COALESCE(kw.sensitive_keywords, '')
                         ) <> ''
                        THEN 1
                    END
                ) > 0

                THEN CONCAT_WS(
                    '|',
                    COLLECT_LIST(
                        CASE
                            WHEN kw.category = 'Illegal Gambling'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN kw.sensitive_keywords
                        END
                    )
                )
                ELSE NULL
            END AS sens_illegal_gmbl_man_ind,

            CASE
                WHEN COUNT(
                    CASE
                        WHEN kw.category = 'Legal Gambling Counterparty'
                         AND TRIM(
                             COALESCE(kw.sensitive_keywords, '')
                         ) <> ''
                        THEN 1
                    END
                ) > 0

                THEN CONCAT_WS(
                    '|',
                    COLLECT_LIST(
                        CASE
                            WHEN kw.category = 'Legal Gambling Counterparty'
                             AND TRIM(
                                 COALESCE(kw.sensitive_keywords, '')
                             ) <> ''
                            THEN kw.sensitive_keywords
                        END
                    )
                )
                ELSE NULL
            END AS sens_legal_gmbl_man_cntpty_ind

        FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw kw

        INNER JOIN
        (
            SELECT
                MAX(
                    CONCAT_WS(
                        '-',
                        year,
                        LPAD(month, 2, '0'),
                        LPAD(day, 2, '0')
                    )
                ) AS max_partition

            FROM my_eprd_tb_si.si943004_ref_fcc_sensitive_kw
        ) latest

            ON kw.year = SUBSTR(latest.max_partition, 1, 4)

           AND LPAD(kw.month, 2, '0') =
               SUBSTR(latest.max_partition, 6, 2)

           AND LPAD(kw.day, 2, '0') =
               SUBSTR(latest.max_partition, 9, 2)

        WHERE kw.v_party_class = 'O'

    ) sens_kw

    LEFT JOIN
    (
        SELECT
            bank_origin_cd.tran_cd,
            bank_origin_cd.tran_desc

        FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
             bank_origin_cd
        INNER JOIN
        (
            SELECT
                MAX(
                    CONCAT_WS(
                        '-',
                        year,
                        LPAD(month, 2, '0'),
                        LPAD(day, 2, '0')
                    )
                ) AS max_partition

            FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
        ) latest
            ON bank_origin_cd.year =
               SUBSTR(latest.max_partition, 1, 4)

           AND LPAD(bank_origin_cd.month, 2, '0') =
               SUBSTR(latest.max_partition, 6, 2)

           AND LPAD(bank_origin_cd.day, 2, '0') =
               SUBSTR(latest.max_partition, 9, 2)
        WHERE bank_origin_cd.prod_chnl = 'SA'

    ) bank_origin_cd
    ON svg.jcode = bank_origin_cd.tran_cd
)core;
```

### compute_Sensitive_Keywords_hive

- **Files:** `recipes/compute_Sensitive_Keywords_hive.json`, `recipes/compute_Sensitive_Keywords_hive.sync`
- **Type / engine:** sync
- **Inputs:** `Sensitive_Keywords`
- **Outputs:** `Sensitive_Keywords_hive`

_No code file — sync (copy) recipe configured in JSON only._

### compute_WRTUP_REF_COPY

- **Files:** `recipes/compute_WRTUP_REF_COPY.json`, `recipes/compute_WRTUP_REF_COPY.sync`
- **Type / engine:** sync
- **Inputs:** `WRTUP_REF`
- **Outputs:** `WRTUP_REF_COPY`

_No code file — sync (copy) recipe configured in JSON only._
