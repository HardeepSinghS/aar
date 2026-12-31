# AAR_ENTITIES — Production Codebase (Dataiku)

Root: `aar_entities/production/`. Source: OneDrive `Documents/aar_project/aar_entities/production`. Every file is listed with its folder path; recipe code is included verbatim. Dataset and recipe JSON configs are condensed to the fields needed to rebuild (type, connection, table, partitioning, schema, inputs/outputs). Dataiku boilerplate (audit tags, checklists, UI metadata) is omitted.

## 1. Folder structure

```text
aar_entities/production/
├── datasets/   (137 files)
│   ├── AAR_CUST_REVIEW_SUMMARY.json
│   ├── AAR_ENT_CUST_PROFILE.json
│   ├── ACCT.json
│   ├── ACCT_MO_SNAP_MOD.json
│   ├── ACCT_MO_SNAP_UAT.json
│   ├── BUSINESS_DATE_CONTROL.json
│   ├── BUSINESS_DATE_CONTROL_HIVE.json
│   ├── CA.json
│   ├── CA2.json
│   ├── CA_12.json
│   ├── CA_3.json
│   ├── CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026.json
│   ├── CDDC_BRANCH_BUSINESS.json
│   ├── CDDC_BRANCH_BUSINESS_20261028.json
│   ├── CDDC_FINANCIAL_COMPANY.json
│   ├── CDDC_FINANCIAL_COMPANY_20261028.json
│   ├── CDDC_INFO_BUSINESS.json
│   ├── CDDC_INFO_BUSINESS_20261028.json
│   ├── CDDC_INFO_COMPANY.json
│   ├── CDDC_INFO_COMPANY_20261028.json
│   ├── CDDC_OFFICER_COMPANY.json
│   ├── CDDC_OFFICER_COMPANY_20261028.json
│   ├── CDDC_OWNER_BUSINESS.json
│   ├── CDDC_OWNER_BUSINESS_20261028.json
│   ├── CDDC_SHAREHOLDER_COMPANY.json
│   ├── CDDC_SHAREHOLDER_COMPANY_20261028.json
│   ├── CUST_ACCT_REL_DLY_SNAP.json
│   ├── CUST_ACCT_REL_DLY_SNAP_SAMPLE.json
│   ├── CUST_MO_SNAP_UAT.json
│   ├── CUST_PRFL_DLY_SNAP.json
│   ├── CUST_TAGLEVEL_COMMENT.json
│   ├── DV_TXN_DTL_CA_MOD.json
│   ├── ENT_ACCT_COMMENT.json
│   ├── ENT_ACCT_REV_REF.json
│   ├── ENT_ACCT_RISK_PRFL.json
│   ├── ENT_CUST_PRFL_DLY_SNAP.json
│   ├── ENT_CUST_RISK_PRFL.json
│   ├── ENT_DLY_ACCT_TXN_SUM.json
│   ├── ENT_DLY_CUST_TXN_SUM.json
│   ├── ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL.json
│   ├── ENT_DV_TXN_DTL.json
│   ├── ENT_DV_TXN_DTL_CA.json
│   ├── ENT_DV_TXN_DTL_NEW.json
│   ├── ENT_DV_TXN_DTL_SA.json
│   ├── ENT_GENERATED_RULE.json
│   ├── ENT_MO_ACCT_ACTV_SUM.json
│   ├── ENT_MO_DOMESTIC_CASA_TXN_SUM.json
│   ├── ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json
│   ├── ENT_MO_DOMESTIC_CA_TXN_SUM.json
│   ├── ENT_MO_DOMESTIC_CNSTY.json
│   ├── ENT_MO_DOMESTIC_SA_TXN_SUM.json
│   ├── ENT_MO_DOMESTIC_TXN_SUM.json
│   ├── ENT_MO_DOM_CNSTY.json
│   ├── ENT_MO_DOM_TXN_SUM.json
│   ├── ENT_MO_REV_ACCT_MTRC.json
│   ├── ENT_MO_SUSPC_CC_ASES.json
│   ├── ENT_MO_SUSPC_LN_HP_ASES.json
│   ├── ENT_REMT_CTRY_CNSTY.json
│   ├── ENT_REMT_CTRY_DIST_CNSTY.json
│   ├── ENT_REMT_TXN_DTL.json
│   ├── ENT_RULE_PIECE.json
│   ├── ENT_YR_DOMESTIC_CASA_TXN_SUM.json
│   ├── ENT_YR_DOMESTIC_CNSTY.json
│   ├── ENT_YR_DOM_CNSTY.json
│   ├── ENT_YR_REV_ACCT_CNTPTY_CR_RNK.json
│   ├── ENT_YR_REV_ACCT_MTRC.json
│   ├── ENT_YR_REV_CNTPTY_TXN_SUM.json
│   ├── ENT_YR_REV_CUST_CNTPTY_CR_RNK.json
│   ├── ENT_YR_REV_CUST_CNTPTY_TXN_SUM.json
│   ├── ENT_YR_REV_CUST_MTRC.json
│   ├── EXPERIAN_INFO_PROD_TEST.json
│   ├── MISSING_CA_TXN.json
│   ├── MO_ACCT_BAL.json
│   ├── MO_ACCT_LMT.json
│   ├── PROD_MO_SNAP_UAT.json
│   ├── SA1_Test.json
│   ├── SA2_Test.json
│   ├── SA3_Test.json
│   ├── Sensitive_Keywords.json
│   ├── Sensitive_Keywords_hive.json
│   ├── WRTUP_REF.json
│   ├── WRTUP_REF_COPY.json
│   ├── acct_mo_snap.json
│   ├── acct_mo_snap_hive.json
│   ├── acct_mo_snap_hive_uat.json
│   ├── annual_adb_uat.json
│   ├── cdd_mo_acct_bal.json
│   ├── chech.json
│   ├── country_list.json
│   ├── country_list_hive.json
│   ├── crr_risk_rating_approval.json
│   ├── cust_mo_snap.json
│   ├── cust_mo_snap_hive_uat.json
│   ├── cust_prfl_dly_snap_mod.json
│   ├── cust_prfl_sample.json
│   ├── eSTR_tagging.json
│   ├── eSTR_tagging_copy.json
│   ├── experian_info.json
│   ├── gcif_listing.json
│   ├── historical_estr_custlvl.json
│   ├── mo_acct_bal_hive.json
│   ├── mo_acct_bal_transit.json
│   ├── mo_acct_lmt_hive.json
│   ├── mo_acct_lmt_transit.json
│   ├── prod_mo_snap.json
│   ├── prod_mo_snap_hive_uat.json
│   ├── review_acct_uat.json
│   ├── review_acct_uat_teradata.json
│   ├── si100001_cbs_medtl.json
│   ├── si106006_svg_safjrn.json
│   ├── si109010_loan_ilaext.json
│   ├── si109012_loan_lnsext.json
│   ├── si115002_remt_fttext.json
│   ├── si115004_remt_iwttext.json
│   ├── si553001_trt_cross_reference.json
│   ├── si553004_trt_party_corp_profile.json
│   ├── si553013_trt_party_financials.json
│   ├── si553014_trt_party_global.json
│   ├── si553016_trt_party_local.json
│   ├── si553017_trt_party_party_relationship.json
│   ├── si553022_trt_party_watchlist_match.json
│   ├── si553048_trt_industry.json
│   ├── si640006_d_cpdcrd.json
│   ├── si640012_d_cpdstmt.json
│   ├── si943001_ref_fcc_bank_origin_txn_code.json
│   ├── si943001_ref_fcc_bank_origin_txn_code_1.json
│   ├── si943001_ref_fcc_bank_origin_txn_code_2.json
│   ├── si943002_cddc_aar_case_gcif.json
│   ├── si943004_ref_fcc_sensitive_kw.json
│   ├── si943006_cddc_info_company.json
│   ├── si943007_cddc_officer_company.json
│   ├── si943008_cddc_shareholder_company.json
│   ├── si943009_cddc_financial_company.json
│   ├── si943010_cddc_info_business.json
│   ├── si943013_ref_cddc_industry_type.json
│   ├── tran_ref_core.json
│   ├── workflow_instance_mgr.json
├── recipes/   (162 files)
│   ├── compute_AAR_CUST_REVIEW_SUMMARY.hive
│   ├── compute_AAR_CUST_REVIEW_SUMMARY.json
│   ├── compute_AAR_ENT_CUST_PROFILE.hive
│   ├── compute_AAR_ENT_CUST_PROFILE.json
│   ├── compute_AneValXv.json
│   ├── compute_AneValXv.py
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
│   ├── compute_CUST_ACCT_REL_DLY_SNAP.hive
│   ├── compute_CUST_ACCT_REL_DLY_SNAP.json
│   ├── compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive
│   ├── compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json
│   ├── compute_CUST_PRFL_DLY_SNAP.hive
│   ├── compute_CUST_PRFL_DLY_SNAP.json
│   ├── compute_CUST_TAGLEVEL_COMMENT.hive
│   ├── compute_CUST_TAGLEVEL_COMMENT.json
│   ├── compute_DV_TXN_DTL_CA_MOD.hive
│   ├── compute_DV_TXN_DTL_CA_MOD.json
│   ├── compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive
│   ├── compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json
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
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive
│   ├── compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json
│   ├── compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_CNSTY.hive
│   ├── compute_ENT_MO_DOMESTIC_CNSTY.json
│   ├── compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json
│   ├── compute_ENT_MO_DOMESTIC_TXN_SUM.hive
│   ├── compute_ENT_MO_DOMESTIC_TXN_SUM.json
│   ├── compute_ENT_MO_DOM_CNSTY.hive
│   ├── compute_ENT_MO_DOM_CNSTY.json
│   ├── compute_ENT_MO_DOM_TXN_SUM.hive
│   ├── compute_ENT_MO_DOM_TXN_SUM.json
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
│   ├── compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive
│   ├── compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json
│   ├── compute_ENT_YR_DOMESTIC_CNSTY.hive
│   ├── compute_ENT_YR_DOMESTIC_CNSTY.json
│   ├── compute_ENT_YR_DOM_CNSTY.hive
│   ├── compute_ENT_YR_DOM_CNSTY.json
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
│   ├── compute_EXPERIAN_INFO_PROD_TEST.hive
│   ├── compute_EXPERIAN_INFO_PROD_TEST.json
│   ├── compute_MISSING_CA_TXN.hive
│   ├── compute_MISSING_CA_TXN.json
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
│   ├── compute_acct_mo_snap_hive.json
│   ├── compute_acct_mo_snap_hive.sql
│   ├── compute_acct_mo_snap_hive_uat.json
│   ├── compute_acct_mo_snap_hive_uat.sql
│   ├── compute_annual_adb_uat.json
│   ├── compute_annual_adb_uat.sql
│   ├── compute_chech.hive
│   ├── compute_chech.json
│   ├── compute_country_list_hive.json
│   ├── compute_country_list_hive.sync
│   ├── compute_cust_mo_snap_hive_uat.json
│   ├── compute_cust_mo_snap_hive_uat.sql
│   ├── compute_cust_prfl_dly_snap_mod.hive
│   ├── compute_cust_prfl_dly_snap_mod.json
│   ├── compute_cust_prfl_sample.hive
│   ├── compute_cust_prfl_sample.json
│   ├── compute_domestic_monthly_consistent_ind_acctlevel.hive
│   ├── compute_domestic_monthly_consistent_ind_acctlevel.json
│   ├── compute_eSTR_tagging_copy.json
│   ├── compute_eSTR_tagging_copy.sync
│   ├── compute_experian_info.hive
│   ├── compute_experian_info.json
│   ├── compute_gcif_listing.json
│   ├── compute_gcif_listing.sync
│   ├── compute_historical_estr_custlvl.hive
│   ├── compute_historical_estr_custlvl.json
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
├── zones/   (25 files)
│   ├── 1H1Wrtr.json
│   ├── HDWU9D9.json
│   ├── HTZannn.json
│   ├── IP8hsQk.json
│   ├── Jk79qUK.json
│   ├── JvfIFu6.json
│   ├── NEv2Bs4.json
│   ├── QUfz3DD.json
│   ├── SKF9jRF.json
│   ├── SOUYekS.json
│   ├── Ureh1P9.json
│   ├── WdzDGsV.json
│   ├── Y04VBpe.json
│   ├── Y9rcgwX.json
│   ├── a1svzp6.json
│   ├── bzL4sWJ.json
│   ├── dTDuI1b.json
│   ├── default.json
│   ├── groRnDr.json
│   ├── omFY1DV.json
│   ├── paEAF0I.json
│   ├── puxrhPx.json
│   ├── vmgjAjK.json
│   ├── xgaIzr5.json
│   ├── ydSCrs9.json
└── variables.json
```

## 2. Project variables

**File:** `aar_entities/production/variables.json`

```json
{
    "pipeline_run_dt": "2026-12-09", 
    "pipeline_run_year": '2026', 
    "pipeline_run_month": '12', 
    "pipeline_run_day": '09', 
    "trt_party_table_day_key": "2026-07-31", 
    "fcc_txn_start_year" : "2025",
    "fcc_txn_start_month" : "08",
    "fcc_txn_start_day" : "01", 
    "fcc_txn_start_date": "2025-08-01", 
    "fcc_txn_end_year": "2026", 
    "fcc_txn_end_month" : "07",
    "fcc_txn_end_day" : "31",
    "fcc_txn_end_date": "2026-07-31",
    "cdd_mo_bal_latest_partition": "2026-07-31",
    "p12m_fcc_txn_start_date": "2024-08-01",
    "p12m_fcc_txn_start_year": "2024",
    "p12m_fcc_txn_start_month": "08",
    "p12m_fcc_txn_start_day": "01",
    "p12m_fcc_txn_end_date": "2025-07-31"
    
}
```

## 3. Zones (flow organisation)

### Zone: CNTPTY TXN
**File:** `aar_entities/production/zones/1H1Wrtr.json`

- Recipes (4): `compute_ENT_YR_REV_CNTPTY_TXN_SUM`, `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`, `compute_ENT_YR_REV_CNTPTY_CR_RNK`, `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`
- Datasets (4): `ENT_YR_REV_CNTPTY_TXN_SUM`, `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`, `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`, `ENT_YR_REV_CUST_CNTPTY_CR_RNK`

### Zone: CUST_ACCT_REL_DLY_SNAP
**File:** `aar_entities/production/zones/HDWU9D9.json`

- Recipes (1): `compute_CUST_ACCT_REL_DLY_SNAP`
- Datasets (1): `CUST_ACCT_REL_DLY_SNAP`

### Zone: SOURCE TABLES TMP - UAT
**File:** `aar_entities/production/zones/HTZannn.json`

- Recipes (6): `compute_cust_mo_snap_hive_uat`, `compute_acct_mo_snap_hive_uat`, `compute_prod_mo_snap_hive_uat`, `compute_review_acct_uat`, `compute_review_acct_uat_teradata`, `compute_annual_adb_uat`
- Datasets (9): `ACCT_MO_SNAP_UAT`, `PROD_MO_SNAP_UAT`, `CUST_MO_SNAP_UAT`, `cust_mo_snap_hive_uat`, `acct_mo_snap_hive_uat`, `prod_mo_snap_hive_uat`, `review_acct_uat`, `review_acct_uat_teradata`, `annual_adb_uat`

### Zone: SM -TEST
**File:** `aar_entities/production/zones/IP8hsQk.json`

- Recipes (1): `compute_DV_TXN_DTL_CA_MOD`
- Datasets (1): `DV_TXN_DTL_CA_MOD`

### Zone: EXPERIAN_INFO_PROD
**File:** `aar_entities/production/zones/Jk79qUK.json`

- Recipes (1): `compute_EXPERIAN_INFO_PROD_TEST`
- Datasets (1): `EXPERIAN_INFO_PROD_TEST`

### Zone: Output folder
**File:** `aar_entities/production/zones/JvfIFu6.json`

- Recipes (1): `compute_AneValXv`
- Datasets (0): —

### Zone: MO_SUSPC_LN_HP_ASES
**File:** `aar_entities/production/zones/NEv2Bs4.json`

- Recipes (1): `compute_ENT_MO_SUSPC_LN_HP_ASES`
- Datasets (1): `ENT_MO_SUSPC_LN_HP_ASES`

### Zone: EXPERIAN_INFO
**File:** `aar_entities/production/zones/QUfz3DD.json`

- Recipes (8): `compute_CDDC_BRANCH_BUSINESS`, `compute_CDDC_OFFICER_COMPANY`, `compute_CDDC_INFO_COMPANY`, `compute_CDDC_INFO_BUSINESS`, `compute_CDDC_FINANCIAL_COMPANY`, `compute_CDDC_OWNER_BUSINESS`, `compute_CDDC_SHAREHOLDER_COMPANY`, `compute_experian_info`
- Datasets (15): `CDDC_INFO_COMPANY_20261028`, `CDDC_OFFICER_COMPANY_20261028`, `CDDC_SHAREHOLDER_COMPANY_20261028`, `CDDC_INFO_BUSINESS_20261028`, `CDDC_BRANCH_BUSINESS_20261028`, `CDDC_OWNER_BUSINESS_20261028`, `CDDC_FINANCIAL_COMPANY_20261028`, `CDDC_BRANCH_BUSINESS`, `CDDC_OFFICER_COMPANY`, `CDDC_INFO_COMPANY`, `CDDC_INFO_BUSINESS`, `CDDC_FINANCIAL_COMPANY`, `CDDC_OWNER_BUSINESS`, `CDDC_SHAREHOLDER_COMPANY`, `experian_info`

### Zone: CUST_PRFL_DLY_SNAP
**File:** `aar_entities/production/zones/SKF9jRF.json`

- Recipes (1): `compute_CUST_PRFL_DLY_SNAP`
- Datasets (2): `CUST_PRFL_DLY_SNAP`, `ENT_CUST_PRFL_DLY_SNAP`

### Zone: Delete Later
**File:** `aar_entities/production/zones/SOUYekS.json`

- Recipes (14): `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM`, `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `compute_domestic_monthly_consistent_ind_acctlevel`, `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM`, `compute_cust_prfl_sample`, `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE`, `compute_ENT_MO_DOMESTIC_SA_TXN_SUM`, `compute_ENT_MO_DOMESTIC_CA_TXN_SUM`, `compute_ENT_MO_DOMESTIC_TXN_SUM`, `compute_ENT_MO_DOMESTIC_CNSTY`, `compute_ENT_YR_DOMESTIC_CNSTY`, `compute_ENT_DV_TXN_DTL`, `compute_ENT_DV_TXN_DTL_CA`, `compute_ENT_DV_TXN_DTL_SA`
- Datasets (14): `ENT_YR_DOMESTIC_CASA_TXN_SUM`, `ENT_MO_DOMESTIC_CASA_TXN_SUM`, `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`, `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP_SAMPLE`, `ENT_MO_DOMESTIC_SA_TXN_SUM`, `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_MO_DOMESTIC_CNSTY`, `ENT_YR_DOMESTIC_CNSTY`, `ENT_DV_TXN_DTL`, `ENT_DV_TXN_DTL_SA`, `ENT_DV_TXN_DTL_CA`

### Zone: END_CUST_RISK_PRFL
**File:** `aar_entities/production/zones/Ureh1P9.json`

- Recipes (1): `compute_ENT_CUST_RISK_PRFL`
- Datasets (1): `ENT_CUST_RISK_PRFL`

### Zone: ENT_MO_SUSPC_CARD_ASES
**File:** `aar_entities/production/zones/WdzDGsV.json`

- Recipes (1): `compute_ENT_MO_SUSPC_CARD_ASES`
- Datasets (1): `ENT_MO_SUSPC_CC_ASES`

### Zone: ENT_ACCT_REV_REF
**File:** `aar_entities/production/zones/Y04VBpe.json`

- Recipes (1): `compute_ENT_ACCT_REV_REF`
- Datasets (1): `ENT_ACCT_REV_REF`

### Zone: ENT_MO_ACCT_ACTV_SUM
**File:** `aar_entities/production/zones/Y9rcgwX.json`

- Recipes (0): —
- Datasets (0): —

### Zone: Consistency Zone - KIV
**File:** `aar_entities/production/zones/a1svzp6.json`

- Recipes (6): `compute_ENT_REMT_CTRY_DIST_CNSTY`, `compute_ENT_REMT_CTRY_CNSTY`, `compute_ENT_REMT_TXN_DTL`, `compute_ENT_MO_DOM_TXN_SUM`, `compute_ENT_YR_DOM_CNSTY`, `compute_ENT_MO_DOM_CNSTY`
- Datasets (6): `ENT_REMT_CTRY_CNSTY`, `ENT_REMT_CTRY_DIST_CNSTY`, `ENT_REMT_TXN_DTL`, `ENT_MO_DOM_TXN_SUM`, `ENT_YR_DOM_CNSTY`, `ENT_MO_DOM_CNSTY`

### Zone: ESTR MANUAL TMP
**File:** `aar_entities/production/zones/bzL4sWJ.json`

- Recipes (2): `compute_historical_estr_custlvl`, `compute_eSTR_tagging_copy`
- Datasets (5): `workflow_instance_mgr`, `crr_risk_rating_approval`, `eSTR_tagging_copy`, `eSTR_tagging`, `historical_estr_custlvl`

### Zone: Source Table - Manual
**File:** `aar_entities/production/zones/dTDuI1b.json`

- Recipes (4): `compute_gcif_listing`, `compute_Sensitive_Keywords_hive`, `compute_country_list_hive`, `compute_WRTUP_REF_COPY`
- Datasets (9): `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`, `gcif_listing`, `ACCT`, `Sensitive_Keywords`, `Sensitive_Keywords_hive`, `country_list`, `country_list_hive`, `WRTUP_REF`, `WRTUP_REF_COPY`

### Zone: Default
**File:** `aar_entities/production/zones/default.json`

- Recipes (0): —
- Datasets (0): —

### Zone: FINAL_OUTPUT
**File:** `aar_entities/production/zones/groRnDr.json`

- Recipes (7): `compute_ENT_GENERATED_RULE`, `compute_ENT_RULE_PIECE`, `compute_ENT_ACCT_COMMENT`, `compute_CUST_TAGLEVEL_COMMENT`, `compute_AAR_CUST_REVIEW_SUMMARY`, `compute_ENT_MO_ACCT_ACTV_SUM`, `compute_AAR_ENT_CUST_PROFILE`
- Datasets (7): `ENT_GENERATED_RULE`, `ENT_RULE_PIECE`, `ENT_ACCT_COMMENT`, `CUST_TAGLEVEL_COMMENT`, `AAR_CUST_REVIEW_SUMMARY`, `ENT_MO_ACCT_ACTV_SUM`, `AAR_ENT_CUST_PROFILE`

### Zone: Source Table - REDW
**File:** `aar_entities/production/zones/omFY1DV.json`

- Recipes (2): `compute_mo_acct_bal_hive`, `compute_mo_acct_lmt_hive`
- Datasets (36): `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL`, `si943002_cddc_aar_case_gcif`, `si553016_trt_party_local`, `si553014_trt_party_global`, `acct_mo_snap`, `si640006_d_cpdcrd`, `si640012_d_cpdstmt`, `si109010_loan_ilaext`, `si109012_loan_lnsext`, `prod_mo_snap`, `MO_ACCT_BAL`, `mo_acct_bal_hive`, `si943001_ref_fcc_bank_origin_txn_code_1`, `si943001_ref_fcc_bank_origin_txn_code_2`, `si115004_remt_iwttext`, `si115002_remt_fttext`, `si100001_cbs_medtl`, `MO_ACCT_LMT`, `mo_acct_lmt_hive`, `si553022_trt_party_watchlist_match`, `cdd_mo_acct_bal`, `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `tran_ref_core`, `si106006_svg_safjrn`, `si943004_ref_fcc_sensitive_kw`, `si553001_trt_cross_reference`, `si943006_cddc_info_company`, `si943010_cddc_info_business`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company`

### Zone: ENT_ACCT_RISK_PRFL
**File:** `aar_entities/production/zones/paEAF0I.json`

- Recipes (1): `compute_ENT_ACCT_RISK_PRFL`
- Datasets (1): `ENT_ACCT_RISK_PRFL`

### Zone: SDM Zone
**File:** `aar_entities/production/zones/puxrhPx.json`

- Recipes (9): `compute_CA_12`, `compute_CA2`, `compute_CA`, `compute_CA_3`, `compute_chech`, `compute_SA1_Test`, `compute_SA2_Test`, `compute_SA3_Test`, `compute_MISSING_CA_TXN`
- Datasets (9): `CA`, `CA2`, `CA_12`, `CA_3`, `chech`, `SA1_Test`, `SA2_Test`, `SA3_Test`, `MISSING_CA_TXN`

### Zone: TXN Zone
**File:** `aar_entities/production/zones/vmgjAjK.json`

- Recipes (5): `compute_ENT_DLY_ACCT_TXN_SUM`, `compute_ENT_MO_REV_ACCT_MTRC`, `compute_ENT_YR_REV_ACCT_MTRC`, `compute_ENT_DLY_CUST_TXN_SUM`, `compute_ENT_YR_REV_CUST_MTRC`
- Datasets (5): `ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_YR_REV_ACCT_MTRC`, `ENT_DLY_CUST_TXN_SUM`, `ENT_YR_REV_CUST_MTRC`

### Zone: ENT_DV_TXN_DTL
**File:** `aar_entities/production/zones/xgaIzr5.json`

- Recipes (1): `compute_ENT_DV_TXN_DTL_NEW`
- Datasets (1): `ENT_DV_TXN_DTL_NEW`

### Zone: TEST
**File:** `aar_entities/production/zones/ydSCrs9.json`

- Recipes (1): `compute_BUSINESS_DATE_CONTROL_HIVE2`
- Datasets (1): `BUSINESS_DATE_CONTROL_HIVE`

## 4. Recipes (grouped by zone)

### Zone: CNTPTY TXN

#### Recipe: `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`

**Config:** `aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json`

- Type: `hive`
- Inputs: `ENT_YR_REV_CNTPTY_TXN_SUM`
- Outputs: `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`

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

#### Recipe: `compute_ENT_YR_REV_CNTPTY_CR_RNK`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.json`

- Type: `hive`
- Inputs: `ENT_YR_REV_CNTPTY_TXN_SUM`
- Outputs: `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`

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

#### Recipe: `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json`

- Type: `hive`
- Inputs: `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
- Outputs: `ENT_YR_REV_CUST_CNTPTY_CR_RNK`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`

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

#### Recipe: `compute_ENT_YR_REV_CNTPTY_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_DV_TXN_DTL`, `cust_mo_snap`, `si553016_trt_party_local`, `si553048_trt_industry`, `si553022_trt_party_watchlist_match`, `cust_mo_snap_hive_uat`
- Outputs: `ENT_YR_REV_CNTPTY_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`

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

### Zone: CUST_ACCT_REL_DLY_SNAP

#### Recipe: `compute_CUST_ACCT_REL_DLY_SNAP`

**Config:** `aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.json`

- Type: `hive`
- Inputs: `prod_mo_snap`, `cdd_mo_acct_bal`, `acct_mo_snap`, `prod_mo_snap_hive_uat`, `acct_mo_snap_hive_uat`, `mo_acct_bal_hive`, `annual_adb_uat`, `CUST_PRFL_DLY_SNAP`
- Outputs: `CUST_ACCT_REL_DLY_SNAP`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.hive`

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
    , prod.prod_level4_desc as PROD_LVL4_DESC
    , prod.prod_level5_desc as PROD_LVL5_DESC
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

### Zone: CUST_PRFL_DLY_SNAP

#### Recipe: `compute_CUST_PRFL_DLY_SNAP`

**Config:** `aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.json`

- Type: `hive`
- Inputs: `si943002_cddc_aar_case_gcif`, `si553014_trt_party_global`, `si553016_trt_party_local`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL_HIVE`, `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `experian_info`, `gcif_listing`, `cust_mo_snap_hive_uat`, `si943013_ref_cddc_industry_type`, `historical_estr_custlvl`
- Outputs: `CUST_PRFL_DLY_SNAP`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.hive`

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

### Zone: Consistency Zone - KIV

#### Recipe: `compute_ENT_MO_DOM_CNSTY`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOM_CNSTY.json`

- Type: `hive`
- Inputs: `ENT_MO_DOM_TXN_SUM`, `ENT_ACCT_REV_REF`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_MO_DOM_CNSTY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOM_CNSTY.hive`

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

#### Recipe: `compute_ENT_MO_DOM_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOM_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_DV_TXN_DTL`, `ENT_REMT_TXN_DTL`
- Outputs: `ENT_MO_DOM_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOM_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_REMT_CTRY_CNSTY`

**Config:** `aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.json`

- Type: `hive`
- Inputs: `ENT_REMT_TXN_DTL`, `historical_estr_custlvl`
- Outputs: `ENT_REMT_CTRY_CNSTY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.hive`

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

#### Recipe: `compute_ENT_REMT_CTRY_DIST_CNSTY`

**Config:** `aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.json`

- Type: `hive`
- Inputs: `ENT_REMT_TXN_DTL`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_REMT_CTRY_DIST_CNSTY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.hive`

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

#### Recipe: `compute_ENT_REMT_TXN_DTL`

**Config:** `aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.json`

- Type: `hive`
- Inputs: `si115002_remt_fttext`, `si115004_remt_iwttext`, `country_list_hive`, `CUST_ACCT_REL_DLY_SNAP`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_REMT_TXN_DTL`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.hive`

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

#### Recipe: `compute_ENT_YR_DOM_CNSTY`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_DOM_CNSTY.json`

- Type: `hive`
- Inputs: `ENT_MO_DOM_TXN_SUM`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_YR_DOM_CNSTY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_DOM_CNSTY.hive`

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

### Zone: Delete Later

#### Recipe: `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE`

**Config:** `aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`

- Type: `hive`
- Inputs: `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP`
- Outputs: `CUST_ACCT_REL_DLY_SNAP_SAMPLE`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`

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

#### Recipe: `compute_ENT_DV_TXN_DTL`

**Config:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.json`

- Type: `hive`
- Inputs: `ENT_DV_TXN_DTL_CA`, `ENT_DV_TXN_DTL_SA`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_DV_TXN_DTL`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.hive`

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

#### Recipe: `compute_ENT_DV_TXN_DTL_CA`

**Config:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `ENT_DV_TXN_DTL_CA`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.hive`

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

#### Recipe: `compute_ENT_DV_TXN_DTL_SA`

**Config:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.json`

- Type: `hive`
- Inputs: `si106006_svg_safjrn`, `si943001_ref_fcc_bank_origin_txn_code`, `Sensitive_Keywords_hive`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `ENT_DV_TXN_DTL_SA`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.hive`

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

#### Recipe: `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM`
- Outputs: `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- Outputs: `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`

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

#### Recipe: `compute_ENT_MO_DOMESTIC_CA_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_REMT_TXN_DTL`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_DV_TXN_DTL`
- Outputs: `ENT_MO_DOMESTIC_CA_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_MO_DOMESTIC_CNSTY`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_ACCT_REV_REF`, `historical_estr_custlvl`
- Outputs: `ENT_MO_DOMESTIC_CNSTY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.hive`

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

#### Recipe: `compute_ENT_MO_DOMESTIC_SA_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_REMT_TXN_DTL`, `si106006_svg_safjrn`, `CUST_ACCT_REL_DLY_SNAP`
- Outputs: `ENT_MO_DOMESTIC_SA_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_MO_DOMESTIC_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM`
- Outputs: `ENT_MO_DOMESTIC_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- Outputs: `ENT_YR_DOMESTIC_CASA_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_YR_DOMESTIC_CNSTY`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_TXN_SUM`, `historical_estr_custlvl`
- Outputs: `ENT_YR_DOMESTIC_CNSTY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.hive`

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

#### Recipe: `compute_cust_prfl_sample`

**Config:** `aar_entities/production/recipes/compute_cust_prfl_sample.json`

- Type: `hive`
- Inputs: `CUST_PRFL_DLY_SNAP`
- Outputs: `cust_prfl_sample`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_cust_prfl_sample.hive`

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

#### Recipe: `compute_domestic_monthly_consistent_ind_acctlevel`

**Config:** `aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.json`

- Type: `hive`
- Inputs: `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- Outputs: `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.hive`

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

### Zone: END_CUST_RISK_PRFL

#### Recipe: `compute_ENT_CUST_RISK_PRFL`

**Config:** `aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.json`

- Type: `hive`
- Inputs: `CUST_PRFL_DLY_SNAP`, `ENT_ACCT_RISK_PRFL`, `ENT_YR_REV_CUST_CNTPTY_CR_RNK`, `ENT_DLY_CUST_TXN_SUM`, `ENT_YR_REV_CUST_MTRC`
- Outputs: `ENT_CUST_RISK_PRFL`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.hive`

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

### Zone: ENT_ACCT_REV_REF

#### Recipe: `compute_ENT_ACCT_REV_REF`

**Config:** `aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.json`

- Type: `hive`
- Inputs: `CUST_ACCT_REL_DLY_SNAP`
- Outputs: `ENT_ACCT_REV_REF`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.hive`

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

### Zone: ENT_ACCT_RISK_PRFL

#### Recipe: `compute_ENT_ACCT_RISK_PRFL`

**Config:** `aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.json`

- Type: `hive`
- Inputs: `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`, `ENT_YR_REV_ACCT_MTRC`, `ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_MO_SUSPC_CC_ASES`, `ENT_MO_SUSPC_LN_HP_ASES`, `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
- Outputs: `ENT_ACCT_RISK_PRFL`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.hive`

```sql
SELECT 
    CAL_DT
    , GCIF 
    , UCIF 
    , WRKF_ID
    , RVIEW_PRD
    , ACCT_NUM
    , PROD_LVL4_DESC
    , PROD_LVL5_DESC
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
      , PROD_LVL4_DESC
      , PROD_LVL5_DESC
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
            WHEN PROD_LVL4_DESC = 'Term Deposits' AND COALESCE(CURR_BAL_AMT, 0) > 0 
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
            , acct.PROD_LVL4_DESC
            , acct.PROD_LVL5_DESC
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
            , yr_txn.TOT_YRLY_DR_AMT AS FL_7_YRLY_DR_AMT 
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
                WHEN cards.gcif is not null AND PROD_LVL5_DESC in  ('Credit Cards' ,  'Charge Cards')
                    THEN 1
                WHEN cards.gcif is null AND PROD_LVL5_DESC in ('Credit Cards' ,  'Charge Cards')
                    THEN 0 
            END AS FL_OOS_SUSPC_CR_CH_CRD_YES
           ,  CASE 
                WHEN cards.gcif is not null AND PROD_LVL5_DESC in  ('Credit Cards' ,  'Charge Cards')
                    THEN 0
                 WHEN cards.gcif is null AND PROD_LVL5_DESC in  ('Credit Cards' ,  'Charge Cards')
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
                , PROD_LVL4_DESC
                , PROD_LVL5_DESC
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

### Zone: ENT_DV_TXN_DTL

#### Recipe: `compute_ENT_DV_TXN_DTL_NEW`

**Config:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_NEW.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `si106006_svg_safjrn`, `tran_ref_core`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`
- Outputs: `ENT_DV_TXN_DTL_NEW`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_NEW.hive`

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
        AND acct_number IN
        (
            SELECT DISTINCT acct_num
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND prod_hldng_type = 'CASA'
                AND ACCT_INCL_IND = 1 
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

### Zone: ENT_MO_SUSPC_CARD_ASES

#### Recipe: `compute_ENT_MO_SUSPC_CARD_ASES`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.json`

- Type: `hive`
- Inputs: `CUST_ACCT_REL_DLY_SNAP`, `si640012_d_cpdstmt`, `si640006_d_cpdcrd`
- Outputs: `ENT_MO_SUSPC_CC_ASES`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.hive`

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
        WHERE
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
        WHERE year = '${fcc_txn_end_year}'
        AND month = '${fcc_txn_end_month}'
        AND day = '${fcc_txn_end_day}'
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
      WHERE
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
      WHERE year = '${fcc_txn_end_year}'
        AND month = '${fcc_txn_end_month}'
        AND day = '${fcc_txn_end_day}'
      AND i_type IN ('050','052','053','055','074','101','102','201','202','203','204','205','206','301','302','401','401','403','403','404','404','501','502','601','602','602','603','604') 
    ) b 
    ON a.COL_CARDNO = CAST(b.I_CARDHOLDER AS BIGINT)

) cards
ON cust_acct.acct_num = cards.I_CARDHOLDER

;
```

### Zone: ESTR MANUAL TMP

#### Recipe: `compute_eSTR_tagging_copy`

**Config:** `aar_entities/production/recipes/compute_eSTR_tagging_copy.json`

- Type: `sync`
- Inputs: `eSTR_tagging`
- Outputs: `eSTR_tagging_copy`

**Code:** `aar_entities/production/recipes/compute_eSTR_tagging_copy.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_historical_estr_custlvl`

**Config:** `aar_entities/production/recipes/compute_historical_estr_custlvl.json`

- Type: `hive`
- Inputs: `eSTR_tagging_copy`
- Outputs: `historical_estr_custlvl`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_historical_estr_custlvl.hive`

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

### Zone: EXPERIAN_INFO

#### Recipe: `compute_CDDC_BRANCH_BUSINESS`

**Config:** `aar_entities/production/recipes/compute_CDDC_BRANCH_BUSINESS.json`

- Type: `sync`
- Inputs: `CDDC_BRANCH_BUSINESS_20261028`
- Outputs: `CDDC_BRANCH_BUSINESS`

**Code:** `aar_entities/production/recipes/compute_CDDC_BRANCH_BUSINESS.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_CDDC_FINANCIAL_COMPANY`

**Config:** `aar_entities/production/recipes/compute_CDDC_FINANCIAL_COMPANY.json`

- Type: `sync`
- Inputs: `CDDC_FINANCIAL_COMPANY_20261028`
- Outputs: `CDDC_FINANCIAL_COMPANY`

**Code:** `aar_entities/production/recipes/compute_CDDC_FINANCIAL_COMPANY.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_CDDC_INFO_BUSINESS`

**Config:** `aar_entities/production/recipes/compute_CDDC_INFO_BUSINESS.json`

- Type: `sync`
- Inputs: `CDDC_INFO_BUSINESS_20261028`
- Outputs: `CDDC_INFO_BUSINESS`

**Code:** `aar_entities/production/recipes/compute_CDDC_INFO_BUSINESS.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_CDDC_INFO_COMPANY`

**Config:** `aar_entities/production/recipes/compute_CDDC_INFO_COMPANY.json`

- Type: `sync`
- Inputs: `CDDC_INFO_COMPANY_20261028`
- Outputs: `CDDC_INFO_COMPANY`

**Code:** `aar_entities/production/recipes/compute_CDDC_INFO_COMPANY.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_CDDC_OFFICER_COMPANY`

**Config:** `aar_entities/production/recipes/compute_CDDC_OFFICER_COMPANY.json`

- Type: `sync`
- Inputs: `CDDC_OFFICER_COMPANY_20261028`
- Outputs: `CDDC_OFFICER_COMPANY`

**Code:** `aar_entities/production/recipes/compute_CDDC_OFFICER_COMPANY.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_CDDC_OWNER_BUSINESS`

**Config:** `aar_entities/production/recipes/compute_CDDC_OWNER_BUSINESS.json`

- Type: `sync`
- Inputs: `CDDC_OWNER_BUSINESS_20261028`
- Outputs: `CDDC_OWNER_BUSINESS`

**Code:** `aar_entities/production/recipes/compute_CDDC_OWNER_BUSINESS.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_CDDC_SHAREHOLDER_COMPANY`

**Config:** `aar_entities/production/recipes/compute_CDDC_SHAREHOLDER_COMPANY.json`

- Type: `sync`
- Inputs: `CDDC_SHAREHOLDER_COMPANY_20261028`
- Outputs: `CDDC_SHAREHOLDER_COMPANY`

**Code:** `aar_entities/production/recipes/compute_CDDC_SHAREHOLDER_COMPANY.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_experian_info`

**Config:** `aar_entities/production/recipes/compute_experian_info.json`

- Type: `hive`
- Inputs: `CDDC_FINANCIAL_COMPANY`, `CDDC_INFO_COMPANY`, `CDDC_OFFICER_COMPANY`, `CDDC_SHAREHOLDER_COMPANY`, `CDDC_BRANCH_BUSINESS`, `CDDC_INFO_BUSINESS`, `CDDC_OWNER_BUSINESS`
- Outputs: `experian_info`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_experian_info.hive`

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

### Zone: EXPERIAN_INFO_PROD

#### Recipe: `compute_EXPERIAN_INFO_PROD_TEST`

**Config:** `aar_entities/production/recipes/compute_EXPERIAN_INFO_PROD_TEST.json`

- Type: `hive`
- Inputs: `si943006_cddc_info_company`, `si943010_cddc_info_business`, `si943007_cddc_officer_company`, `si943008_cddc_shareholder_company`, `si943009_cddc_financial_company`
- Outputs: `EXPERIAN_INFO_PROD_TEST`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_EXPERIAN_INFO_PROD_TEST.hive`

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

### Zone: FINAL_OUTPUT

#### Recipe: `compute_AAR_CUST_REVIEW_SUMMARY`

**Config:** `aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.json`

- Type: `hive`
- Inputs: `CUST_TAGLEVEL_COMMENT`, `ENT_ACCT_COMMENT`, `ENT_CUST_RISK_PRFL`
- Outputs: `AAR_CUST_REVIEW_SUMMARY`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.hive`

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

#### Recipe: `compute_AAR_ENT_CUST_PROFILE`

**Config:** `aar_entities/production/recipes/compute_AAR_ENT_CUST_PROFILE.json`

- Type: `hive`
- Inputs: `CUST_PRFL_DLY_SNAP`, `ENT_CUST_RISK_PRFL`, `ENT_YR_REV_CUST_MTRC`
- Outputs: `AAR_ENT_CUST_PROFILE`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_AAR_ENT_CUST_PROFILE.hive`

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

#### Recipe: `compute_CUST_TAGLEVEL_COMMENT`

**Config:** `aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.json`

- Type: `hive`
- Inputs: `ENT_CUST_RISK_PRFL`, `WRTUP_REF_COPY`
- Outputs: `CUST_TAGLEVEL_COMMENT`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.hive`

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

#### Recipe: `compute_ENT_ACCT_COMMENT`

**Config:** `aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.json`

- Type: `hive`
- Inputs: `ENT_RULE_PIECE`
- Outputs: `ENT_ACCT_COMMENT`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.hive`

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

#### Recipe: `compute_ENT_GENERATED_RULE`

**Config:** `aar_entities/production/recipes/compute_ENT_GENERATED_RULE.json`

- Type: `hive`
- Inputs: `ENT_ACCT_RISK_PRFL`, `WRTUP_REF_COPY`
- Outputs: `ENT_GENERATED_RULE`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_GENERATED_RULE.hive`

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

#### Recipe: `compute_ENT_MO_ACCT_ACTV_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.json`

- Type: `hive`
- Inputs: `ENT_DV_TXN_DTL`, `ENT_ACCT_REV_REF`
- Outputs: `ENT_MO_ACCT_ACTV_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.hive`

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

#### Recipe: `compute_ENT_RULE_PIECE`

**Config:** `aar_entities/production/recipes/compute_ENT_RULE_PIECE.json`

- Type: `hive`
- Inputs: `ENT_GENERATED_RULE`
- Outputs: `ENT_RULE_PIECE`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_RULE_PIECE.hive`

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

### Zone: MO_SUSPC_LN_HP_ASES

#### Recipe: `compute_ENT_MO_SUSPC_LN_HP_ASES`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.json`

- Type: `hive`
- Inputs: `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `CUST_ACCT_REL_DLY_SNAP`, `mo_acct_bal_hive`, `mo_acct_lmt_hive`, `cdd_mo_acct_bal`
- Outputs: `ENT_MO_SUSPC_LN_HP_ASES`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.hive`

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

### Zone: Output folder

#### Recipe: `compute_AneValXv`

**Config:** `aar_entities/production/recipes/compute_AneValXv.json`

- Type: `python`
- Inputs: `AAR_CUST_REVIEW_SUMMARY`, `AAR_ENT_CUST_PROFILE`, `ENT_MO_ACCT_ACTV_SUM`
- Outputs: `AneValXv`

**Code:** `aar_entities/production/recipes/compute_AneValXv.py`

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
file_name_date = datetime.today().strftime('%Y%m%d')

full_file_name_cust_rev = f"{file_name_date}/{file_name_prefix_cust_rev}_{file_name_date}{file_ext}"
full_file_name_acct_actv = f"{file_name_date}/{file_name_prefix_acct_actv}_{file_name_date}{file_ext}"
full_file_name_indiv_cust = f"{file_name_date}/{file_name_prefix_ent_cust}_{file_name_date}{file_ext}"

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

COMMENT_EXPORT.upload_stream(full_file_name_cust_rev , df_cust_rev.to_csv(index=False,
                                                        sep="§",
                                                        quoting=csv.QUOTE_ALL,
                                                        quotechar='"',
                                                        encoding="utf-8"
                                                       )
                            )

COMMENT_EXPORT.upload_stream(full_file_name_acct_actv , df_acct_actv.to_csv(index=False,
                                                        sep="§",
                                                        encoding="utf-8"
                                                       )
                            )

COMMENT_EXPORT.upload_stream(full_file_name_indiv_cust , df_ent_cust.to_csv(index=False,
                                                        sep="§",
                                                        encoding="utf-8"
                                                       )
                            )

COMMENT_EXPORT_info = COMMENT_EXPORT.get_info()
```

### Zone: SDM Zone

#### Recipe: `compute_CA`

**Config:** `aar_entities/production/recipes/compute_CA.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `CA`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CA.hive`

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

#### Recipe: `compute_CA2`

**Config:** `aar_entities/production/recipes/compute_CA2.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `CA2`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CA2.hive`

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

#### Recipe: `compute_CA_12`

**Config:** `aar_entities/production/recipes/compute_CA_12.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `CA_12`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CA_12.hive`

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

#### Recipe: `compute_CA_3`

**Config:** `aar_entities/production/recipes/compute_CA_3.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `CA_3`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_CA_3.hive`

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

#### Recipe: `compute_MISSING_CA_TXN`

**Config:** `aar_entities/production/recipes/compute_MISSING_CA_TXN.json`

- Type: `hive`
- Inputs: `CUST_ACCT_REL_DLY_SNAP`
- Outputs: `MISSING_CA_TXN`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_MISSING_CA_TXN.hive`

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

#### Recipe: `compute_SA1_Test`

**Config:** `aar_entities/production/recipes/compute_SA1_Test.json`

- Type: `hive`
- Inputs: `CUST_ACCT_REL_DLY_SNAP`, `si106006_svg_safjrn`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`
- Outputs: `SA1_Test`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_SA1_Test.hive`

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

#### Recipe: `compute_SA2_Test`

**Config:** `aar_entities/production/recipes/compute_SA2_Test.json`

- Type: `hive`
- Inputs: `si943001_ref_fcc_bank_origin_txn_code`, `si943004_ref_fcc_sensitive_kw`, `si106006_svg_safjrn`, `CUST_PRFL_DLY_SNAP`, `CUST_ACCT_REL_DLY_SNAP`
- Outputs: `SA2_Test`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_SA2_Test.hive`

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

#### Recipe: `compute_SA3_Test`

**Config:** `aar_entities/production/recipes/compute_SA3_Test.json`

- Type: `hive`
- Inputs: `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`, `si106006_svg_safjrn`
- Outputs: `SA3_Test`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_SA3_Test.hive`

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

#### Recipe: `compute_chech`

**Config:** `aar_entities/production/recipes/compute_chech.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- Outputs: `chech`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_chech.hive`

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

### Zone: SM -TEST

#### Recipe: `compute_DV_TXN_DTL_CA_MOD`

**Config:** `aar_entities/production/recipes/compute_DV_TXN_DTL_CA_MOD.json`

- Type: `hive`
- Inputs: `si100001_cbs_medtl`, `tran_ref_core`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`, `si943001_ref_fcc_bank_origin_txn_code`
- Outputs: `DV_TXN_DTL_CA_MOD`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_DV_TXN_DTL_CA_MOD.hive`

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

### Zone: SOURCE TABLES TMP - UAT

#### Recipe: `compute_acct_mo_snap_hive_uat`

**Config:** `aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.json`

- Type: `sql_query`
- Inputs: `ACCT_MO_SNAP_UAT`
- Outputs: `acct_mo_snap_hive_uat`

**Code:** `aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.sql`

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

#### Recipe: `compute_annual_adb_uat`

**Config:** `aar_entities/production/recipes/compute_annual_adb_uat.json`

- Type: `sql_query`
- Inputs: `review_acct_uat_teradata`, `MO_ACCT_BAL`
- Outputs: `annual_adb_uat`

**Code:** `aar_entities/production/recipes/compute_annual_adb_uat.sql`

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

#### Recipe: `compute_cust_mo_snap_hive_uat`

**Config:** `aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.json`

- Type: `sql_query`
- Inputs: `CUST_MO_SNAP_UAT`
- Outputs: `cust_mo_snap_hive_uat`

**Code:** `aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.sql`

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

#### Recipe: `compute_prod_mo_snap_hive_uat`

**Config:** `aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.json`

- Type: `sql_query`
- Inputs: `PROD_MO_SNAP_UAT`
- Outputs: `prod_mo_snap_hive_uat`

**Code:** `aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.sql`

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

#### Recipe: `compute_review_acct_uat`

**Config:** `aar_entities/production/recipes/compute_review_acct_uat.json`

- Type: `hive`
- Inputs: `CUST_PRFL_DLY_SNAP`, `acct_mo_snap_hive_uat`
- Outputs: `review_acct_uat`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_review_acct_uat.hive`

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

#### Recipe: `compute_review_acct_uat_teradata`

**Config:** `aar_entities/production/recipes/compute_review_acct_uat_teradata.json`

- Type: `python`
- Inputs: `review_acct_uat`
- Outputs: `review_acct_uat_teradata`

**Code:** `aar_entities/production/recipes/compute_review_acct_uat_teradata.py`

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

### Zone: Source Table - Manual

#### Recipe: `compute_Sensitive_Keywords_hive`

**Config:** `aar_entities/production/recipes/compute_Sensitive_Keywords_hive.json`

- Type: `sync`
- Inputs: `Sensitive_Keywords`
- Outputs: `Sensitive_Keywords_hive`

**Code:** `aar_entities/production/recipes/compute_Sensitive_Keywords_hive.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_WRTUP_REF_COPY`

**Config:** `aar_entities/production/recipes/compute_WRTUP_REF_COPY.json`

- Type: `sync`
- Inputs: `WRTUP_REF`
- Outputs: `WRTUP_REF_COPY`

**Code:** `aar_entities/production/recipes/compute_WRTUP_REF_COPY.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_country_list_hive`

**Config:** `aar_entities/production/recipes/compute_country_list_hive.json`

- Type: `sync`
- Inputs: `country_list`
- Outputs: `country_list_hive`

**Code:** `aar_entities/production/recipes/compute_country_list_hive.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

#### Recipe: `compute_gcif_listing`

**Config:** `aar_entities/production/recipes/compute_gcif_listing.json`

- Type: `sync`
- Inputs: `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`
- Outputs: `gcif_listing`

**Code:** `aar_entities/production/recipes/compute_gcif_listing.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

### Zone: Source Table - REDW

#### Recipe: `compute_mo_acct_bal_hive`

**Config:** `aar_entities/production/recipes/compute_mo_acct_bal_hive.json`

- Type: `sql_query`
- Inputs: `MO_ACCT_BAL`
- Outputs: `mo_acct_bal_hive`

**Code:** `aar_entities/production/recipes/compute_mo_acct_bal_hive.sql`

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

#### Recipe: `compute_mo_acct_lmt_hive`

**Config:** `aar_entities/production/recipes/compute_mo_acct_lmt_hive.json`

- Type: `sql_query`
- Inputs: `MO_ACCT_LMT`
- Outputs: `mo_acct_lmt_hive`

**Code:** `aar_entities/production/recipes/compute_mo_acct_lmt_hive.sql`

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

### Zone: TEST

#### Recipe: `compute_BUSINESS_DATE_CONTROL_HIVE2`

**Config:** `aar_entities/production/recipes/compute_BUSINESS_DATE_CONTROL_HIVE2.json`

- Type: `sync`
- Inputs: `BUSINESS_DATE_CONTROL`
- Outputs: `BUSINESS_DATE_CONTROL_HIVE`

**Code:** `aar_entities/production/recipes/compute_BUSINESS_DATE_CONTROL_HIVE2.sync`

_(empty file — sync recipe, no code; behaviour defined by config)_

### Zone: TXN Zone

#### Recipe: `compute_ENT_DLY_ACCT_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_DV_TXN_DTL`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_DLY_ACCT_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_DLY_CUST_TXN_SUM`

**Config:** `aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.json`

- Type: `hive`
- Inputs: `ENT_DLY_ACCT_TXN_SUM`
- Outputs: `ENT_DLY_CUST_TXN_SUM`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.hive`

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

#### Recipe: `compute_ENT_MO_REV_ACCT_MTRC`

**Config:** `aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.json`

- Type: `hive`
- Inputs: `ENT_ACCT_REV_REF`, `ENT_DV_TXN_DTL`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_MO_REV_ACCT_MTRC`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.hive`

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

#### Recipe: `compute_ENT_YR_REV_ACCT_MTRC`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.json`

- Type: `hive`
- Inputs: `ENT_MO_REV_ACCT_MTRC`
- Outputs: `ENT_YR_REV_ACCT_MTRC`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.hive`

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

#### Recipe: `compute_ENT_YR_REV_CUST_MTRC`

**Config:** `aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.json`

- Type: `hive`
- Inputs: `ENT_YR_REV_ACCT_MTRC`, `CUST_PRFL_DLY_SNAP`
- Outputs: `ENT_YR_REV_CUST_MTRC`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.hive`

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

### Zone: Unassigned to a zone

#### Recipe: `compute_acct_mo_snap_hive`

**Config:** `aar_entities/production/recipes/compute_acct_mo_snap_hive.json`

- Type: `sql_query`
- Inputs: `ACCT_MO_SNAP_MOD`
- Outputs: `acct_mo_snap_hive`

**Code:** `aar_entities/production/recipes/compute_acct_mo_snap_hive.sql`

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

#### Recipe: `compute_cust_prfl_dly_snap_mod`

**Config:** `aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.json`

- Type: `hive`
- Inputs: `AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP`
- Outputs: `cust_prfl_dly_snap_mod`
- Engine: `HIVESERVER2`

**Code:** `aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.hive`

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

## 5. Datasets

### Dataset: `AAR_CUST_REVIEW_SUMMARY`
**File:** `aar_entities/production/datasets/AAR_CUST_REVIEW_SUMMARY.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_AAR_CUST_REVIEW_SUMMARY`; path: `/${projectKey}/AAR_CUST_REVIEW_SUMMARY`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `wrkf_id` string, `ucif` string, `cust_info` string, `ta_comt_cmbn` string, `gos_rsn_cmbn` string, `cncld` string, `fl_writeup` string, `fnl_sts` string, `v_inst_cd` string

### Dataset: `AAR_ENT_CUST_PROFILE`
**File:** `aar_entities/production/datasets/AAR_ENT_CUST_PROFILE.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_AAR_ENT_CUST_PROFILE`; path: `/${projectKey}/AAR_ENT_CUST_PROFILE`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `wrkf_id` string, `ucif` string, `gcif` string, `nm` string, `inc_dt` string, `legal_strc` string, `idstry_desc` string, `ast` string, `paidup_cap` string, `nob` string, `rview_prd` string, `tot_yrly_cr_amt` string

### Dataset: `ACCT`
**File:** `aar_entities/production/datasets/ACCT.json`  |  Zone: Source Table - Manual

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `ACCT`; mode: `table`
- Schema: `ACCT_ID` int, `ACCT_TYPE` string, `ACCT_SUB_TYPE` string, `ACCT_NUM` string, `BUSN_SEGMT_ID` string, `LN_OF_BUS_ID` string, `PROD_ID` int, `ACCT_CURY_CD` string, `ACCT_OPND_DT` dateonly, `ACCT_CLSD_DT` dateonly, `ACCT_OPNG_BRNCH_ID` int, `ACCT_STS` string, `PRMRY_CUST_ID` int, `PARNT_ACCT_ID` int, `FINCG_TYPE_CD` string, `ACCT_CLSD_IND` string, `STAFF_IND` string, `ENT_CD` string, `MATURITY_DT` dateonly, `MULT_TIER_RT_IND` string, `AA_APRVD_DT` dateonly, `TNUR` int, `TNUR_TM_PER_CD` string, `CUR_GRS_RT` double, `ORIG_CNTC_GRS_RT` double, `INT_TYPE_CD` string, `RPSIA_IND` string, `PROD_LOB` string, `CMS_IND` string, `SAL_IND` string, `JNT_ACCT_IND` string, `INT_INDX_CD` string, `LCS_IND` string, `FINANCE_TYPE` string, `FACILITY_TYPE` string, `START_TS` datetimenotz, `END_TS` datetimenotz, `START_DATE` dateonly, `END_DATE` dateonly, `RECORD_DELETED_FLAG` tinyint, `CTL_ID` smallint, `PROCESS_NAME` string, `PROCESS_ID` int, `UPDATE_PROCESS_NAME` string, `UPDATE_PROCESS_ID` int

### Dataset: `ACCT_MO_SNAP_MOD`
**File:** `aar_entities/production/datasets/ACCT_MO_SNAP_MOD.json`  |  Zone: —

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `ACCT_MO_SNAP`; mode: `table`
- Schema: `ME_DT` dateonly, `ACCT_ID` int, `ACCT_STS` string, `PROD_ID` int, `PRMRY_CUST_ID` int, `ACCT_CLSD_IND` string, `STAFF_IND` string, `TNUR` int, `TNUR_TM_PER_CD` string, `CUR_GRS_RT` double, `ORIG_CNTC_GRS_RT` double, `INT_TYPE_CD` string, `AA_APRVD_DT` dateonly, `ACCT_CLSD_DT` dateonly, `ACCT_CURY_CD` string, `ACCT_NUM` string, `ACCT_OPND_DT` dateonly, `ACCT_OPNG_BRNCH_ID` int, `ACCT_SUB_TYPE` string, `ACCT_TYPE` string, `BUSN_SEGMT_ID` string, `ENT_CD` string, `FINCG_TYPE_CD` string, `LN_OF_BUS_ID` string, `MATURITY_DT` dateonly, `MULT_TIER_RT_IND` string, `PARNT_ACCT_ID` int, `RPSIA_IND` string, `PROD_LOB` string, `CMS_IND` string, `SAL_IND` string, `JNT_ACCT_IND` string, `INT_INDX_CD` string, `LCS_IND` string, `FINANCE_TYPE` string, `FACILITY_TYPE` string, `ACRLL_BSS` string, `START_TS` datetimenotz, `END_TS` datetimenotz, `START_DATE` dateonly, `END_DATE` dateonly, `RECORD_DELETED_FLAG` tinyint, `CTL_ID` smallint, `PROCESS_NAME` string, `PROCESS_ID` int, `UPDATE_PROCESS_NAME` string, `UPDATE_PROCESS_ID` int

### Dataset: `ACCT_MO_SNAP_UAT`
**File:** `aar_entities/production/datasets/ACCT_MO_SNAP_UAT.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `ACCT_MO_SNAP`; mode: `table`

### Dataset: `BUSINESS_DATE_CONTROL`
**File:** `aar_entities/production/datasets/BUSINESS_DATE_CONTROL.json`  |  Zone: Source Table - REDW

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_UTL`; table: `BUSINESS_DATE_CONTROL`; mode: `table`
- Schema: `BUSINESS_DATE_KEY` smallint, `BUSINESS_DATE_DESC` string, `FREQUENCY` string, `BUSINESS_DATE` dateonly, `UPDATE_TS` datetimenotz, `TRANSFORM_COMPLETE_IND` string, `USED_BY` string

### Dataset: `BUSINESS_DATE_CONTROL_HIVE`
**File:** `aar_entities/production/datasets/BUSINESS_DATE_CONTROL_HIVE.json`  |  Zone: TEST

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_BUSINESS_DATE_CONTROL_HIVE2`; path: `/${projectKey}/BUSINESS_DATE_CONTROL_HIVE2`
- Schema: `BUSINESS_DATE_KEY` smallint, `BUSINESS_DATE_DESC` string, `FREQUENCY` string, `BUSINESS_DATE` dateonly, `UPDATE_TS` datetimenotz, `TRANSFORM_COMPLETE_IND` string, `USED_BY` string

### Dataset: `CA`
**File:** `aar_entities/production/datasets/CA.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CA`; path: `/${projectKey}/CA`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_prd` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `trans_type_code` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `CA2`
**File:** `aar_entities/production/datasets/CA2.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CA2`; path: `/${projectKey}/CA2`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_prd` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `trans_type_code` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `CA_12`
**File:** `aar_entities/production/datasets/CA_12.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CA_12`; path: `/${projectKey}/CA_12`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `trans_type_code` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `CA_3`
**File:** `aar_entities/production/datasets/CA_3.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CA_3`; path: `/${projectKey}/CA_3`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_prd` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `trans_type_code` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`
**File:** `aar_entities/production/datasets/CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026.json`  |  Zone: Source Table - Manual

- type: `UploadedFiles`; managed: `False`; format: `excel`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `V_CUST_CIF_ID` string, `V_PARTY_CLASS` string, `WORKFLOW_ID` string, `V_WORKFLOW_TYPE` string, `WORKFLOW_CREATE_DT` string, `TRAN_START_DT` string, `TRAN_END_DT` string

### Dataset: `CDDC_BRANCH_BUSINESS`
**File:** `aar_entities/production/datasets/CDDC_BRANCH_BUSINESS.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_BRANCH_BUSINESS`; path: `/${projectKey}/CDDC_BRANCH_BUSINESS`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `BRANCH_ADDRESS` string, `UPDATE_DATE` string

### Dataset: `CDDC_BRANCH_BUSINESS_20261028`
**File:** `aar_entities/production/datasets/CDDC_BRANCH_BUSINESS_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `BRANCH_ADDRESS` string, `UPDATE_DATE` string

### Dataset: `CDDC_FINANCIAL_COMPANY`
**File:** `aar_entities/production/datasets/CDDC_FINANCIAL_COMPANY.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_FINANCIAL_COMPANY`; path: `/${projectKey}/CDDC_FINANCIAL_COMPANY`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `FINANCIAL_YEAR_END` string, `REVENUE` string, `PAIDUP_CAPITAL` string, `PBT` string, `PAT` string, `MINORITY_INTERESTS_PL` string, `NET_DIVIDEND` string, `NON_CURRENT_LIABILITIES` string, `CURRENT_LIABILITIES` string, `TOTAL_LIABILITIES` string, `NON_CURRENT_ASSETS` string, `CURRENT_ASSETS` string, `TOTAL_ASSETS` string, `PAIDUP_CAPITAL_BALANCE_SHEET` string, `SHARE_APPLICATION_ACCOUNT` string, `SHARE_PREMIUM_RESERVE` string, `ACC_PROFIT_CARRIED_FORWARD` string, `MINORITY_INTERESTS` string, `TOTAL_SHAREHOLDER_FUND` string, `UPDATE_DATE` string

### Dataset: `CDDC_FINANCIAL_COMPANY_20261028`
**File:** `aar_entities/production/datasets/CDDC_FINANCIAL_COMPANY_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `FINANCIAL_YEAR_END` string, `REVENUE` string, `PAIDUP_CAPITAL` string, `PBT` string, `PAT` string, `MINORITY_INTERESTS_PL` string, `NET_DIVIDEND` string, `NON_CURRENT_LIABILITIES` string, `CURRENT_LIABILITIES` string, `TOTAL_LIABILITIES` string, `NON_CURRENT_ASSETS` string, `CURRENT_ASSETS` string, `TOTAL_ASSETS` string, `PAIDUP_CAPITAL_BALANCE_SHEET` string, `SHARE_APPLICATION_ACCOUNT` string, `SHARE_PREMIUM_RESERVE` string, `ACC_PROFIT_CARRIED_FORWARD` string, `MINORITY_INTERESTS` string, `TOTAL_SHAREHOLDER_FUND` string, `UPDATE_DATE` string

### Dataset: `CDDC_INFO_BUSINESS`
**File:** `aar_entities/production/datasets/CDDC_INFO_BUSINESS.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_INFO_BUSINESS`; path: `/${projectKey}/CDDC_INFO_BUSINESS`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `NAME_OF_COMPANY` string, `BUSINESS_STATE` string, `COMMENCEMENT_DATE` string, `REGISTRATION_DATE` string, `AMENDMENT_DATE` string, `EXPIRY_DATE` string, `CLOSING_DATE` string, `STATUS` string, `LEGAL_STRUCTURE` string, `BUSINESS_ADDRESS` string, `INDUSTRY` string, `NATURE_OF_BUSINESS` string, `MARKET_STANDING` string, `UPDATE_DATE` string

### Dataset: `CDDC_INFO_BUSINESS_20261028`
**File:** `aar_entities/production/datasets/CDDC_INFO_BUSINESS_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `NAME_OF_COMPANY` string, `BUSINESS_STATE` string, `COMMENCEMENT_DATE` string, `REGISTRATION_DATE` string, `AMENDMENT_DATE` string, `EXPIRY_DATE` string, `CLOSING_DATE` string, `STATUS` string, `LEGAL_STRUCTURE` string, `BUSINESS_ADDRESS` string, `INDUSTRY` string, `NATURE_OF_BUSINESS` string, `MARKET_STANDING` string, `UPDATE_DATE` string

### Dataset: `CDDC_INFO_COMPANY`
**File:** `aar_entities/production/datasets/CDDC_INFO_COMPANY.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_INFO_COMPANY`; path: `/${projectKey}/CDDC_INFO_COMPANY`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `NAME_OF_COMPANY` string, `PREVIOUS_NAME` string, `DATE_INCORPORATED` string, `LEGAL_STRUCTURE` string, `CONTACT_NUMBER` string, `LISTED_MARKET` string, `LISTED_DATE` string, `STATUS` string, `PRIVATE_EXEMPTED` string, `LATEST_FINANCIAL_DATE` string, `LATEST_AUDITOR` string, `NATURE_OF_BUSINESS` string, `INDUSTRY` string, `REGISTER_ADDRESS` string, `REGISTER_STATE` string, `BUSINESS_ADDRESS` string, `BUSINESS_STATE` string, `MARKET_STANDING` string, `UPDATE_DATE` string

### Dataset: `CDDC_INFO_COMPANY_20261028`
**File:** `aar_entities/production/datasets/CDDC_INFO_COMPANY_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `NAME_OF_COMPANY` string, `PREVIOUS_NAME` string, `DATE_INCORPORATED` string, `LEGAL_STRUCTURE` string, `CONTACT_NUMBER` string, `LISTED_MARKET` string, `LISTED_DATE` string, `STATUS` string, `PRIVATE_EXEMPTED` string, `LATEST_FINANCIAL_DATE` string, `LATEST_AUDITOR` string, `NATURE_OF_BUSINESS` string, `INDUSTRY` string, `REGISTER_ADDRESS` string, `REGISTER_STATE` string, `BUSINESS_ADDRESS` string, `BUSINESS_STATE` string, `MARKET_STANDING` string, `UPDATE_DATE` string

### Dataset: `CDDC_OFFICER_COMPANY`
**File:** `aar_entities/production/datasets/CDDC_OFFICER_COMPANY.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_OFFICER_COMPANY`; path: `/${projectKey}/CDDC_OFFICER_COMPANY`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `OFFICER_NAME` string, `OFFICER_NRIC` string, `OFFICER_OLD_IC` string, `OFFICER_ID_TYPE` string, `OFFICER_POSITION` string, `OFFICER_ADDRESS` string, `UPDATE_DATE` string

### Dataset: `CDDC_OFFICER_COMPANY_20261028`
**File:** `aar_entities/production/datasets/CDDC_OFFICER_COMPANY_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `OFFICER_NAME` string, `OFFICER_NRIC` string, `OFFICER_OLD_IC` string, `OFFICER_ID_TYPE` string, `OFFICER_POSITION` string, `OFFICER_ADDRESS` string, `UPDATE_DATE` string

### Dataset: `CDDC_OWNER_BUSINESS`
**File:** `aar_entities/production/datasets/CDDC_OWNER_BUSINESS.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_OWNER_BUSINESS`; path: `/${projectKey}/CDDC_OWNER_BUSINESS`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `OWNER_NAME` string, `OWNER_NRIC` string, `OWNER_ALT_ID_NO` string, `OWNER_GENDER` string, `OWNER_ADDRESS` string, `OWNER_DOB` string, `OWNER_NATIONALITY` string, `OWNER_POSITION` string, `OWNER_ENTRY_DATE` string, `OWNER_WITHDRAWN_DATE` string, `UPDATE_DATE` string

### Dataset: `CDDC_OWNER_BUSINESS_20261028`
**File:** `aar_entities/production/datasets/CDDC_OWNER_BUSINESS_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `OWNER_NAME` string, `OWNER_NRIC` string, `OWNER_ALT_ID_NO` string, `OWNER_GENDER` string, `OWNER_ADDRESS` string, `OWNER_DOB` string, `OWNER_NATIONALITY` string, `OWNER_POSITION` string, `OWNER_ENTRY_DATE` string, `OWNER_WITHDRAWN_DATE` string, `UPDATE_DATE` string

### Dataset: `CDDC_SHAREHOLDER_COMPANY`
**File:** `aar_entities/production/datasets/CDDC_SHAREHOLDER_COMPANY.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CDDC_SHAREHOLDER_COMPANY`; path: `/${projectKey}/CDDC_SHAREHOLDER_COMPANY`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `SHAREHOLDER_NAME` string, `SHAREHOLDER_NRIC` string, `SHAREHOLDER_OLD_IC` string, `SHAREHOLDER_ID_TYPE` string, `NO_OF_SHARE` string, `PERC_OF_SHARES` string, `SHAREHOLDER_ADDRESS` string, `UPDATE_DATE` string

### Dataset: `CDDC_SHAREHOLDER_COMPANY_20261028`
**File:** `aar_entities/production/datasets/CDDC_SHAREHOLDER_COMPANY_20261028.json`  |  Zone: EXPERIAN_INFO

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `REGISTRATION_NO` string, `NEW_REG_NO` string, `SHAREHOLDER_NAME` string, `SHAREHOLDER_NRIC` string, `SHAREHOLDER_OLD_IC` string, `SHAREHOLDER_ID_TYPE` string, `NO_OF_SHARE` string, `PERC_OF_SHARES` string, `SHAREHOLDER_ADDRESS` string, `UPDATE_DATE` string

### Dataset: `CUST_ACCT_REL_DLY_SNAP`
**File:** `aar_entities/production/datasets/CUST_ACCT_REL_DLY_SNAP.json`  |  Zone: CUST_ACCT_REL_DLY_SNAP

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CUST_ACCT_REL_DLY_SNAP`; path: `/${projectKey}/CUST_ACCT_REL_DLY_SNAP`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `me_dt` dateonly, `gcif` string, `ucif` string, `wrkf_id` string, `RVIEW_PRD` string, `TXN_STRT_DT` string, `TXN_END_DT` string, `acct_id` int, `acct_num` string, `acct_type` string, `acct_sub_type` string, `acct_sts` string, `acct_clsd_ind` string, `acct_clsd_dt` dateonly, `acct_opnd_dt` dateonly, `acct_age_days` int, `prod_id` int, `PROD_LVL4_DESC` string, `PROD_LVL5_DESC` string, `CURR_BAL_AMT` double, `anl_adb` double, `prod_hldng_type` string, `acct_incl_ind` int

### Dataset: `CUST_ACCT_REL_DLY_SNAP_SAMPLE`
**File:** `aar_entities/production/datasets/CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CUST_ACCT_REL_DLY_SNAP_SAMPLE`; path: `/${projectKey}/CUST_ACCT_REL_DLY_SNAP_SAMPLE`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `me_dt` dateonly, `gcif` string, `ucif` string, `wrkf_id` string, `cust_id` string, `rview_prd` string, `nm` string, `v_prty_clas` string, `txn_strt_dt` string, `txn_end_dt` string, `prior_12m_strt_dt` string, `prior_12m_end_dt` string, `acct_id` int, `acct_num` string, `acct_type` string, `acct_sub_type` string, `acct_sts` string, `acct_clsd_ind` string, `acct_clsd_dt` dateonly, `acct_opnd_dt` dateonly, `acct_age_days` int, `prod_id` int, `prod_level4_desc` string, `prod_level5_desc` string, `bal_oust_amt` double, `anl_adb` double, `prod_hldng_type` string, `acct_incl_ind` int

### Dataset: `CUST_MO_SNAP_UAT`
**File:** `aar_entities/production/datasets/CUST_MO_SNAP_UAT.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `CUST_MO_SNAP`; mode: `table`

### Dataset: `CUST_PRFL_DLY_SNAP`
**File:** `aar_entities/production/datasets/CUST_PRFL_DLY_SNAP.json`  |  Zone: CUST_PRFL_DLY_SNAP

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CUST_PRFL_DLY_SNAP`; path: `/${projectKey}/CUST_PRFL_DLY_SNAP`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `TXN_STRT_DT` string, `TXN_END_DT` string, `RVIEW_PRD` string, `gcif` string, `ucif` string, `cust_id` string, `nm` string, `PRTY_CLAS` string, `wrkf_id` string, `wrkf_type` string, `wrkf_crt_dt` string, `IDSTRY_CD` string, `IDSTRY_DESC` string, `IDSTRY_TYPE` string, `FINAL_AL` string, `LEGAL_STRC` string, `ORG_SIZE` string, `INC_DT` string, `EXP_DT` string, `EXP_DT_UPDT_DT` string, `STS` string, `NOB` string, `FIN_YE` string, `AST` string, `PAIDUP_CAP` string, `N_DRCTRS` string, `SNGL_CP_IND` string

### Dataset: `CUST_TAGLEVEL_COMMENT`
**File:** `aar_entities/production/datasets/CUST_TAGLEVEL_COMMENT.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_CUST_TAGLEVEL_COMMENT`; path: `/${projectKey}/CUST_TAGLEVEL_COMMENT`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `gcif` string, `ucif` string, `wrkf_id` string, `rview_prd` string, `prod_hldng` string, `section_text` string

### Dataset: `DV_TXN_DTL_CA_MOD`
**File:** `aar_entities/production/datasets/DV_TXN_DTL_CA_MOD.json`  |  Zone: SM -TEST

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_DV_TXN_DTL_CA_MOD`; path: `/${projectKey}/DV_TXN_DTL_CA_MOD`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_prd` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `trans_type_code` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `ENT_ACCT_COMMENT`
**File:** `aar_entities/production/datasets/ENT_ACCT_COMMENT.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_ACCT_COMMENT`; path: `/${projectKey}/ENT_ACCT_COMMENT`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `prod_hldng_type` string, `flag_writeup` string, `acct_comment_block` string

### Dataset: `ENT_ACCT_REV_REF`
**File:** `aar_entities/production/datasets/ENT_ACCT_REV_REF.json`  |  Zone: ENT_ACCT_REV_REF

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_ACCT_REV_REF`; path: `/${projectKey}/ENT_ACCT_REV_REF`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `rview_prd` string, `acct_id` int, `acct_num` string, `rview_mo` string, `txn_yr` string, `txn_mo` string

### Dataset: `ENT_ACCT_RISK_PRFL`
**File:** `aar_entities/production/datasets/ENT_ACCT_RISK_PRFL.json`  |  Zone: ENT_ACCT_RISK_PRFL

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_ACCT_RISK_PRFL`; path: `/${projectKey}/ENT_ACCT_RISK_PRFL`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `rview_prd` string, `acct_num` string, `prod_level4_desc` string, `prod_level5_desc` string, `prod_hldng_type` string, `txn_strt_dt` string, `txn_end_dt` string, `curr_bal_amt` double, `tot_yrly_cr_amt` double, `max_mo_cr_amt` double, `max_mo_dr_amt` double, `acct_txn_cnt` bigint, `ast` double, `nm` string, `legal_strc` string, `idstry_desc` string, `org_size` string, `paidup_cap` double, `inc_dt` string, `acct_opnd_dt` dateonly, `acct_age_days` int, `fl_1_clean_cr_amt` double, `fl_1_clean_cr_ast_ratio` double, `fl_2_suspc_cntpty_list` array, `fl_2_suspc_cntpty_dr_cnt_list` array, `fl_2_suspc_cntpty_dr_amt_list` array, `fl_2_suspc_cntpty_cr_cnt_list` array, `fl_2_suspc_cntpty_cr_amt_list` array, `fl_2_suspc_cntpty_final_al_list` array, `fl_2_suspc_cntpty_mule_mlex_info_source_list` array, `fl_2_suspc_cntpty_mule_mlex_resolution_list` array, `fl_3_sml_gmbl_cr_cnt` bigint, `fl_3_gmbl_kw_list` array, `fl_5_fgn_cr_amt` double, `fl_5_frgn_cr_thrsh` double, `br6_dly_clean_cr_thrsh` int, `fl_6_yrly_cr_thrsh` int, `fl_6_yrly_clean_cr_amt` double, `fl_6_yrly_clean_dr_amt` double, `fl_6_yrly_dr_cr_ratio` double, `fl_6_yrly_passthrough_ind` int, `fl_6_anl_adb` double, `fl_6_n_days_hit` bigint, `fl_6_t10_hit_days_list` array, `fl_6_t10_hit_clean_cr_list` array, `fl_6_t10_hit_clean_dr_list` array, `fl_6_t10_hit_dr_cr_ratio_list` array, `fl_7_yrly_clean_cr_amt` double, `fl_7_yrly_dr_amt` bigint, `fl_7_days_incorporated` int, `fl_7_sngl_cp_ind` string, `fl_8_new_inc_ind` int, `fl_8_new_acct_ind` int, `fl_8_new_acct_30d_end_dt` dateonly, `fl_8_30d_clean_cr_amt` double, `fl_9_hit_cash_dep_amt_list` array, `fl_9_hit_months_list` array, `fl_9_mo_cash_dep_thrsh` int, `fl_10_n_days_hit` bigint, `fl_10_t10_hit_days_list` array, `fl_10_t10_hit_clean_cr_list` array, `fl_10_t10_hit_clean_dr_list` array, `fl_10_t10_hit_dr_cr_ratio_list` array, `fl_10_cash_wdrw_cnt` bigint, `fl_oos_ln_bal_cr_lmt_reduc_pct` double, `fl_oos_ln_cr_lmt` double, `fl_busn_rule_acct_1_yes` int, `fl_busn_rule_acct_1_no` int, `fl_busn_rule_acct_2_yes` int, `fl_busn_rule_acct_2_no` int, `fl_busn_rule_acct_3_yes` int, `fl_busn_rule_acct_3_no` int, `fl_busn_rule_acct_5_profit_yes` int, `fl_busn_rule_acct_5_nonprofit_yes` int, `fl_busn_rule_acct_5_no` int, `fl_busn_rule_acct_6_yes` int, `fl_busn_rule_acct_6_no` int, `fl_busn_rule_acct_7_yes` int, `fl_busn_rule_acct_7_no` int, `fl_busn_rule_acct_8_yes` int, `fl_busn_rule_acct_8_no` int, `fl_busn_rule_acct_9_yes` int, `fl_busn_rule_acct_9_no` int, `fl_busn_rule_acct_10_yes` int, `fl_busn_rule_acct_10_no` int, `fl_oos_suspc_fd_yes` int, `fl_oos_suspc_ln_hp_yes` int, `fl_oos_suspc_ln_hp_no` int, `fl_oos_suspc_cc_yes` int, `fl_oos_suspc_cc_no` int, `fl_whitelst_1_no_txn_acct` int, `fl_whitelst_2_min_txn_acct` int, `fl_whitelst_3_bank_init_txn_acct` int, `fl_final_whitelist_acct` int

### Dataset: `ENT_CUST_PRFL_DLY_SNAP`
**File:** `aar_entities/production/datasets/ENT_CUST_PRFL_DLY_SNAP.json`  |  Zone: CUST_PRFL_DLY_SNAP

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_CUST_PRFL_DLY_SNAP`; path: `/${projectKey}/ENT_CUST_PRFL_DLY_SNAP`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `TXN_STRT_DT` string, `TXN_END_DT` string, `RVIEW_PRD` string, `GCIF` string, `UCIF` string, `cust_id` string, `nm` string, `prty_clas` string, `wrkf_id` string, `wrkf_type` string, `wrkf_crt_dt` string, `IDSTRY_CD` string, `IDSTRY_DESC` string, `IDSTRY_TYPE` string, `FINAL_AL` string, `LEGAL_STRC` string, `ORG_SIZE` string, `INC_DT` string, `EXP_DT` string, `EXP_DT_UPDT_DT` string, `STS` string, `NOB` string, `FIN_YE` string, `AST` string, `PAIDUP_CAP` string, `N_DRCTRS` string, `SNGL_CP_IND` string

### Dataset: `ENT_CUST_RISK_PRFL`
**File:** `aar_entities/production/datasets/ENT_CUST_RISK_PRFL.json`  |  Zone: END_CUST_RISK_PRFL

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_CUST_RISK_PRFL`; path: `/${projectKey}/ENT_CUST_RISK_PRFL`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `cust_id` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `inc_dt` string, `ast` double, `prod_hldng` string, `nm` string, `legal_strc` string, `idstry_desc` string, `n_accts` bigint, `n_casa_accts` bigint, `n_non_casa_accts` bigint, `n_other_accts` bigint, `n_casa_whitelist_accts` bigint, `tot_yrly_cr_amt` double, `fl_1_abnml_dep` int, `fl_2_suspc_cntpty` int, `fl_2_suspc_cntpty_custlvl` int, `fl_2_suspc_cntpty_list` array, `fl_2_suspc_cntpty_dr_cnt_list` array, `fl_2_suspc_cntpty_dr_amt_list` array, `fl_2_suspc_cntpty_cr_cnt_list` array, `fl_2_suspc_cntpty_cr_amt_list` array, `fl_2_suspc_cntpty_final_al_list` array, `fl_2_suspc_cntpty_mule_mlex_info_source_list` array, `fl_2_suspc_cntpty_mule_mlex_resolution_list` array, `fl_3_ilgl_gmbl` int, `fl_3_ilgl_gmbl_custlvl` int, `fl_3_sml_gmbl_cr_cnt` bigint, `fl_3_gmbl_kw_list` array, `fl_4_outdated_info` int, `fl_4_sts` string, `fl_4_exp_dt` string, `fl_5_abnml_frgn_dep` int, `fl_6_passthrough_low_adb` int, `fl_7_sngl_cp_abnml_dep_wdrw` int, `fl_7_sngl_cp_abnml_dep_wdrw_custlvl` int, `fl_7_yrly_clean_cr_amt` double, `fl_7_yrly_dr_amt` double, `fl_8_new_inc_abnml_dep` int, `fl_9_abnml_cash_dep` int, `fl_10_passthrough_cash_wdrw` int, `fl_whitelst_1_no_txn` int, `fl_whitelst_2_min_txn` int, `fl_whitelst_3_bank_init_txn_only` int, `fl_oos_fd` int, `fl_oos_suspc_ln_hp` int, `fl_oos_suspc_cc` int, `n_casa_rf` int, `n_non_casa_rf` int, `final_casa_whitelist_ind` int

### Dataset: `ENT_DLY_ACCT_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_DLY_ACCT_TXN_SUM.json`  |  Zone: TXN Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_DLY_ACCT_TXN_SUM`; path: `/${projectKey}/ENT_DLY_ACCT_TXN_SUM`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `txn_dt` dateonly, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `idstry_type` string, `legal_strc` string, `org_size` string, `dly_cr_amt` double, `dly_cr_cnt` bigint, `dly_dr_amt` double, `dly_dr_cnt` bigint, `dly_small_gmbl_cr_cnt` bigint, `dly_g10_gmbl_cr_ind` int, `sens_gmbl_kywd_list` array, `br6_dly_clean_cr_thrsh` int, `br6_dly_clean_cr_amt` double, `br6_dly_clean_dr_amt` double, `br6_dly_clean_dr_cr_ratio` double, `br8_dly_clean_cr_amt` double, `br10_dly_clean_cr_thrsh` int, `br10_dly_clean_cr_amt` double, `br10_dly_clean_dr_amt` double, `br10_dly_clean_dr_cr_ratio` double, `br6_dly_passthrough_ind` int, `br10_passthrough_ind` int

### Dataset: `ENT_DLY_CUST_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_DLY_CUST_TXN_SUM.json`  |  Zone: TXN Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_DLY_CUST_TXN_SUM`; path: `/${projectKey}/ENT_DLY_CUST_TXN_SUM`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `txn_dt` dateonly, `gcif` string, `ucif` string, `wrkf_id` string, `dly_cr_amt` double, `dly_cr_cnt` bigint, `dly_dr_amt` double, `dly_dr_cnt` bigint, `dly_small_gmbl_cr_cnt` bigint, `sens_gmbl_kywd_list` array, `dly_g10_gmbl_cr_ind` int

### Dataset: `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`
**File:** `aar_entities/production/datasets/ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_domestic_monthly_consistent_ind_acctlevel`; path: `/${projectKey}/domestic_monthly_consistent_ind_acctlevel`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `acct_num` string, `gcif` string, `domestic_no_monthly_outlier_ind` int

### Dataset: `ENT_DV_TXN_DTL`
**File:** `aar_entities/production/datasets/ENT_DV_TXN_DTL.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_DV_TXN_DTL`; path: `/${projectKey}/ENT_DV_TXN_DTL`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `monetary_txn_ind` int, `intrnl_tfr_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `abnml_cr_txn_cat_incl_ind` int, `inv_desc_ind` int, `remt_join_key` string

### Dataset: `ENT_DV_TXN_DTL_CA`
**File:** `aar_entities/production/datasets/ENT_DV_TXN_DTL_CA.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_DV_TXN_DTL_CA`; path: `/${projectKey}/ENT_DV_TXN_DTL_CA`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `trans_type_code` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `ENT_DV_TXN_DTL_NEW`
**File:** `aar_entities/production/datasets/ENT_DV_TXN_DTL_NEW.json`  |  Zone: ENT_DV_TXN_DTL

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_DV_TXN_DTL_NEW`; path: `/${projectKey}/ENT_DV_TXN_DTL_NEW`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` dateonly, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` int, `reversal_ind` int, `monetary_txn_ind` int, `intrnl_tfr_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `abnml_cr_txn_cat_incl_ind` int, `inv_desc_ind` int, `remt_join_key` string

### Dataset: `ENT_DV_TXN_DTL_SA`
**File:** `aar_entities/production/datasets/ENT_DV_TXN_DTL_SA.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_DV_TXN_DTL_SA`; path: `/${projectKey}/ENT_DV_TXN_DTL_SA`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` string, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `txn_cd` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` string, `reversal_ind` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `ENT_GENERATED_RULE`
**File:** `aar_entities/production/datasets/ENT_GENERATED_RULE.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_GENERATED_RULE`; path: `/${projectKey}/ENT_GENERATED_RULE`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `rview_prd` string, `prod_level4_desc` string, `prod_level5_desc` string, `prod_hldng_type` string, `comment_tag` string, `tag_priority` int, `trigr_col` string, `piece_text` string

### Dataset: `ENT_MO_ACCT_ACTV_SUM`
**File:** `aar_entities/production/datasets/ENT_MO_ACCT_ACTV_SUM.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_ACCT_ACTV_SUM`; path: `/${projectKey}/ENT_MO_ACCT_ACTV_SUM`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_mo` string, `dep_amt` double, `dep_cnt` bigint, `wdrw_amt` double, `wdrw_cnt` bigint, `cntpty` string, `desc` string, `tot_cnt` bigint, `tot_amt` double, `cat` string

### Dataset: `ENT_MO_DOMESTIC_CASA_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_MO_DOMESTIC_CASA_TXN_SUM.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOMESTIC_CASA_TXN_SUM`; path: `/${projectKey}/ENT_MO_DOMESTIC_CASA_TXN_SUM`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `acct_num` string, `cal_dt` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `p12m_txn_strt_dt` string, `p12m_txn_end_dt` string, `acct_opnd_dt` dateonly, `rview_mo` string, `period_label` string, `tot_mo_dr_amt` double, `tot_mo_cr_amt` double, `account_type` string

### Dataset: `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`
**File:** `aar_entities/production/datasets/ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`; path: `/${projectKey}/ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `acct_num` string, `gcif` string, `tot_domestic_cr_txn_amt_q1` double, `tot_domestic_cr_txn_amt_q3` double, `tot_domestic_cr_txn_amt_iqr` double, `tot_domestic_dr_txn_amt_q1` double, `tot_domestic_dr_txn_amt_q3` double, `tot_domestic_dr_txn_amt_iqr` double, `domestic_cr_mo_txn_amt_threshold` double, `domestic_dr_mo_txn_amt_threshold` double

### Dataset: `ENT_MO_DOMESTIC_CA_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_MO_DOMESTIC_CA_TXN_SUM.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOMESTIC_CA_TXN_SUM`; path: `/${projectKey}/ENT_MO_DOMESTIC_CA_TXN_SUM`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_mo` string, `txn_prd_lbl` string, `mo_dr_amt` double, `mo_cr_amt` double

### Dataset: `ENT_MO_DOMESTIC_CNSTY`
**File:** `aar_entities/production/datasets/ENT_MO_DOMESTIC_CNSTY.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOMESTIC_CNSTY`; path: `/${projectKey}/ENT_MO_DOMESTIC_CNSTY`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `prior_12m_strt_dt` string, `prior_12m_end_dt` string, `acct_opnd_dt` dateonly, `acct_age_days` int, `rview_mo` string, `mo_cr_amt` double, `mo_dr_amt` double, `mo_domestic_cr_amt_q1` double, `mo_domestic_cr_amt_q3` double, `mo_domestic_cr_amt_iqr` double, `mo_domestic_dr_amt_q1` double, `mo_domestic_dr_amt_q3` double, `mo_domestic_dr_amt_iqr` double, `domestic_mo_cr_amt_threshold` double, `domestic_mo_dr_amt_threshold` double, `review_dates_list` array, `estr_tagging_list` array, `estr_raised_ind` int, `whitelist_domestic_no_outlier_ind` int

### Dataset: `ENT_MO_DOMESTIC_SA_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_MO_DOMESTIC_SA_TXN_SUM.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOMESTIC_SA_TXN_SUM`; path: `/${projectKey}/ENT_MO_DOMESTIC_SA_TXN_SUM`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `prior_12m_strt_dt` string, `prior_12m_end_dt` string, `acct_opnd_dt` dateonly, `acct_age_days` int, `chnl` string, `rview_mo` string, `period_label` string, `mo_dr_amt` double, `mo_cr_amt` double

### Dataset: `ENT_MO_DOMESTIC_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_MO_DOMESTIC_TXN_SUM.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOMESTIC_TXN_SUM`; path: `/${projectKey}/ENT_MO_DOMESTIC_TXN_SUM`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `prior_12m_strt_dt` string, `prior_12m_end_dt` string, `acct_opnd_dt` dateonly, `acct_age_days` int, `chnl` string, `rview_mo` string, `period_label` string, `mo_dr_amt` double, `mo_cr_amt` double

### Dataset: `ENT_MO_DOM_CNSTY`
**File:** `aar_entities/production/datasets/ENT_MO_DOM_CNSTY.json`  |  Zone: Consistency Zone - KIV

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOM_CNSTY`; path: `/${projectKey}/ENT_MO_DOM_CNSTY`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_mo` string, `mo_cr_amt` double, `mo_dr_amt` double, `mo_do_cr_amt_q1` double, `mo_dom_cr_amt_q3` double, `mo_dom_cr_amt_iqr` double, `mo_dom_dr_amt_q1` double, `mo_dom_dr_amt_q3` double, `mo_dom_dr_amt_iqr` double, `dom_mo_cr_amt_thrsh` double, `dom_mo_dr_amt_thrsh` double, `estr_raised_ind` string, `whitelist_dom_no_outlier_ind` int

### Dataset: `ENT_MO_DOM_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_MO_DOM_TXN_SUM.json`  |  Zone: Consistency Zone - KIV

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_DOM_TXN_SUM`; path: `/${projectKey}/ENT_MO_DOM_TXN_SUM`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_mo` string, `txn_prd_lbl` string, `mo_dr_amt` double, `mo_cr_amt` double

### Dataset: `ENT_MO_REV_ACCT_MTRC`
**File:** `aar_entities/production/datasets/ENT_MO_REV_ACCT_MTRC.json`  |  Zone: TXN Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_REV_ACCT_MTRC`; path: `/${projectKey}/ENT_MO_REV_ACCT_MTRC`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `rview_mo` string, `idstry_type` string, `legal_strc` string, `org_size` string, `mo_bank_init_amt` double, `mo_non_bank_init_amt` double, `tot_mo_cr_amt` double, `tot_mo_dr_amt` double, `tot_amt` double, `tot_mo_cr_cnt` bigint, `tot_mo_dr_cnt` bigint, `tot_txn_cnt` bigint, `fl_1_mo_clean_cr_amt` double, `fl_5_mo_frgn_cr_amt` double, `fl_6_mo_passthrough_cr_amt` double, `fl_6_mo_passthrough_dr_amt` double, `fl_7_mo_sngl_cp_cr_amt` double, `fl_9_mo_cash_dep_thrsh` int, `mo_cash_dep_amt` double, `mo_cash_wdrw_cnt` bigint

### Dataset: `ENT_MO_SUSPC_CC_ASES`
**File:** `aar_entities/production/datasets/ENT_MO_SUSPC_CC_ASES.json`  |  Zone: ENT_MO_SUSPC_CARD_ASES

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_SUSPC_CC_ASES`; path: `/${projectKey}/ENT_MO_SUSPC_CC_ASES`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `rview_mo` string, `amt` double, `cr_lmt_amt` string, `cc_ind` int, `charge_ind` int, `fl_oos_suspc_cc_mo_ind` int, `fl_oos_suspc_charge_mo_ind` int

### Dataset: `ENT_MO_SUSPC_LN_HP_ASES`
**File:** `aar_entities/production/datasets/ENT_MO_SUSPC_LN_HP_ASES.json`  |  Zone: MO_SUSPC_LN_HP_ASES

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_MO_SUSPC_LN_HP_ASES`; path: `/${projectKey}/ENT_MO_SUSPC_LN_HP_ASES`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `acct_age_days` int, `cr_lmt_amt` double, `curr_bal_amt` double, `var_amt` double, `bal_cr_lmt_reduc_pct` double, `fl_oos_suspc_ln_hp` int

### Dataset: `ENT_REMT_CTRY_CNSTY`
**File:** `aar_entities/production/datasets/ENT_REMT_CTRY_CNSTY.json`  |  Zone: Consistency Zone - KIV

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_REMT_CTRY_CNSTY`; path: `/${projectKey}/ENT_REMT_CTRY_CNSTY`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `prior_12_mo_cr_ctry` array, `cur_12_mo_cr_ctry` array, `prior_12_mo_dr_ctry` array, `cur_12_mo_dr_ctry` array, `cr_ctry_cnsty_ind` int, `dr_ctry_cnsty_ind` int, `estr_raised_ind` int, `unid_ctry_ind` int, `whitelist_frgn_ctry_cnsty_ind` int

### Dataset: `ENT_REMT_CTRY_DIST_CNSTY`
**File:** `aar_entities/production/datasets/ENT_REMT_CTRY_DIST_CNSTY.json`  |  Zone: Consistency Zone - KIV

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_REMT_CTRY_DIST_CNSTY`; path: `/${projectKey}/ENT_REMT_CTRY_DIST_CNSTY`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `dr_cr_ind` string, `ctry_cd` string, `prior_12_mo_ctry_amt` double, `prior_12_mo_ttl_txn_amt` double, `prior_12_mo_ctry_dist` double, `cur_12_mo_ctry_amt` double, `cur_12_mo_ttl_txn_amt` double, `cur_12_mo_ctry_dist` double, `estr_raised_ind` string, `unid_ctry_ind` int, `ctry_dist_diff_pct` double, `whitelist_frgn_ctry_dist_cnsty_ind` int

### Dataset: `ENT_REMT_TXN_DTL`
**File:** `aar_entities/production/datasets/ENT_REMT_TXN_DTL.json`  |  Zone: Consistency Zone - KIV

- type: `HDFS`; managed: `True`; format: `csv`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_REMT_TXN_DTL`; path: `/${projectKey}/ENT_REMT_TXN_DTL`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `txn_dt` dateonly, `txn_prd_lbl` string, `txn_ref` string, `cury` string, `amt` double, `ctry_cd` string, `dr_cr_ind` string

### Dataset: `ENT_RULE_PIECE`
**File:** `aar_entities/production/datasets/ENT_RULE_PIECE.json`  |  Zone: FINAL_OUTPUT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_RULE_PIECE`; path: `/${projectKey}/ENT_RULE_PIECE`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `comment_tag` string, `tag_priority` int, `prod_hldng_type` string, `section_text` string

### Dataset: `ENT_YR_DOMESTIC_CASA_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_YR_DOMESTIC_CASA_TXN_SUM.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_DOMESTIC_CASA_TXN_SUM`; path: `/${projectKey}/ENT_YR_DOMESTIC_CASA_TXN_SUM`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `acct_num` string, `gcif` string, `ucif` string, `wrkf_id` string, `cust_id` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `p12m_txn_strt_dt` string, `p12m_txn_end_dt` string, `acct_opnd_dt` dateonly, `account_type` string, `prior_12m_dr_tot` double, `current_12m_dr_tot` double, `prior_12m_cr_tot` double, `current_12m_cr_tot` double, `prior_12m_dr_avg` double, `current_12m_dr_avg` double, `prior_12m_cr_avg` double, `current_12m_cr_avg` double, `avg_dr_var` double, `avg_cr_var` double, `dr_diff_perc` double, `cr_diff_perc` double, `whitelist_dr_ind` int, `whitelist_cr_ind` int, `domestic_whitelist_ind` int

### Dataset: `ENT_YR_DOMESTIC_CNSTY`
**File:** `aar_entities/production/datasets/ENT_YR_DOMESTIC_CNSTY.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_DOMESTIC_CNSTY`; path: `/${projectKey}/ENT_YR_DOMESTIC_CNSTY`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `rview_prd` string, `txn_strt_dt` string, `txn_end_dt` string, `prior_12m_strt_dt` string, `prior_12m_end_dt` string, `acct_opnd_dt` dateonly, `acct_age_days` int, `prior_12m_dr_amt` double, `current_12m_dr_amt` double, `prior_12m_cr_amt` double, `current_12m_cr_amt` double, `prior_12m_dr_avg` double, `current_12m_dr_avg` double, `prior_12m_cr_avg` double, `current_12m_cr_avg` double, `avg_dr_amt_var` double, `avg_cr_amt_var` double, `avg_dr_var_perc` double, `avg_cr_var_perc` double, `review_dates_list` array, `estr_tagging_list` array, `estr_raised_ind` int, `whitelist_domestic_dr_cnsty_ind` int, `whitelist_domestic_cr_cnsty_ind` int, `whitelist_yrly_domestic_cnsty_ind` int

### Dataset: `ENT_YR_DOM_CNSTY`
**File:** `aar_entities/production/datasets/ENT_YR_DOM_CNSTY.json`  |  Zone: Consistency Zone - KIV

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_DOM_CNSTY`; path: `/${projectKey}/ENT_YR_DOM_CNSTY`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `wrkf_id` string, `gcif` string, `ucif` string, `acct_num` string, `prior_12_mo_dr_amt` double, `cur_12_mo_dr_amt` double, `prior_12_mo_cr_amt` double, `cur_12_mo_cr_amt` double, `prior_12_mo_dr_avg` double, `cur_12_mo_dr_avg` double, `prior_12_mo_cr_avg` double, `cur_12_mo_cr_avg` double, `avg_dr_var_pct` double, `avg_cr_var_pct` double, `estr_raised_ind` string, `whitelist_dom_dr_cnsty_ind` int, `whitelist_dom_cr_cnsty_ind` int, `whitelist_yrly_dom_cnsty_ind` int

### Dataset: `ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
**File:** `aar_entities/production/datasets/ENT_YR_REV_ACCT_CNTPTY_CR_RNK.json`  |  Zone: CNTPTY TXN

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_REV_ACCT_CNTPTY_CR_RNK`; path: `/${projectKey}/ENT_YR_REV_ACCT_CNTPTY_CR_RNK`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `cntpty_list` array, `cntpty_dr_amt_list` array, `cntpty_dr_cnt_list` array, `cntpty_cr_amt_list` array, `cntpty_cr_cnt_list` array, `cntpty_final_al_list` array, `cntpty_mule_mlex_info_source_list` array, `cntpty_mule_mlex_resolution_list` array

### Dataset: `ENT_YR_REV_ACCT_MTRC`
**File:** `aar_entities/production/datasets/ENT_YR_REV_ACCT_MTRC.json`  |  Zone: TXN Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_REV_ACCT_MTRC`; path: `/${projectKey}/ENT_YR_REV_ACCT_MTRC`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `idstry_type` string, `legal_strc` string, `org_size` string, `tot_yrly_cr_amt` double, `tot_yrly_dr_amt` double, `tot_yrly_cr_cnt` bigint, `tot_yrly_dr_cnt` bigint, `max_mo_cr_amt` double, `max_mo_dr_amt` double, `yrly_bank_init_amt` double, `yrly_non_bank_init_amt` double, `fl_1_yrly_clean_cr_amt` double, `fl_5_yrly_frgn_cr_amt` double, `fl_6_yrly_cr_thrsh` int, `fl_6_yrly_cr_amt` double, `fl_6_yrly_dr_amt` double, `fl_6_yrly_cr_dr_ratio` double, `fl_7_yrly_cr_amt` double, `fl_10_yrly_cash_wdrw_cnt` bigint

### Dataset: `ENT_YR_REV_CNTPTY_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_YR_REV_CNTPTY_TXN_SUM.json`  |  Zone: CNTPTY TXN

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_REV_CNTPTY_TXN_SUM`; path: `/${projectKey}/ENT_YR_REV_CNTPTY_TXN_SUM`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `acct_num` string, `cntpty` string, `YRLY_CNTPTY_DR_AMT` double, `YRLY_CNTPTY_DR_CNT` int, `YRLY_CNTPTY_CR_AMT` double, `YRLY_CNTPTY_CR_CNT` int, `n_cntpty_nm_match` int, `CNTPTY_CUST_NM_MATCH_IND` int, `cntpty_ucif` string, `CNTPTY_GCIF` string, `CNTPTY_IDSTRY_DESC` string, `CNTPTY_FINAL_AL` string, `CNTPTY_MULE_MLEX_INFO_SOURCE` string, `CNTPTY_MULE_MLEX_RESOLUTION` string, `FL_2_SUSPC_CNTPTY` int

### Dataset: `ENT_YR_REV_CUST_CNTPTY_CR_RNK`
**File:** `aar_entities/production/datasets/ENT_YR_REV_CUST_CNTPTY_CR_RNK.json`  |  Zone: CNTPTY TXN

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_REV_CUST_CNTPTY_CR_RNK`; path: `/${projectKey}/ENT_YR_REV_CUST_CNTPTY_CR_RNK`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `cntpty_list` array, `cntpty_dr_amt_list` array, `cntpty_dr_cnt_list` array, `cntpty_cr_amt_list` array, `cntpty_cr_cnt_list` array, `cntpty_final_al_list` array, `cntpty_mule_mlex_info_source_list` array, `cntpty_mule_mlex_resolution_list` array

### Dataset: `ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
**File:** `aar_entities/production/datasets/ENT_YR_REV_CUST_CNTPTY_TXN_SUM.json`  |  Zone: CNTPTY TXN

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_REV_CUST_CNTPTY_TXN_SUM`; path: `/${projectKey}/ENT_YR_REV_CUST_CNTPTY_TXN_SUM`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `cntpty` string, `yrly_cntpty_dr_amt` double, `yrly_cntpty_dr_cnt` bigint, `yrly_cntpty_cr_amt` double, `yrly_cntpty_cr_cnt` bigint, `n_cntpty_nm_match` int, `cntpty_cust_nm_match_ind` int, `cntpty_ucif` string, `cntpty_gcif` string, `cntpty_idstry_desc` string, `cntpty_final_al` string, `cntpty_mule_mlex_info_source` string, `cntpty_mule_mlex_resolution` string, `fl_2_suspc_cntpty` int

### Dataset: `ENT_YR_REV_CUST_MTRC`
**File:** `aar_entities/production/datasets/ENT_YR_REV_CUST_MTRC.json`  |  Zone: TXN Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_ENT_YR_REV_CUST_MTRC`; path: `/${projectKey}/ENT_YR_REV_CUST_MTRC`
- Partitioned by: year, month, day (pattern `/year=%{year}/month=%{month}/day=%{day}/.*`)
- Schema: `cal_dt` string, `gcif` string, `ucif` string, `wrkf_id` string, `legal_strc` string, `paidup_cap` string, `txn_end_dt_inc_dt_diff` int, `sngl_cp_ind` string, `tot_yrly_cr_amt` double, `tot_yrly_dr_amt` double, `tot_yrly_cr_cnt` bigint, `tot_yrly_dr_cnt` bigint, `fl_7_yrly_cr_amt` double

### Dataset: `EXPERIAN_INFO_PROD_TEST`
**File:** `aar_entities/production/datasets/EXPERIAN_INFO_PROD_TEST.json`  |  Zone: EXPERIAN_INFO_PROD

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_EXPERIAN_INFO_PROD_TEST`; path: `/${projectKey}/EXPERIAN_INFO_PROD_TEST`
- Schema: `cal_dt` string, `ucif` string, `incorp_dt` dateonly, `expiry_dt` dateonly, `update_dt` dateonly, `status` string, `nature_of_business` string, `n_directors` bigint, `sole_director_id` string, `shareholder_id` string, `shareholder_shares_perc` double, `financial_year_end` dateonly, `revenue` double, `paidup_capital` double, `single_cp_ind` int

### Dataset: `MISSING_CA_TXN`
**File:** `aar_entities/production/datasets/MISSING_CA_TXN.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_MISSING_CA_TXN`; path: `/${projectKey}/MISSING_CA_TXN`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `me_dt` dateonly, `gcif` string, `ucif` string, `wrkf_id` string, `cust_id` string, `rview_prd` string, `nm` string, `v_prty_clas` string, `txn_strt_dt` string, `txn_end_dt` string, `prior_12m_strt_dt` string, `prior_12m_end_dt` string, `acct_id` int, `acct_num` string, `acct_type` string, `acct_sub_type` string, `acct_sts` string, `acct_clsd_ind` string, `acct_clsd_dt` dateonly, `acct_opnd_dt` dateonly, `acct_age_days` int, `prod_id` int, `prod_level4_desc` string, `prod_level5_desc` string, `bal_oust_amt` double, `anl_adb` double, `prod_hldng_type` string, `acct_incl_ind` int

### Dataset: `MO_ACCT_BAL`
**File:** `aar_entities/production/datasets/MO_ACCT_BAL.json`  |  Zone: Source Table - REDW

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `MO_ACCT_BAL`; mode: `table`
- Schema: `ACCT_ID` int, `ME_DT` dateonly, `BUSN_SEGMT_ID` string, `LN_OF_BUS_ID` string, `PROD_ID` int, `CURY_CD` string, `PRMRY_CUST_ID` int, `BAL_OUTST_AMT` double, `BAL_OUTST_GLOBL_AMT` double, `AVG_BAL_OUT_AMT` double, `AVG_BAL_OUT_AMT_CR` double, `AVG_BAL_OUT_AMT_DR` double, `AVG_BAL_OUT_GLOBL_AMT` double, `AVG_BAL_OUT_GLOBL_AMT_CR` double, `AVG_BAL_OUT_GLOBL_AMT_DR` double, `DR_CR_IND` string, `START_TS` datetimenotz, `END_TS` datetimenotz, `START_DATE` dateonly, `END_DATE` dateonly, `RECORD_DELETED_FLAG` tinyint, `CTL_ID` smallint, `PROCESS_NAME` string, `PROCESS_ID` int, `UPDATE_PROCESS_NAME` string, `UPDATE_PROCESS_ID` int

### Dataset: `MO_ACCT_LMT`
**File:** `aar_entities/production/datasets/MO_ACCT_LMT.json`  |  Zone: Source Table - REDW

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `MO_ACCT_LMT`; mode: `table`
- Schema: `CAL_DT` dateonly, `ACCT_ID` int, `CURY_CD` string, `SHR_LMT_IND` string, `PROD_ID` int, `PRMRY_CUST_ID` int, `BUSN_SEGMT_ID` string, `LN_OF_BUS_ID` string, `CR_LMT_APPR_AMT` double, `CR_LMT_APPR_GLOBL_AMT` double, `CR_LMT_DRWG_AMT` double, `CR_LMT_DRWG_GLOBL_AMT` double, `CR_LMT_UTILISED_AMT` double, `CR_LMT_UTILISED_GLOBL_AMT` double, `START_TS` datetimenotz, `END_TS` datetimenotz, `START_DATE` dateonly, `END_DATE` dateonly, `RECORD_DELETED_FLAG` tinyint, `CTL_ID` smallint, `PROCESS_NAME` string, `PROCESS_ID` int, `UPDATE_PROCESS_NAME` string, `UPDATE_PROCESS_ID` int

### Dataset: `PROD_MO_SNAP_UAT`
**File:** `aar_entities/production/datasets/PROD_MO_SNAP_UAT.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `Teradata`; managed: `False`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `MY_EPRD2_VR_CDM`; table: `PROD_MO_SNAP`; mode: `table`

### Dataset: `SA1_Test`
**File:** `aar_entities/production/datasets/SA1_Test.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_SA1_Test`; path: `/${projectKey}/SA1_Test`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_prd` string, `rview_mo` string, `txn_id` bigint, `txn_dt` string, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `txn_cd` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` string, `reversal_ind` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `SA2_Test`
**File:** `aar_entities/production/datasets/SA2_Test.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_SA2_Test`; path: `/${projectKey}/SA2_Test`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` string, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `txn_cd` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` string, `reversal_ind` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `SA3_Test`
**File:** `aar_entities/production/datasets/SA3_Test.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_SA3_Test`; path: `/${projectKey}/SA3_Test`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `rview_mo` string, `txn_id` bigint, `txn_dt` string, `txn_dttm` date, `chnl` string, `gcif` string, `ucif` string, `cust_id` string, `wrkf_id` string, `acct_id` int, `acct_num` string, `acct_age_days` int, `acct_sub_type` string, `cntpty` string, `dr_cr_ind` string, `txn_cat` string, `txn_desc` string, `txn_cd` string, `amt` double, `statutory_pay_ind` int, `qr_cash_ind` int, `amanah_saham_ind` int, `frgn_txn_ind` int, `sens_gmbl_man_ind` int, `sens_gmbl_kywd` string, `sens_legal_gmbl_man_cntpty_ind` int, `small_txn_ind` int, `bank_init_man_ind` int, `bank_init_man_desc` string, `reversal_cd` string, `reversal_ind` int, `monetary_txn_ind` int, `internal_transfers_desc_ind` int, `passthrough_txn_cat_incl_ind` int, `new_acct_cr_txn_cat_incl_ind` int, `util_dr_ind` int, `br10_dr_txn_cat_incl_ind` int, `cash_wdrw_ind` int, `cash_dep_ind` int, `br1_cr_txn_cat_incl_ind` int, `investment_desc_ind` int, `remt_join_key` string

### Dataset: `Sensitive_Keywords`
**File:** `aar_entities/production/datasets/Sensitive_Keywords.json`  |  Zone: Source Table - Manual

- type: `UploadedFiles`; managed: `False`; format: `excel`; connection: `HDFS_WRITE`
- Schema: `category` string, `sensitive_keywords` string, `v_party_class` string, `col_3` string, `col_4` string

### Dataset: `Sensitive_Keywords_hive`
**File:** `aar_entities/production/datasets/Sensitive_Keywords_hive.json`  |  Zone: Source Table - Manual

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_Sensitive_Keywords_hive`; path: `/${projectKey}/Sensitive_Keywords_hive`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `category` string, `sensitive_keywords` string, `v_party_class` string, `col_3` string, `col_4` string

### Dataset: `WRTUP_REF`
**File:** `aar_entities/production/datasets/WRTUP_REF.json`  |  Zone: Source Table - Manual

- type: `UploadedFiles`; managed: `False`; format: `excel`; connection: `BCG_SANDBOX`
- Schema: `ID` string, `CAT` string, `GRNLT` string, `PARAM_NO` string, `PARAM_NM` string, `FL` string, `SUB_FL` string, `BR_STRONG_PRDCT` string, `TRIGR_COL` string, `TRIGR_VAL` string, `STS` string, `SCRP` string, `DEC_PLACE` string, `FL_WRTUP` string, `GOS` string, `OOS_CNCLD` string

### Dataset: `WRTUP_REF_COPY`
**File:** `aar_entities/production/datasets/WRTUP_REF_COPY.json`  |  Zone: Source Table - Manual

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_WRTUP_REF_COPY`; path: `/${projectKey}/WRTUP_REF_COPY`
- Schema: `ID` string, `CAT` string, `GRNLT` string, `PARAM_NO` string, `PARAM_NM` string, `FL` string, `SUB_FL` string, `BR_STRONG_PRDCT` string, `TRIGR_COL` string, `TRIGR_VAL` string, `STS` string, `SCRP` string, `DEC_PLACE` string, `FL_WRTUP` string, `GOS` string, `OOS_CNCLD` string

### Dataset: `acct_mo_snap`
**File:** `aar_entities/production/datasets/acct_mo_snap.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_td_hdp_transit`; database: `my_eprd_td_hdp_transit`; table: `acct_mo_snap`; mode: `table`
- Schema: `me_dt` dateonly, `acct_id` int, `acct_sts` string, `prod_id` int, `prmry_cust_id` int, `acct_clsd_ind` string, `staff_ind` string, `tnur` int, `tnur_tm_per_cd` string, `cur_grs_rt` double, `orig_cntc_grs_rt` double, `int_type_cd` string, `aa_aprvd_dt` dateonly, `acct_clsd_dt` dateonly, `acct_cury_cd` string, `acct_num` string, `acct_opnd_dt` dateonly, `acct_opng_brnch_id` int, `acct_sub_type` string, `acct_type` string, `busn_segmt_id` string, `ent_cd` string, `fincg_type_cd` string, `ln_of_bus_id` string, `maturity_dt` dateonly, `mult_tier_rt_ind` string, `parnt_acct_id` int, `rpsia_ind` string, `prod_lob` string, `cms_ind` string, `sal_ind` string, `jnt_acct_ind` string, `int_indx_cd` string, `lcs_ind` string, `finance_type` string, `facility_type` string, `acrll_bss` string, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `record_deleted_flag` string, `ctl_id` smallint, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int

### Dataset: `acct_mo_snap_hive`
**File:** `aar_entities/production/datasets/acct_mo_snap_hive.json`  |  Zone: —

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_acct_mo_snap_hive`; path: `/${projectKey}/acct_mo_snap_hive`
- Schema: `ME_DT` dateonly, `ACCT_ID` int, `ACCT_STS` string, `PROD_ID` int, `PRMRY_CUST_ID` int, `ACCT_OPND_DT` dateonly, `ACCT_CLSD_DT` dateonly, `ACCT_CLSD_IND` string, `ACCT_NUM` string, `ACCT_TYPE` string, `ACCT_SUB_TYPE` string, `BUSN_SEGMT_ID` string, `START_DATE` datetimenotz

### Dataset: `acct_mo_snap_hive_uat`
**File:** `aar_entities/production/datasets/acct_mo_snap_hive_uat.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_acct_mo_snap_hive_uat`; path: `/${projectKey}/acct_mo_snap_hive_uat`
- Schema: `ACCT_ID` int, `ACCT_STS` string, `PROD_ID` int, `PRMRY_CUST_ID` int, `ACCT_OPND_DT` dateonly, `ACCT_CLSD_DT` dateonly, `ACCT_CLSD_IND` string, `ACCT_NUM` string, `ACCT_TYPE` string, `ACCT_SUB_TYPE` string, `BUSN_SEGMT_ID` string, `START_TS` datetimenotz, `START_DATE` dateonly, `CTL_ID` smallint

### Dataset: `annual_adb_uat`
**File:** `aar_entities/production/datasets/annual_adb_uat.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_annual_adb_uat`; path: `/${projectKey}/annual_adb_uat`
- Schema: `txn_strt_dt` string, `txn_end_dt` string, `acct_num` string, `acct_id` bigint, `acct_id_acct_bal` int, `avg_annual_adb` float, `n_months_data` bigint, `acct_opnd_dt` dateonly, `acct_clsd_dt` dateonly

### Dataset: `cdd_mo_acct_bal`
**File:** `aar_entities/production/datasets/cdd_mo_acct_bal.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_vr_fcc_cdd`; database: `my_eprd_vr_fcc_cdd`; table: `cdd_mo_acct_bal`; mode: `table`
- Schema: `me_dt` dateonly, `acct_id` int, `prmry_cust_id` int, `bal_outst_globl_amt` double, `avg_bal_out_globl_amt` double, `year` string, `month` string, `day` string

### Dataset: `chech`
**File:** `aar_entities/production/datasets/chech.json`  |  Zone: SDM Zone

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_chech`; path: `/${projectKey}/chech`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `total_records` bigint, `non_null_txn_ids` bigint, `null_txn_ids` bigint, `distinct_account_txn_ids` bigint

### Dataset: `country_list`
**File:** `aar_entities/production/datasets/country_list.json`  |  Zone: Source Table - Manual

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `BCG_SANDBOX`
- Schema: `city` string, `city_ascii` string, `lat` string, `lng` string, `country` string, `iso2` string, `iso3` string, `admin_name` string, `capital` string

### Dataset: `country_list_hive`
**File:** `aar_entities/production/datasets/country_list_hive.json`  |  Zone: Source Table - Manual

- type: `HDFS`; managed: `True`; format: `csv`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_country_list_hive`; path: `/${projectKey}/country_list_hive`
- Schema: `city` string, `city_ascii` string, `lat` string, `lng` string, `country` string, `iso2` string, `iso3` string, `admin_name` string, `capital` string

### Dataset: `crr_risk_rating_approval`
**File:** `aar_entities/production/datasets/crr_risk_rating_approval.json`  |  Zone: ESTR MANUAL TMP

- type: `UploadedFiles`; managed: `False`; format: `excel`; connection: `HDFS_WRITE`
- Schema: `V_UCIF_ID` string, `N_WORKFLOW_ID` string, `N_TASK_ID` string, `V_REASON_COD` string, `V_RECOMMENDATION_COD` string, `V_COMMENTS` string, `F_ESTR_DOWNLOAD` string, `V_CREATED_BY` string, `V_UPDATED_BY` string, `D_CREATED_DTM` string, `D_UPDATED_DTM` string, `V_WF_REVIEW_RATING` string, `V_WF_REVIEW_AL` string, `V_WF_RECLASSIFICATION` string, `V_WF_PREVIOUS_RATING` string, `V_COUNTRY_OF_ONBOARDING` string, `V_WF_PREVIOUS_AL` string

### Dataset: `cust_mo_snap`
**File:** `aar_entities/production/datasets/cust_mo_snap.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_td_hdp_transit`; database: `my_eprd_td_hdp_transit`; table: `cust_mo_snap`; mode: `table`
- Schema: `cust_id` int, `me_dt` dateonly, `cust_type` string, `cntpty_type` string, `cust_clas` string, `cust_nm` string, `gcif` string, `cust_num` string, `cust_segmt` string, `borwg_cust_ind` string, `cust_rltnshp_strt_dt` dateonly, `mkt_segmt` string, `sub_mkt_segmt` string, `sub_sub_mkt_segmt` string, `srvc_cd` string, `new_ic_num` string, `other_id` string, `other_id_type` string, `bumiputera_flg` string, `home_brnch_id` int, `regd_ctry_cd` int, `perm_ctry_cd` int, `cust_src_type` string, `staff_ind` string, `active_ind` string, `cust_shrt_nm` string, `fin_inst_grp_ind` string, `spl_mention_acct_ind` string, `watch_list_ind` string, `indrl_sectr_cd` string, `bnm_asgn_num` string, `drctr_type` string, `intco_cd` string, `bkrpt_ind` string, `other_id_2` string, `other_id_type_2` string, `islamic_wealth_management_ind` string, `customer_type_code` int, `ucif_cust_num` string, `mgisc_cd` string, `rel_mgr_num` string, `rel_mgr_nm` string, `crs_status_desc` string, `fatca_status_desc` string, `pdpa_marketg_consent` string, `workplus_status_desc` string, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `record_deleted_flag` string, `ctl_id` smallint, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int

### Dataset: `cust_mo_snap_hive_uat`
**File:** `aar_entities/production/datasets/cust_mo_snap_hive_uat.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_cust_mo_snap_hive_uat`; path: `/${projectKey}/cust_mo_snap_hive_uat`
- Schema: `CUST_ID` int, `GCIF` string, `CUST_TYPE` string, `OTHER_ID` string, `NEW_IC_NUM` string, `OTHER_ID_TYPE` string, `OTHER_ID_2` string, `OTHER_ID_TYPE_2` string, `SPL_MENTION_ACCT_IND` string, `WATCH_LIST_IND` string, `BNM_ASGN_NUM` string, `CUST_CLAS` string, `CUST_NM` string, `ACTIVE_IND` string, `CUST_RLTNSHP_STRT_DT` dateonly, `MKT_SEGMT` string, `SUB_MKT_SEGMT` string, `SRVC_CD` string, `CUST_SEGMT` string, `START_TS` datetimenotz, `START_DATE` dateonly, `CTL_ID` smallint

### Dataset: `cust_prfl_dly_snap_mod`
**File:** `aar_entities/production/datasets/cust_prfl_dly_snap_mod.json`  |  Zone: —

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_cust_prfl_dly_snap_mod`; path: `/${projectKey}/cust_prfl_dly_snap_mod`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)

### Dataset: `cust_prfl_sample`
**File:** `aar_entities/production/datasets/cust_prfl_sample.json`  |  Zone: Delete Later

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_cust_prfl_sample`; path: `/${projectKey}/cust_prfl_sample`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `txn_strt_dt` string, `txn_end_dt` string, `rview_prd` string, `prior_12m_start_dt` string, `prior_12m_end_dt` string, `gcif` string, `ucif` string, `cust_id` string, `nm` string, `v_prty_clas` string, `wrkf_id` string, `v_wrkf_type` string, `wrkf_crt_dt` string, `last_review_dt` string, `v_industry_code` string, `v_industry_desc` string, `industry_type` string, `v_final_al` string, `v_legal_structure` string, `v_org_size` string, `experian_incorp_dt` string, `redw_incorp_dt` string, `expiry_dt` string, `update_dt` string, `status` string, `nature_of_business` string, `financial_year_end` string, `experian_ast` string, `redw_ast` string, `experian_paidup_capital` string, `redw_paidup_capital` string, `experian_n_directors` string, `redw_n_directors` string, `sole_director_id` string, `shareholder_id` string, `shareholder_shares_perc` string, `redw_single_cp_ind` string, `experian_single_cp_ind` string

### Dataset: `eSTR_tagging`
**File:** `aar_entities/production/datasets/eSTR_tagging.json`  |  Zone: ESTR MANUAL TMP

- type: `UploadedFiles`; managed: `False`; format: `csv`; connection: `HDFS_WRITE`
- Schema: `WORKFLOWID` string, `GCIF` string, `UCIF` string, `RAISE_ESTR` string, `DATE_1` string

### Dataset: `eSTR_tagging_copy`
**File:** `aar_entities/production/datasets/eSTR_tagging_copy.json`  |  Zone: ESTR MANUAL TMP

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_eSTR_tagging_copy`; path: `/${projectKey}/eSTR_tagging_copy`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `WORKFLOWID` string, `GCIF` string, `UCIF` string, `RAISE_ESTR` string, `DATE_1` string

### Dataset: `experian_info`
**File:** `aar_entities/production/datasets/experian_info.json`  |  Zone: EXPERIAN_INFO

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_experian_info`; path: `/${projectKey}/experian_info`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `cal_dt` string, `ucif` string, `incorp_dt` string, `expiry_dt` string, `update_dt` string, `status` string, `nature_of_business` string, `n_directors` bigint, `sole_director_id` string, `shareholder_id` string, `shareholder_shares_perc` string, `financial_year_end` string, `revenue` string, `paidup_capital` string, `single_cp_ind` int

### Dataset: `gcif_listing`
**File:** `aar_entities/production/datasets/gcif_listing.json`  |  Zone: Source Table - Manual

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_gcif_listing`; path: `/${projectKey}/gcif_listing`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `V_UCIF_ID` string, `V_CUST_CIF_ID` string, `V_PARTY_CLASS` string, `WORKFLOW_ID` string, `V_WORKFLOW_TYPE` string, `WORKFLOW_CREATE_DT` string, `TRAN_START_DT` string, `TRAN_END_DT` string

### Dataset: `historical_estr_custlvl`
**File:** `aar_entities/production/datasets/historical_estr_custlvl.json`  |  Zone: ESTR MANUAL TMP

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_historical_estr_custlvl`; path: `/${projectKey}/historical_estr_custlvl`
- Partitioned by: year, month, day (pattern `/%{year}/%{month}/%{day}/.*`)
- Schema: `gcif` string, `ucif` string, `last_rview_dt` dateonly, `rview_dt_list` array, `estr_tagging_list` array, `estr_raised_ind` int

### Dataset: `mo_acct_bal_hive`
**File:** `aar_entities/production/datasets/mo_acct_bal_hive.json`  |  Zone: Source Table - REDW

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_mo_acct_bal_hive`; path: `/${projectKey}/mo_acct_bal_hive`
- Schema: `ME_DT` dateonly, `ACCT_ID` int, `ME_DT_1` dateonly, `BUSN_SEGMT_ID` string, `LN_OF_BUS_ID` string, `PROD_ID` int, `CURY_CD` string, `PRMRY_CUST_ID` int, `BAL_OUTST_AMT` double, `BAL_OUTST_GLOBL_AMT` double, `DR_CR_IND` string, `RECORD_DELETED_FLAG` tinyint

### Dataset: `mo_acct_bal_transit`
**File:** `aar_entities/production/datasets/mo_acct_bal_transit.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_td_hdp_transit`; database: `my_eprd_td_hdp_transit`; table: `mo_acct_bal`; mode: `table`
- Schema: `acct_id` int, `me_dt` dateonly, `busn_segmt_id` string, `ln_of_bus_id` string, `prod_id` int, `cury_cd` string, `prmry_cust_id` int, `bal_outst_amt` double, `bal_outst_globl_amt` double, `avg_bal_out_amt` double, `avg_bal_out_amt_cr` double, `avg_bal_out_amt_dr` double, `avg_bal_out_globl_amt` double, `avg_bal_out_globl_amt_cr` double, `avg_bal_out_globl_amt_dr` double, `dr_cr_ind` string, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `record_deleted_flag` string, `ctl_id` smallint, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int

### Dataset: `mo_acct_lmt_hive`
**File:** `aar_entities/production/datasets/mo_acct_lmt_hive.json`  |  Zone: Source Table - REDW

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_mo_acct_lmt_hive`; path: `/${projectKey}/mo_acct_lmt_hive`
- Schema: `CAL_DT` dateonly, `ACCT_ID` int, `CURY_CD` string, `SHR_LMT_IND` string, `PROD_ID` int, `PRMRY_CUST_ID` int, `CR_LMT_APPR_AMT` double, `CR_LMT_APPR_GLOBL_AMT` double, `CR_LMT_UTILISED_AMT` double, `CR_LMT_UTILISED_GLOBL_AMT` double, `RECORD_DELETED_FLAG` tinyint

### Dataset: `mo_acct_lmt_transit`
**File:** `aar_entities/production/datasets/mo_acct_lmt_transit.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_td_hdp_transit`; database: `my_eprd_td_hdp_transit`; table: `mo_acct_lmt`; mode: `table`
- Schema: `cal_dt` dateonly, `acct_id` int, `cury_cd` string, `shr_lmt_ind` string, `prod_id` int, `prmry_cust_id` int, `busn_segmt_id` string, `ln_of_bus_id` string, `cr_lmt_appr_amt` double, `cr_lmt_appr_globl_amt` double, `cr_lmt_drwg_amt` double, `cr_lmt_drwg_globl_amt` double, `cr_lmt_utilised_amt` double, `cr_lmt_utilised_globl_amt` double, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `record_deleted_flag` string, `ctl_id` smallint, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int

### Dataset: `prod_mo_snap`
**File:** `aar_entities/production/datasets/prod_mo_snap.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_td_hdp_transit`; database: `my_eprd_td_hdp_transit`; table: `prod_mo_snap`; mode: `table`
- Schema: `me_dt` dateonly, `prod_id` int, `hiery_type` string, `prod_cd` string, `prod_desc` string, `prod_level8_desc` string, `prod_cd_level8` string, `prod_level7_desc` string, `prod_cd_level7` string, `prod_level6_desc` string, `prod_cd_level6` string, `prod_level5_desc` string, `prod_cd_level5` string, `prod_level4_desc` string, `prod_cd_level4` string, `prod_level3_desc` string, `prod_cd_level3` string, `prod_level2_desc` string, `prod_cd_level2` string, `prod_level1_desc` string, `prod_cd_level1` string, `prod_level0_desc` string, `prod_cd_level0` string, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `record_deleted_flag` string, `ctl_id` smallint, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int

### Dataset: `prod_mo_snap_hive_uat`
**File:** `aar_entities/production/datasets/prod_mo_snap_hive_uat.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_prod_mo_snap_hive_uat`; path: `/${projectKey}/prod_mo_snap_hive_uat`
- Schema: `PROD_ID` int, `HIERY_TYPE` string, `PROD_CD` string, `PROD_DESC` string, `PROD_LEVEL5_DESC` string, `PROD_CD_LEVEL5` string, `PROD_LEVEL4_DESC` string, `PROD_CD_LEVEL4` string, `PROD_LEVEL3_DESC` string, `PROD_CD_LEVEL3` string, `PROD_LEVEL2_DESC` string, `PROD_CD_LEVEL2` string, `PROD_LEVEL1_DESC` string, `PROD_CD_LEVEL1` string, `PROD_LEVEL0_DESC` string, `PROD_CD_LEVEL0` string, `START_TS` datetimenotz, `END_TS` datetimenotz, `START_DATE` dateonly, `END_DATE` dateonly, `RN` bigint

### Dataset: `review_acct_uat`
**File:** `aar_entities/production/datasets/review_acct_uat.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `HDFS`; managed: `True`; format: `parquet`; connection: `HDFS_WRITE`; database: `${db_hdfs_out}`; table: `${projectKey}_review_acct_uat`; path: `/${projectKey}/review_acct_uat`
- Schema: `cal_dt` string, `txn_strt_dt` string, `txn_end_dt` string, `gcif` string, `ucif` string, `cust_id` string, `nm` string, `acct_id` int, `acct_num` string, `acct_type` string, `acct_sts` string, `acct_clsd_ind` string, `acct_opnd_dt` dateonly, `acct_clsd_dt` dateonly, `acct_sub_type` string, `prmry_cust_id` int, `prod_id` int

### Dataset: `review_acct_uat_teradata`
**File:** `aar_entities/production/datasets/review_acct_uat_teradata.json`  |  Zone: SOURCE TABLES TMP - UAT

- type: `Teradata`; managed: `True`; connection: `MBB_PRD_TD_CDOMY_UMSK`; database: `${db_td_out}`; table: `${projectKey}_review_acct_uat_teradata`; mode: `table`
- Schema: `cal_dt` string, `txn_strt_dt` string, `txn_end_dt` string, `gcif` bigint, `ucif` bigint, `cust_id` bigint, `nm` string, `acct_id` bigint, `acct_num` string, `acct_type` string, `acct_sts` string, `acct_clsd_ind` string, `acct_opnd_dt` dateonly, `acct_clsd_dt` dateonly, `acct_sub_type` string, `prmry_cust_id` bigint, `prod_id` double

### Dataset: `si100001_cbs_medtl`
**File:** `aar_entities/production/datasets/si100001_cbs_medtl.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si100001_cbs_medtl`; mode: `table`
- Schema: `customer_number_key` int, `acct_number_key` int, `tran_src_cd_id` bigint, `tran_ref_id` double, `src_acct_number` string, `src_owner_frb_branch_no` string, `src_acct_frb_branch_no` string, `owner_frb_branch_no_key` int, `acct_frb_branch_no_key` int, `acct_number` bigint, `product` string, `external_trans_code` string, `trans_source_code` string, `trans_type_code` int, `customer_number` int, `customer_name` string, `serial_number` string, `employee_entered` string, `owner_institution` int, `beginning_balance` double, `ending_balance` double, `process_date` dateonly, `process_time` string, `effective_date` dateonly, `expiration_date` dateonly, `old_passbook_balance` double, `trn_institution_no` int, `number_of_items` bigint, `originator` string, `reversal_code` int, `desc_1` string, `amount` double, `amount_a` double, `amount_b` double, `amount_c` double, `amount_e` double, `amount_j` double, `owner_frb_branch_name` string, `owner_frb_branch_no` int, `owner_frb_ref_no` int, `acct_frb_branch_name` string, `acct_frb_branch_no` int, `acct_frb_ref_no` int, `curr_process_date` dateonly, `run_number` int, `relationship_code` int, `value_control_number` int, `stmt_print_ind` string, `passbook_code` int, `sup_id` bigint, `desc_2` string, `acct_group_desc` string, `pan` string, `address_id` string, `gl_acct_number` string, `related_acct_no` bigint, `reason_code` int, `gst_amount` double, `gst_type` string, `gst_total_amount` double, `gst_tax_invoice_no` string, `gst_amount_d` double, `wo_gst_register_no` string, `wo_gst_supplier_name` string, `wo_float_exp_date` dateonly, `wo_owner_network_id` string, `wo_issuer_network_id` string, `wo_va_number` bigint, `filler` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `wo_fe_number` string, `wo_lg_number` string, `wo_rgsotc_owind` string, `wo_rgsotc_filler` string, `wo_epf_name2` string, `counterparty_name` string, `recipient_ref` string, `oth_pymt_dtls` string, `year` string, `month` string, `day` string

### Dataset: `si106006_svg_safjrn`
**File:** `aar_entities/production/datasets/si106006_svg_safjrn.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si106006_svg_safjrn`; mode: `table`
- Schema: `tran_src_cd_id` bigint, `tran_ref_id` double, `jacct_brnch_key` int, `src_jacct_brnch` string, `jacct_key` int, `jident` string, `jacct` string, `joldbal` bigint, `jfloat` string, `jabtelor` string, `jdateor` string, `jtamt` double, `jcode` string, `jterm` string, `jabtel` string, `jnum` string, `jdate` string, `jtime` string, `jabtel1` string, `jlastj` string, `jlastt` string, `jlate` string, `jcid` string, `jmne` string, `jledbal` double, `jtrnbr` string, `jclrcode` string, `jscentre` string, `jfree1` string, `jtermch` string, `jcodech` string, `jdvtyp` string, `jcardno` string, `jaccsta` string, `jtxacct` string, `jglinfo` string, `jatmloc` string, `jatmfc` string, `jtamtb` double, `jtamtc` double, `jtamtd` double, `jxrate` double, `jfrcode` string, `jframt` double, `jdesc` string, `jbop` string, `jtermloc` string, `jabtelc` string, `jabtel1c` string, `jttinadr` string, `jttouadr` string, `jtaskno` int, `jbrcode` string, `jseqno` string, `jtcdesc` string, `jdcdevic` string, `jesaind` string, `jfxdate` string, `jbatind` string, `jpurcod` string, `jreason` string, `jframt1` double, `jfree2` string, `jabtel_b1` string, `jabtel_b2` string, `jabtel_b3` string, `jabtel_b4` string, `jabtel_b5` string, `jabtel_b6` string, `jabtel_b7` string, `jabtel_b8` string, `jabtel1_b1` string, `jabtel1_b2` string, `jabtel1_b3` string, `jabtel1_b4` string, `jabtel1_b5` string, `jabtel1_b6` string, `jabtel1_b7` string, `jabtel1_b8` string, `jgstype` string, `jgstamt` double, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `jind` string, `jhomebr` string, `jtrnfind` string, `jpymtdtl` string, `jsdrname` string, `jcustref` string, `jtamte` double, `jtamtf` double, `jtamtg` double, `jtamth` double, `j24post` string, `jchrgin` string, `jnewbal` double, `year` string, `month` string, `day` string

### Dataset: `si109010_loan_ilaext`
**File:** `aar_entities/production/datasets/si109010_loan_ilaext.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si109010_loan_ilaext`; mode: `table`
- Schema: `account_number` string, `description_` string, `inst_struc_number` string, `acct_status` string, `acct_type_code` string, `customer_name` string, `secondary_name` string, `relationship_code_1` string, `relationship_code_2` string, `relationship_code_3` string, `relationship_code_4` string, `relationship_code_5` string, `current_balance` string, `frb_float` string, `original_advance` string, `remaining_advance` string, `beginning_balance` string, `credit_payin` string, `accrual_amount` string, `accrual_amount_ytd` string, `accrual_amount_ltd` string, `rate` string, `bal_acct_type_code` string, `coupon_trans_code` string, `federal_reserve_id` string, `id_number` string, `coupon_type` string, `sic_id` string, `term_of_account` string, `date_opened` string, `date_opened_europe` string, `control_description` string, `stmt_open_bal` string, `work_date1` string, `date_created` string, `current_process_date` string, `date_today` string, `all_floats` string, `primary_cust` string, `secondary_cust` string, `guarantor_no` string, `interest_amt` string, `accrual_start_date` string, `accrcyc_start_date` string, `last_activity_date` string, `time_last_activity` string, `text_id_legal` string, `text_id_external` string, `text_id_refsec` string, `text_id_no_ibt` string, `text_id_no_debit` string, `text_id_no_extcl` string, `text_id_signature_different` string, `text_id_collection` string, `text_id_joint_account` string, `text_id_staff` string, `text_id_ntc` string, `text_id_home_account` string, `text_id_account_payee_reject` string, `text_id_collection_cheque` string, `text_id_difficult_account` string, `text_id_doubtful_account` string, `text_id_arrears` string, `text_id_safe_customer` string, `text_id_mischk` string, `text_id_misnochk` string, `text_id_aps_stop` string, `text_id_bankcrupt` string, `text_id_bkp_proc` string, `text_id_liquidation` string, `text_id_receivership` string, `text_id_mental` string, `text_id_death` string, `text_id_bnm_list` string, `text_id_bad_customer` string, `text_id_vip` string, `text_id_notes` string, `text_id_statement_to_branch` string, `text_id_no_statement` string, `text_id_no_atm` string, `text_id_lost_card` string, `text_id_si_overdraft` string, `text_id_warning` string, `text_id_au_standing_instrction` string, `text_id_od_call` string, `text_id_od_oc` string, `text_id_private_banking_cust` string, `text_id_statement_exempted` string, `text_id_no_reminders` string, `text_id_rescheduled` string, `text_id_restructured` string, `text_id_nochqbk` string, `text_id_refclmc` string, `text_id_phone` string, `text_id_pab` string, `text_id_pbb` string, `primary_account_ctr` string, `date_closed` string, `acct_class_code` string, `hold_cd_other` string, `hold_cd_earmark` string, `hold_cd_lien_loan` string, `hold_cd_liquidation` string, `hold_cd_judgement` string, `hold_cd_mental` string, `hold_cd_lost_passbook` string, `hold_cd_doubtful_account` string, `hold_cd_legal_action` string, `hold_cd_death` string, `hold_cd_garnishment` string, `hold_cd_special_mention_acc` string, `hold_cd_bancruptcy` string, `hold_cd_refereal` string, `hold_cd_legal_block` string, `hold_cd_bacnruptcy_process` string, `hold_cd_eftpos_hold` string, `hold_cd_lien_others` string, `hold_cd_reclassificy_reject` string, `hold_cd_ins_tpd` string, `hold_cd_not_ibt` string, `hold_cd_lien_sma` string, `hold_cd_sea_neg` string, `hold_cd_extacneg` string, `hold_cd_redemp_recd` string, `hold_cd_doubtful_trade_bill` string, `hold_cd_bal_inq_reject` string, `hold_cd_no_interest` string, `hold_cd_no_penalty` string, `hold_cd_smf_hold` string, `date_entered` string, `source_code` string, `note_date` string, `daily_accrual` string, `iso_currency_alpha_code` string, `employee_entered` string, `hold_amount` string, `stmt_to_guarantor` string, `interest_method` string, `interest_due_date` string, `bicc_period` string, `instalment_amt` string, `principal_pymt_freq` string, `interest_pymt_freq` string, `first_inst_date` string, `principal_pymt_due_date` string, `interest_pymt_due_date` string, `date_last_advance` string, `days_delayed` string, `inst_in_arrears` string, `months_inst_arrears` string, `interest_in_arrears` string, `months_interest_arrears` string, `miscellaneous_charges` string, `interest_in_suspense` string, `original_gpp` string, `outstanding_gpp` string, `original_poc` string, `outstanding_poc` string, `cushion_period_markup` string, `monthly_int_amt1` string, `monthly_int_amt2` string, `monthly_int_amt3` string, `monthly_int_amt4` string, `monthly_int_amt5` string, `monthly_int_amt6` string, `monthly_int_amt7` string, `monthly_int_amt8` string, `monthly_int_amt9` string, `monthly_int_amt10` string, `monthly_int_amt11` string, `monthly_int_amt12` string, `note_secured_ind` string, `marginal_amt` string, `fixed_payment_amount` string, `total_pay_date` string, `property_value` string, `security_type` string, `valuation_date` string, `insurance_policy_number` string, `ins_due_date` string, `insurance_amt` string, `buss_entp_loan_type` string, `monthly_iis` string, `iis_written_back` string, `old_passbook_balance` string, `commitment_decrease_ind` string, `effective_date` string, `effective_date_2` string, `effective_date_3` string, `effective_date_4` string, `effective_date_5` string, `interest_rate_type` string, `rate_1` string, `rate_2` string, `rate_3` string, `rate_4` string, `rate_5` string, `interest_code_1` string, `interest_code_2` string, `interest_code_3` string, `interest_code_4` string, `interest_code_5` string, `duration_1` string, `duration_2` string, `duration_3` string, `duration_4` string, `duration_5` string, `selling_price_rate` string, `blr_rate` string, `ceiling_margin_rate` string, `progress_int_amt` string, `progress_int_ytd` string, `progress_int_ltd` string, `penalty_amount` string, `penalty_amount_ytd` string, `penalty_amount_ltd` string, `misc_charges` string, `misc_charges_ytd` string, `misc_charges_ltd` string, `interest_paid` string, `interest_paid_ytd` string, `interest_paid_ltd` string, `interest_code` string, `contract_number` string, `int_paid_prior_year` string, `facility_no` string, `lis_ind` string, `int_start_date` string, `security_type_bba` string, `title_` string, `title_number` string, `property_lot_number` string, `mukim` string, `daerah` string, `negeri` string, `building_name` string, `structure` string, `number_of_storey` string, `insurance_type_code` string, `date_1st_release` string, `facility_type` string, `text_id2` string, `restruct_date` string, `resched_date` string, `curr_rollover` string, `next_rollover` string, `int_cap_freq` string, `variance_rate` string, `int_cap_date` string, `original_dd` string, `compensating_balance` string, `gl_current_balance` string, `interest_earned` string, `recalc_paymnt_ind` string, `variable_si_ind` string, `ins_co` string, `default_clause_ind` string, `grs_instalment_date` string, `grs_percentage` string, `interest_earn` string, `comm_charge_ind` string, `exit_penalty_ind` string, `hbt_ind` string, `cso_pfno` string, `lg_pfno` string, `curr_rollover_rate` string, `next_rollover_rate` string, `outstanding_admin_chg` string, `admin_charges_mth` string, `admin_charges_ytd` string, `admin_charges_ltd` string, `months_admin_charges` string, `repymt_option` string, `corp_staff_code` string, `repymt_percent` string, `serv_int_yrs` string, `maturity_date` string, `amount_of_charges` string, `default_code` string, `default_rate` string, `finance_type` string, `total_asset_price` string, `total_next_pay_date` string, `excess_pymt` string, `commfees_ind` string, `expiry_avail_period` string, `extended_avail_period` string, `amount_to_write_back` string, `nfc_code` string, `nfc_ind` string, `vacant_poss_date` string, `excess_pymt_penalty_ind` string, `excess_pymt_penalty_exp` string, `no_instal_exempted` string, `excess_pymt_penalty_mth` string, `excess_pymt_penalty_ytd` string, `excess_pymt_penalty_ltd` string, `supress_ind` string, `outstanding_penalty` string, `rta_ind` string, `sub_market_segment` string, `beginning_penalty` string, `beginning_miscint` string, `days_past_due` string, `monthly_pymt` string, `gst_outstanding` string, `gst_ytd` string, `gst_ltd` string, `sold_ind` string, `current_1st_due_date` string, `npl_date` string, `cust_req_stmt` string, `m2u_active_ind` string, `all_in_rate` string, `filler` string, `rate_ptr` string, `cof_yr_1` string, `cof_yr_2` string, `cof_yr_3` string, `cof_yr_4` string, `cof_yr_5` string, `curr_cof_yr` string, `cof_rate` string, `first_instl_p_due_dd` string, `first_int_p_due_dd` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si109012_loan_lnsext`
**File:** `aar_entities/production/datasets/si109012_loan_lnsext.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si109012_loan_lnsext`; mode: `table`
- Schema: `account_number` string, `description_` string, `inst_struc_number` string, `acct_status` string, `acct_type_code` string, `customer_name` string, `secondary_name` string, `relationship_code_1` string, `relationship_code_2` string, `relationship_code_3` string, `relationship_code_4` string, `relationship_code_5` string, `current_balance` string, `frb_float` string, `original_advance` string, `remaining_advance` string, `beginning_balance` string, `credit_payin` string, `accrual_amount` string, `accrual_amount_ytd` string, `accrual_amount_ltd` string, `rate` string, `bal_acct_type_code` string, `coupon_trans_code` string, `federal_reserve_id` string, `id_number` string, `coupon_type` string, `sic_id` string, `term_of_account` string, `date_opened` string, `date_opened_europe` string, `control_description` string, `stmt_open_bal` string, `work_date1` string, `date_created` string, `current_process_date` string, `date_today` string, `all_floats` string, `primary_cust` string, `secondary_cust` string, `guarantor_no` string, `interest_amt` string, `accrual_start_date` string, `accrcyc_start_date` string, `last_activity_date` string, `time_last_activity` string, `text_id_legal` string, `text_id_external` string, `text_id_refsec` string, `text_id_no_ibt` string, `text_id_no_debit` string, `text_id_no_extcl` string, `text_id_signature_different` string, `text_id_collection` string, `text_id_joint_account` string, `text_id_staff` string, `text_id_ntc` string, `text_id_home_account` string, `text_id_account_payee_reject` string, `text_id_collection_cheque` string, `text_id_difficult_account` string, `text_id_doubtful_account` string, `text_id_arrears` string, `text_id_safe_customer` string, `text_id_mischk` string, `text_id_misnochk` string, `text_id_aps_stop` string, `text_id_bankcrupt` string, `text_id_bkp_proc` string, `text_id_liquidation` string, `text_id_receivership` string, `text_id_mental` string, `text_id_death` string, `text_id_bnm_list` string, `text_id_bad_customer` string, `text_id_vip` string, `text_id_notes` string, `text_id_statement_to_branch` string, `text_id_no_statement` string, `text_id_no_atm` string, `text_id_lost_card` string, `text_id_si_overdraft` string, `text_id_warning` string, `text_id_au_standing_instrction` string, `text_id_od_call` string, `text_id_od_oc` string, `text_id_private_banking_cust` string, `text_id_statement_exempted` string, `text_id_no_reminders` string, `text_id_rescheduled` string, `text_id_restructured` string, `text_id_nochqbk` string, `text_id_refclmc` string, `text_id_phone` string, `text_id_pab` string, `text_id_pbb` string, `primary_account_ctr` string, `date_closed` string, `acct_class_code` string, `hold_cd_other` string, `hold_cd_earmark` string, `hold_cd_lien_loan` string, `hold_cd_liquidation` string, `hold_cd_judgement` string, `hold_cd_mental` string, `hold_cd_lost_passbook` string, `hold_cd_doubtful_account` string, `hold_cd_legal_action` string, `hold_cd_death` string, `hold_cd_garnishment` string, `hold_cd_special_mention_acc` string, `hold_cd_bancruptcy` string, `hold_cd_refereal` string, `hold_cd_legal_block` string, `hold_cd_bacnruptcy_process` string, `hold_cd_eftpos_hold` string, `hold_cd_lien_others` string, `hold_cd_reclassify_reject` string, `hold_cd_ins_tpd` string, `hold_cd_not_ibt` string, `hold_cd_lien_sma` string, `hold_cd_sea_neg` string, `hold_cd_extacneg` string, `hold_cd_redemp_recd` string, `hold_cd_doubtful_trade_bill` string, `hold_cd_bal_inq_reject` string, `hold_cd_no_interest` string, `hold_cd_no_penalty` string, `hold_cd_smf_hold` string, `date_entered` string, `source_code` string, `note_date` string, `daily_accrual` string, `iso_currency_alpha_code` string, `employee_entered` string, `hold_amount` string, `stmt_to_guarantor` string, `interest_method` string, `interest_due_date` string, `bicc_period` string, `instalment_amt` string, `principal_pymt_freq` string, `interest_pymt_freq` string, `first_inst_date` string, `principal_pymt_due_date` string, `interest_pymt_due_date` string, `date_last_advance` string, `days_delayed` string, `inst_in_arrears` string, `months_inst_arrears` string, `interest_in_arrears` string, `months_interest_arrears` string, `miscellaneous_charges` string, `interest_in_suspense` string, `original_gpp` string, `outstanding_gpp` string, `original_poc` string, `outstanding_poc` string, `cushion_period_markup` string, `monthly_int_amt1` string, `monthly_int_amt2` string, `monthly_int_amt3` string, `monthly_int_amt4` string, `monthly_int_amt5` string, `monthly_int_amt6` string, `monthly_int_amt7` string, `monthly_int_amt8` string, `monthly_int_amt9` string, `monthly_int_amt10` string, `monthly_int_amt11` string, `monthly_int_amt12` string, `note_secured_ind` string, `marginal_amt` string, `fixed_payment_amount` string, `total_pay_date` string, `property_value` string, `security_type` string, `valuation_date` string, `insurance_policy_number` string, `ins_due_date` string, `insurance_amt` string, `buss_entp_loan_type` string, `monthly_iis` string, `iis_written_back` string, `old_passbook_balance` string, `commitment_decrease_ind` string, `effective_date` string, `effective_date_2` string, `effective_date_3` string, `effective_date_4` string, `effective_date_5` string, `interest_rate_type` string, `rate_1` string, `rate_2` string, `rate_3` string, `rate_4` string, `rate_5` string, `interest_code_1` string, `interest_code_2` string, `interest_code_3` string, `interest_code_4` string, `interest_code_5` string, `duration_1` string, `duration_2` string, `duration_3` string, `duration_4` string, `duration_5` string, `selling_price_rate` string, `blr_rate` string, `ceiling_margin_rate` string, `progress_int_amt` string, `progress_int_ytd` string, `progress_int_ltd` string, `penalty_amount` string, `penalty_amount_ytd` string, `penalty_amount_ltd` string, `misc_charges` string, `misc_charges_ytd` string, `misc_charges_ltd` string, `interest_paid` string, `interest_paid_ytd` string, `interest_paid_ltd` string, `interest_code` string, `contract_number` string, `int_paid_prior_year` string, `facility_no` string, `lis_ind` string, `int_start_date` string, `security_type_bba` string, `title_` string, `title_number` string, `property_lot_number` string, `mukim` string, `daerah` string, `negeri` string, `building_name` string, `structure` string, `number_of_storey` string, `insurance_type_code` string, `date_1st_release` string, `facility_type` string, `text_id2` string, `restruct_date` string, `resched_date` string, `curr_rollover` string, `next_rollover` string, `int_cap_freq` string, `variance_rate` string, `int_cap_date` string, `original_dd` string, `compensating_balance` string, `gl_current_balance` string, `interest_earned` string, `recalc_paymnt_ind` string, `variable_si_ind` string, `ins_co` string, `default_clause_ind` string, `grs_instalment_date` string, `grs_percentage` string, `interest_earn` string, `comm_charge_ind` string, `exit_penalty_ind` string, `hbt_ind` string, `cso_pfno` string, `lg_pfno` string, `curr_rollover_rate` string, `next_rollover_rate` string, `outstanding_admin_chg` string, `admin_charges_mth` string, `admin_charges_ytd` string, `admin_charges_ltd` string, `months_admin_charges` string, `repymt_option` string, `corp_staff_code` string, `repymt_percent` string, `serv_int_yrs` string, `maturity_date` string, `amount_of_charges` string, `default_code` string, `default_rate` string, `finance_type` string, `total_asset_price` string, `total_next_pay_date` string, `excess_pymt` string, `commfees_ind` string, `expiry_avail_period` string, `extended_avail_period` string, `amount_to_write_back` string, `nfc_code` string, `nfc_ind` string, `vacant_poss_date` string, `excess_pymt_penalty_ind` string, `excess_pymt_penalty_exp` string, `no_instal_exempted` string, `excess_pymt_penalty_mth` string, `excess_pymt_penalty_ytd` string, `excess_pymt_penalty_ltd` string, `supress_ind` string, `outstanding_penalty` string, `rta_ind` string, `sub_market_segment` string, `beginning_penalty` string, `beginning_miscint` string, `days_past_due` string, `monthly_pymt` string, `gst_outstanding` string, `gst_ytd` string, `gst_ltd` string, `sold_ind` string, `current_1st_due_date` string, `npl_date` string, `cust_req_stmt` string, `m2u_active_ind` string, `all_in_rate` string, `filler` string, `rate_ptr` string, `cof_yr_1` string, `cof_yr_2` string, `cof_yr_3` string, `cof_yr_4` string, `cof_yr_5` string, `curr_cof_yr` string, `cof_rate` string, `first_instl_p_due_dd` string, `first_int_p_due_dd` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si115002_remt_fttext`
**File:** `aar_entities/production/datasets/si115002_remt_fttext.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_vr_si`; database: `my_eprd_vr_si`; table: `si115002_remt_fttext`; mode: `table`
- Schema: `tran_ref_id` double, `tran_src_cd_id` bigint, `debit_account_no_key` int, `branch_code_key` int, `src_branch_code` string, `wi_dbkey1` bigint, `wi_trans_date` dateonly, `tran_ref_no` string, `reimbursing_bank` string, `value_date` dateonly, `currency` string, `ordering_customer` string, `ordering_institution` string, `sender_correspondent` string, `receiver_correspondent` string, `intermediary_bank` string, `bank_name` string, `inter_bank_chip_prefix` string, `inter_bank_chip_uid` string, `inter_bank_fed_prefix` string, `inter_bank_fedaba` string, `inter_bank_other_prefix` string, `inter_bank_other_no` string, `inter_bank_account_no` string, `inter_bank_name` string, `inter_bank_address_1` string, `inter_bank_address_2` string, `inter_bank_address_3` string, `inter_bank_ind` string, `acct_w_inst_ind` string, `account_with_institution` string, `acct_w_inst_bankname` string, `acct_w_inst_chip_prefix` string, `acct_w_inst_chip_uid` string, `acct_w_inst_fed_prefix` string, `acct_w_inst_fed_aba` string, `acct_w_inst_other_prefix` string, `acct_w_inst_other_no` string, `acct_w_inst_account_no` string, `acct_w_inst_name` string, `acct_w_inst_address_1` string, `acct_w_inst_address_2` string, `acct_w_inst_address_3` string, `ben_cust_account_no` string, `ben_cust_name` string, `ben_cust_address` string, `payment_details_ind` string, `payment_details` string, `details_of_charges` string, `bank_to_bank_information_1` string, `bank_to_bank_information_2` string, `bank_to_bank_information_3` string, `bank_to_bank_information_4` string, `bank_to_bank_information_5` string, `bank_to_bank_information_6` string, `bop_information` string, `nostro_account_no` string, `agent_type` int, `tt_status` int, `exchange_rate_type` int, `payment_mode` int, `debit_account_no` bigint, `cheque_no` int, `rate` double, `forward_contract_no` string, `dealer_chit_no` string, `ringgit_amount` double, `rm_fixed_indicator` string, `cable_indicator` string, `cable_amount` double, `commission_indicator` string, `commission_amount` double, `ringgit_amount_remitted` double, `debit_tran_code` int, `tt_tran_code` int, `pymt_to_ben_mode` string, `nstr_convr_flag` string, `nostro_account_name` string, `program_name` string, `foreign_amount` double, `branch_code` int, `reimburse_bankname` string, `klcpd_info` string, `klcpd_approval` string, `reimburse_bank_city` string, `currency_indicator` string, `sup_id_1` int, `sup_id_2` int, `trans_date` dateonly, `sup_id_3` int, `sup_id_4` int, `fil33` string, `when_entered_date` dateonly, `when_entered_time` string, `when_entered_employee` string, `when_entered_terminal` string, `last_maint_date` dateonly, `last_maint_time` string, `last_maint_employee` string, `last_maint_terminal` string, `approved_date_1` dateonly, `approved_date_2` dateonly, `approved_time_1` string, `approved_time_2` string, `approved_employee_1` string, `approved_employee_2` string, `approved_terminal_1` string, `approved_terminal_2` string, `reviewed_date` dateonly, `reviewed_time` string, `reviewed_employee` string, `reviewed_terminal` string, `bank_opr_code` string, `code_1` string, `slash_1` string, `description_1` string, `code_2` string, `slash_2` string, `description_2` string, `code_3` string, `slash_3` string, `description_3` string, `code_4` string, `slash_4` string, `description_4` string, `tran_type_code` string, `currency_33b` string, `instructed_amount` double, `exchange_rate` double, `third_reimb_bank` string, `currency_71f` string, `s_charges` double, `currency_71g` string, `r_charges` double, `ex_rate_36` double, `create_date` dateonly, `tt_type` string, `process_tran_date` dateonly, `sender_contact` string, `sender_id` string, `tt_src` string, `sfp_refno` string, `sfp_cycle` int, `ack_status` int, `dest_country` string, `nstr_chrgs_rate2` double, `cross_curr` string, `nstr_chrgs_fca2` string, `bop_remitter_status` int, `bop_ben_status` int, `bop_foreign_workers` string, `bop_party` int, `bop_relationship` string, `bop_purpose_code` int, `bop_purpose_desc` string, `tag50_ind` string, `sender_idno` string, `sender_type` string, `issuer_ctry` string, `bene_type` string, `region_code` string, `bene_code` int, `beneid_type` string, `beneid_no` string, `sender_ctry` string, `sender_post` string, `sender_city` string, `concept` string, `settlement_acct` string, `fill21` string, `gst_type` string, `gst_amount` double, `mt_msg_type` int, `charges_debit_acct` string, `charges_debit_acct_ccy` string, `currency_2` string, `tag77_regl_report_1` string, `tag77_regl_report_2` string, `tag77_regl_report_3` string, `our_type` string, `filler` string, `tag59_ind` string, `resend_ind` string, `org_tran_ref_no` string, `tag53_ind` string, `tag53_account_no` string, `tag53_bank_name` string, `tag53_bank_address_1` string, `tag53_bank_address_2` string, `tag53_bank_address_3` string, `tag54_ind` string, `tag54_account_no` string, `tag54_bank_name` string, `tag54_bank_address_1` string, `tag54_bank_address_2` string, `tag54_bank_address_3` string, `tag55_ind` string, `tag55_account_no` string, `tag55_bank_name` string, `tag55_bank_address_1` string, `tag55_bank_address_2` string, `tag55_bank_address_3` string, `bop_purpose_code_2` string, `sender_occp_code` string, `sender_occp_desc` string, `bene_occp_code` string, `bene_occp_desc` string, `eutr_code` string, `nostro_charges_fca` double, `nostro_charges_myr` double, `nostro_charges_rate` double, `nstr_chrgs_ind` string, `nstr_chrgs_ccy` string, `nstr_chrgs_gst_type` string, `nstr_chrgs_gst_fcamt` double, `nstr_chrgs_gst_rmamt` double, `tot_nstr_chrgs_fcamt` double, `tot_nstr_chrgs_rmamt` double, `nstr_chrgs_gl_acno` string, `nstr_chrgs_fca_trnno` string, `svc_chrgs_ind` string, `svc_chrgs_ccy` string, `svc_chrgs_fcamt` double, `svc_chrgs_rmamt` double, `svc_chrgs_rate` double, `svc_chrgs_gst_type` string, `svc_chrgs_gst_fcamt` double, `svc_chrgs_gst_rmamt` double, `tot_svc_chrgs_fcamt` double, `tot_svc_chrgs_rmamt` double, `svc_chrgs_gl_acno` string, `svc_chrgs_fca_trnno` string, `cable_chrgs_ind` string, `cable_chrgs_ccy` string, `cable_chrgs_fcamt` double, `cable_chrgs_rmamt` double, `cable_chrgs_rate` double, `cable_chrgs_gst_type` string, `cable_chrgs_gst_fcamt` double, `cable_chrgs_gst_rmamt` double, `tot_cable_chrgs_fcamt` double, `tot_cable_chrgs_rmamt` double, `cable_chrgs_gl_acno` string, `cable_chrgs_fca_trnno` string, `fca_currency` string, `debit_fca_amt` double, `nstr_chrgs_rev_ind` string, `svc_chrgs_rev_ind` string, `cable_chrgs_rev_ind` string, `mfca_reval_rate` double, `deal_no` string, `deal_type` string, `multi_rate_ind` string, `gst_invoice` string, `nstr_dc_flag` string, `nstr_chrgs_ccy_dr` string, `nstr_chrgs_fc_dr` double, `nstr_chrgs_rm_dr` double, `nstr_chrgs_rate_dr` double, `nstr_chrgs_gst_type_dr` string, `nstr_chrgs_gst_fc_dr` double, `nstr_chrgs_gst_rm_dr` double, `tot_nstr_chrgs_fc_dr` double, `tot_nstr_chrgs_rm_dr` double, `global_ref` string, `filler_2` string, `dbkey2` bigint, `tt_ref2` string, `rec_id2` string, `trans_date2` dateonly, `branch_code2` int, `tag77_regl_report` string, `end_to_end_id` string, `instr_cdtr_agt` string, `purpose_prtry_cd` string, `purpose_prtry` string, `instg_ragt_adr_bldgnm` string, `instg_ragt_adr_twnnm` string, `instg_ragt_adr_ctry` string, `instd_ragt_adr_bldgnm` string, `instd_ragt_adr_twnnm` string, `instd_ragt_adr_ctry` string, `dbtr_adr_dept` string, `dbtr_adr_subdept` string, `dbtr_adr_strtnm` string, `dbtr_adr_bldgnb` string, `dbtr_adr_bldgnm` string, `dbtr_adr_flr` string, `dbtr_adr_pstbx` string, `dbtr_adr_room` string, `dbtr_adr_pstcd` string, `dbtr_adr_twnnm` string, `dbtr_adr_twnlcnm` string, `dbtr_adr_dstrctnm` string, `dbtr_adr_ctry_sdv` string, `dbtr_adr_ctry` string, `dbtr_ctryofres` string, `dbtr_cityof_birth` string, `dbtr_ctryof_birth` string, `dbtr_id_type` string, `dbtr_id` string, `dbtr_oid_anybic` string, `cdtr_adr_dept` string, `cdtr_adr_subdept` string, `cdtr_adr_strtnm` string, `cdtr_adr_bldgnb` string, `cdtr_adr_bldgnm` string, `cdtr_adr_flr` string, `cdtr_adr_pstbx` string, `cdtr_adr_room` string, `cdtr_adr_pstcd` string, `cdtr_adr_twnnm` string, `cdtr_adr_twnlcnm` string, `cdtr_adr_dstrctnm` string, `cdtr_adr_ctry_sdv` string, `cdtr_adr_ctry` string, `cdtr_ctryofres` string, `cdtr_id_type` string, `cdtr_id` string, `cdtr_oid_anybic` string, `cdtr_oid_lei` string, `cdtr_iban` string, `cdtragt_iban` string, `cdtragt_clr_sysid` string, `cdtragt_mmb_id` string, `cdtragt_adr_dept` string, `cdtragt_adr_subdept` string, `cdtragt_adr_strtnm` string, `cdtragt_adr_bldgnb` string, `cdtragt_adr_bldgnm` string, `cdtragt_adr_flr` string, `cdtragt_adr_pstbx` string, `cdtragt_adr_room` string, `cdtragt_adr_pstcd` string, `cdtragt_adr_twnnm` string, `cdtragt_adr_twnlcnm` string, `cdtragt_adr_dstrctnm` string, `cdtragt_adr_ctry_sdv` string, `cdtragt_adr_ctry` string, `udbtr_adr_dept` string, `udbtr_adr_subdept` string, `udbtr_adr_strtnm` string, `udbtr_adr_bldgnb` string, `udbtr_adr_bldgnm` string, `udbtr_adr_flr` string, `udbtr_adr_pstbx` string, `udbtr_adr_room` string, `udbtr_adr_pstcd` string, `udbtr_adr_twnnm` string, `udbtr_adr_twnlcnm` string, `udbtr_adr_dstrctnm` string, `udbtr_adr_ctry_sdv` string, `udbtr_adr_ctry` string, `udbtr_ctryofres` string, `udbtr_id_type` string, `udbtr_id` string, `dbtr_agt` string, `filler3` string, `dbkey3` bigint, `tt_ref3` string, `rec_id3` string, `trans_date3` dateonly, `branch_code3` int, `udbtr_nm` string, `udbtr_oid_anybic` string, `udbtr_oid_lei` string, `intrmy_agt1_adr_dept` string, `intrmy_agt1_adr_subdept` string, `intrmy_agt1_adr_strtnm` string, `intrmy_agt1_adr_bldgnb` string, `intrmy_agt1_adr_bldgnm` string, `intrmy_agt1_adr_flr` string, `intrmy_agt1_adr_pstbx` string, `intrmy_agt1_adr_room` string, `intrmy_agt1_adr_pstcd` string, `intrmy_agt1_adr_twnnm` string, `intrmy_agt1_adr_twnlcnm` string, `intrmy_agt1_adr_dstrctnm` string, `intrmy_agt1_adr_ctry_sdv` string, `intrmy_agt1_adr_ctry` string, `intrmy_agt1_iban` string, `intrmy_agt1_clr_sysid` string, `intrmy_agt1_mmb_id` string, `initgpty_nm` string, `initgpty_id_type` string, `initgpty_id` string, `initgpty_oid_lei` string, `initgpty_oid_anybic` string, `initgpty_adr_dept` string, `initgpty_adr_subdept` string, `initgpty_adr_strtnm` string, `initgpty_adr_bldgnb` string, `initgpty_adr_bldgnm` string, `initgpty_adr_flr` string, `initgpty_adr_pstbx` string, `initgpty_adr_room` string, `initgpty_adr_pstcd` string, `initgpty_adr_twnnm` string, `initgpty_adr_twnlcnm` string, `initgpty_adr_dstrctnm` string, `initgpty_adr_ctry_sdv` string, `initgpty_adr_ctry` string, `initgpty_ctryofres` string, `ucdtr_nm` string, `ucdtr_id_type` string, `ucdtr_id` string, `ucdtr_oid_lei` string, `ucdtr_oid_anybic` string, `ucdtr_adr_dept` string, `ucdtr_adr_subdept` string, `ucdtr_adr_strtnm` string, `ucdtr_adr_bldgnb` string, `ucdtr_adr_bldgnm` string, `ucdtr_adr_flr` string, `ucdtr_adr_pstbx` string, `ucdtr_adr_room` string, `ucdtr_adr_pstcd` string, `ucdtr_adr_twnnm` string, `ucdtr_adr_twnlcnm` string, `ucdtr_adr_dstrctnm` string, `ucdtr_adr_ctry_sdv` string, `ucdtr_adr_ctry` string, `ucdtr_ctryofres` string, `dbtr_nm` string, `cdtr_nm` string, `cdtragt_nm` string, `intrmy_agt1_nm` string, `filler4` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si115004_remt_iwttext`
**File:** `aar_entities/production/datasets/si115004_remt_iwttext.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_vr_si`; database: `my_eprd_vr_si`; table: `si115004_remt_iwttext`; mode: `table`
- Schema: `tran_ref_id` double, `tran_src_cd_id` bigint, `beneacc_key` int, `src_beneacc` string, `payref` string, `txns_code` int, `msgtyp` string, `paymode` string, `exec_date` dateonly, `exec_time` string, `pymtamt1myr` double, `pymtamt2myr` double, `rtrfi` string, `crdesc` string, `drdesc` string, `tag20` string, `tag21` string, `odrcusname` string, `odrcusacc` string, `odrcusadd1` string, `odrcusadd2` string, `odrcusadd3` string, `foreignamt1` double, `foreignamt2` double, `pymtccy` string, `benename` string, `beneadd1` string, `beneadd2` string, `beneadd3` string, `beneacc` string, `benenewic` string, `beneoldic` dateonly, `benepassport` string, `trackid` string, `seqno` string, `sender` string, `sendername` string, `benebkbic` string, `benebkname` string, `benebkadd1` string, `benebkadd2` string, `benebkadd3` string, `instrccy` string, `instramt` double, `instrvdate` dateonly, `exrate1` double, `exrate1quotemethod` string, `ratetype1` string, `treasuryref1` string, `dealername1` string, `purposecode1` string, `pymtamt1` double, `exrate2` double, `exrate2quotemethod` string, `ratetype2` string, `treasuryref2` string, `dealername2` string, `purposecode2` string, `pymtamt2` double, `grossamt` double, `nettamt` double, `ccyratebase` string, `ccyratebase2` string, `usdrevalrate` double, `fcarevalrate` double, `sellratebase` string, `instrrevalrate` double, `instrbuyttrate` double, `fcabuyttrate` double, `buyratebase` string, `chargemode` string, `chargemodeind` string, `chargeccy` string, `service` double, `incomm` double, `cablecost` double, `actionind` string, `dracct` string, `dracctname` string, `dramount` double, `drrefno` string, `cracct` string, `cracctname` string, `cramount` double, `crrefno` string, `bcdetail` string, `bcrfi1` string, `bcrfi2` string, `bcbenename` string, `girocode` string, `girocusttype` string, `rttrn` string, `rtben1` string, `rtben2` string, `rtben3` string, `rtben4` string, `rtbyorder1` string, `rtbyorder2` string, `rtbyorder3` string, `rtbyorder4` string, `rtpymtdt1` string, `rtpymtdt2` string, `rtpymtdt3` string, `rtpymtdt4` string, `rtm2minfo1` string, `rtm2minfo2` string, `rtm2minfo3` string, `rtm2minfo4` string, `reminfo1` string, `reminfo2` string, `reminfo3` string, `reminfo4` string, `sndr2rcvr1` string, `sndr2rcvr2` string, `sndr2rcvr3` string, `sndr2rcvr4` string, `sndr2rcvr5` string, `sndr2rcvr6` string, `banker` string, `bankertype` string, `bankercode` string, `bankermicrcode` string, `hostrefno` string, `applrefno` string, `branch` string, `source` string, `owner` string, `txntype` string, `lastexecdate` string, `interstatus` string, `respcode` string, `pymbranch` string, `dtcreated` string, `dtlastmtn` string, `space` string, `chargebearer` string, `debtor_name` string, `debtor_town` string, `debtor_country` string, `debtoragent_bic` string, `debtoragent_name` string, `instructingagent_name` string, `creditor_name` string, `creditor_townname` string, `creditor_country` string, `ultimatedebtor_name` string, `ultimatedebtor_bic` string, `ultimatedebtor_country` string, `purposecode` string, `purposeproprietary` string, `regreporting_country` string, `regreporting_code` string, `regreporting_info1` string, `regreporting_info2` string, `regreporting_info3` string, `ultimatecreditorname` string, `ultimatecreditorbic` string, `ultimatecreditorcountry` string, `filler` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si553001_trt_cross_reference`
**File:** `aar_entities/production/datasets/si553001_trt_cross_reference.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553001_trt_cross_reference`; mode: `table`
- Schema: `v_ucif_id` string, `v_src_system_code` string, `v_country_of_onboarding` string, `v_cust_cif_id` string, `f_legacy_customer_flag` string, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_delete_flag` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si553004_trt_party_corp_profile`
**File:** `aar_entities/production/datasets/si553004_trt_party_corp_profile.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553004_trt_party_corp_profile`; mode: `table`
- Schema: `v_ucif_id` string, `n_no_of_full_time_emp` int, `v_stock_exchange_listing_loc` string, `v_country_of_hq` string, `d_mny_chngr_lcns_exp_date` date, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_delete_flag` string, `f_update_flag` string, `v_org_size` string, `v_grp_cust_number` string, `f_joint_venture_flag` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `v_lei_no` string, `year` string, `month` string, `day` string

### Dataset: `si553013_trt_party_financials`
**File:** `aar_entities/production/datasets/si553013_trt_party_financials.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553013_trt_party_financials`; mode: `table`
- Schema: `v_ucif_id` string, `v_fin_period` string, `d_fin_start_date` dateonly, `d_fin_end_date` dateonly, `n_annual_pbt` double, `n_market_capital` double, `n_annual_revenue` double, `n_total_financial_assets` double, `n_annual_sales_turnover` double, `n_authorized_capital` double, `n_paid_up_capital` double, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_delete_flag` string, `f_update_flag` string, `v_country_of_onboarding` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si553014_trt_party_global`
**File:** `aar_entities/production/datasets/si553014_trt_party_global.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553014_trt_party_global`; mode: `table`
- Schema: `v_ucif_id` string, `v_party_class` string, `v_party_type` string, `v_regd_party_name` string, `v_alias_name` string, `v_gender` string, `v_name_format` string, `v_party_first_name` string, `v_party_mid_name` string, `v_party_lst_name` string, `v_preferred_name` string, `v_previous_name_immediate` string, `v_previous_name_1` string, `v_previous_name_2` string, `d_dob` dateonly, `d_deceased_date` dateonly, `f_deceased_flag` string, `f_staff_flag` string, `v_inter_company_entity_tag` string, `d_incorporation_date` dateonly, `v_country_of_birth` string, `v_country_of_incorp` string, `v_relationship_operator` string, `v_relation_name` string, `v_fathers_name` string, `v_mothers_name` string, `v_channel_type_code` string, `v_least_favorable_rating` string, `v_country_lfr` string, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_delete_flag` string, `f_update_flag` string, `v_legal_structure` string, `f_pep_status` string, `f_fmly_pep_status` string, `v_pep_biography` string, `v_pep_relationship` string, `v_pep_name` string, `v_pep_relationship_oth_desc` string, `v_first_branch_code` string, `v_mgisc_code` string, `f_disaggregation_entity` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `v_workplus_status` string, `year` string, `month` string, `day` string

### Dataset: `si553016_trt_party_local`
**File:** `aar_entities/production/datasets/si553016_trt_party_local.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_vr_si`; database: `sg_eprd_vr_si`; table: `si553016_trt_party_local`; mode: `table`
- Schema: `v_ucif_id` string, `v_country_of_onboarding` string, `v_party_group` string, `v_bnm_assigned_id` string, `v_citizenship` string, `v_dual_citizenship` string, `v_occ_code` string, `v_occ_sector_code` string, `v_industry_code` string, `v_country_perm_res` string, `v_screening_status` string, `v_cust_risk_rating` string, `v_adjusted_risk_rating` string, `v_manual_risk_rating` string, `v_provisional_risk_rating` string, `v_sanctions_tagging` string, `v_approval_status` string, `v_onboarding_status` string, `v_onboarding_channel` string, `v_onboarding_type` string, `f_consent_marketing` string, `d_last_review_date` dateonly, `d_next_periodic_rating_date` date, `v_assessment_id` string, `v_screening_id` string, `d_txn_pattern_review_date` date, `v_email` string, `f_email_vrfctn_flag` string, `f_imp_exp_flag` string, `f_crr_manual_override` string, `v_model_name` string, `f_m2u_flag` string, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_delete_flag` string, `f_update_flag` string, `v_lst_vist_branch_code` string, `v_lst_vist_branch_type` string, `v_final_al` string, `v_branch_approval_status` string, `n_screening_version` int, `d_last_screening_date` dateonly, `n_monthly_income` double, `v_orgn_branch_code` string, `d_orgn_branch_date` dateonly, `n_total_financial_assets` double, `v_potential_cust_segment_code` string, `v_monthly_income_range` string, `v_service_segment_code` string, `v_employment_type_code` string, `f_correspondent_bank_flag` string, `f_large_co_ind` string, `v_job_title` string, `v_employer_name` string, `f_vip_flag` string, `v_annual_income_range` string, `v_race` string, `v_party_class_legacy` string, `v_party_prm_name` string, `v_party_prm_pf_no` string, `v_service_branch_code` string, `v_preferred_language` string, `v_resident_status` string, `v_insider_code` string, `v_title` string, `v_title_oth_desc` string, `v_sst_no` string, `v_occ_code_short` string, `v_customer_tag` string, `f_mnc_glc_mkd_soe_flag` string, `v_previous_citizenship` string, `f_bond_issuer` string, `f_elp` string, `f_elp_declaration` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si553017_trt_party_party_relationship`
**File:** `aar_entities/production/datasets/si553017_trt_party_party_relationship.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553017_trt_party_party_relationship`; mode: `table`
- Schema: `v_prim_pty_ucif_id` string, `v_sec_pty_ucif_id` string, `v_relation_type_cd` string, `n_number_of_shares` bigint, `n_shareholding_percent` double, `v_view_type_cd` string, `f_active_flag` string, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_update_flag` string, `f_delete_flag` string, `n_seq_num` bigint, `v_shareholding_prct_range_cd` string, `v_country_of_onboarding` string, `n_joint_venture_percent` double, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si553022_trt_party_watchlist_match`
**File:** `aar_entities/production/datasets/si553022_trt_party_watchlist_match.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553022_trt_party_watchlist_match`; mode: `table`
- Schema: `n_party_watchlist_match_id` int, `v_ucif_id` string, `v_screening_id` string, `n_watchlist_profile_id` int, `n_match_score` double, `v_watchlist_party_name` string, `v_info_source` string, `v_wl_status_code` string, `d_dt_of_screening` date, `v_comments` string, `n_workflow_id` int, `f_recent_match` string, `v_resolution` string, `v_reason` string, `f_delta_match` string, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `n_screening_version` int, `v_country_of_onboarding` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si553048_trt_industry`
**File:** `aar_entities/production/datasets/si553048_trt_industry.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):sg_eprd_tb_si`; database: `sg_eprd_tb_si`; table: `si553048_trt_industry`; mode: `table`
- Schema: `v_industry_code` string, `v_industry_desc` string, `v_parent_code` string, `f_leaf_node` string, `n_hier_level` int, `n_order` int, `v_created_by` string, `d_created_dtm` date, `v_updated_by` string, `d_updated_dtm` date, `f_delete_flag` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si640006_d_cpdcrd`
**File:** `aar_entities/production/datasets/si640006_d_cpdcrd.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si640006_d_cpdcrd`; mode: `table`
- Schema: `i_org` string, `i_type` string, `i_ptype` string, `i_cardholder` string, `i_gcif` string, `i_pcardno` string, `i_custnbr` string, `i_scustnbr` string, `i_crlimit` string, `i_billcyc` string, `i_blkcode` string, `i_expiry` string, `i_status` string, `i_posting` string, `i_date_open` string, `i_date_closed` string, `i_date_block` string, `i_user_code1` string, `i_stmt_flag` string, `i_curr_minamt` string, `i_past_delqamt` string, `i_30days_delqamt` string, `i_60days_delqamt` string, `i_90days_delqamt` string, `i_120days_delqamt` string, `i_150days_delqamt` string, `i_180days_delqamt` string, `i_210days_delqamt` string, `i_past_delqitm` string, `i_30days_delqitm` string, `i_60days_delqitm` string, `i_90days_delqitm` string, `i_120days_delqitm` string, `i_150days_delqitm` string, `i_180days_delqitm` string, `i_210days_delqitm` string, `i_delq_data1` string, `i_delq_data2` string, `i_delq_data3` string, `i_delq_data4` string, `i_delq_data5` string, `i_delq_data6` string, `i_delq_data7` string, `i_delq_data8` string, `i_delq_data9` string, `i_delq_data10` string, `i_delq_data11` string, `i_delq_data12` string, `i_delq_data13` string, `i_delq_data14` string, `i_delq_data15` string, `i_delq_data16` string, `i_delq_data17` string, `i_delq_data18` string, `i_delq_data19` string, `i_delq_data20` string, `i_delq_data21` string, `i_delq_data22` string, `i_delq_data23` string, `i_delq_data24` string, `i_reage_req` string, `i_last_reage` string, `i_w_retail_int` string, `i_w_cash_int` string, `i_w_late_charge` string, `i_w_late_notice` string, `i_w_annual_fee` string, `i_w_overlimit_chrg` string, `i_w_svc_chrg` string, `i_w_prepay` string, `i_w_join_fee` string, `i_ret_base_rate` string, `i_rtl_int_curr` string, `i_cash_int_curr` string, `i_cash_base_rate` string, `i_rtl_int_prv` string, `i_cash_int_prv` string, `i_charge_off` string, `i_date_stat_chg` string, `i_prdt_offer` string, `i_insr_maint_1` string, `i_insr_maint_2` string, `i_insr_maint_3` string, `i_insr_maint_4` string, `i_insr_maint_5` string, `i_insr_maint_6` string, `i_trnsf_date` string, `i_hi_bal` string, `i_hi_bal_date` string, `i_purch_date` string, `i_cashadv_date` string, `i_pymt_date` string, `i_crlimit_date` string, `i_cr_limit` string, `i_lstcr_limit_dte` string, `i_last_cr_limit` string, `i_pin_on_ind` string, `i_pin_on_date` string, `i_curr_bal` string, `i_ret_bal` string, `i_cash_bal` string, `i_crlimit_temp` string, `i_crlimit_t_effdte` string, `i_crlimit_t_expdte` string, `i_plastic_data` string, `i_brnch` string, `i_user_data` string, `i_pp_ic` string, `i_sp_ic` string, `i_system_date` string, `i_old_tierr` string, `i_new_tierr` string, `i_new_tierr_date` string, `i_amt_last_purch` string, `i_amt_last_purch_s` string, `i_amt_last_pymt` string, `i_amt_last_pymt_s` string, `i_ori_charge_off` string, `i_ori_charge_off_s` string, `i_curr_charge_off` string, `i_curr_chge_off_s` string, `i_collector_id` string, `i_cash_line` string, `i_avail_credit` string, `i_alt_blkcode` string, `i_date_alt_block` string, `i_n_npl_acct` string, `i_cash_ytd_intr_bill` string, `i_user_code_3` string, `i_user_acct` string, `i_ins_product` string, `i_ins_rate_state` string, `i_afg_akpk_date` string, `i_stmt_balance` string, `i_agent_chg_date` string, `i_card_class` string, `i_short_name` string, `i_embosser_name_1` string, `i_embosser_name_2` string, `i_embosser_name_3` string, `i_embosser_name_4` string, `i_xfr_acct_nmbr` string, `i_dte_xfer_effect` string, `i_ins_status_1` string, `i_ins_status_2` string, `i_ins_status_3` string, `i_ins_status_4` string, `i_ins_status_5` string, `i_ins_status_6` string, `i_alpha_key` string, `i_dte_pymt_due` string, `i_pymt_bucket_1` string, `i_pymt_bucket_2` string, `i_pymt_bucket_3` string, `i_pymt_bucket_4` string, `i_pymt_bucket_5` string, `i_pymt_bucket_6` string, `i_pymt_bucket_7` string, `i_pymt_bucket_8` string, `i_pymt_bucket_9` string, `i_card_fee_dte` string, `i_cash_amnt_db` string, `i_cash_amnt_cr` string, `i_cash_beg_balance` string, `i_dte_lst_maint` string, `i_ol_amt_due` string, `i_amnt_outst_auth` string, `i_total_amnt_due` string, `i_history` string, `i_cash_accrued_intr` string, `i_rtl_accrued_intr` string, `i_dte_lst_rtl_pymt` string, `i_amnt_prepaid` string, `i_dte_into_collection` string, `i_grace_days` string, `i_rtl_beg_balance` string, `i_csh_adv_lim` string, `i_amnt_auth_tdy` string, `i_cycle_due` string, `i_dte_lst_sts_chged` string, `i_liability_type` string, `i_post_flg_ind` string, `l_days_past_due` string, `i_staff_director` string, `i_first_usg_flg` string, `i_cash_adv_flag` string, `i_dte_lst_delq` string, `i_dte_prior_delq` string, `i_dte_lst_active` string, `i_dte_lst_cash_pymt` string, `i_dte_lst_stmt` string, `i_dte_nxt_stmt` string, `i_months_balance` string, `i_months_purchase` string, `i_chgoff_rsn_cd_1` string, `i_chgoff_rsn_cd_2` string, `i_rtl_misc_fees` string, `i_annual_fee` string, `i_si_cash_status` string, `i_waive_int_flag` string, `i_instl_limit` string, `i_instl_bal` string, `i_cash_adv_os_auth` string, `i_filler` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si640012_d_cpdstmt`
**File:** `aar_entities/production/datasets/si640012_d_cpdstmt.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si640012_d_cpdstmt`; mode: `table`
- Schema: `tran_src_cd_id` bigint, `tran_ref_id` double, `col_cust_org_col_cust_nbr_key` int, `col_cardno_key` int, `src_col_cust_org_col_cust_nbr` string, `col_cardno` bigint, `col_post_date` dateonly, `col_desc` string, `col_trn_code` string, `col_trn_amount` double, `col_trn_amount_sign` string, `col_intrchg_ref_no` string, `col_reimb_att` string, `col_merch_category` int, `col_tran_jdate` dateonly, `col_country_code` string, `col_stmt_bal` double, `col_cust_org` int, `col_cust_nbr` bigint, `col_tx_pos_mode` string, `col_stmt_date` dateonly, `col_pymt_due_date` dateonly, `filler_` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943001_ref_fcc_bank_origin_txn_code`
**File:** `aar_entities/production/datasets/si943001_ref_fcc_bank_origin_txn_code.json`  |  Zone: —

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943001_ref_fcc_bank_origin_txn_code`; mode: `table`
- Schema: `prod_chnl` string, `tran_cd` string, `tran_desc` string, `v_party_class` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943001_ref_fcc_bank_origin_txn_code_1`
**File:** `aar_entities/production/datasets/si943001_ref_fcc_bank_origin_txn_code_1.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943001_ref_fcc_bank_origin_txn_code`; mode: `table`
- Schema: `prod_chnl` string, `tran_cd` string, `tran_desc` string, `v_party_class` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943001_ref_fcc_bank_origin_txn_code_2`
**File:** `aar_entities/production/datasets/si943001_ref_fcc_bank_origin_txn_code_2.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943001_ref_fcc_bank_origin_txn_code`; mode: `table`
- Schema: `prod_chnl` string, `tran_cd` string, `tran_desc` string, `v_party_class` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943002_cddc_aar_case_gcif`
**File:** `aar_entities/production/datasets/si943002_cddc_aar_case_gcif.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943002_cddc_aar_case_gcif`; mode: `table`
- Schema: `v_ucif_id` string, `v_cust_cif_id` string, `v_party_class` string, `workflow_id` string, `v_workflow_type` string, `workflow_create_dt` dateonly, `tran_start_dt` dateonly, `tran_end_dt` dateonly, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943004_ref_fcc_sensitive_kw`
**File:** `aar_entities/production/datasets/si943004_ref_fcc_sensitive_kw.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943004_ref_fcc_sensitive_kw`; mode: `table`
- Schema: `category` string, `sensitive_keywords` string, `v_party_class` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943006_cddc_info_company`
**File:** `aar_entities/production/datasets/si943006_cddc_info_company.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943006_cddc_info_company`; mode: `table`
- Schema: `v_ucif_id` string, `registration_no` string, `new_reg_no` string, `name_of_company` string, `previous_name` string, `date_incorporated` dateonly, `legal_structure` string, `contact_number` string, `listed_market` string, `listed_date` dateonly, `status` string, `private_exempted` string, `latest_financial_date` dateonly, `latest_auditor` string, `nature_of_business` string, `industry` string, `register_address` string, `register_state` string, `business_address` string, `business_state` string, `market_standing` string, `update_date` dateonly, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943007_cddc_officer_company`
**File:** `aar_entities/production/datasets/si943007_cddc_officer_company.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943007_cddc_officer_company`; mode: `table`
- Schema: `v_ucif_id` string, `registration_no` string, `new_reg_no` string, `officer_name` string, `officer_nric` string, `officer_old_ic` string, `officer_id_type` string, `officer_position` string, `officer_address` string, `update_date` dateonly, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943008_cddc_shareholder_company`
**File:** `aar_entities/production/datasets/si943008_cddc_shareholder_company.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943008_cddc_shareholder_company`; mode: `table`
- Schema: `v_ucif_id` string, `registration_no` string, `new_reg_no` string, `shareholder_name` string, `shareholder_nric` string, `shareholder_old_ic` string, `shareholder_id_type` string, `no_of_share` double, `perc_of_shares` double, `shareholder_address` string, `update_date` dateonly, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943009_cddc_financial_company`
**File:** `aar_entities/production/datasets/si943009_cddc_financial_company.json`  |  Zone: —

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943009_cddc_financial_company`; mode: `table`
- Schema: `v_ucif_id` string, `registration_no` string, `new_reg_no` string, `financial_year_end` dateonly, `revenue` double, `paidup_capital` double, `pbt` double, `pat` double, `minority_interests_pl` double, `net_dividend` double, `non_current_liabilities` double, `current_liabilities` double, `total_liabilities` double, `non_current_assets` double, `current_assets` double, `total_assets` double, `paidup_capital_balance_sheet` double, `share_application_account` double, `share_premium_reserve` double, `acc_profit_carried_forward` double, `minority_interests` double, `total_shareholder_fund` double, `update_date` dateonly, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943010_cddc_info_business`
**File:** `aar_entities/production/datasets/si943010_cddc_info_business.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943010_cddc_info_business`; mode: `table`
- Schema: `v_ucif_id` string, `registration_no` string, `new_reg_no` string, `name_of_company` string, `business_state` string, `commencement_date` dateonly, `registration_date` dateonly, `amendment_date` dateonly, `expiry_date` dateonly, `closing_date` dateonly, `status` string, `legal_structure` string, `business_address` string, `industry` string, `nature_of_business` string, `market_standing` string, `update_date` dateonly, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `si943013_ref_cddc_industry_type`
**File:** `aar_entities/production/datasets/si943013_ref_cddc_industry_type.json`  |  Zone: —

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_si`; database: `my_eprd_tb_si`; table: `si943013_ref_cddc_industry_type`; mode: `table`
- Schema: `v_industry_code` string, `v_industry_desc` string, `industry_type` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `year` string, `month` string, `day` string

### Dataset: `tran_ref_core`
**File:** `aar_entities/production/datasets/tran_ref_core.json`  |  Zone: Source Table - REDW

- type: `hiveserver2`; managed: `False`; connection: `@virtual(hive-jdbc):my_eprd_tb_utl`; database: `my_eprd_tb_utl`; table: `tran_ref_core`; mode: `table`
- Schema: `tran_src_cd_id` bigint, `tran_cd` string, `src_ctl_id_desc` string, `prod_type` string, `src_chnl_cd` string, `tran_desc` string, `tran_hier_cd` string, `ctl_id` int, `file_id` int, `record_deleted_flag` int, `start_ts` date, `end_ts` date, `start_date` dateonly, `end_date` dateonly, `process_name` string, `process_id` int, `update_process_name` string, `update_process_id` int, `src_ctl_id` int

### Dataset: `workflow_instance_mgr`
**File:** `aar_entities/production/datasets/workflow_instance_mgr.json`  |  Zone: ESTR MANUAL TMP

- type: `UploadedFiles`; managed: `False`; format: `excel`; connection: `HDFS_WRITE`
- Schema: `V_PRIMARY_ENTITY_ID` string, `N_WORKFKLOW_INS_MGR_ID` string, `V_WORKFLOW_TYPE` string, `V_EXTERNAL_INSTANCE_ID` string, `V_STATUS` string, `V_EXTN_COLUMN_LONG_1` string, `V_EXTN_COLUMN_1` string, `V_EXTN_COLUMN_2` string, `V_EXTN_COLUMN_3` string, `V_EXTN_COLUMN_4` string, `V_EXTN_COLUMN_5` string, `F_EXTN_FLAG_1` string, `F_EXTN_FLAG_2` string, `F_EXTN_FLAG_3` string, `F_EXTN_FLAG_4` string, `F_EXTN_FLAG_5` string, `D_CREATED_DTM` string, `D_UPDATED_DTM` string, `V_COUNTRY_OF_ONBOARDING` string, `F_IS_OUTBOUND_FEED_SENT` string, `F_IS_LHDN_TIN_EXTRACTED` string, `F_EXTN_FLAG_6` string, `F_EXTN_FLAG_7` string
