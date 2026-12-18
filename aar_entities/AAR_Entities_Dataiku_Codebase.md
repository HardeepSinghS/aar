# AAR Entities Dataiku Codebase

> Consolidated source-code reference generated from the complete `dataiku` folder.

## Document metadata

| Field | Value |
|---|---|
| Source folder | `/aar_project/aar_entities/production` |
| Generated on | 10 December 2026, 14:18 (GMT+8) |
| Total folders containing files | 2 |
| Total files | 135 |
| Total source size | 356,801 bytes |
| Content policy | Full source preserved; no files omitted or deduplicated |

## File-type summary

| File type | Files |
|---|---:|
| `.hive` | 43 |
| `.json` | 84 |
| `.py` | 1 |
| `.sql` | 7 |

## Folder structure

```text
dataiku/
├── recipes/  (115 files)
└── zones/    (20 files)
```

## Complete file inventory

| # | File name | Folder path | Full path | Type | Size (bytes) |
|---:|---|---|---|---|---:|
| 1 | `compute_AAR_CUST_REVIEW_SUMMARY.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.hive` | `.hive` | 7,590 |
| 2 | `compute_AAR_CUST_REVIEW_SUMMARY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.json` | `.json` | 3,267 |
| 3 | `compute_acct_mo_snap_hive.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive.json` | `.json` | 1,205 |
| 4 | `compute_acct_mo_snap_hive.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive.sql` | `.sql` | 310 |
| 5 | `compute_acct_mo_snap_hive_uat.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.json` | `.json` | 1,209 |
| 6 | `compute_acct_mo_snap_hive_uat.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.sql` | `.sql` | 295 |
| 7 | `compute_annual_adb_uat.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_annual_adb_uat.json` | `.json` | 1,284 |
| 8 | `compute_annual_adb_uat.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_annual_adb_uat.sql` | `.sql` | 623 |
| 9 | `compute_BUSINESS_DATE_CONTROL_HIVE2.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_BUSINESS_DATE_CONTROL_HIVE2.json` | `.json` | 2,226 |
| 10 | `compute_CDDC_BRANCH_BUSINESS.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_BRANCH_BUSINESS.json` | `.json` | 2,228 |
| 11 | `compute_CDDC_FINANCIAL_COMPANY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_FINANCIAL_COMPANY.json` | `.json` | 2,232 |
| 12 | `compute_CDDC_INFO_BUSINESS.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_INFO_BUSINESS.json` | `.json` | 2,224 |
| 13 | `compute_CDDC_INFO_COMPANY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_INFO_COMPANY.json` | `.json` | 2,222 |
| 14 | `compute_CDDC_OFFICER_COMPANY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_OFFICER_COMPANY.json` | `.json` | 2,228 |
| 15 | `compute_CDDC_OWNER_BUSINESS.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_OWNER_BUSINESS.json` | `.json` | 2,226 |
| 16 | `compute_CDDC_SHAREHOLDER_COMPANY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CDDC_SHAREHOLDER_COMPANY.json` | `.json` | 2,236 |
| 17 | `compute_country_list_hive.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_country_list_hive.json` | `.json` | 2,208 |
| 18 | `compute_CUST_ACCT_REL_DLY_SNAP.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.hive` | `.hive` | 3,216 |
| 19 | `compute_CUST_ACCT_REL_DLY_SNAP.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.json` | `.json` | 2,216 |
| 20 | `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive` | `.hive` | 1,126 |
| 21 | `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json` | `.json` | 2,511 |
| 22 | `compute_cust_mo_snap_hive_uat.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.json` | `.json` | 1,209 |
| 23 | `compute_cust_mo_snap_hive_uat.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.sql` | `.sql` | 476 |
| 24 | `compute_CUST_PRFL_DLY_SNAP.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.hive` | `.hive` | 7,062 |
| 25 | `compute_CUST_PRFL_DLY_SNAP.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.json` | `.json` | 3,414 |
| 26 | `compute_cust_prfl_dly_snap_mod.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.hive` | `.hive` | 1,056 |
| 27 | `compute_cust_prfl_dly_snap_mod.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.json` | `.json` | 1,683 |
| 28 | `compute_cust_prfl_sample.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_cust_prfl_sample.hive` | `.hive` | 1,014 |
| 29 | `compute_cust_prfl_sample.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_cust_prfl_sample.json` | `.json` | 1,640 |
| 30 | `compute_CUST_TAGLEVEL_COMMENT.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.hive` | `.hive` | 6,000 |
| 31 | `compute_CUST_TAGLEVEL_COMMENT.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.json` | `.json` | 1,737 |
| 32 | `compute_domestic_monthly_consistent_ind_acctlevel.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.hive` | `.hive` | 1,767 |
| 33 | `compute_domestic_monthly_consistent_ind_acctlevel.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.json` | `.json` | 2,587 |
| 34 | `compute_ENT_ACCT_COMMENT.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.hive` | `.hive` | 1,222 |
| 35 | `compute_ENT_ACCT_COMMENT.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.json` | `.json` | 1,636 |
| 36 | `compute_ENT_ACCT_REV_REF.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.hive` | `.hive` | 1,449 |
| 37 | `compute_ENT_ACCT_REV_REF.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.json` | `.json` | 1,651 |
| 38 | `compute_ENT_ACCT_RISK_PRFL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.hive` | `.hive` | 34,231 |
| 39 | `compute_ENT_ACCT_RISK_PRFL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.json` | `.json` | 7,946 |
| 40 | `compute_ENT_CUST_RISK_PRFL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.hive` | `.hive` | 10,004 |
| 41 | `compute_ENT_CUST_RISK_PRFL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.json` | `.json` | 5,590 |
| 42 | `compute_ENT_DLY_ACCT_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.hive` | `.hive` | 5,859 |
| 43 | `compute_ENT_DLY_ACCT_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.json` | `.json` | 3,241 |
| 44 | `compute_ENT_DLY_CUST_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.hive` | `.hive` | 1,860 |
| 45 | `compute_ENT_DLY_CUST_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.json` | `.json` | 2,440 |
| 46 | `compute_ENT_DV_TXN_DTL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.hive` | `.hive` | 2,135 |
| 47 | `compute_ENT_DV_TXN_DTL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.json` | `.json` | 2,402 |
| 48 | `compute_ENT_DV_TXN_DTL_CA.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.hive` | `.hive` | 10,790 |
| 49 | `compute_ENT_DV_TXN_DTL_CA.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.json` | `.json` | 2,783 |
| 50 | `compute_ENT_DV_TXN_DTL_SA.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.hive` | `.hive` | 9,830 |
| 51 | `compute_ENT_DV_TXN_DTL_SA.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.json` | `.json` | 2,616 |
| 52 | `compute_ENT_GENERATED_RULE.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_GENERATED_RULE.hive` | `.hive` | 10,814 |
| 53 | `compute_ENT_GENERATED_RULE.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_GENERATED_RULE.json` | `.json` | 1,725 |
| 54 | `compute_ENT_MO_ACCT_ACTV_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.hive` | `.hive` | 1,407 |
| 55 | `compute_ENT_MO_ACCT_ACTV_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.json` | `.json` | 2,440 |
| 56 | `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive` | `.hive` | 4,232 |
| 57 | `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json` | `.json` | 2,571 |
| 58 | `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive` | `.hive` | 996 |
| 59 | `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json` | `.json` | 2,518 |
| 60 | `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive` | `.hive` | 3,186 |
| 61 | `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json` | `.json` | 1,762 |
| 62 | `compute_ENT_MO_DOMESTIC_CNSTY.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.hive` | `.hive` | 4,193 |
| 63 | `compute_ENT_MO_DOMESTIC_CNSTY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.json` | `.json` | 2,456 |
| 64 | `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive` | `.hive` | 4,427 |
| 65 | `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json` | `.json` | 2,572 |
| 66 | `compute_ENT_MO_DOMESTIC_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.hive` | `.hive` | 915 |
| 67 | `compute_ENT_MO_DOMESTIC_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.json` | `.json` | 2,483 |
| 68 | `compute_ENT_MO_REV_ACCT_MTRC.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.hive` | `.hive` | 4,443 |
| 69 | `compute_ENT_MO_REV_ACCT_MTRC.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.json` | `.json` | 3,228 |
| 70 | `compute_ENT_MO_SUSPC_CARD_ASES.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.hive` | `.hive` | 4,673 |
| 71 | `compute_ENT_MO_SUSPC_CARD_ASES.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.json` | `.json` | 1,829 |
| 72 | `compute_ENT_MO_SUSPC_LN_HP_ASES.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.hive` | `.hive` | 1,958 |
| 73 | `compute_ENT_MO_SUSPC_LN_HP_ASES.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.json` | `.json` | 1,994 |
| 74 | `compute_ENT_REMT_CTRY_CNSTY.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.hive` | `.hive` | 5,797 |
| 75 | `compute_ENT_REMT_CTRY_CNSTY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.json` | `.json` | 1,650 |
| 76 | `compute_ENT_REMT_CTRY_DIST_CNSTY.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.hive` | `.hive` | 6,237 |
| 77 | `compute_ENT_REMT_CTRY_DIST_CNSTY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.json` | `.json` | 2,477 |
| 78 | `compute_ENT_REMT_TXN_DTL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.hive` | `.hive` | 11,060 |
| 79 | `compute_ENT_REMT_TXN_DTL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.json` | `.json` | 1,891 |
| 80 | `compute_ENT_RULE_PIECE.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_RULE_PIECE.hive` | `.hive` | 1,095 |
| 81 | `compute_ENT_RULE_PIECE.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_RULE_PIECE.json` | `.json` | 1,632 |
| 82 | `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive` | `.hive` | 2,508 |
| 83 | `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json` | `.json` | 1,698 |
| 84 | `compute_ENT_YR_DOMESTIC_CNSTY.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.hive` | `.hive` | 2,631 |
| 85 | `compute_ENT_YR_DOMESTIC_CNSTY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.json` | `.json` | 1,665 |
| 86 | `compute_ENT_YR_REV_ACCT_MTRC.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.hive` | `.hive` | 2,426 |
| 87 | `compute_ENT_YR_REV_ACCT_MTRC.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.json` | `.json` | 1,658 |
| 88 | `compute_ENT_YR_REV_CNTPTY_CR_RNK.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.hive` | `.hive` | 1,386 |
| 89 | `compute_ENT_YR_REV_CNTPTY_CR_RNK.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.json` | `.json` | 1,679 |
| 90 | `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive` | `.hive` | 1,341 |
| 91 | `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json` | `.json` | 1,729 |
| 92 | `compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive` | `.hive` | 4,719 |
| 93 | `compute_ENT_YR_REV_CNTPTY_TXN_SUM.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.json` | `.json` | 2,015 |
| 94 | `compute_ENT_YR_REV_CUST_MTRC.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.hive` | `.hive` | 1,616 |
| 95 | `compute_ENT_YR_REV_CUST_MTRC.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.json` | `.json` | 2,446 |
| 96 | `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive` | `.hive` | 1,470 |
| 97 | `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json` | `.json` | 1,723 |
| 98 | `compute_eSTR_tagging_copy.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_eSTR_tagging_copy.json` | `.json` | 2,208 |
| 99 | `compute_experian_info.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_experian_info.hive` | `.hive` | 2,275 |
| 100 | `compute_experian_info.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_experian_info.json` | `.json` | 1,440 |
| 101 | `compute_gcif_listing.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_gcif_listing.json` | `.json` | 2,243 |
| 102 | `compute_historical_estr_custlvl.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_historical_estr_custlvl.hive` | `.hive` | 648 |
| 103 | `compute_historical_estr_custlvl.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_historical_estr_custlvl.json` | `.json` | 1,667 |
| 104 | `compute_mo_acct_bal_hive.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_mo_acct_bal_hive.json` | `.json` | 1,199 |
| 105 | `compute_mo_acct_bal_hive.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_mo_acct_bal_hive.sql` | `.sql` | 311 |
| 106 | `compute_mo_acct_lmt_hive.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_mo_acct_lmt_hive.json` | `.json` | 1,199 |
| 107 | `compute_mo_acct_lmt_hive.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_mo_acct_lmt_hive.sql` | `.sql` | 305 |
| 108 | `compute_prod_mo_snap_hive_uat.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.json` | `.json` | 1,209 |
| 109 | `compute_prod_mo_snap_hive_uat.sql` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.sql` | `.sql` | 793 |
| 110 | `compute_review_acct_uat.hive` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_review_acct_uat.hive` | `.hive` | 1,009 |
| 111 | `compute_review_acct_uat.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_review_acct_uat.json` | `.json` | 1,531 |
| 112 | `compute_review_acct_uat_teradata.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_review_acct_uat_teradata.json` | `.json` | 962 |
| 113 | `compute_review_acct_uat_teradata.py` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_review_acct_uat_teradata.py` | `.py` | 405 |
| 114 | `compute_Sensitive_Keywords_hive.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_Sensitive_Keywords_hive.json` | `.json` | 2,220 |
| 115 | `compute_WRTUP_REF_COPY.json` | `/aar_project/aar_entities/production/recipes` | `/aar_project/aar_entities/production/recipes/compute_WRTUP_REF_COPY.json` | `.json` | 2,202 |
| 116 | `1H1Wrtr.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/1H1Wrtr.json` | `.json` | 962 |
| 117 | `a1svzp6.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/a1svzp6.json` | `.json` | 2,064 |
| 118 | `default.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/default.json` | `.json` | 174 |
| 119 | `dTDuI1b.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/dTDuI1b.json` | `.json` | 1,188 |
| 120 | `groRnDr.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/groRnDr.json` | `.json` | 1,289 |
| 121 | `HDWU9D9.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/HDWU9D9.json` | `.json` | 372 |
| 122 | `HTZannn.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/HTZannn.json` | `.json` | 1,489 |
| 123 | `NEv2Bs4.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/NEv2Bs4.json` | `.json` | 371 |
| 124 | `omFY1DV.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/omFY1DV.json` | `.json` | 3,148 |
| 125 | `paEAF0I.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/paEAF0I.json` | `.json` | 360 |
| 126 | `QUfz3DD.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/QUfz3DD.json` | `.json` | 2,242 |
| 127 | `SKF9jRF.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/SKF9jRF.json` | `.json` | 360 |
| 128 | `SOUYekS.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/SOUYekS.json` | `.json` | 1,369 |
| 129 | `Ureh1P9.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/Ureh1P9.json` | `.json` | 360 |
| 130 | `vmgjAjK.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/vmgjAjK.json` | `.json` | 1,411 |
| 131 | `WdzDGsV.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/WdzDGsV.json` | `.json` | 372 |
| 132 | `xgaIzr5.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/xgaIzr5.json` | `.json` | 690 |
| 133 | `Y04VBpe.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/Y04VBpe.json` | `.json` | 354 |
| 134 | `Y9rcgwX.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/Y9rcgwX.json` | `.json` | 366 |
| 135 | `ydSCrs9.json` | `/aar_project/aar_entities/production/zones` | `/aar_project/aar_entities/production/zones/ydSCrs9.json` | `.json` | 451 |

## Source files

Each section contains the original file content. Dataiku `.hive` files are fenced as SQL for syntax highlighting.

## Folder: `/aar_project/aar_entities/production/recipes`

### 1. `compute_AAR_CUST_REVIEW_SUMMARY.hive`

- **File name:** `compute_AAR_CUST_REVIEW_SUMMARY.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.hive`
- **File type:** `.hive`
- **Size:** 7,590 bytes
- **SHA-256:** `0dc67bc495721dbb7e8416dafee9530671570fec02eb3164f2765e674dec3de3`

````sql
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
              THEN section_text
            ELSE ''
          END 
        , '\n\n'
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
        AND n_non_casa_rf = 1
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
        AND n_non_casa_rf = 1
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
          AND n_non_casa_rf = 1 
            THEN CONCAT(prod_hldng, ': CASA Non-Suspicious ; Non CASA Require Further Review')
        -- 10. CASA Suspicious + Non CASA non suspicious 
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf = 1
          AND n_non_casa_rf = 0 
            THEN CONCAT(prod_hldng, ': CASA Suspicious ; Non CASA No Anomalies Detected')
        -- 11. CASA Suspicious + Non CASA suspicious 
        WHEN n_casa_accts >=1
          AND n_non_casa_accts >=1
          AND final_casa_whitelist_ind = 0
          AND n_casa_rf = 1
          AND n_non_casa_rf = 1 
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
  
    , CONCAT 
      (
        CASE 
          WHEN section_text is not null 
          AND TRIM(section_text)!=''
            THEN section_text
          ELSE NULL 
        END 
        , CASE 
            WHEN ACCT_CUSTLVL_AGG_FL_WRITEUP is not null 
            AND TRIM(ACCT_CUSTLVL_AGG_FL_WRITEUP)!=''
              THEN ACCT_CUSTLVL_AGG_FL_WRITEUP
            ELSE NULL 
          END 
      ) AS FL_WRITEUP
    -- FNL_STS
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
          , COALESCE(tot_yrly_cr_amt, 0)
          , ' incorporated on '
          , COALESCE(INCORP_DT, 'NA')
          , ' with legal structure declared as '
          , COALESCE(v_legal_structure, 'NA')
          , '. The industrial sector classification is '
          , COALESCE(v_industry_desc, 'NA')
          , ' with declared Annual Sales Turnover of RM'
          , COALESCE(ANNUAL_SALES_TURNOVER, 'NA')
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
````

### 2. `compute_AAR_CUST_REVIEW_SUMMARY.json`

- **File name:** `compute_AAR_CUST_REVIEW_SUMMARY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_AAR_CUST_REVIEW_SUMMARY.json`
- **File type:** `.json`
- **Size:** 3,267 bytes
- **SHA-256:** `389291103dfea3b3f4c80582f58a0a8d60a056b4bf1b046b60dde47adf8d6750`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_TAGLEVEL_COMMENT",
          "deps": [
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_ACCT_COMMENT",
          "deps": [
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_CUST_RISK_PRFL",
          "deps": [
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "AAR_CUST_REVIEW_SUMMARY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "AAR_CUST_REVIEW_SUMMARY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796747966157
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 3. `compute_acct_mo_snap_hive.json`

- **File name:** `compute_acct_mo_snap_hive.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive.json`
- **File type:** `.json`
- **Size:** 1,205 bytes
- **SHA-256:** `a2deed09e4f654ea71348630a4b1c83415e2066236384b2e17f93e1076cd58f0`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ACCT_MO_SNAP_MOD",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "acct_mo_snap_hive",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794298769935
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 4. `compute_acct_mo_snap_hive.sql`

- **File name:** `compute_acct_mo_snap_hive.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive.sql`
- **File type:** `.sql`
- **Size:** 310 bytes
- **SHA-256:** `78ac1d71a09ebb1295a98cfdc974e6eedf1d81428a67afe575c44ba4839fcf0f`

````sql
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
````

### 5. `compute_acct_mo_snap_hive_uat.json`

- **File name:** `compute_acct_mo_snap_hive_uat.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.json`
- **File type:** `.json`
- **Size:** 1,209 bytes
- **SHA-256:** `a28d4f9e67cb539dc55ed44e729b752d433bea761cd39d9f78e73ddcca92c192`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ACCT_MO_SNAP_UAT",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "acct_mo_snap_hive_uat",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796822339988
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 6. `compute_acct_mo_snap_hive_uat.sql`

- **File name:** `compute_acct_mo_snap_hive_uat.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_acct_mo_snap_hive_uat.sql`
- **File type:** `.sql`
- **Size:** 295 bytes
- **SHA-256:** `e1e2332f4d5c619097883da49375bf3dde8db6fb8081854a05e3f153bc4bbf53`

````sql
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
````

### 7. `compute_annual_adb_uat.json`

- **File name:** `compute_annual_adb_uat.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_annual_adb_uat.json`
- **File type:** `.json`
- **Size:** 1,284 bytes
- **SHA-256:** `fb3be7aa0ab9de6b472a79758db9cd1e1ca3aae7779acb21fa98ddf81f113b14`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "review_acct_uat_teradata",
          "deps": []
        },
        {
          "ref": "MO_ACCT_BAL",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "annual_adb_uat",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796828561661
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 8. `compute_annual_adb_uat.sql`

- **File name:** `compute_annual_adb_uat.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_annual_adb_uat.sql`
- **File type:** `.sql`
- **Size:** 623 bytes
- **SHA-256:** `90ce51ba422b9208658179e18efb80f4ad8c1d2680ed1813f350e212a283551e`

````sql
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
````

### 9. `compute_BUSINESS_DATE_CONTROL_HIVE2.json`

- **File name:** `compute_BUSINESS_DATE_CONTROL_HIVE2.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_BUSINESS_DATE_CONTROL_HIVE2.json`
- **File type:** `.json`
- **Size:** 2,226 bytes
- **SHA-256:** `5b8459ccf85cec216a9bddda017240c76465e23b160f34a90a5b421b837f57c9`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "BUSINESS_DATE_CONTROL",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "BUSINESS_DATE_CONTROL_HIVE",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1793865114992
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 10. `compute_CDDC_BRANCH_BUSINESS.json`

- **File name:** `compute_CDDC_BRANCH_BUSINESS.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_BRANCH_BUSINESS.json`
- **File type:** `.json`
- **Size:** 2,228 bytes
- **SHA-256:** `20b2691cc8ab964472732b9d97dcbd755105fecd836769aff47d09a688adec5d`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_BRANCH_BUSINESS_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_BRANCH_BUSINESS",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793864960362
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 11. `compute_CDDC_FINANCIAL_COMPANY.json`

- **File name:** `compute_CDDC_FINANCIAL_COMPANY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_FINANCIAL_COMPANY.json`
- **File type:** `.json`
- **Size:** 2,232 bytes
- **SHA-256:** `e3351313a8ee8b484c59d50def1e3c5eaf669fbea031939045646baf84c1642a`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_FINANCIAL_COMPANY_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_FINANCIAL_COMPANY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793865025482
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 12. `compute_CDDC_INFO_BUSINESS.json`

- **File name:** `compute_CDDC_INFO_BUSINESS.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_INFO_BUSINESS.json`
- **File type:** `.json`
- **Size:** 2,224 bytes
- **SHA-256:** `46166e7eba76653c93776f0148f1db04405718be72a3ad698b83c2b715846e96`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_INFO_BUSINESS_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_INFO_BUSINESS",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793865006722
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 13. `compute_CDDC_INFO_COMPANY.json`

- **File name:** `compute_CDDC_INFO_COMPANY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_INFO_COMPANY.json`
- **File type:** `.json`
- **Size:** 2,222 bytes
- **SHA-256:** `37a8862a6e0edeca0bac586f096931e0dab21b33861c11a5f488d7bbc7e923ad`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_INFO_COMPANY_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_INFO_COMPANY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793864993040
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 14. `compute_CDDC_OFFICER_COMPANY.json`

- **File name:** `compute_CDDC_OFFICER_COMPANY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_OFFICER_COMPANY.json`
- **File type:** `.json`
- **Size:** 2,228 bytes
- **SHA-256:** `cea0887201651fd9b02f4ade09e0ffbf9af49575d4482a55aabb0fe58b07bb86`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_OFFICER_COMPANY_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_OFFICER_COMPANY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793864976992
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 15. `compute_CDDC_OWNER_BUSINESS.json`

- **File name:** `compute_CDDC_OWNER_BUSINESS.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_OWNER_BUSINESS.json`
- **File type:** `.json`
- **Size:** 2,226 bytes
- **SHA-256:** `ac4fcb37997aecd488c1b7bb64f5aae491d5a13ba4565d367aa722f84028842b`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_OWNER_BUSINESS_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_OWNER_BUSINESS",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793865042652
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 16. `compute_CDDC_SHAREHOLDER_COMPANY.json`

- **File name:** `compute_CDDC_SHAREHOLDER_COMPANY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CDDC_SHAREHOLDER_COMPANY.json`
- **File type:** `.json`
- **Size:** 2,236 bytes
- **SHA-256:** `2a0cbaacef1f8b8c76a5a6afbe127012581dbda32d57f9d40a28601e0b4b65ad`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_SHAREHOLDER_COMPANY_20261028",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_SHAREHOLDER_COMPANY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793865204523
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 17. `compute_country_list_hive.json`

- **File name:** `compute_country_list_hive.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_country_list_hive.json`
- **File type:** `.json`
- **Size:** 2,208 bytes
- **SHA-256:** `423240d22fe3335fa6104548e1ae65d3a2c8915526726742b92f6147b8db4645`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "country_list",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "country_list_hive",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160993"
    },
    "lastModifiedOn": 1794885491493
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 18. `compute_CUST_ACCT_REL_DLY_SNAP.hive`

- **File name:** `compute_CUST_ACCT_REL_DLY_SNAP.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.hive`
- **File type:** `.hive`
- **Size:** 3,216 bytes
- **SHA-256:** `ba8a062f7d79f4922d7b905346208a9bb108758d83cb1b55ec93bfdb9ac4dc8e`

````sql
SELECT
    cust_info.cal_dt
    , acct.me_dt
    , cust_info.gcif
    , cust_info.ucif
    , cust_info.wrkf_id 
    , cust_info.cust_id 
    , cust_info.RVIEW_PRD  
    , cust_info.nm
    , cust_info.v_prty_clas
    , cust_info.TXN_STRT_DT
    , cust_info.TXN_END_DT
    , cust_info.`prior_12m_start_dt` 
    , cust_info.``prior_12m_end_dt``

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
       , '2026-09-30' AS me_dt
       -- , me_dt
    -- SM: UAT workaround 
    -- FROM `my_eprd_td_hdp_transit`.`acct_mo_snap`
    FROM `dataiku_db`.`aar_entities_acct_mo_snap_hive_uat`
) acct
ON cust_info.cust_id = acct.prmry_cust_id
LEFT JOIN 
(
    SELECT 
        prod_id
        , prod_level4_desc
        , prod_level5_desc
     -- SM: UAT workaround 
    -- FROM my_eprd_td_hdp_transit.prod_mo_snap
    FROM `dataiku_db`.`aar_entities_prod_mo_snap_hive_uat`
) prod 
ON acct.prod_id = prod.prod_id 
LEFT JOIN
(
    SELECT *
    -- SM: UAT WORKAROUND 
    -- FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
    -- WHERE me_dt = '${fcc_txn_end_date}'
    FROM `dataiku_db`.`aar_entities_mo_acct_bal_hive`
) bal 
ON acct.acct_id = bal.acct_id
LEFT JOIN
(
    SELECT 
        acct_id
        , `avg_annual_adb` as ANL_ADB
    -- SM: UAT WORKAROUND 
    -- FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
    -- GROUP BY acct_id
    FROM `dataiku_db`.`aar_entities_annual_adb_uat`
) adb 
ON acct.acct_id = adb.acct_id

; 
````

### 19. `compute_CUST_ACCT_REL_DLY_SNAP.json`

- **File name:** `compute_CUST_ACCT_REL_DLY_SNAP.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP.json`
- **File type:** `.json`
- **Size:** 2,216 bytes
- **SHA-256:** `1c1d0a9b8dec25fd4f7e093a30ea6265f55b4e6b81d2c25db6be68d2241a52d8`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_PRFL_DLY_SNAP",
          "deps": [
            {
              "out": "CUST_ACCT_REL_DLY_SNAP",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_ACCT_REL_DLY_SNAP",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_ACCT_REL_DLY_SNAP",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "prod_mo_snap",
          "deps": []
        },
        {
          "ref": "cdd_mo_acct_bal",
          "deps": []
        },
        {
          "ref": "acct_mo_snap",
          "deps": []
        },
        {
          "ref": "prod_mo_snap_hive_uat",
          "deps": []
        },
        {
          "ref": "acct_mo_snap_hive_uat",
          "deps": []
        },
        {
          "ref": "mo_acct_bal_hive",
          "deps": []
        },
        {
          "ref": "annual_adb_uat",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794364173751
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 20. `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`

- **File name:** `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`
- **File type:** `.hive`
- **Size:** 1,126 bytes
- **SHA-256:** `7c38d97dda60b794981d78f8e2cb5fc3c479c275e059251a4b1a89805c408c84`

````sql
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
````

### 21. `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`

- **File name:** `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`
- **File type:** `.json`
- **Size:** 2,511 bytes
- **SHA-256:** `13ca527e582ec0be58aef10c64144a6f021f28c9dcd2b51b04a2b7d6761c1ebd`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794474561831
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 22. `compute_cust_mo_snap_hive_uat.json`

- **File name:** `compute_cust_mo_snap_hive_uat.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.json`
- **File type:** `.json`
- **Size:** 1,209 bytes
- **SHA-256:** `910ebf4a397deea44f0de4ba1d97395944b44161630bf88867bab70d7975f98b`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_MO_SNAP_UAT",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "cust_mo_snap_hive_uat",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796822211782
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 23. `compute_cust_mo_snap_hive_uat.sql`

- **File name:** `compute_cust_mo_snap_hive_uat.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_cust_mo_snap_hive_uat.sql`
- **File type:** `.sql`
- **Size:** 476 bytes
- **SHA-256:** `a2d9dcd902006f4711e227f4ad5b7408de4d1edfb80eda9646e978ebb4795a77`

````sql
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
````

### 24. `compute_CUST_PRFL_DLY_SNAP.hive`

- **File name:** `compute_CUST_PRFL_DLY_SNAP.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.hive`
- **File type:** `.hive`
- **Size:** 7,062 bytes
- **SHA-256:** `0ed1ff52e8d8a73434a2e950ea2352e5195883374f5cdba559f52a6a16e81eac`

````sql
SELECT
    '${pipeline_run_dt}' AS cal_dt
    , manual_gcif.TRAN_START_DT AS TXN_STRT_DT
    , manual_gcif.TRAN_END_DT AS TXN_END_DT
    , CONCAT_WS(' - ', CAST(TRAN_START_DT AS STRING), CAST(TRAN_END_DT AS STRING)) AS RVIEW_PRD
    , TRUNC(ADD_MONTHS(DATE_ADD(manual_gcif.TRAN_START_DT, -1), -11), 'MM') as prior_12m_start_dt
    , DATE_ADD(manual_gcif.TRAN_START_DT, -1) as prior_12m_end_dt
    , manual_gcif.gcif
    , cast(party_local.v_ucif_id as int) AS ucif
    , cust.cust_id
    , party_global.name AS nm

    , manual_gcif.V_PARTY_CLASS AS v_prty_clas
    , manual_gcif.WORKFLOW_ID AS wrkf_id
    , manual_gcif.V_WORKFLOW_TYPE AS v_wrkf_type
    , manual_gcif.WORKFLOW_CREATE_DT AS wrkf_crt_dt
    -- last review date for party_local
    , party_local.d_last_review_date AS last_review_dt
    -- Additional entities cols 
    , party_local.v_industry_code
    , industry.v_industry_desc
    , industry_type.industry_type
    , party_local.v_final_al
    , party_global.v_legal_structure
    , corp_profile.v_org_size

    , experian.incorp_dt as EXPERIAN_INCORP_DT
    , party_global.d_incorporation_date as REDW_INCORP_DT
    , experian.expiry_dt
    , experian.update_dt
    , experian.status
    , experian.nature_of_business
    , experian.financial_year_end
    , experian.revenue as experian_ast
    , financials.n_annual_sales_turnover as redw_ast
    , experian.paidup_capital as experian_paidup_capital
    , financials.n_paid_up_capital as redw_paidup_capital
    , experian.n_directors as experian_n_directors
    , party_relationship.n_directors as redw_n_directors
    , experian.sole_director_id 
    , experian.shareholder_id
    , experian.shareholder_shares_perc
    , party_relationship.redw_single_cp_ind
    , experian.single_cp_ind as experian_single_cp_ind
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
    FROM dataiku_db.cddc_aar_entities_industry_type_mapping_cleaned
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
; 
       
````

### 25. `compute_CUST_PRFL_DLY_SNAP.json`

- **File name:** `compute_CUST_PRFL_DLY_SNAP.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_PRFL_DLY_SNAP.json`
- **File type:** `.json`
- **Size:** 3,414 bytes
- **SHA-256:** `a62d1f064f38adf2c160851ad4c2e115f2fa65b332fa42913d8b3541ed874277`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "si943002_cddc_aar_case_gcif",
          "deps": []
        },
        {
          "ref": "si553014_trt_party_global",
          "deps": []
        },
        {
          "ref": "si553016_trt_party_local",
          "deps": []
        },
        {
          "ref": "cust_mo_snap",
          "deps": []
        },
        {
          "ref": "BUSINESS_DATE_CONTROL_HIVE",
          "deps": []
        },
        {
          "ref": "si553048_trt_industry",
          "deps": []
        },
        {
          "ref": "si553004_trt_party_corp_profile",
          "deps": []
        },
        {
          "ref": "si553013_trt_party_financials",
          "deps": []
        },
        {
          "ref": "si553017_trt_party_party_relationship",
          "deps": []
        },
        {
          "ref": "experian_info",
          "deps": [
            {
              "out": "CUST_PRFL_DLY_SNAP",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_PRFL_DLY_SNAP",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_PRFL_DLY_SNAP",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "CDDC_AAR_ENTITIES.industry_type_mapping_cleaned",
          "deps": []
        },
        {
          "ref": "gcif_listing",
          "deps": [
            {
              "out": "CUST_PRFL_DLY_SNAP",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_PRFL_DLY_SNAP",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_PRFL_DLY_SNAP",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_mo_snap_hive_uat",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_PRFL_DLY_SNAP",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1793867045215
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 26. `compute_cust_prfl_dly_snap_mod.hive`

- **File name:** `compute_cust_prfl_dly_snap_mod.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.hive`
- **File type:** `.hive`
- **Size:** 1,056 bytes
- **SHA-256:** `d771060b76c4eec5b40a8a34c6a4021430a21b75a3b23aab0d77e37350489d18`

````sql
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
````

### 27. `compute_cust_prfl_dly_snap_mod.json`

- **File name:** `compute_cust_prfl_dly_snap_mod.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_cust_prfl_dly_snap_mod.json`
- **File type:** `.json`
- **Size:** 1,683 bytes
- **SHA-256:** `5fce134c8d980a486aee0822c5c1f2c47900c42c26094f665afdd7b6bf753da8`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP",
          "deps": [
            {
              "out": "cust_prfl_dly_snap_mod",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "cust_prfl_dly_snap_mod",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "cust_prfl_dly_snap_mod",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "cust_prfl_dly_snap_mod",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1793695968049
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 28. `compute_cust_prfl_sample.hive`

- **File name:** `compute_cust_prfl_sample.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_cust_prfl_sample.hive`
- **File type:** `.hive`
- **Size:** 1,014 bytes
- **SHA-256:** `35a1c7a0869a6e5ab70cc05563110438e3b457179073f89e34fccbdadfdf800f`

````sql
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
````

### 29. `compute_cust_prfl_sample.json`

- **File name:** `compute_cust_prfl_sample.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_cust_prfl_sample.json`
- **File type:** `.json`
- **Size:** 1,640 bytes
- **SHA-256:** `b294991f6fc45835a5a6cd9b17c5460d70a9a5912b613c890ec11e3f3890e825`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_PRFL_DLY_SNAP",
          "deps": [
            {
              "out": "cust_prfl_sample",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "cust_prfl_sample",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "cust_prfl_sample",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "cust_prfl_sample",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794473293992
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 30. `compute_CUST_TAGLEVEL_COMMENT.hive`

- **File name:** `compute_CUST_TAGLEVEL_COMMENT.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.hive`
- **File type:** `.hive`
- **Size:** 6,000 bytes
- **SHA-256:** `5cdde59d77ffc94988b49c01875bc1e989b63d12d49c1816bfd4c2148e801dab`

````sql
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
      SELECT *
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
        SELECT *
        FROM dataiku_db.AAR_ENTITIES_ENT_CUST_RISK_PRFL a 
        WHERE year = 2026
        AND month = 11 
        AND day = '05'
      ) a 
      LATERAL VIEW STACK
      (
          5
          , 'FL_2_SUSPC_CNTPTY_CUSTLVL', CAST(FL_2_SUSPC_CNTPTY_CUSTLVL as string)
          , 'FL_3_ILGL_GMBL_CUSTLVL', CAST(FL_3_ILGL_GMBL_CUSTLVL as string)
          , 'FL_4_OUTDATED_INFO', CAST(COALESCE(FL_4_OUTDATED_INFO, 0) AS STRING)
          
          
          , 'FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL', CAST(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL as string)
          , 'fl_oos_suspc_cr_ch_crd', CAST(fl_oos_suspc_cr_ch_crd as string)
      
      ) s AS trigger_col_name, trigger_col_value
    
    ) cust_risk_trigger_col
    ON cust_risk.gcif = cust_risk_trigger_col.gcif 
    INNER JOIN 
    (
      SELECT *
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
        SELECT *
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
        , 'FL_2_SUSPC_CNTPTY_TAG_LIST' , CAST(FL_2_SUSPC_CNTPTY_TAG_LIST AS STRING)
        , 'FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST' , CAST(FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST AS STRING)
        
        , 'FL_3_SML_GMBL_CR_CNT' , CAST(FL_3_SML_GMBL_CR_CNT AS STRING)
        , 'FL_3_GMBL_KW_LIST' , CAST(FL_3_GMBL_KW_LIST AS STRING)
        
        , 'FL_4_STATUS' , CAST(FL_4_STATUS AS STRING)
        , 'FL_4_EXPIRY_DT' , CAST(FL_4_EXPIRY_DT AS STRING)
  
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
````

### 31. `compute_CUST_TAGLEVEL_COMMENT.json`

- **File name:** `compute_CUST_TAGLEVEL_COMMENT.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_CUST_TAGLEVEL_COMMENT.json`
- **File type:** `.json`
- **Size:** 1,737 bytes
- **SHA-256:** `c6f7f6e685b9e8e2a3c3c9c7865a6020ff49a1921fcb9f61dae99073167acdcf`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_CUST_RISK_PRFL",
          "deps": [
            {
              "out": "CUST_TAGLEVEL_COMMENT",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_TAGLEVEL_COMMENT",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "CUST_TAGLEVEL_COMMENT",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "WRTUP_REF_COPY",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_TAGLEVEL_COMMENT",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796722552514
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 32. `compute_domestic_monthly_consistent_ind_acctlevel.hive`

- **File name:** `compute_domestic_monthly_consistent_ind_acctlevel.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.hive`
- **File type:** `.hive`
- **Size:** 1,767 bytes
- **SHA-256:** `290de550e8c962f70764c1dee63f461aa6f883fa6d5d541140fdf6424f514efb`

````sql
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
````

### 33. `compute_domestic_monthly_consistent_ind_acctlevel.json`

- **File name:** `compute_domestic_monthly_consistent_ind_acctlevel.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_domestic_monthly_consistent_ind_acctlevel.json`
- **File type:** `.json`
- **Size:** 2,587 bytes
- **SHA-256:** `19b5ca862347c9df621550b5cf9ea478f4a07436f2e1c0bc07acde87970ebcf1`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
          "deps": [
            {
              "out": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1796190088759
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 34. `compute_ENT_ACCT_COMMENT.hive`

- **File name:** `compute_ENT_ACCT_COMMENT.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.hive`
- **File type:** `.hive`
- **Size:** 1,222 bytes
- **SHA-256:** `00ae50d41663dfb4e4909f3d209528a9fa0463b29161b91e9c3e8ca8ff349776`

````sql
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
  SELECT *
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
````

### 35. `compute_ENT_ACCT_COMMENT.json`

- **File name:** `compute_ENT_ACCT_COMMENT.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_COMMENT.json`
- **File type:** `.json`
- **Size:** 1,636 bytes
- **SHA-256:** `0297c636183c9185a85bddc101a2d939cfe13f203940cd1247b1b3b2e6fe9b27`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_RULE_PIECE",
          "deps": [
            {
              "out": "ENT_ACCT_COMMENT",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_COMMENT",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_COMMENT",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_ACCT_COMMENT",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796652601785
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 36. `compute_ENT_ACCT_REV_REF.hive`

- **File name:** `compute_ENT_ACCT_REV_REF.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.hive`
- **File type:** `.hive`
- **Size:** 1,449 bytes
- **SHA-256:** `53ab49e671595e12af6ecab59d2fff870bb6ff66c26838fe030ecddfffb6cfe6`

````sql
SELECT
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , cust_id
    , rview_prd
    , acct_id -- for joining with mo_acct_bal & mo_acct_lmt
    , acct_num
    , acct_type
    , prod_hldng_type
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
            , cust_id
            , rview_prd
            , acct_id
            , acct_num
            , acct_type
            , prod_hldng_type
            , ADD_MONTHS
             (
                TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
                pos
             ) AS me_dt         
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap_sample`
        LATERAL VIEW POSEXPLODE(
            SPLIT(
                SPACE(
                    CAST(MONTHS_BETWEEN(
                        TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                        TRUNC(CAST(txn_strt_dt AS DATE), 'MM')
                    ) AS INT)
                ),
                ''
            )
        ) m AS pos, dummy 
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND prod_hldng_type = 'CASA'
        AND acct_incl_ind = 1
    ) base
;
````

### 37. `compute_ENT_ACCT_REV_REF.json`

- **File name:** `compute_ENT_ACCT_REV_REF.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_REV_REF.json`
- **File type:** `.json`
- **Size:** 1,651 bytes
- **SHA-256:** `672fc97f512155fac43f5beed3680f71208bd2786734be165635f1623c589c48`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
          "deps": [
            {
              "out": "ENT_ACCT_REV_REF",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_REV_REF",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_REV_REF",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_ACCT_REV_REF",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1794808004240
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 38. `compute_ENT_ACCT_RISK_PRFL.hive`

- **File name:** `compute_ENT_ACCT_RISK_PRFL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.hive`
- **File type:** `.hive`
- **Size:** 34,231 bytes
- **SHA-256:** `e590d58070c30afb6bdaed64fecbca1d8aa9b3263f0ba759e0d36d90f265a83e`

````sql
SELECT 
    CAL_DT
    , GCIF 
    , UCIF 
    , WRKF_ID
    , CUST_ID
    , RVIEW_PRD
    , ACCT_NUM
    , prod_level4_desc
    , prod_level5_desc
    , PROD_HLDNG_TYPE
    , txn_strt_dt
    , txn_end_dt
    , prior_12m_strt_dt
    , prior_12m_end_dt
    , CURR_BAL_AMT
    , TOT_YRLY_CR_AMT
    , MAX_MO_CR_AMT
    , MAX_MO_DR_AMT
    , ACCT_TXN_CNT
    , ANNUAL_SALES_TURNOVER
    , V_LEGAL_STRUCTURE
    , V_ORG_SIZE
    , PAIDUP_CAPITAL
    , INCORP_DT
    , ACCT_OPND_DT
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
    , FL_5_FRGN_CR_THRESHOLD
    , FL_6_DLY_CLEAN_CR_THRESHOLD
    , FL_6_YRLY_CLEAN_CR_THRESHOLD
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
    , FL_7_SINGLE_CP_IND
    , FL_8_NEW_INCORP_IND
    , FL_8_NEW_ACCT_IND
    , FL_8_NEW_ACCT_30D_END_DT
    , FL_8_30D_CLEAN_CR_AMT
    , FL_9_HIT_CASH_DEP_AMT_LIST 
    , FL_9_HIT_MONTHS_LIST 
    , FL_9_MTH_CASH_DEP_THRESHOLD 
    , FL_10_N_DAYS_HIT 
    , FL_10_T10_HIT_DAYS_LIST
    , FL_10_T10_HIT_CLEAN_CR_LIST 
    , FL_10_T10_HIT_CLEAN_DR_LIST 
    , FL_10_T10_HIT_DR_CR_RATIO_LIST
    , FL_10_CASH_WDRW_CNT
    , FL_OOS_LN_BAL_CR_LMT_RATIO_PERC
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
    , FL_OOS_SUSPC_CR_CH_CRD_YES
    , FL_OOS_SUSPC_CR_CH_CRD_NO
    , FL_WHITELST_1_NO_TXN_ACCT
    , FL_WHITELST_2_MIN_TXN_ACCT
    , FL_WHITELST_3_BANK_INIT_TXN_ACCT

    -- , FL_WHITELST_4_CNSTY_ACCT
    -- FINAL ACCT LEVEL CASA WHITELIST IND
    , CASE 
         WHEN PROD_HLDNG_TYPE = 'CASA'
         AND 
         (
             FL_WHITELST_1_NO_TXN_ACCT = 1 
             OR FL_WHITELST_2_MIN_TXN_ACCT = 1 
             OR FL_WHITELST_3_BANK_INIT_TXN_ACCT = 1 
             -- OR FL_WHITELST_4_CNSTY_ACCT = 1 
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
      , lvl1.CUST_ID
      , lvl1.RVIEW_PRD
      , lvl1.ACCT_NUM
      , prod_level4_desc
      , prod_level5_desc
      , PROD_HLDNG_TYPE
      , txn_strt_dt
      , txn_end_dt
      , prior_12m_strt_dt
      , prior_12m_end_dt
      , CURR_BAL_AMT
      , TOT_YRLY_CR_AMT
      , MAX_MO_CR_AMT
      , MAX_MO_DR_AMT
      , acct_txn_cnt
      , ANNUAL_SALES_TURNOVER
      , V_LEGAL_STRUCTURE
      , V_ORG_SIZE
      , PAIDUP_CAPITAL
      , INCORP_DT
      , ACCT_OPND_DT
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
      , FL_5_FRGN_CR_THRESHOLD
      , FL_6_DLY_CLEAN_CR_THRESHOLD
      , FL_6_YRLY_CLEAN_CR_THRESHOLD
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
      , FL_7_SINGLE_CP_IND
      , FL_8_NEW_INCORP_IND
      , FL_8_NEW_ACCT_IND
      , FL_8_NEW_ACCT_30D_END_DT
      , FL_8_30D_CLEAN_CR_AMT
      , FL_9_HIT_CASH_DEP_AMT_LIST 
      , FL_9_HIT_MONTHS_LIST 
      , FL_9_MTH_CASH_DEP_THRESHOLD 
      , FL_10_N_DAYS_HIT 
      , FL_10_T10_HIT_DAYS_LIST
      , FL_10_T10_HIT_CLEAN_CR_LIST 
      , FL_10_T10_HIT_CLEAN_DR_LIST 
      , FL_10_T10_HIT_DR_CR_RATIO_LIST
      , FL_10_CASH_WDRW_CNT
      , FL_OOS_LN_BAL_CR_LMT_RATIO_PERC
      , FL_OOS_LN_CR_LMT
      ,  CASE 
          WHEN ANNUAL_SALES_TURNOVER > 0 
          AND FL_1_CLEAN_CR_AMT > 0 
          AND (FL_1_CLEAN_CR_AMT / FL_1_CLEAN_CR_AMT) > 2 
          AND v_legal_structure IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
          AND PROD_HLDNG_TYPE = 'CASA'
            THEN 1 
          WHEN PROD_HLDNG_TYPE = 'CASA'
          AND 
          (
              FL_1_CLEAN_CR_AMT = 0 
              OR ANNUAL_SALES_TURNOVER = 0
              OR (FL_1_CLEAN_CR_AMT / FL_1_CLEAN_CR_AMT) <= 2 
              OR v_legal_structure NOT IN ('PVLT', 'PBLT', 'PVUL', 'SOLE', 'PTNR', 'LLPR')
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
           AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR')
           AND PROD_HLDNG_TYPE = 'CASA'
             THEN 1 
           WHEN PROD_HLDNG_TYPE = 'CASA'
           AND 
           (
               v_legal_structure NOT in ('PVLT', 'SOLE', 'PTNR')
               OR COALESCE(FL_3_dly_g10_gmbl_cr_ind_sum, 0) = 0 
           )
               THEN 0 
           ELSE NULL
         END AS FL_BUSN_RULE_ACCT_3_YES

       , CASE
            WHEN FL_5_FGN_CR_AMT > FL_5_FRGN_CR_THRESHOLD
            AND v_legal_structure in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
    
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND v_legal_structure in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
            AND FL_5_FGN_CR_AMT <= FL_5_FRGN_CR_THRESHOLD
                THEN 0 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND v_legal_structure NOT in ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF')
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_5_PROFIT_YES

       , CASE 
            WHEN FL_5_FGN_CR_AMT > FL_5_FRGN_CR_THRESHOLD
            AND v_legal_structure in ('TRUS', 'CLUB', 'COOP')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            -- AND v_legal_structure in ('TRUS', 'CLUB', 'COOP')
            -- AND FL_5_FGN_CR_AMT <= FL_5_FRGN_CR_THRESHOLD
                THEN 0 

            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_5_NONPROFIT_YES

       , CASE 
            WHEN (FL_6_YRLY_PASSTHROUGH_IND = 1 OR FL_6_N_DAYS_HIT >=1) 
            AND COALESCE(FL_6_ANL_ADB, 0) <=100 
            AND v_legal_structure in ('PROF', 'SOLE', 'PTNR')
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND 
            (
                v_legal_structure NOT in ('PROF', 'SOLE', 'PTNR')
                OR COALESCE(FL_6_ANL_ADB, 0) >100 
                OR (COALESCE(FL_6_YRLY_PASSTHROUGH_IND, 0) = 0 AND COALESCE(FL_6_N_DAYS_HIT, 0) =0 ) 
            )
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_6_YES

       , CASE 
            WHEN v_legal_structure = 'PVLT'
            AND COALESCE(PAIDUP_CAPITAL, 0) <=100
            AND DATEDIFF(txn_end_dt, INCORP_DT)<= 365
            AND FL_7_SINGLE_CP_IND = 1 
            AND ( FL_7_YRLY_CLEAN_CR_AMT >= 100000 OR FL_7_YRLY_DR_AMT >= 100000 ) 
            AND PROD_HLDNG_TYPE = 'CASA'
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND 
            (
                v_legal_structure != 'PVLT'
                OR COALESCE(PAIDUP_CAPITAL, 0) > 100
                OR DATEDIFF(txn_end_dt, INCORP_DT)> 365
                OR COALESCE(FL_7_SINGLE_CP_IND, 0) != 1 
                OR (FL_7_YRLY_CLEAN_CR_AMT < 100000 AND FL_7_YRLY_DR_AMT < 100000) 
            )
                THEN 0      
            ELSe NULL 
         END AS FL_BUSN_RULE_ACCT_7_YES 

       , CASE 
            WHEN v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
            AND v_org_size in ('MC', 'MI')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND FL_8_NEW_INCORP_IND = 1 
            AND FL_8_NEW_ACCT_IND = 1 
            AND FL_8_30D_CLEAN_CR_AMT > 25000 
                THEN 1 
            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND 
            (
                v_legal_structure NOT in ('PVLT', 'SOLE', 'PTNR', 'PROF', 'TRUS', 'CLUB', 'COOP', 'LLPR')
                OR  v_org_size NOT in ('MC', 'MI')
                OR COALESCE(FL_8_NEW_INCORP_IND, 0) = 0
                OR COALESCE(FL_8_NEW_ACCT_IND, 0)  = 0 
                OR FL_8_30D_CLEAN_CR_AMT <= 25000 
            )
                THEN 0 
            ELSE NULL 
         END AS FL_BUSN_RULE_ACCT_8_YES 

       , CASE
            WHEN v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND v_org_size in ('MC', 'MI')
            AND TRIM(UPPER(v_industry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)' 
            AND 
            (
               TRIM(UPPER(v_industry_desc)) NOT LIKE '%FOOD%'
               OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
               OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
            ) 
            AND 
            (
               TRIM(UPPER(v_industry_desc)) NOT LIKE '%BEVERAGE%'
               OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
               OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
               OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'
               OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'
            )
            AND FL_9_HIT_MONTHS_LIST IS NOT NULL
                THEN 1 

            WHEN PROD_HLDNG_TYPE = 'CASA'
            AND NOT 
            (
                    v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR')
                AND v_org_size IN ('MC', 'MI')
                AND TRIM(UPPER(v_industry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
                AND (
                        TRIM(UPPER(v_industry_desc)) NOT LIKE '%FOOD%'
                     OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
                    )
                AND (
                        TRIM(UPPER(v_industry_desc)) NOT LIKE '%BEVERAGE%'
                     OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
                     OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
                     OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'
                     OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'
                    )
                AND FL_9_HIT_MONTHS_LIST IS NOT NULL
            )
                THEN 0 
            ELSE NULL       
         END AS FL_BUSN_RULE_ACCT_9_YES
       , CASE 
            WHEN v_org_size in ('MC', 'MI')
            AND PROD_HLDNG_TYPE = 'CASA'
            AND  v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
            AND TRIM(UPPER(v_industry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)' 
            AND 
            (
                TRIM(UPPER(v_industry_desc)) NOT LIKE '%FOOD%'
                OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
                OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
            ) 
            AND 
            (
                TRIM(UPPER(v_industry_desc)) NOT LIKE '%BEVERAGE%'
                OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
                OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
                OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'
            OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'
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
       -- FL_WHITELST_4_CNSTY_ACCT

    FROM 
    (
        SELECT 
            acct.cal_dt 
            , acct.gcif 
            , acct.ucif 
            , acct.WRKF_ID
            , acct.CUST_ID
            , acct.RVIEW_PRD
            , acct.ACCT_NUM
            , acct.prod_level4_desc
            , acct.prod_level5_desc
            , acct.PROD_HLDNG_TYPE
            , acct.txn_strt_dt
            , acct.txn_end_dt
            , acct.prior_12m_strt_dt
            , acct.prior_12m_end_dt
            , ROUND(acct.bal_oust_amt, 2) as CURR_BAL_AMT
            , ROUND(tot_yrly_cr_amt, 2) AS tot_yrly_cr_amt
            , yrly_non_bank_init_amt
            , ROUND(MAX_MO_CR_AMT , 2) AS MAX_MO_CR_AMT
            , ROUND(MAX_MO_DR_AMT, 2) AS MAX_MO_DR_AMT
            , COALESCE(tot_yrly_cr_cnt, 0) + COALESCE(tot_yrly_dr_cnt, 0) AS acct_txn_cnt
            , ROUND(CAST(ANNUAL_SALES_TURNOVER AS DOUBLE), 2) AS ANNUAL_SALES_TURNOVER
            , V_LEGAL_STRUCTURE
            , V_INDUSTRY_DESC
            , V_ORG_SIZE
            , ROUND(CAST(PAIDUP_CAPITAL AS DOUBLE) , 2) AS PAIDUP_CAPITAL
            , cust.INCORP_DT
            , acct.ACCT_OPND_DT
            , yrly_bank_init_amt
            , fl_1_yrlyclean_cr_amt AS FL_1_CLEAN_CR_AMT
            , CASE 
               WHEN fl_1_yrlyclean_cr_amt > 0 
               AND ANNUAL_SALES_TURNOVER > 0 
                THEN fl_1_yrlyclean_cr_amt / ANNUAL_SALES_TURNOVER
              ELSE 0 
             END AS FL_1_CLEAN_CR_AST_RATIO
            , cntpty_list AS FL_2_SUSPC_CNTPTY_LIST
            , cntpty_dr_cnt_list AS FL_2_SUSPC_CNTPTY_DR_CNT_LIST
            , cntpty_cr_cnt_list AS FL_2_SUSPC_CNTPTY_CR_CNT_LIST
            , cntpty_dr_amt_list AS FL_2_SUSPC_CNTPTY_DR_AMT_LIST
            , cntpty_cr_amt_list AS FL_2_SUSPC_CNTPTY_CR_AMT_LIST
            , cntpty_v_final_al_list AS FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
            , cntpty_mule_mlex_info_source_list AS FL_2_SUSPC_CNTPTY_TAG_LIST
            , cntpty_mule_mlex_resolution_list AS FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
            , dly_g10_gmbl_cr_ind_sum AS FL_3_dly_g10_gmbl_cr_ind_sum
            , FL_3_SML_GMBL_CR_CNT 
            , FL_3_GMBL_KW_LIST 
            , fl_5_yrly_frgn_cr_amt AS FL_5_FGN_CR_AMT
            , CASE 
                WHEN v_legal_structure IN ('SOLE', 'PVLT', 'PTNR', 'LLPR', 'PROF') 
                  THEN 0.5*ANNUAL_SALES_TURNOVER
                WHEN v_legal_structure IN ('TRUS', 'CLUB', 'COOP')
                  THEN 25000
                ELSE 0 
              END AS FL_5_FRGN_CR_THRESHOLD
            , br6_dly_clean_cr_threshold AS FL_6_DLY_CLEAN_CR_THRESHOLD
            , fl_6_yrly_cr_threshold AS FL_6_YRLY_CLEAN_CR_THRESHOLD
            , fl_6_yrly_cr_amt AS FL_6_YRLY_CLEAN_CR_AMT
            , fl_6_yrly_dr_amt AS FL_6_YRLY_CLEAN_DR_AMT
            , fl_6_yrly_cr_dr_ratio AS FL_6_YRLY_DR_CR_RATIO
            , CASE 
                WHEN fl_6_yrly_cr_threshold > 0 
                AND fl_6_yrly_cr_amt > fl_6_yrly_cr_threshold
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
            , DATEDIFF('${fcc_txn_end_date}', INCORP_DT) AS FL_7_DAYS_INCORPORATED
            , cust.SINGLE_CP_IND AS FL_7_SINGLE_CP_IND
            , br9_list.FL_9_HIT_CASH_DEP_AMT_LIST 
            , br9_list.FL_9_HIT_MONTHS_LIST 
            , br9_list.mo_cash_dep_threshold as FL_9_MTH_CASH_DEP_THRESHOLD 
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
                WHEN cards.gcif is not null AND prod_level5_desc =  'Credit Cards' 
                    THEN 1
                WHEN cards.gcif is null AND prod_level5_desc =  'Credit Cards' 
                    THEN 0 
            END AS FL_OOS_SUSPC_CR_CH_CRD_YES
           ,  CASE 
                WHEN cards.gcif is not null AND prod_level5_desc =  'Credit Cards' 
                    THEN 0
                 WHEN cards.gcif is null AND prod_level5_desc =  'Credit Cards' 
                     THEN 1 
            END AS FL_OOS_SUSPC_CR_CH_CRD_NO
        FROM 
        (
            SELECT *
            FROM dataiku_db.AAR_ENTITIES_CUST_ACCT_REL_DLY_SNAP_SAMPLE 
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
                , fl_1_yrlyclean_cr_amt
                , fl_5_yrly_frgn_cr_amt
                , fl_7_yrly_cr_amt
                , fl_10_yrly_cash_wdrw_cnt
                , fl_6_yrly_cr_threshold 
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
                , txn_strt_dt
                , COALESCE(experian_ast, redw_ast, 0) as ANNUAL_SALES_TURNOVER 
                , v_legal_structure
                , V_ORG_SIZE
                , V_INDUSTRY_DESC
                , COALESCE(experian_paidup_capital, redw_paidup_capital, 0) AS PAIDUP_CAPITAL
                , COALESCE(EXPERIAN_INCORP_DT, REDW_INCORP_DT) AS INCORP_DT
                , COALESCE(experian_single_cp_ind, redw_single_cp_ind) AS SINGLE_CP_IND
            FROM dataiku_db.AAR_ENTITIES_cust_prfl_sample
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
                , cntpty_v_final_al_list
                , cntpty_mule_mlex_info_source_list
                , cntpty_mule_mlex_resolution_list
            FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CNTPTY_CR_RNK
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
                , br6_dly_clean_cr_threshold
                , SUM(CASE WHEN br6_dly_passthrough_ind = 1 THEN 1 ELSE 0 END) AS FL_6_N_DAYS_HIT 
                , SUM(CASE WHEN br10_passthrough_ind = 1 THEN 1 ELSE 0 END) AS FL_10_N_DAYS_HIT 
            FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            GROUP BY 
                acct_num
                ,br6_dly_clean_cr_threshold 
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
                , COLLECT_LIST(br6_dly_clean_cr_amt) AS FL_6_T10_HIT_CLEAN_CR_LIST 
                , COLLECT_LIST(br6_dly_clean_dr_amt) AS FL_6_T10_HIT_CLEAN_DR_LIST 
                , COLLECT_LIST(br6_dly_clean_dr_cr_ratio) AS FL_6_T10_HIT_DR_CR_RATIO_LIST
            FROM 
            (
                SELECT 
                    acct_num
                    , txn_dt
                    , br6_dly_passthrough_ind
                    , br6_dly_clean_cr_amt
                    , br6_dly_clean_dr_amt
                    , br6_dly_clean_dr_cr_ratio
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
                , mo_cash_dep_threshold
                , COLLECT_LIST(mo_cash_dep_amt) AS FL_9_HIT_CASH_DEP_AMT_LIST 
                , COLLECT_LIST(rview_mo) AS FL_9_HIT_MONTHS_LIST 
            FROM dataiku_db.AAR_ENTITIES_ENT_MO_REV_ACCT_MTRC 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND mo_cash_dep_amt > mo_cash_dep_threshold
            GROUP BY 
                acct_num
                , mo_cash_dep_threshold
        ) br9_list
        ON acct.acct_num = br9_list.acct_num 

        LEFT JOIN 
        (
            SELECT 
                acct_num
                , COLLECT_LIST(txn_dt) AS FL_10_T10_HIT_DAYS_LIST
                , COLLECT_LIST(br10_dly_clean_cr_amt) AS FL_10_T10_HIT_CLEAN_CR_LIST  
                , COLLECT_LIST(br10_dly_clean_dr_amt) AS FL_10_T10_HIT_CLEAN_DR_LIST  
                , COLLECT_LIST(br10_dly_clean_dr_cr_ratio) AS FL_10_T10_HIT_DR_CR_RATIO_LIST
            FROM 
            (
                SELECT 
                    acct_num
                    , txn_dt
                    , br10_passthrough_ind
                    , br10_dly_clean_cr_amt
                    , br10_dly_clean_dr_amt
                    , br10_dly_clean_dr_cr_ratio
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
                , (curr_bal_amt / cr_lmt_amt) as BAL_CR_LMT_RATIO_PCT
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
                FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_CARD_ASES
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
                FROM dataiku_db.AAR_ENTITIES_ENT_MO_SUSPC_CARD_ASES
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
        AND acct.prod_level5_desc =  'Credit Cards'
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
                , INCORP_DT
                , acct_opnd_dt
                , CASE 
                  WHEN cust.INCORP_DT>= cust.txn_strt_dt
                    THEN 1 
                  ELSE 0 
                END AS FL_8_NEW_INCORP_IND
                , CASE 
                  WHEN acct.acct_opnd_dt >=cust.txn_strt_dt
                    THEN 1 
                  ELSE 0 
                END AS FL_8_NEW_ACCT_IND
                , CASE 
                  WHEN cust.INCORP_DT>= cust.txn_strt_dt 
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
                FROM dataiku_db.AAR_ENTITIES_CUST_ACCT_REL_DLY_SNAP_SAMPLE 
                WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            ) acct 
            LEFT JOIN 
            (
                SELECT 
                    ucif 
                    , txn_strt_dt
                    , COALESCE(experian_ast, redw_ast, 0) as ANNUAL_SALES_TURNOVER 
                    , v_legal_structure
                    , V_ORG_SIZE
                    , COALESCE(experian_paidup_capital, redw_paidup_capital, 0) AS PAIDUP_CAPITAL
                    , COALESCE(EXPERIAN_INCORP_DT, REDW_INCORP_DT) AS INCORP_DT
                    , COALESCE(experian_single_cp_ind, redw_single_cp_ind) AS SINGLE_CP_IND
                FROM dataiku_db.AAR_ENTITIES_cust_prfl_sample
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
````

### 39. `compute_ENT_ACCT_RISK_PRFL.json`

- **File name:** `compute_ENT_ACCT_RISK_PRFL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_ACCT_RISK_PRFL.json`
- **File type:** `.json`
- **Size:** 7,946 bytes
- **SHA-256:** `516841ed6f6000ab7615c810a2809d4dc985d8eb8ac629d76c5e18eb15f4984c`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_YR_REV_ACCT_MTRC",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_YR_REV_CNTPTY_CR_RNK",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_DLY_ACCT_TXN_SUM",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_REV_ACCT_MTRC",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_SUSPC_LN_HP_ASES",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_DV_TXN_DTL",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_SUSPC_CARD_ASES",
          "deps": [
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_ACCT_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_ACCT_RISK_PRFL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796103339705
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 40. `compute_ENT_CUST_RISK_PRFL.hive`

- **File name:** `compute_ENT_CUST_RISK_PRFL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.hive`
- **File type:** `.hive`
- **Size:** 10,004 bytes
- **SHA-256:** `e55bea4e60abe8dff2851ec537c026004bb9d45282f5673a71ed9876e07964de`

````sql
SELECT 
  *
  , COALESCE(FL_1_ABNML_DEP, 0) 
      + COALESCE(FL_2_SUSPC_CNTPTY, 0) 
      + COALESCE(FL_2_SUSPC_CNTPTY_CUSTLVL, 0) 
      + COALESCE(FL_3_ILGL_GMBL, 0)
      + COALESCE(FL_4_OUTDATED_INFO, 0)
      + COALESCE(FL_5_ABNML_FRGN_DEP, 0)
      + COALESCE(FL_6_PASSTHROUGH_LOWADB, 0)
      + COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW, 0)
      + COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL, 0)
      + COALESCE(FL_8_NEW_INCORP_ABNML_DEP, 0)
      + COALESCE(FL_9_ABNML_CASH_DEP, 0)
      + COALESCE(FL_10_PASSTHROUGH_CASH_WDRW, 0)
  AS n_casa_rf
  , COALESCE(FL_OOS_FD, 0)
      + COALESCE(FL_OOS_SUSPC_LN_HP, 0)
      + COALESCE(FL_OOS_SUSPC_CR_CH_CRD, 0)
  AS n_non_casa_rf
  , CASE 
      WHEN n_casa_accts = n_casa_whitelist_accts
      AND FL_2_SUSPC_CNTPTY_CUSTLVL = 0
      AND FL_3_ILGL_GMBL_CUSTLVL = 0
      AND FL_4_OUTDATED_INFO = 0 
      AND FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL = 0
        THEN 1 
      ELSE 0 
    END AS FINAL_CASA_WHITELIST_IND 
FROM  
(
SELECT 
    cust_base.cal_dt
    , cust_base.GCIF
    , cust_base.UCIF
    , cust_base.WRKF_ID
    , cust_base.CUST_ID
    , cust_base.RVIEW_PRD
    , cust_base.txn_strt_dt
    , cust_base.txn_end_dt
    , cust_base.INCORP_DT
    , ROUND(cust_base.ANNUAL_SALES_TURNOVER, 2) AS ANNUAL_SALES_TURNOVER
    , CASE
        WHEN SIZE(PROD_HLDNG_TYPE) = 0
             OR CONCAT_WS(' and ', SORT_ARRAY(PROD_HLDNG_TYPE)) = ''
        THEN 'No product holding'
        ELSE CONCAT_WS(' and ', SORT_ARRAY(PROD_HLDNG_TYPE))
     END AS PROD_HLDNG
    , cust_base.NM
    , cust_base.v_legal_structure
    , cust_base.v_industry_desc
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
    , FL_2_SUSPC_CNTPTY_TAG_LIST
    , FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
    , FL_3_ILLEGAL_GMBL AS FL_3_ILGL_GMBL
    , CASE WHEN br3_custlvl.ucif is not null THEN 1 ELSE 0 END AS FL_3_ILGL_GMBL_CUSTLVL
    , br3_custlvl.FL_3_SML_GMBL_CR_CNT
    , br3_custlvl.FL_3_GMBL_KW_LIST
    , COALESCE(cust_base.FL_4_OUTDATED_INFO, 0) AS FL_4_OUTDATED_INFO
    , cust_base.status AS FL_4_STATUS
    , cust_base.expiry_dt AS FL_4_EXPIRY_DT
    , COALESCE(FL_5_ABNML_FRGN_DEP, 0) AS FL_5_ABNML_FRGN_DEP
    , COALESCE(FL_6_PASSTHROUGH_LOWADB, 0) AS FL_6_PASSTHROUGH_LOWADB
    , COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW, 0) AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW
    , COALESCE(FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL, 0 ) AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL
    , ROUND(FL_7_YRLY_CLEAN_CR_AMT, 2) AS FL_7_YRLY_CLEAN_CR_AMT
    , ROUND(FL_7_YRLY_DR_AMT , 2) AS FL_7_YRLY_DR_AMT

    , COALESCE(FL_8_NEW_INCORP_ABNML_DEP, 0) AS FL_8_NEW_INCORP_ABNML_DEP
    , COALESCE(FL_9_ABNML_CASH_DEP, 0) AS FL_9_ABNML_CASH_DEP
    , COALESCE(FL_10_PASSTHROUGH_CASH_WDRW, 0) AS FL_10_PASSTHROUGH_CASH_WDRW
    
    , COALESCE(FL_WHITELST_1_NO_TXN, 0) AS FL_WHITELST_1_NO_TXN
    , COALESCE(FL_WHITELST_2_MIN_TXN, 0) AS FL_WHITELST_2_MIN_TXN
    , COALESCE(FL_WHITELST_3_BANK_INIT_TXN_ONLY, 0) AS FL_WHITELST_3_BANK_INIT_TXN_ONLY
    , COALESCE(FL_WHITELST_4_CNSTY, 0) AS FL_WHITELST_4_CNSTY
    
    , COALESCE(FL_OOS_FD, 0) AS FL_OOS_FD
    , COALESCE(FL_OOS_SUSPC_LN_HP, 0) AS FL_OOS_SUSPC_LN_HP
    , COALESCE(FL_OOS_SUSPC_CR_CH_CRD, 0) AS FL_OOS_SUSPC_CR_CH_CRD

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
      , v_legal_structure
      , v_industry_desc
      , COALESCE(`experian_incorp_dt`, `redw_incorp_dt`) as INCORP_DT
      , COALESCE(`experian_ast`, `experian_ast`) AS ANNUAL_SALES_TURNOVER
      , status
      , expiry_dt 
      , CASE 
          WHEN v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'PROF')
          AND 
          (
            UPPER(TRIM(status)) in ('DISSOLVED',  'WINDING UP', 'STRICKING OFF', 'EXPIRED', 'TERMINATED')
            OR COALESCE(datediff(update_dt, expiry_dt), 0) > 365
          ) 
            THEN 1 
          ELSE 0 
        END AS FL_4_OUTDATED_INFO
    FROM dataiku_db.AAR_ENTITIES_cust_prfl_sample 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) cust_base
  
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
      , CASE WHEN SUM( COALESCE(fl_oos_suspc_cr_ch_crd_yes , 0) ) >= 1 THEN 1 ELSE 0 END AS FL_OOS_SUSPC_CR_CH_CRD
      
      , CASE WHEN SUM( COALESCE(fl_whitelst_1_no_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_1_NO_TXN

      , CASE WHEN SUM( COALESCE(fl_whitelst_1_no_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS fl_whitelst_1_no_txn_acct
      , CASE WHEN SUM( COALESCE(fl_whitelst_2_min_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_2_MIN_TXN
      , CASE WHEN SUM( COALESCE(fl_whitelst_3_bank_init_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_3_BANK_INIT_TXN_ONLY
      , CASE WHEN SUM( COALESCE(fl_whitelst_3_bank_init_txn_acct, 0) ) >=1 THEN 1 ELSE 0 END AS FL_WHITELST_4_CNSTY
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
  ON cust_base.gcif = acct_risk.gcif 
  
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
      , cntpty_v_final_al_list aS FL_2_SUSPC_CNTPTY_FINAL_AL_LIST
      , cntpty_mule_mlex_info_source_list AS FL_2_SUSPC_CNTPTY_TAG_LIST
      , cntpty_mule_mlex_resolution_list AS FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST
    FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) sus_cntpty_custlvl
  ON cust_base.gcif = sus_cntpty_custlvl.gcif 
  LEFT JOIN 
  (
    SELECT 
      ucif
      , gcif
      , SUM(dly_small_gmbl_cr_cnt_custlvl) AS FL_3_SML_GMBL_CR_CNT
      , COLLECT_SET(sens_gmbl_kywd_list) AS FL_3_GMBL_KW_LIST

    FROM dataiku_db.AAR_ENTITIES_ENT_DLY_CUST_TXN_SUM
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND dly_g10_gmbl_cr_ind_custlvl = 1 
    GROUP BY 
      ucif
      , gcif
  ) br3_custlvl
  ON cust_base.gcif = br3_custlvl.gcif
  
  LEFT JOIN
  (
    SELECT 
      ucif
      , gcif 
      , fl_7_yrly_cr_amt_custlvl AS FL_7_YRLY_CLEAN_CR_AMT
      , tot_yrly_dr_amt AS FL_7_YRLY_DR_AMT 
      , CASE WHEN ( FL_7_YRLY_CR_AMT_CUSTLVL >= 100000 OR TOT_YRLY_DR_AMT >= 100000 ) THEN 1 ELSE 0 END AS FL_7_SINGLE_CP_ABNML_INFLW_OUTFLW_CUSTLVL
    FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CUST_MTRC 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND v_legal_structure = 'PVLT'
    AND COALESCE(PAIDUP_CAPITAL, 0) <=100
    AND txn_end_dt_incorp_dt_diff<=365
    
  
  ) br7_custlevel
  ON cust_base.gcif = br7_custlevel.gcif
    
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
  ON cust_base.gcif = yrly_txn.gcif

) a 
; 
````

### 41. `compute_ENT_CUST_RISK_PRFL.json`

- **File name:** `compute_ENT_CUST_RISK_PRFL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_CUST_RISK_PRFL.json`
- **File type:** `.json`
- **Size:** 5,590 bytes
- **SHA-256:** `98f29fac3b00ad6892644101b064713baaa2217e209558e89f2ba97728df4d37`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_ACCT_RISK_PRFL",
          "deps": [
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
          "deps": [
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_DLY_CUST_TXN_SUM",
          "deps": [
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_YR_REV_CUST_MTRC",
          "deps": [
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_SUSPC_CARD_ASES",
          "deps": [
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_CUST_RISK_PRFL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_CUST_RISK_PRFL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796222185401
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 42. `compute_ENT_DLY_ACCT_TXN_SUM.hive`

- **File name:** `compute_ENT_DLY_ACCT_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 5,859 bytes
- **SHA-256:** `87321f8beb5ad9cf4ce89ea2cf55bba2a70cf0a7b67c90244b27166804b291e8`

````sql
SELECT 
  * 
  , CASE
      WHEN BR6_DLY_CLEAN_CR_AMT > 0 
      AND BR6_DLY_CLEAN_CR_THRESHOLD > 0
      AND BR6_DLY_CLEAN_CR_AMT > BR6_DLY_CLEAN_CR_THRESHOLD
      AND BR6_DLY_CLEAN_DR_CR_RATIO > 0.95
        THEN 1  
      ELSE 0 
    END AS BR6_DLY_PASSTHROUGH_IND 
  , CASE 
      WHEN BR10_DLY_CLEAN_CR_THRESHOLD > 0 
      AND BR10_DLY_CLEAN_CR_AMT > 0 
      AND BR10_DLY_CLEAN_DR_CR_RATIO > 0.9 
      AND BR10_DLY_CLEAN_CR_AMT > BR10_DLY_CLEAN_CR_THRESHOLD
        THEN 1  
      ELSE 0 
    END AS BR10_PASSTHROUGH_IND
FROM 
(
  SELECT 
    cust_acct.cal_dt
    , cust_acct.rview_prd
    , DV_TXN.RVIEW_MO
    , DV_TXN.txn_dt 
    , DV_TXN.CHNL
    , cust_acct.GCIF
    , cust_acct.UCIF 
    , cust_acct.CUST_ID
    , cust_acct.WRKF_ID
    , cust_acct.ACCT_ID
    , cust_acct.ACCT_NUM
    
    , cust.industry_type 
    , cust.v_legal_structure 
    , cust.v_org_size 
    
    , DV_TXN.DLY_CR_AMT
    , DLY_CR_CNT
    , DLY_DR_AMT
    , DLY_DR_CNT
    , DV_TXN.DLY_SMALL_GMBL_CR_CNT
    , CASE WHEN DLY_SMALL_GMBL_CR_CNT > 10 then 1 ELSE 0 END AS DLY_G10_GMBL_CR_IND
    , sens_gmbl_kywd_LIST
    , CASE 
        WHEN INDUSTRY_TYPE = 'Services & Other Sectors N.E.C'
          AND v_legal_structure in ('PROF', 'SOLE', 'PTNR')
          THEN 8000   
        WHEN INDUSTRY_TYPE = 'Manufacturing.' 
          AND v_legal_structure in ('PROF', 'SOLE', 'PTNR')
          THEN 41000
        ELSE null -- not applicable 
      END AS BR6_DLY_CLEAN_CR_THRESHOLD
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
        WHEN v_org_size = 'MC' 
        AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
          THEN 25000 
        WHEN v_org_size = 'MI' 
        AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
          THEN 50000 
        ELSE NULL --NOT APPLICABLE 
      END AS BR10_DLY_CLEAN_CR_THRESHOLD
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
      FROM dataiku_db.AAR_ENTITIES_CUST_ACCT_REL_DLY_SNAP_SAMPLE
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
  ) cust_acct
  LEFT JOIN 
  (
    SELECT 
      ucif
      , industry_type
      , v_legal_structure
      , v_org_size
    FROM dataiku_db.AAR_ENTITIES_CUST_PRFL_SAMPLE
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  ) cust
  ON cust_acct.ucif = cust.ucif
  
  LEFT JOIN 
  (
    SELECT 
      chnl
      , acct_num
      , txn_dt
      , rview_mo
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
            AND INTERNAL_TRANSFERS_DESC_IND = 0 
            AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
              THEN amt
            ELSE 0 
          END 
        ) AS BR6_DLY_CLEAN_CR_AMT
      , SUM 
        (
          CASE WHEN dr_cr_ind = 'D' 
          AND INTERNAL_TRANSFERS_DESC_IND = 0 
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
    GROUP BY 
      txn_dt 
      , chnl
      , acct_num
      , rview_mo
  ) DV_TXN
  ON cust_acct.acct_num = DV_TXN.acct_num
) a
; 
````

### 43. `compute_ENT_DLY_ACCT_TXN_SUM.json`

- **File name:** `compute_ENT_DLY_ACCT_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_ACCT_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 3,241 bytes
- **SHA-256:** `4eb4d94c2737cf99aedfa0da9ecf4386f4b3f06bd72580a3a30603d51e7e4547`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
          "deps": [
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_DV_TXN_DTL",
          "deps": [
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_ACCT_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DLY_ACCT_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794991106085
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 44. `compute_ENT_DLY_CUST_TXN_SUM.hive`

- **File name:** `compute_ENT_DLY_CUST_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 1,860 bytes
- **SHA-256:** `f79e8ac6885d4bfafd978dc96b8aa293c6e2962548d8fed6865eb9dfde7f8290`

````sql
SELECT 
    cust_acct.cal_dt
    , cust_acct.rview_prd
    , DV_TXN.RVIEW_MO
    , DV_TXN.txn_dt 
    , DV_TXN.CHNL
    , cust_acct.GCIF
    , cust_acct.UCIF 
    , cust_acct.CUST_ID
    , cust_acct.WRKF_ID
    , DLY_CR_AMT
    , DLY_CR_CNT
    , DLY_DR_AMT
    , DLY_DR_CNT
    , DV_TXN.DLY_SMALL_GMBL_CR_CNT_CUSTLVL
    , DV_TXN.sens_gmbl_kywd_LIST
    , CASE WHEN DLY_SMALL_GMBL_CR_CNT_CUSTLVL > 10 then 1 ELSE 0 END AS DLY_G10_GMBL_CR_IND_CUSTLVL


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
      , txn_strt_dt
      , txn_end_dt
  FROM dataiku_db.aar_entities_cust_prfl_sample
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) cust_acct

LEFT JOIN 
(
SELECT 
  chnl
  , txn_dt
  , rview_mo
  , ucif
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
    ) AS DLY_SMALL_GMBL_CR_CNT_CUSTLVL
   , COLLECT_SET(sens_gmbl_kywd) AS sens_gmbl_kywd_LIST
FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND REVERSAL_IND = 0 
  AND MONETARY_TXN_IND = 1 
GROUP BY 
  txn_dt 
  , chnl
  , ucif
  , rview_mo
) DV_TXN
ON cust_acct.ucif = DV_TXN.ucif

; 
````

### 45. `compute_ENT_DLY_CUST_TXN_SUM.json`

- **File name:** `compute_ENT_DLY_CUST_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DLY_CUST_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 2,440 bytes
- **SHA-256:** `b356094c095230daaea765835a9ce0ad99ef74cdd1cda1fc4e509710984ade18`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL",
          "deps": [
            {
              "out": "ENT_DLY_CUST_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_CUST_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_CUST_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "ENT_DLY_CUST_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_CUST_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DLY_CUST_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DLY_CUST_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795412114357
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 46. `compute_ENT_DV_TXN_DTL.hive`

- **File name:** `compute_ENT_DV_TXN_DTL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.hive`
- **File type:** `.hive`
- **Size:** 2,135 bytes
- **SHA-256:** `ebc44eadf9f13b7726a2e1c6a3b4c77df4c075c869d41656f804fbe3e1249a7b`

````sql
SELECT 
    cal_dt
    , rview_prd
    , rview_mo
    , txn_id
    , txn_dt
    , txn_dttm
    , chnl
    , gcif
    , ucif
    , cust_id
    , wrkf_id
    , acct_id
    , acct_num
    , acct_age_days
    , acct_sub_type
    , cntpty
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
    , trans_type_code
    , monetary_txn_ind
    , internal_transfers_desc_ind
    , passthrough_txn_cat_incl_ind
    , new_acct_cr_txn_cat_incl_ind
    , util_dr_ind
    , br10_dr_txn_cat_incl_ind
    , cash_wdrw_ind
    , cash_dep_ind
    , br1_cr_txn_cat_incl_ind
    , investment_desc_ind
    , remt_join_key
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl_ca`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL 
SELECT 
    cal_dt
    , rview_prd
    , rview_mo
    , txn_id
    , CAST(txn_dt as date) as txn_dt 
    , txn_dttm
    , chnl
    , gcif
    , ucif
    , cust_id
    , wrkf_id
    , acct_id
    , acct_num
    , acct_age_days
    , acct_sub_type
    , cntpty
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
    , NULL  as trans_type_code
    , monetary_txn_ind
    , internal_transfers_desc_ind
    , passthrough_txn_cat_incl_ind
    , new_acct_cr_txn_cat_incl_ind
    , util_dr_ind
    , br10_dr_txn_cat_incl_ind
    , cash_wdrw_ind
    , cash_dep_ind
    , br1_cr_txn_cat_incl_ind
    , investment_desc_ind
    , remt_join_key
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl_sa`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
; 
````

### 47. `compute_ENT_DV_TXN_DTL.json`

- **File name:** `compute_ENT_DV_TXN_DTL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL.json`
- **File type:** `.json`
- **Size:** 2,402 bytes
- **SHA-256:** `4ce2b5a57e07413cbca6c1fffe6fa4fc26b98c7d2f538e781c6df63830a6c36a`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL_CA",
          "deps": [
            {
              "out": "ENT_DV_TXN_DTL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_DV_TXN_DTL_SA",
          "deps": [
            {
              "out": "ENT_DV_TXN_DTL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794964728307
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 48. `compute_ENT_DV_TXN_DTL_CA.hive`

- **File name:** `compute_ENT_DV_TXN_DTL_CA.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.hive`
- **File type:** `.hive`
- **Size:** 10,790 bytes
- **SHA-256:** `41bc911bfb2e7aa0ee07250f0e2397f2e08f7268849c8073449749d86edcf526`

````sql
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
                OR (year = '${fcc_txn_end_year}' AND month <= '${fcc_txn_end_month}')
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
    FROM dataiku_db.${projectKey}_Sensitive_Keywords_hive kw
    -- FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw`
    INNER JOIN 
    (
      SELECT 
          MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0')))
      FROM dataiku_db.${projectKey}_Sensitive_Keywords_hive 
    ) latest_partition 
    ON concat_Ws('-', kw.year, kw.month, kw.day) = concat_Ws('-', year, month, day)
    
    WHERE  v_party_class = 'O'
    GROUP BY v_party_class, concat_Ws('-', year, month, day)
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
````

### 49. `compute_ENT_DV_TXN_DTL_CA.json`

- **File name:** `compute_ENT_DV_TXN_DTL_CA.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_CA.json`
- **File type:** `.json`
- **Size:** 2,783 bytes
- **SHA-256:** `b5681956190c021e941450a21c2b084731a01de9b7fbf405c36f7c3cfe6ec616`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "si100001_cbs_medtl",
          "deps": []
        },
        {
          "ref": "tran_ref_core",
          "deps": []
        },
        {
          "ref": "si943001_ref_fcc_bank_origin_txn_code",
          "deps": []
        },
        {
          "ref": "Sensitive_Keywords_hive",
          "deps": [
            {
              "out": "ENT_DV_TXN_DTL_CA",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_CA",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_CA",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_DV_TXN_DTL_CA",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_CA",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_CA",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "si943004_ref_fcc_sensitive_kw",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL_CA",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794840977555
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 50. `compute_ENT_DV_TXN_DTL_SA.hive`

- **File name:** `compute_ENT_DV_TXN_DTL_SA.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.hive`
- **File type:** `.hive`
- **Size:** 9,830 bytes
- **SHA-256:** `65bcec0bb8bf9a488172f8a492acfb5de5d2ad8b1f5bd7868562407ea7d05c82`

````sql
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
    -- AND year = 2026 AND month = 1 AND day = 1 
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
                (year = '${fcc_txn_start_year}' AND month >= '${fcc_txn_start_month}')
                OR (year = '${fcc_txn_end_year}' AND month <= '${fcc_txn_end_month}')
                -- OR (year > '${fcc_txn_start_year}' AND year < '${fcc_txn_end_year}')
            )
        )
    )
) svg
    ON cust_acct.acct_num = svg.acct_num
CROSS JOIN 
(
    SELECT CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Illegal Gambling' THEN sensitive_keywords ELSE NULL END )) as sens_illegal_gmbl_man_ind
        , CONCAT_WS('|', COLLECT_LIST(CASE WHEN category = 'Legal Gambling Counterparty' THEN sensitive_keywords ELSE NULL END)) as sens_legal_gmbl_man_cntpty_ind
    FROM dataiku_db.${projectKey}_Sensitive_Keywords_hive  kw
    -- FROM `my_eprd_tb_si`.`si943004_ref_fcc_sensitive_kw`
    INNER JOIN 
    (
      SELECT MAX(concat_Ws('-', year, month, day))
      FROM dataiku_db.${projectKey}_Sensitive_Keywords_hive 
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
````

### 51. `compute_ENT_DV_TXN_DTL_SA.json`

- **File name:** `compute_ENT_DV_TXN_DTL_SA.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_DV_TXN_DTL_SA.json`
- **File type:** `.json`
- **Size:** 2,616 bytes
- **SHA-256:** `f6bd709da4ca29a655066968dc2f7dc76f527f1fdfac3f13408340a11a5d61a8`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "si106006_svg_safjrn",
          "deps": []
        },
        {
          "ref": "si943001_ref_fcc_bank_origin_txn_code",
          "deps": []
        },
        {
          "ref": "Sensitive_Keywords_hive",
          "deps": [
            {
              "out": "ENT_DV_TXN_DTL_SA",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_SA",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_SA",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_DV_TXN_DTL_SA",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_SA",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_DV_TXN_DTL_SA",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL_SA",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794663914885
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 52. `compute_ENT_GENERATED_RULE.hive`

- **File name:** `compute_ENT_GENERATED_RULE.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_GENERATED_RULE.hive`
- **File type:** `.hive`
- **Size:** 10,814 bytes
- **SHA-256:** `df198fc262cb865371c6a5ba2c1e010a911aa35df5f7dd4e09b9ca35014e0d80`

````sql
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
    SELECT *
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
          SELECT *
          FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a 
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
        ) a 
        LATERAL VIEW STACK
        (
            30
            , 'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes as string)
            , 'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no as string)
            , 'ANNUAL_SALES_TURNOVER', CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(ANNUAL_SALES_TURNOVER AS INT), 0) ELSE NULL END AS STRING)
            , 'FL_1_CLEAN_CR_AMT', CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(FL_1_CLEAN_CR_AMT AS INT), 0) ELSE NULL END AS STRING)


            , 'fl_busn_rule_acct_2_yes', CAST(fl_busn_rule_acct_2_yes as string)
            , 'fl_busn_rule_acct_2_no', CAST(fl_busn_rule_acct_2_no as string)

            , 'fl_busn_rule_acct_3_yes', CAST(fl_busn_rule_acct_3_yes as string)
            , 'fl_busn_rule_acct_3_no', CAST(fl_busn_rule_acct_3_no as string)

            , 'fl_busn_rule_acct_5_profit_yes', CAST(fl_busn_rule_acct_5_profit_yes as string)
            , 'fl_busn_rule_acct_5_nonprofit_yes', CAST(fl_busn_rule_acct_5_nonprofit_yes as string)
            , 'fl_busn_rule_acct_5_no', CAST(fl_busn_rule_acct_5_no as string)

            , 'fl_busn_rule_acct_6_yes', CAST(fl_busn_rule_acct_6_yes as string)
            , 'fl_busn_rule_acct_6_no', CAST(fl_busn_rule_acct_6_no as string)

            , 'fl_busn_rule_acct_7_yes', CAST(fl_busn_rule_acct_7_yes as string)
            , 'fl_busn_rule_acct_7_no', CAST(fl_busn_rule_acct_7_no as string)
            , 'PAIDUP_CAPITAL',  CAST(CASE WHEN PROD_HLDNG_TYPE = 'CASA' THEN COALESCE(CAST(PAIDUP_CAPITAL AS INT), 0) ELSE NULL END AS STRING)

            , 'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes as string)
            , 'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no as string)
            , 'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes as string)
            , 'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no as string)
            , 'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes as string)

            , 'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no as string)
            , 'fl_oos_suspc_fd_yes', CAST(fl_oos_suspc_fd_yes as string)
            , 'FL_OOS_SUSPC_LN_HP_YES', CAST(FL_OOS_SUSPC_LN_HP_YES as string)
            , 'FL_OOS_SUSPC_LN_HP_NO', CAST(FL_OOS_SUSPC_LN_HP_NO as string)
            , 'FL_OOS_SUSPC_CR_CH_CRD_YES', cAST(FL_OOS_SUSPC_CR_CH_CRD_YES as string)
            , 'FL_OOS_SUSPC_CR_CH_CRD_NO', cAST(FL_OOS_SUSPC_CR_CH_CRD_NO as string)

            , 'fl_whitelst_1_no_txn_acct', CAST(fl_whitelst_1_no_txn_acct as string)
            , 'fl_whitelst_2_min_txn_acct', CAST(fl_whitelst_2_min_txn_acct as string)
            , 'fl_whitelst_3_bank_init_txn_acct', CAST(fl_whitelst_2_min_txn_acct as string)
            -- CONSISTENCY COL : FL_WHITELST_4_CNSTY_ACCT

            -- , 'fl_final_whitelist_acct', CAST(fl_final_whitelist_acct as string)
        ) s AS trigger_col_name, trigger_col_value
  
  ) acct_risk_trigger_col
  ON acct_risk.gcif = acct_risk_trigger_col.gcif 
  AND acct_risk.acct_num = acct_risk_trigger_col.acct_num
  INNER JOIN 
  (
      SELECT *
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
      SELECT *
      FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_RISK_PRFL a 
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) a 
    LATERAL VIEW STACK
    (
      39
      , 'FL_1_CLEAN_CR_AMT' , CAST(FL_1_CLEAN_CR_AMT AS STRING)
      , 'FL_1_CLEAN_CR_AST_RATIO' , cAST(FL_1_CLEAN_CR_AST_RATIO AS STRING)
      , 'ANNUAL_SALES_TURNOVER' , CAST(COALESCE(ANNUAL_SALES_TURNOVER, 0) AS STRING)
      
      , 'FL_2_SUSPC_CNTPTY_LIST' , CAST(FL_2_SUSPC_CNTPTY_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_DR_CNT_LIST' , cAST(FL_2_SUSPC_CNTPTY_DR_CNT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_DR_AMT_LIST' , CAST(FL_2_SUSPC_CNTPTY_DR_AMT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_CR_CNT_LIST' , CAST(FL_2_SUSPC_CNTPTY_CR_CNT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_CR_AMT_LIST' , cAST(FL_2_SUSPC_CNTPTY_CR_AMT_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_FINAL_AL_LIST' , CAST(FL_2_SUSPC_CNTPTY_FINAL_AL_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_TAG_LIST' , cAST(FL_2_SUSPC_CNTPTY_TAG_LIST AS STRING)
      , 'FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST' , CAST(FL_2_SUSPC_CNTPTY_TAG_RESOLUTION_LIST AS STRING)
      
      , 'FL_3_SML_GMBL_CR_CNT' , CAST(FL_3_SML_GMBL_CR_CNT AS STRING)
      , 'FL_3_GMBL_KW_LIST' , cAST(FL_3_GMBL_KW_LIST AS STRING)
      
      , 'FL_5_FGN_CR_AMT' , CAST(FL_5_FGN_CR_AMT AS STRING)
      , 'V_LEGAL_STRUCTURE' , CAST(V_LEGAL_STRUCTURE AS STRING)
      
      , 'FL_6_N_DAYS_HIT' , cAST(FL_6_N_DAYS_HIT AS STRING)
      , 'FL_6_T10_HIT_DAYS_LIST' , CAST(FL_6_T10_HIT_DAYS_LIST AS STRING)
      , 'FL_6_T10_HIT_CLEAN_CR_LIST' , cAST(FL_6_T10_HIT_CLEAN_CR_LIST  AS STRING)
      , 'FL_6_T10_HIT_CLEAN_DR_LIST' , CAST(FL_6_T10_HIT_CLEAN_DR_LIST AS STRING)
      , 'FL_6_T10_HIT_DR_CR_RATIO_LIST' , cAST(FL_6_T10_HIT_DR_CR_RATIO_LIST AS STRING)
      , 'FL_6_ANL_ADB' , CAST(FL_6_ANL_ADB AS STRING)
      
      , 'PAIDUP_CAPITAL' , cAST(PAIDUP_CAPITAL  AS STRING)
      , 'FL_7_YRLY_CLEAN_CR_AMT' , CAST(FL_7_YRLY_CLEAN_CR_AMT AS STRING)
      , 'FL_7_YRLY_DR_AMT' , CAST(FL_7_YRLY_DR_AMT  AS STRING)
      
      , 'ACCT_OPND_DT' , cAST(ACCT_OPND_DT  AS STRING)
      , 'FL_8_30D_CLEAN_CR_AMT' , CAST(FL_8_30D_CLEAN_CR_AMT AS STRING)
      
      , 'FL_9_HIT_CASH_DEP_AMT_LIST' , CAST(FL_9_HIT_CASH_DEP_AMT_LIST  AS STRING)
      , 'FL_9_HIT_MONTHS_LIST' , CAST(FL_9_HIT_MONTHS_LIST  AS STRING)
      , 'FL_9_MTH_CASH_DEP_THRESHOLD' , CAST(FL_9_MTH_CASH_DEP_THRESHOLD  AS STRING)
      , 'V_ORG_SIZE' , CAST(V_ORG_SIZE  AS STRING)
      
      , 'FL_10_N_DAYS_HIT' , CAST(FL_10_N_DAYS_HIT  AS STRING)
      , 'FL_10_T10_HIT_DAYS_LIST' , CAST(FL_10_T10_HIT_DAYS_LIST AS STRING)
      , 'FL_10_T10_HIT_CLEAN_CR_LIST' , cAST(FL_10_T10_HIT_CLEAN_CR_LIST   AS STRING)
      , 'FL_10_T10_HIT_CLEAN_DR_LIST' , CAST(FL_10_T10_HIT_CLEAN_DR_LIST  AS STRING)
      , 'FL_10_T10_HIT_DR_CR_RATIO_LIST' , cAST(FL_10_T10_HIT_DR_CR_RATIO_LIST AS STRING)
      , 'FL_10_CASH_WDRW_CNT' , CAST(FL_10_CASH_WDRW_CNT AS STRING)
      
      , 'CURR_BAL_AMT' , CAST(CURR_BAL_AMT  AS STRING)
      , 'FL_OOS_LN_BAL_CR_LMT_RATIO_PERC' , CAST(FL_OOS_LN_BAL_CR_LMT_RATIO_PERC AS STRING)
      , 'FL_OOS_LN_CR_LMT' , cAST(FL_OOS_LN_CR_LMT   AS STRING)
    
      
    )s AS param_name, param_value
  
  ) acct_risk_param_col 
  ON acct_risk_param_col.gcif = acct_risk.gcif 
  AND acct_risk_param_col.acct_num = acct_risk.acct_num
  AND TRIM(wrtup_ref.param_nm) = TRIM(acct_risk_param_col.param_name)
  
  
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
````

### 53. `compute_ENT_GENERATED_RULE.json`

- **File name:** `compute_ENT_GENERATED_RULE.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_GENERATED_RULE.json`
- **File type:** `.json`
- **Size:** 1,725 bytes
- **SHA-256:** `5428270dfa58669463dafd28418e3da9cc7cdc9c1553a17115a3ef77d0648d22`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_ACCT_RISK_PRFL",
          "deps": [
            {
              "out": "ENT_GENERATED_RULE",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_GENERATED_RULE",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_GENERATED_RULE",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "WRTUP_REF_COPY",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_GENERATED_RULE",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796640231626
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 54. `compute_ENT_MO_ACCT_ACTV_SUM.hive`

- **File name:** `compute_ENT_MO_ACCT_ACTV_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.hive`
- **File type:** `.hive`
- **Size:** 1,407 bytes
- **SHA-256:** `f473e9bb77fec4fc1e0240a5aad7da41ac82a203e552de2f4e88abf6312fe37e`

````sql
SELECT 
  acct_ref.CAL_DT
  , acct_ref.WRKF_ID
  , acct_ref.GCIF
  , acct_ref.UCIF
  , acct_ref.ACCT_NUM
  , acct_ref.RVIEW_MO
  , CNTPTY
  , TXN_DESC
  , TXN_CAT
  , COALESCE(DEP_AMT, 0) AS DEP_AMT
  , COALESCE(DEP_CNT, 0) AS DEP_CNT
  , COALESCE(WDRW_AMT, 0) AS WDRW_AMT
  , COALESCE(WDRW_CNT, 0) AS WDRW_CNT
  , COALESCE(TOT_AMT, 0) AS TOT_AMT
  , COALESCE(TOT_CNT, 0) AS TOT_CNT
FROM 
(
  SELECT *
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
    , TXN_DESC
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
    , TXN_DESC
    , TXN_CAT
) txn 
ON acct_ref.ACCT_NUM = txn.acct_num 
AND acct_ref.RVIEW_MO = txn.RVIEW_MO
;
````

### 55. `compute_ENT_MO_ACCT_ACTV_SUM.json`

- **File name:** `compute_ENT_MO_ACCT_ACTV_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_ACCT_ACTV_SUM.json`
- **File type:** `.json`
- **Size:** 2,440 bytes
- **SHA-256:** `56b8001c94981e5b28fac73cc1ddaec9b19e16845d19364816aa5b040968ce49`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL",
          "deps": [
            {
              "out": "ENT_MO_ACCT_ACTV_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_ACCT_ACTV_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_ACCT_ACTV_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_ACCT_REV_REF",
          "deps": [
            {
              "out": "ENT_MO_ACCT_ACTV_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_ACCT_ACTV_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_ACCT_ACTV_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_ACCT_ACTV_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795399486222
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 56. `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`

- **File name:** `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 4,232 bytes
- **SHA-256:** `c616c822a53468aa3796cf1b9567355ec609250ae83ab18e52649c224119988e`

````sql
SELECT
    acct.cal_Dt
    , acct.wrkf_id
    , acct.gcif
    , acct.ucif
    , acct.acct_num
    , acct.rview_prd
    , acct.txn_strt_dt
    , acct.txn_end_dt
    , acct.prior_12m_strt_dt  
    , acct.prior_12m_end_dt   
    , acct.acct_opnd_dt
    , acct.acct_age_days
    , 'CURRENT' AS CHNL
    , txn.rview_mo
    , CASE
        WHEN txn.txn_date BETWEEN acct.prior_12m_strt_dt AND acct.prior_12m_end_dt THEN 'p12m'
        WHEN txn.txn_date BETWEEN acct.txn_strt_dt AND acct.txn_end_dt 
            THEN 'c12m'
        ELSE NULL
      END AS period_label
    , SUM(CASE WHEN txn.transaction_type = 'D' THEN txn.amount ELSE 0 END) AS mo_dr_amt
    , SUM(CASE WHEN txn.transaction_type = 'C' THEN txn.amount ELSE 0 END) AS mo_cr_amt
FROM
(
    SELECT
          a1.acct_number
        , a1.transaction_type
        , a1.serial_number
        , a1.amount
        , a1.txn_date
        , a1.rview_mo
        , CASE
             WHEN a2.acct_num IS NULL THEN 1
             ELSE 0
          END AS domestic_txn_ind
    FROM
    (
        SELECT
            acct_number
            , CASE 
                WHEN trans_type_code IN ('1', '2') 
                    THEN 'D'
                WHEN trans_type_code IN ('3', '4') 
                    THEN 'C'
                ELSE NULL
            END AS transaction_type
            , serial_number
            , amount
            , process_date AS txn_date
            , from_unixtime(unix_timestamp(process_date, 'dd/MM/yyyy'), 'yyyy-MM') AS rview_mo
        FROM `my_eprd_tb_si`.`si100001_cbs_medtl`
        -- SM : Remove reversal txn 
        WHERE trans_type_code in ('1', '3')
        AND reversal_code = 0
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
                    (year = '${p12m_fcc_txn_start_year}' AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
                )
            )
        )
          AND acct_number IN
          (
              SELECT DISTINCT acct_num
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
    ON a1.serial_number = a2.transaction_ref
) txn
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
) acct
ON txn.acct_number = acct.acct_num
WHERE txn.domestic_txn_ind = 1      
GROUP BY
     acct.cal_Dt
    , acct.wrkf_id
    , acct.gcif
    , acct.ucif
    , acct.acct_num
    , acct.rview_prd
    , acct.txn_strt_dt
    , acct.txn_end_dt
    , acct.prior_12m_strt_dt  
    , acct.prior_12m_end_dt   
    , acct.acct_opnd_dt
    , acct.acct_age_days
    , txn.rview_mo
    , CASE
        WHEN txn.txn_date BETWEEN acct.prior_12m_strt_dt AND acct.prior_12m_end_dt THEN 'p12m'
        WHEN txn.txn_date BETWEEN acct.txn_strt_dt AND acct.txn_end_dt THEN 'c12m'
        ELSE NULL
      END

;
````

### 57. `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json`

- **File name:** `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 2,571 bytes
- **SHA-256:** `db90e1b89e28f53d7aaf6860b48d19bcd56c042762d75dae1cd0b83809fbcc74`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "si100001_cbs_medtl",
          "deps": []
        },
        {
          "ref": "ENT_REMT_TXN_DTL",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CA_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1795483200593
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 58. `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`

- **File name:** `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 996 bytes
- **SHA-256:** `8a5db1a3491bb6684cb23057a9a6daab2532dc7e49b6931cd52b292c4ae73810`

````sql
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
````

### 59. `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json`

- **File name:** `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 2,518 bytes
- **SHA-256:** `b61e5d891e52bb2717831982f9cb660f6a2045ea5db2dbbb5829cedbcedec120`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_DOMESTIC_SA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1796134322763
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 60. `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`

- **File name:** `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`
- **File type:** `.hive`
- **Size:** 3,186 bytes
- **SHA-256:** `c4f74594a838c4ab053cb6d35c198413528251a32871939a9ad887b59f72c03f`

````sql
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
````

### 61. `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`

- **File name:** `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`
- **File type:** `.json`
- **Size:** 1,762 bytes
- **SHA-256:** `d626fa770211984e90a3f53490de0de895f52dab2211984f03f271ff58a67f25`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1796174993587
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 62. `compute_ENT_MO_DOMESTIC_CNSTY.hive`

- **File name:** `compute_ENT_MO_DOMESTIC_CNSTY.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.hive`
- **File type:** `.hive`
- **Size:** 4,193 bytes
- **SHA-256:** `8ed51dea27c9157da99530e7efd1df78ee88c3878d0d8b79e9f74c53647a6bca`

````sql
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
  , CASE
      WHEN domestic_txn.mo_cr_amt > mo_threshold.domestic_mo_cr_amt_threshold
        THEN 0
      ELSE 1 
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
; 
````

### 63. `compute_ENT_MO_DOMESTIC_CNSTY.json`

- **File name:** `compute_ENT_MO_DOMESTIC_CNSTY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_CNSTY.json`
- **File type:** `.json`
- **Size:** 2,456 bytes
- **SHA-256:** `19f6c791c20c23464eb386c61c288c1fcc3c9dccdc26aad9efc212e733675449`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_TXN_SUM",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CNSTY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CNSTY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CNSTY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_ACCT_REV_REF",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_CNSTY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CNSTY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_CNSTY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CNSTY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796717086899
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 64. `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`

- **File name:** `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 4,427 bytes
- **SHA-256:** `3e0e22f74f4ef4e2cff5df4143c67de2e91b687e2cf657bcc034564e4d68a256`

````sql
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
````

### 65. `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json`

- **File name:** `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 2,572 bytes
- **SHA-256:** `289b4683cc8a73a9de006a1d7cfb6499a5360b2ea0cd7f5b7618bb90c9c641bd`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_REMT_TXN_DTL",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_SA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_SA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_SA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "si106006_svg_safjrn",
          "deps": []
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_SA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_SA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_SA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_SA_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1795058390231
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 66. `compute_ENT_MO_DOMESTIC_TXN_SUM.hive`

- **File name:** `compute_ENT_MO_DOMESTIC_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 915 bytes
- **SHA-256:** `2fd17f68152b205e15fd3de9af0ef1a30ef999a15c5beafc03855e7d71fbb884`

````sql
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
````

### 67. `compute_ENT_MO_DOMESTIC_TXN_SUM.json`

- **File name:** `compute_ENT_MO_DOMESTIC_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_DOMESTIC_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 2,483 bytes
- **SHA-256:** `4fa570fede5c99eb6f982e4cb5f221606ddf17ba63aae08c606e5ba52e40cd02`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_MO_DOMESTIC_SA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_MO_DOMESTIC_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_DOMESTIC_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796610460162
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 68. `compute_ENT_MO_REV_ACCT_MTRC.hive`

- **File name:** `compute_ENT_MO_REV_ACCT_MTRC.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.hive`
- **File type:** `.hive`
- **Size:** 4,443 bytes
- **SHA-256:** `4926ccd4e51f9c774c393738e0c99f8fef7afa849968b62bf7c156f1ed2a2b2b`

````sql
SELECT
  acct.cal_dt 
  , acct.gcif 
  , acct.ucif 
  , acct.WRKF_ID 
  , acct.CUST_ID 
  , acct.RVIEW_PRD  
  , acct.ACCT_NUM
  , acct.prod_hldng_type
  , acct.rview_mo
  , cust.industry_type 
  , cust.v_legal_structure 
  , cust.v_org_size 
  , COALESCE(txn.BANK_INIT_AMT , 0) AS MO_BANK_INIT_AMT
  , COALESCE(txn.NON_BANK_INIT_AMT , 0) AS MO_NON_BANK_INIT_AMT 
  , COALESCE(txn.TOT_MO_CR_AMT, 0) AS TOT_MO_CR_AMT
  , COALESCE(txn.TOT_MO_DR_AMT , 0) AS TOT_MO_DR_AMT 
  , COALESCE(txn.TOT_AMT, 0) AS TOT_AMT
  , COALESCE(txn.TOT_MO_CR_CNT, 0) AS TOT_MO_CR_CNT
  , COALESCE(txn.TOT_MO_DR_CNT, 0) AS TOT_MO_DR_CNT
  , COALESCE(txn.TOT_TXN_CNT, 0) AS TOT_TXN_CNT
  , COALESCE(txn.MO_EXCESSIVE_DEP_CLEAN_CR_AMT, 0) AS MO_EXCESSIVE_DEP_CLEAN_CR_AMT
  , COALESCE(txn.MO_FRGN_CR_AMT, 0) AS MO_FRGN_CR_AMT
  , COALESCE(txn.MO_PASSTHROUGH_CR_AMT, 0) AS MO_PASSTHROUGH_CR_AMT
  , COALESCE(txn.MO_PASSTHROUGH_DR_AMT, 0) AS MO_PASSTHROUGH_DR_AMT
  , COALESCE(txn.MO_SINGLE_CP_CR_AMT , 0) AS MO_SINGLE_CP_CR_AMT
  , CASE 
      WHEN INDUSTRY_TYPE = 'Services & Other Sectors N.E.C' 
      AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR') 
      AND v_org_size in ('MC', 'MI') 
        THEN 240000 
      WHEN INDUSTRY_TYPE ='Manufacturing.' 
      AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR') 
      AND v_org_size in ('MC', 'MI') 
        THEN 1230000 
      ELSE NULL -- NOT APPLICABLE
    END AS MO_CASH_DEP_THRESHOLD
   , COALESCE(MO_CASH_DEP_AMT, 0) AS MO_CASH_DEP_AMT
   , COALESCE(MO_CASH_WDRW_CNT, 0) AS MO_CASH_WDRW_CNT
FROM 
(
  SELECT *
  FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF 
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND prod_hldng_type = 'CASA'
) acct 
LEFT JOIN  
(

  SELECT 
    ucif
    , industry_type 
    , v_legal_structure 
    , v_org_size 
  FROM dataiku_db.AAR_ENTITIES_cust_prfl_sample 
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
          AND BR1_CR_TXN_CAT_INCL_IND = 1 
          AND INVESTMENT_DESC_IND = 0 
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
          AND INTERNAL_TRANSFERS_DESC_IND = 0 
            THEN AMT 
          ELSE 0 
        END
      ) AS MO_PASSTHROUGH_CR_AMT 
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'D' 
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
          AND INTERNAL_TRANSFERS_DESC_IND = 0 
            THEN AMT 
          ELSE 0 
        END
      ) AS MO_PASSTHROUGH_DR_AMT 
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'C' 
          AND INVESTMENT_DESC_IND= 0 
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
  GROUP BY
    ucif 
    , acct_num
    , rview_mo
  -- ORDER BY acct_num, rview_mo
) txn 
ON acct.acct_num = txn.acct_num
AND acct.rview_mo = txn.rview_mo
; 
````

### 69. `compute_ENT_MO_REV_ACCT_MTRC.json`

- **File name:** `compute_ENT_MO_REV_ACCT_MTRC.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_REV_ACCT_MTRC.json`
- **File type:** `.json`
- **Size:** 3,228 bytes
- **SHA-256:** `b6551a21c68cb6f986248b3ab3ab90074858ffe781d02e0dfeb0ce42c606ec24`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_ACCT_REV_REF",
          "deps": [
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "ENT_DV_TXN_DTL",
          "deps": [
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_REV_ACCT_MTRC",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_REV_ACCT_MTRC",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795058323788
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 70. `compute_ENT_MO_SUSPC_CARD_ASES.hive`

- **File name:** `compute_ENT_MO_SUSPC_CARD_ASES.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.hive`
- **File type:** `.hive`
- **Size:** 4,673 bytes
- **SHA-256:** `a4163123195aa29f29fc4ada24469a7d69eaf1243276aaab395ba91902c9f611`

````sql
SELECT
 cust_acct.cal_dt
  , cust_acct.gcif
  , cust_acct.ucif
  , cust_acct.wrkf_id
  , cust_acct.cust_id 
  , cust_acct.RVIEW_PRD
  , cust_acct.acct_num
  , acct_sub_type
  , cards.txn_month as rview_mo
  , cards.amt
  , cards.cr_lmt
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
      RVIEW_PRD,
      wrkf_id,
      gcif,
      ucif,
      cust_id,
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
````

### 71. `compute_ENT_MO_SUSPC_CARD_ASES.json`

- **File name:** `compute_ENT_MO_SUSPC_CARD_ASES.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_CARD_ASES.json`
- **File type:** `.json`
- **Size:** 1,829 bytes
- **SHA-256:** `b13337df1e930288ea748aa77d3fdcb3cc32c63f8be3e8d65960b8efc886a256`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_MO_SUSPC_CARD_ASES",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_SUSPC_CARD_ASES",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_SUSPC_CARD_ASES",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "si640012_d_cpdstmt",
          "deps": []
        },
        {
          "ref": "si640006_d_cpdcrd",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_SUSPC_CARD_ASES",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794886365240
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 72. `compute_ENT_MO_SUSPC_LN_HP_ASES.hive`

- **File name:** `compute_ENT_MO_SUSPC_LN_HP_ASES.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.hive`
- **File type:** `.hive`
- **Size:** 1,958 bytes
- **SHA-256:** `7c61273d247c822f54b0fc0bb534fe0bdbc45c9e5d41cc647fc9ad2482b4586c`

````sql
SELECT 
    *
    , CASE 
        WHEN acct_age_days between 0 and 730 AND COALESCE(BAL_CR_LMT_RATIO_PCT,0) <50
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
        , cust_id 
        , rview_prd 
        , acct_num 
        , acct_sub_type 
        , acct_age_days
        , CR_LMT_AMT
        , CURR_BAL_AMT
        , cr_lmt_amt - curr_bal_amt as VAR_AMT
        , CASE 
            WHEN COALESCE(cr_lmt_amt, 0) > 0  
            AND COALESCE(cr_lmt_amt, 0) > 0 
              THEN (curr_bal_amt / cr_lmt_amt)* 100
            ELSE NULL 
          END AS BAL_CR_LMT_RATIO_PCT
    FROM 
    (
        SELECT 
            cal_dt
            , gcif
            , ucif 
            , wrkf_id 
            , cust_id
            , RVIEW_PRD 
            , acct_num
            , ACCT_SUB_TYPE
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
        -- FROM `my_eprd_td_hdp_transit`.`mo_acct_bal`
        FROM `dataiku_db`.`aar_entities_mo_acct_bal_hive`
        
    ) b 
    ON a.acct_id = b.acct_id
    LEFT JOIN 
    (
        SELECT 
            acct_id
            , cal_dt as credit_lmt_cal_dt
            , CR_LMT_UTILISED_GLOBL_AMT as CR_LMT_AMT
        -- SM: UAT WORKAROUND 
        -- FROM `my_eprd_td_hdp_transit`.`mo_acct_lmt`
        FROM `dataiku_db`.`aar_entities_mo_acct_lmt_hive`
    ) c 
    ON a.acct_id = c.acct_id 
) sub_table
 ;
````

### 73. `compute_ENT_MO_SUSPC_LN_HP_ASES.json`

- **File name:** `compute_ENT_MO_SUSPC_LN_HP_ASES.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_MO_SUSPC_LN_HP_ASES.json`
- **File type:** `.json`
- **Size:** 1,994 bytes
- **SHA-256:** `cf5ab2eaf31f3a745e76d0ccf99c3530d6d07ede2b3ad0d17d36e09f6b5ceffe`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "mo_acct_bal_transit",
          "deps": []
        },
        {
          "ref": "mo_acct_lmt_transit",
          "deps": []
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_MO_SUSPC_LN_HP_ASES",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_SUSPC_LN_HP_ASES",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_MO_SUSPC_LN_HP_ASES",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "mo_acct_bal_hive",
          "deps": []
        },
        {
          "ref": "mo_acct_lmt_hive",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_SUSPC_LN_HP_ASES",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794925688278
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 74. `compute_ENT_REMT_CTRY_CNSTY.hive`

- **File name:** `compute_ENT_REMT_CTRY_CNSTY.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.hive`
- **File type:** `.hive`
- **Size:** 5,797 bytes
- **SHA-256:** `113dfdf6492329ea1e69ec190a821d6a70553ad025f058640c8b1f28b89099bc`

````sql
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
    , a.rview_prd
    , a.TXN_STRT_DT
    , a.TXN_END_DT
    , a.PRIOR_12M_STRT_DT
    , a.PRIOR_12M_END_DT
    , a.ACCT_OPND_DT
    , a.acct_age_days
    , a.prior_12m_cr_ctry
    , a.current_12m_cr_ctry
    , a.prior_12m_dr_ctry
    , a.current_12m_dr_ctry
    , COALESCE(cr.credit_country_consistent_ind, 1) AS cr_ctry_cnsty_ind
    , COALESCE(dr.debit_country_consistent_ind, 1) AS dr_ctry_cnsty_ind
    , CASE
        WHEN COALESCE(cr.credit_country_consistent_ind, 1) = 1
         AND COALESCE(dr.debit_country_consistent_ind, 1) = 1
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
        , rview_prd
        , TXN_STRT_DT
        , TXN_END_DT
        , PRIOR_12M_STRT_DT
        , PRIOR_12M_END_DT
        , ACCT_OPND_DT
        , acct_age_days
        , MAX(CASE WHEN period_label = 'prior_12m' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12m_cr_ctry
        , MAX(CASE WHEN period_label = 'current_12m' AND dr_cr_ind = 'C' THEN country_array END) AS current_12m_cr_ctry
        , MAX(CASE WHEN period_label = 'prior_12m' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12m_dr_ctry
        , MAX(CASE WHEN period_label = 'current_12m' AND dr_cr_ind = 'D' THEN country_array END) AS current_12m_dr_ctry
    FROM
    (
        SELECT
            CAL_DT
            , wrkf_id
            , GCIF
            , UCIF
            , ACCT_NUM
            , rview_prd
            , TXN_STRT_DT
            , TXN_END_DT
            , PRIOR_12M_STRT_DT
            , PRIOR_12M_END_DT
            , ACCT_OPND_DT
            , acct_age_days
            , dr_cr_ind
            , period_label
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
            , rview_prd
            , TXN_STRT_DT
            , TXN_END_DT
            , PRIOR_12M_STRT_DT
            , PRIOR_12M_END_DT
            , ACCT_OPND_DT
            , acct_age_days
            , dr_cr_ind
            , period_label
    ) x
    GROUP BY 
        CAL_DT
        , wrkf_id
        , GCIF
        , UCIF
        , ACCT_NUM
        , rview_prd
        , TXN_STRT_DT
        , TXN_END_DT
        , PRIOR_12M_STRT_DT
        , PRIOR_12M_END_DT
        , ACCT_OPND_DT
        , acct_age_days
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
            , MAX(CASE WHEN period_label = 'p12m' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12m_cr_ctry
            , MAX(CASE WHEN period_label = 'c12m' AND dr_cr_ind = 'C' THEN country_array END) AS current_12m_cr_ctry
        FROM
        (
            SELECT
                acct_num
                , dr_cr_ind
                , period_label
                , COLLECT_SET(ctry_cd) AS country_array
            FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}' 
            AND day = '${pipeline_run_day}'
            GROUP BY acct_num, dr_cr_ind, period_label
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
            , MAX(CASE WHEN period_label = 'p12m' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12m_dr_ctry
            , MAX(CASE WHEN period_label = 'c12m' AND dr_cr_ind = 'D' THEN country_array END) AS current_12m_dr_ctry
        FROM
        (
            SELECT
                acct_num
                , dr_cr_ind
                , period_label
                , COLLECT_SET(ctry_cd) AS country_array
            FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
            WHERE year = '${pipeline_run_year}' 
            AND month = '${pipeline_run_month}' 
            AND day = '${pipeline_run_day}'
            GROUP BY acct_num, dr_cr_ind, period_label
        ) x
        GROUP BY acct_num
    ) c

    LATERAL VIEW EXPLODE(COALESCE(current_12m_dr_ctry, ARRAY())) e AS current_country

    GROUP BY acct_num, prior_12m_dr_ctry, current_12m_dr_ctry
) dr
    ON a.acct_num = dr.acct_num
;
````

### 75. `compute_ENT_REMT_CTRY_CNSTY.json`

- **File name:** `compute_ENT_REMT_CTRY_CNSTY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_CNSTY.json`
- **File type:** `.json`
- **Size:** 1,650 bytes
- **SHA-256:** `7633c00dfec1f21db66c2bc9e4bc7693e09e0a4d542cb1660dc658491df916e3`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_REMT_TXN_DTL",
          "deps": [
            {
              "out": "ENT_REMT_CTRY_CNSTY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_CTRY_CNSTY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_CTRY_CNSTY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_REMT_CTRY_CNSTY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160993"
    },
    "lastModifiedOn": 1796021391222
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 76. `compute_ENT_REMT_CTRY_DIST_CNSTY.hive`

- **File name:** `compute_ENT_REMT_CTRY_DIST_CNSTY.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.hive`
- **File type:** `.hive`
- **Size:** 6,237 bytes
- **SHA-256:** `6583c5a38af48389563ccd4e02b9bbfa1cc2e30a1104a0ef37d4b4a89c2aecb9`

````sql
SELECT
    cal_dt
    , wrkf_id
    , gcif 
    , ucif 
    , acct_num
    , rview_prd
    , TXN_STRT_DT
    , TXN_END_DT
    , PRIOR_12M_STRT_DT
    , PRIOR_12M_END_DT
    , ACCT_OPND_DT
    , acct_age_days
    , dr_cr_ind
    , ctry_cd
    , PRIOR_12M_CTRY_AMT
    , PRIOR_12M_TTL_TXN_AMT
    , PRIOR_12M_CTRY_DIST
    , CURRENT_12M_CTRY_AMT
    , CURRENT_12M_TTL_TXN_AMT
    , CURRENT_12M_CTRY_DIST
    , `review_dates_list`
    , `estr_tagging_list`
    , `estr_raised_ind`
    , unidentified_ctry_cd_ind

    , CASE 
        WHEN ABS(ctry_dist_diff_perc) < 25 
        AND review_dates_list is not null 
        AND estr_raised_ind = 0
        AND unidentified_ctry_cd_ind = 0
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
        , cntry.rview_prd
        , cntry.TXN_STRT_DT
        , cntry.TXN_END_DT
        , cntry.PRIOR_12M_STRT_DT
        , cntry.PRIOR_12M_END_DT
        , cntry.ACCT_OPND_DT
        , cntry.acct_age_days
        , cntry.dr_cr_ind
        , cntry.ctry_cd
        , cntry.PRIOR_12M_CTRY_AMT
        , cntry.PRIOR_12M_TTL_TXN_AMT
        , cntry.PRIOR_12M_CTRY_DIST
        , cntry.CURRENT_12M_CTRY_AMT
        , cntry.CURRENT_12M_TTL_TXN_AMT
        , cntry.CURRENT_12M_CTRY_DIST

        , ROUND(((current_12m_ctry_dist - prior_12m_ctry_dist) / (prior_12m_ctry_dist + 1)) * 100, 2) AS ctry_dist_diff_perc
        , `review_dates_list`
        , `estr_tagging_list`
        , `estr_raised_ind`
        , unidentified_ctry_cd_ind
    FROM
    (
        -- Separate prior and current country distributions
        SELECT
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            , rview_prd
            , TXN_STRT_DT
            , TXN_END_DT
            , PRIOR_12M_STRT_DT
            , PRIOR_12M_END_DT
            , ACCT_OPND_DT
            , acct_age_days
            , dr_cr_ind
            , ctry_cd
            , SUM(CASE WHEN period_label = 'p12m' THEN ttl_txn_amt ELSE 0 END) AS prior_12m_ctry_amt
            , MAX(CASE WHEN period_label = 'p12m' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS prior_12m_ttl_txn_amt
            , MAX(CASE WHEN period_label = 'p12m' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS prior_12m_ctry_dist
            , SUM(CASE WHEN period_label = 'c12m' THEN ttl_txn_amt ELSE 0 END) AS current_12m_ctry_amt
            , MAX(CASE WHEN period_label = 'c12m' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS current_12m_ttl_txn_amt
            , MAX(CASE WHEN period_label = 'c12m' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS current_12m_ctry_dist

        FROM
        (
            -- Calculate each country's distribution within its period
            SELECT
                cal_dt
                , wrkf_id
                , gcif 
                , ucif 
                , acct_num
                , rview_prd
                , TXN_STRT_DT
                , TXN_END_DT
                , PRIOR_12M_STRT_DT
                , PRIOR_12M_END_DT
                , ACCT_OPND_DT
                , acct_age_days
                , dr_cr_ind
                , ctry_cd
                , period_label
                , ttl_txn_amt
                , SUM(ttl_txn_amt) OVER(PARTITION BY acct_num, period_label, dr_cr_ind) AS ttl_txn_amt_acct_ctry_period_level
                , ROUND(ttl_txn_amt / SUM(ttl_txn_amt) OVER(PARTITION BY acct_num, period_label, dr_cr_ind), 2) * 100 AS ctry_txn_amt_dist_perc
            FROM
            (
                -- Total Credit and Debit amount by account, country and period
                SELECT
                    cal_dt
                    , wrkf_id
                    , gcif 
                    , ucif 
                    , acct_num
                    , rview_prd
                    , TXN_STRT_DT
                    , TXN_END_DT
                    , PRIOR_12M_STRT_DT
                    , PRIOR_12M_END_DT
                    , ACCT_OPND_DT
                    , acct_age_days

                    , dr_cr_ind
                    , ctry_cd
                    , period_label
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
                    , rview_prd
                    , TXN_STRT_DT
                    , TXN_END_DT
                    , PRIOR_12M_STRT_DT
                    , PRIOR_12M_END_DT
                    , ACCT_OPND_DT
                    , acct_age_days
                    , dr_cr_ind
                    , ctry_cd
                    , period_label
            ) remt
        ) remt_agg
        GROUP BY 
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            , rview_prd
            , TXN_STRT_DT
            , TXN_END_DT
            , PRIOR_12M_STRT_DT
            , PRIOR_12M_END_DT
            , ACCT_OPND_DT
            , acct_age_days
            , dr_cr_ind
            , ctry_cd
    ) cntry
    LEFT JOIN 
    (
        SELECT *
        FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
        WHERE year = '${pipeline_run_year}' 
        AND month = '${pipeline_run_month}' 
        AND day = '${pipeline_run_day}'
    ) estr
    ON cntry.gcif = estr.gcif
    LEFT JOIN 
    (
      SELECT 
          acct_num
          
          , CASE
            WHEN ARRAY_CONTAINS(COLLECT_SET(ctry_cd) , 'no_match')
              THEN 1 
          ELSE 0 
        END AS unidentified_ctry_cd_ind
      FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
      WHERE year = '${pipeline_run_year}' 
        AND month = '${pipeline_run_month}' 
        AND day = '${pipeline_run_day}'
      GROUP BY acct_num
    ) no_cntry_cd
    ON cntry.acct_num = no_cntry_cd.acct_num
) b

;
````

### 77. `compute_ENT_REMT_CTRY_DIST_CNSTY.json`

- **File name:** `compute_ENT_REMT_CTRY_DIST_CNSTY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_CTRY_DIST_CNSTY.json`
- **File type:** `.json`
- **Size:** 2,477 bytes
- **SHA-256:** `a6e9a35c9688df51c3832d477c6ee9cd61349800df78e262854a6974b7c8b59f`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_REMT_TXN_DTL",
          "deps": [
            {
              "out": "ENT_REMT_CTRY_DIST_CNSTY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_CTRY_DIST_CNSTY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_CTRY_DIST_CNSTY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "historical_estr_custlvl",
          "deps": [
            {
              "out": "ENT_REMT_CTRY_DIST_CNSTY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_CTRY_DIST_CNSTY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_CTRY_DIST_CNSTY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_REMT_CTRY_DIST_CNSTY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160993"
    },
    "lastModifiedOn": 1796269989799
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 78. `compute_ENT_REMT_TXN_DTL.hive`

- **File name:** `compute_ENT_REMT_TXN_DTL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.hive`
- **File type:** `.hive`
- **Size:** 11,060 bytes
- **SHA-256:** `51966c77865ddb44efc94a854d4bdb23cf595ae3ada57ec1741e7daa9d2ef160`

````sql
-- =====================================================================
-- ENT 24M FOREIGN CASA TXN
-- Logic : any remittance (inward IWTT or outward FTT) = foreign txn
-- Period: prior_12m_start_dt to txn_end_dt (24 months)
-- =====================================================================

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
    , ACCT_OPND_DT
    , acct_age_days
    , txn_dt
    , CASE
        WHEN remt.txn_dt BETWEEN remt.prior_12m_strt_dt AND remt.prior_12m_end_dt THEN 'p12m'
        WHEN remt.txn_dt BETWEEN remt.txn_strt_dt AND remt.txn_end_dt THEN 'c12m'
        ELSE NULL
      END AS period_label

    , transaction_ref
    , currency
    , amt -- ringgit amount
    , ctry_cd
    , DR_CR_IND
FROM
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
        , prior_12m_strt_dt
        , prior_12m_end_dt
        , ACCT_OPND_DT
        , acct_age_days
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
            , accts.rview_prd
            , accts.txn_strt_dt
            , accts.txn_end_dt
            , accts.prior_12m_strt_dt
            , accts.prior_12m_end_dt
            , accts.ACCT_OPND_DT
            , accts.acct_age_days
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
                , ACCT_OPND_DT
                , acct_age_days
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
                        , prior_12m_strt_dt
                        , txn_end_dt
                    FROM `dataiku_db`.`${projectKey}_cust_acct_rel_dly_snap_sample`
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
        , accts.rview_prd
        , accts.txn_strt_dt
        , accts.txn_end_dt
        , accts.prior_12m_strt_dt
        , accts.prior_12m_end_dt
        , accts.ACCT_OPND_DT
        , accts.acct_age_days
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
            , ACCT_OPND_DT
            , acct_age_days
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND `prod_hldng_type` = 'CASA'
          AND acct_incl_ind = 1
    ) accts
    ON CAST(outward.debit_account_no AS STRING) = accts.acct_num

) remt
;
````

### 79. `compute_ENT_REMT_TXN_DTL.json`

- **File name:** `compute_ENT_REMT_TXN_DTL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_REMT_TXN_DTL.json`
- **File type:** `.json`
- **Size:** 1,891 bytes
- **SHA-256:** `00108a0a703757c31bebbf368168916380fb2a022fe9c6ceb96004b54e5d8b1c`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "si115002_remt_fttext",
          "deps": []
        },
        {
          "ref": "si115004_remt_iwttext",
          "deps": []
        },
        {
          "ref": "country_list_hive",
          "deps": []
        },
        {
          "ref": "CUST_ACCT_REL_DLY_SNAP",
          "deps": [
            {
              "out": "ENT_REMT_TXN_DTL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_TXN_DTL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_REMT_TXN_DTL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_REMT_TXN_DTL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160993"
    },
    "lastModifiedOn": 1794817773865
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 80. `compute_ENT_RULE_PIECE.hive`

- **File name:** `compute_ENT_RULE_PIECE.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_RULE_PIECE.hive`
- **File type:** `.hive`
- **Size:** 1,095 bytes
- **SHA-256:** `90b9b234cfe13632bc69a7f0d037517fdbdbc4d8cf4b4455784fa2b1868d8700`

````sql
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
  SELECT *
  FROM dataiku_db.AAR_ENTITIES_ENT_GENERATED_RULE a 
  WHERE year = 2026
  AND month = 11 
  AND day = '05'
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
````

### 81. `compute_ENT_RULE_PIECE.json`

- **File name:** `compute_ENT_RULE_PIECE.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_RULE_PIECE.json`
- **File type:** `.json`
- **Size:** 1,632 bytes
- **SHA-256:** `22eeb87e797fd66741e6403845aa58d8a1883d59b0cfc9d000256f246f68ff77`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_GENERATED_RULE",
          "deps": [
            {
              "out": "ENT_RULE_PIECE",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_RULE_PIECE",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_RULE_PIECE",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_RULE_PIECE",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796641703366
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 82. `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`

- **File name:** `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 2,508 bytes
- **SHA-256:** `b39c8f635ae830af96663b5a29489ce74d43bc5bae2902f7b141f0aac1e351d6`

````sql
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
````

### 83. `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json`

- **File name:** `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 1,698 bytes
- **SHA-256:** `49d296c86482c347ee1cadd98c7b071cc4c911ebdcf13aa23522dbe522922b26`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
          "deps": [
            {
              "out": "ENT_YR_DOMESTIC_CASA_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_DOMESTIC_CASA_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_DOMESTIC_CASA_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_DOMESTIC_CASA_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00160989"
    },
    "lastModifiedOn": 1796174551248
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 84. `compute_ENT_YR_DOMESTIC_CNSTY.hive`

- **File name:** `compute_ENT_YR_DOMESTIC_CNSTY.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.hive`
- **File type:** `.hive`
- **Size:** 2,631 bytes
- **SHA-256:** `9356d7c935935fa364c66c42aae73051ec05f841aae6d080070f876005215ab5`

````sql
SELECT
      b.*
    , CASE
        WHEN avg_dr_var_perc IS NULL THEN 0
        WHEN avg_dr_var_perc > 10    THEN 0
        ELSE 1
      END AS whitelist_domestic_dr_cnsty_ind
    , CASE
        WHEN avg_cr_var_perc IS NULL THEN 0
        WHEN avg_cr_var_perc > 10    THEN 0
        ELSE 1
      END AS whitelist_domestic_cr_cnsty_ind
    , CASE
        WHEN avg_dr_var_perc <= 10 AND avg_cr_var_perc <= 10 THEN 1
        ELSE 0
      END AS whitelist_yrly_domestic_cnsty_ind
FROM (
    SELECT
          a.*
        , ROUND(current_12m_dr_avg  - prior_12m_dr_avg, 2)  AS avg_dr_amt_var
        , ROUND(current_12m_cr_avg - prior_12m_cr_avg, 2) AS avg_cr_amt_var
        , ROUND((current_12m_dr_avg  - prior_12m_dr_avg)  / NULLIF(prior_12m_dr_avg, 0)  * 100, 0) AS avg_dr_var_perc
        , ROUND((current_12m_cr_avg - prior_12m_cr_avg) / NULLIF(prior_12m_cr_avg, 0) * 100, 0) AS avg_cr_var_perc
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
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_dr_amt`  END) / 12, 2) AS prior_12m_dr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_dr_amt`  END) / 12, 2) AS current_12m_dr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'p12m' THEN `mo_cr_amt` END) / 12, 2) AS prior_12m_cr_avg
            , ROUND(SUM(CASE WHEN `period_label` = 'c12m' THEN `mo_cr_amt` END) / 12, 2) AS current_12m_cr_avg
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
; 
````

### 85. `compute_ENT_YR_DOMESTIC_CNSTY.json`

- **File name:** `compute_ENT_YR_DOMESTIC_CNSTY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_DOMESTIC_CNSTY.json`
- **File type:** `.json`
- **Size:** 1,665 bytes
- **SHA-256:** `2465764d2b3e0871d97ef4e23b9d2cfe4aa7ad5f725e53debc2a6fec7e196895`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_DOMESTIC_TXN_SUM",
          "deps": [
            {
              "out": "ENT_YR_DOMESTIC_CNSTY",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_DOMESTIC_CNSTY",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_DOMESTIC_CNSTY",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_DOMESTIC_CNSTY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796610534634
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 86. `compute_ENT_YR_REV_ACCT_MTRC.hive`

- **File name:** `compute_ENT_YR_REV_ACCT_MTRC.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.hive`
- **File type:** `.hive`
- **Size:** 2,426 bytes
- **SHA-256:** `7668915ea261cfbdd9b3ac2895567b6e32b0c60c6105350c9641332f2ef68859`

````sql
SELECT 
  cal_dt
      , gcif 
      , ucif
      , wrkf_id 
      , cust_id 
      , rview_prd
      , acct_num 
      , industry_type
      , v_legal_Structure
      , v_org_size 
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
          WHEN industry_type = 'Services & Other Sectors N.E.C' 
          AND v_legal_structure in ('PROF', 'SOLE', 'PTNR') 
            THEN 2880000 
          WHEN industry_type = 'Manufacturing.' 
          AND v_legal_structure in ('PROF', 'SOLE', 'PTNR') 
            THEN 14760000 
          ELSE NULL 
        END AS FL_6_YRLY_CR_THRESHOLD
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
      , cust_id 
      , rview_prd
      , acct_num 
      , industry_type
      , v_legal_Structure
      , v_org_size 
      , SUM(TOT_MO_CR_AMT) AS TOT_YRLY_CR_AMT
      , SUM(TOT_MO_DR_AMT) AS TOT_YRLY_DR_AMT 
      , SUM(tot_mo_cr_cnt) AS TOT_YRLY_CR_CNT
      , SUM(tot_mo_dr_cnt) AS TOT_YRLY_DR_CNT
      , MAX(TOT_MO_CR_AMT) AS MAX_MO_CR_AMT 
      , MAX(TOT_MO_DR_AMT) AS MAX_MO_DR_AMT 
      , SUM(MO_BANK_INIT_AMT) AS YRLY_BANK_INIT_AMT 
      , SUM(MO_NON_BANK_INIT_AMT) AS YRLY_NON_BANK_INIT_AMT
      , SUM(MO_EXCESSIVE_DEP_CLEAN_CR_AMT) AS FL_1_YRLYCLEAN_CR_AMT
      , SUM(MO_FRGN_CR_AMT) AS FL_5_YRLY_FRGN_CR_AMT
      , SUM(MO_PASSTHROUGH_CR_AMT) AS FL_6_YRLY_CR_AMT
      , SUM(MO_PASSTHROUGH_DR_AMT) AS FL_6_YRLY_DR_AMT
      , SUM(MO_SINGLE_CP_CR_AMT) AS FL_7_YRLY_CR_AMT
      , SUM(MO_CASH_WDRW_CNT) AS FL_10_YRLY_CASH_WDRW_CNT
      
  FROM dataiku_db.aar_entities_ENT_MO_REV_ACCT_MTRC a 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  GROUP BY 
    cal_dt
    , gcif 
    , ucif
    , wrkf_id 
    , cust_id 
    , rview_prd
    , acct_num 
    , industry_type
    , v_legal_Structure
    , v_org_size 
) a 
; 
````

### 87. `compute_ENT_YR_REV_ACCT_MTRC.json`

- **File name:** `compute_ENT_YR_REV_ACCT_MTRC.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_ACCT_MTRC.json`
- **File type:** `.json`
- **Size:** 1,658 bytes
- **SHA-256:** `e9db8d1139c84581a45d284543d6eda6601252d03d4494a859a9d2bca6aaaebe`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_MO_REV_ACCT_MTRC",
          "deps": [
            {
              "out": "ENT_YR_REV_ACCT_MTRC",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_ACCT_MTRC",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_ACCT_MTRC",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_ACCT_MTRC",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795062321104
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 88. `compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`

- **File name:** `compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`
- **File type:** `.hive`
- **Size:** 1,386 bytes
- **SHA-256:** `8fd4dd0e563b63c14dec8f9465aa84884832dbd83fc904852210dc461288ef93`

````sql
SELECT 
  cal_dt
  , gcif 
  , ucif 
  , wrkf_id  
  , cust_id 
  , rview_prd 
  , acct_num 
  , COLLECT_LIST(cntpty) AS CNTPTY_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_AMT, 0)) AS CNTPTY_DR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_CNT, 0)) AS CNTPTY_DR_CNT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_AMT, 0)) AS CNTPTY_CR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_CNT, 0)) AS CNTPTY_CR_CNT_LIST
  , COLLECT_LIST(CNTPTY_V_FINAL_AL) AS CNTPTY_V_FINAL_AL_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_INFO_SOURCE) AS CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_RESOLUTION) AS CNTPTY_MULE_MLEX_RESOLUTION_LIST
FROM 
(
  SELECT 
    cal_dt
    , gcif 
    , ucif 
    , wrkf_id  
    , cust_id 
    , rview_prd 
    , acct_num 
    , cntpty
    , YRLY_CNTPTY_DR_AMT
    , YRLY_CNTPTY_DR_CNT
    , YRLY_CNTPTY_CR_AMT
    , YRLY_CNTPTY_CR_CNT
    , CNTPTY_V_FINAL_AL
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
    , ROW_NUMBER() OVER(PARTITION BY ucif ORDER BY YRLY_CNTPTY_CR_AMT DESC) as rnk
  FROM dataiku_db.AAR_ENTITIES_ENT_YR_REV_CNTPTY_TXN_SUM txn_cntpty
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND FL_2_SUSPC_CNTPTY_ACCTLEVEL = 1 
) sub
WHERE rnk <=10
GROUP BY 
  cal_dt
  , gcif  
  , ucif 
  , wrkf_id  
  , cust_id 
  , rview_prd 
  , acct_num 
; 
````

### 89. `compute_ENT_YR_REV_CNTPTY_CR_RNK.json`

- **File name:** `compute_ENT_YR_REV_CNTPTY_CR_RNK.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK.json`
- **File type:** `.json`
- **Size:** 1,679 bytes
- **SHA-256:** `b338b1984fecec67f0859e31da07aacc39bf401cdbe0b69ee47fd50312982765`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_TXN_SUM",
          "deps": [
            {
              "out": "ENT_YR_REV_CNTPTY_CR_RNK",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_CR_RNK",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_CR_RNK",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_CR_RNK",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795084653011
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 90. `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`

- **File name:** `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`
- **File type:** `.hive`
- **Size:** 1,341 bytes
- **SHA-256:** `cf1212ab8adb8dd1150ed87366cc3d4b89114064debe2b623ccb4cb39007d6d0`

````sql
SELECT 
  cal_dt
  , gcif 
  , ucif 
  , wrkf_id  
  , cust_id 
  , rview_prd 
  , COLLECT_LIST(cntpty) AS CNTPTY_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_AMT, 0)) AS CNTPTY_DR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_DR_CNT, 0)) AS CNTPTY_DR_CNT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_AMT, 0)) AS CNTPTY_CR_AMT_LIST
  , COLLECT_LIST(ROUND(YRLY_CNTPTY_CR_CNT, 0)) AS CNTPTY_CR_CNT_LIST
  , COLLECT_LIST(CNTPTY_V_FINAL_AL) AS CNTPTY_V_FINAL_AL_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_INFO_SOURCE) AS CNTPTY_MULE_MLEX_INFO_SOURCE_LIST
  , COLLECT_LIST(CNTPTY_MULE_MLEX_RESOLUTION) AS CNTPTY_MULE_MLEX_RESOLUTION_LIST
FROM 
(
  SELECT 
    cal_dt
    , gcif 
    , ucif 
    , wrkf_id  
    , cust_id 
    , rview_prd 
    , cntpty
    , YRLY_CNTPTY_DR_AMT
    , YRLY_CNTPTY_DR_CNT
    , YRLY_CNTPTY_CR_AMT
    , YRLY_CNTPTY_CR_CNT
    , CNTPTY_V_FINAL_AL
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
    , ROW_NUMBER() OVER(PARTITION BY ucif ORDER BY YRLY_CNTPTY_CR_AMT DESC) as rnk
  FROM dataiku_db.aar_entities_ent_yr_rev_cntpty_txn_sum_custlevel
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND FL_2_SUSPC_CNTPTY_CUSTLEVEL = 1 
) sub
WHERE rnk <=10
GROUP BY 
  cal_dt
  , gcif  
  , ucif 
  , wrkf_id  
  , cust_id 
  , rview_prd 
; 
````

### 91. `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json`

- **File name:** `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json`
- **File type:** `.json`
- **Size:** 1,729 bytes
- **SHA-256:** `b684106099085bde817f2abf021288fd66721b9697b7d8d3e3c4b48ff0fe5130`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
          "deps": [
            {
              "out": "ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795398656015
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 92. `compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`

- **File name:** `compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`
- **File type:** `.hive`
- **Size:** 4,719 bytes
- **SHA-256:** `ee279151f57bbe78bdf820133e1d46702a9bef9b464b6a4c0d1c1f3009a74284`

````sql
SELECT 
  txn_cntpty_level2.cal_dt
  , txn_cntpty_level2.gcif 
  , txn_cntpty_level2.ucif 
  , txn_cntpty_level2.wrkf_id  
  , txn_cntpty_level2.cust_id 
  , txn_cntpty_level2.rview_prd 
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
  , industry.v_industry_desc as CNTPTY_V_INDUSTRY_DESC
  , COALESCE(NULLIF(TRIM(party_local.v_final_al), ''), 'NA') as CNTPTY_V_FINAL_AL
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
  END AS FL_2_SUSPC_CNTPTY_ACCTLEVEL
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
      , txn.cust_id 
      , txn.rview_prd 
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
        , cust_id 
        , rview_prd 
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
      GROUP BY 
         cal_dt
        , gcif 
        , ucif 
        , wrkf_id  
        , cust_id 
        , rview_prd 
        , acct_num 
        , cntpty 
    ) txn 
    LEFT JOIN 
    (
      SELECT 
        TRIM(UPPER(cust_nm)) AS cust_nm
        , gcif 
      FROM my_eprd_td_hdp_transit.cust_mo_snap 
    ) cust 
    ON txn.cntpty = cust.cust_nm
    
    GROUP BY 
      txn.cal_dt  
      , txn.gcif 
      , txn.ucif 
      , txn.wrkf_id  
      , txn.cust_id 
      , txn.rview_prd 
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
````

### 93. `compute_ENT_YR_REV_CNTPTY_TXN_SUM.json`

- **File name:** `compute_ENT_YR_REV_CNTPTY_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CNTPTY_TXN_SUM.json`
- **File type:** `.json`
- **Size:** 2,015 bytes
- **SHA-256:** `6b03aaa0f35eab987513007811fc243e580e09c4bc32b67b294d5b069d65741a`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_DV_TXN_DTL",
          "deps": [
            {
              "out": "ENT_YR_REV_CNTPTY_TXN_SUM",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_TXN_SUM",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_TXN_SUM",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_mo_snap",
          "deps": []
        },
        {
          "ref": "si553016_trt_party_local",
          "deps": []
        },
        {
          "ref": "si553048_trt_industry",
          "deps": []
        },
        {
          "ref": "si553022_trt_party_watchlist_match",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_TXN_SUM",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795075149015
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 94. `compute_ENT_YR_REV_CUST_MTRC.hive`

- **File name:** `compute_ENT_YR_REV_CUST_MTRC.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.hive`
- **File type:** `.hive`
- **Size:** 1,616 bytes
- **SHA-256:** `b38a3f0001237c07432f0b60a9e075fdc7b9b0833d0e2ec0833618f958331f8d`

````sql
SELECT 
  yr_txn.cal_dt
  , yr_txn.gcif 
  , yr_txn.ucif
  , yr_txn.wrkf_id 
  , yr_txn.cust_id 
  , yr_txn.rview_prd
  , yr_txn.V_LEGAL_STRUCTURE
  , cust.PAIDUP_CAPITAL
  , DATEDIFF(txn_end_dt, INCORP_DT) as txn_end_dt_incorp_dt_diff
  , cust.SINGLE_CP_IND
  , yr_txn.TOT_YRLY_CR_AMT
  , yr_txn.TOT_YRLY_DR_AMT
  , yr_txn.TOT_YRLY_CR_CNT
  , yr_txn.TOT_YRLY_DR_CNT
  , yr_txn.FL_7_YRLY_CR_AMT_CUSTLVL
FROM 
(
  SELECT 
      cal_dt
      , gcif 
      , ucif
      , wrkf_id 
      , cust_id 
      , rview_prd
      , V_LEGAL_STRUCTURE
      , SUM(TOT_YRLY_CR_AMT) AS TOT_YRLY_CR_AMT
      , SUM(TOT_YRLY_DR_AMT) AS TOT_YRLY_DR_AMT 
      , SUM(tot_YRLY_cr_cnt) AS TOT_YRLY_CR_CNT
      , SUM(tot_YRLY_dr_cnt) AS TOT_YRLY_DR_CNT
      , SUM(FL_7_YRLY_CR_AMT) AS FL_7_YRLY_CR_AMT_CUSTLVL 
  FROM dataiku_db.aar_entities_ent_yr_rev_acct_mtrc
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  GROUP BY 
    cal_dt
    , gcif 
    , ucif
    , wrkf_id 
    , cust_id 
    , rview_prd
) yr_txn
LEFT JOIN 
(
    SELECT 
      ucif 
      , v_legal_structure
      , V_ORG_SIZE
      , V_INDUSTRY_DESC
      , COALESCE(experian_paidup_capital, redw_paidup_capital, 0) AS PAIDUP_CAPITAL
      , COALESCE(EXPERIAN_INCORP_DT, REDW_INCORP_DT) AS INCORP_DT
      , COALESCE(experian_single_cp_ind, redw_single_cp_ind) AS SINGLE_CP_IND
      , txn_end_dt
    FROM dataiku_db.AAR_ENTITIES_cust_prfl_sample
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust 
ON yr_txn.ucif = cust.ucif
; 
````

### 95. `compute_ENT_YR_REV_CUST_MTRC.json`

- **File name:** `compute_ENT_YR_REV_CUST_MTRC.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENT_YR_REV_CUST_MTRC.json`
- **File type:** `.json`
- **Size:** 2,446 bytes
- **SHA-256:** `68e33c56aff17c39208b9f0786f8961ac14469a1bd745466d8ffcc2061d6f1e2`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_ACCT_MTRC",
          "deps": [
            {
              "out": "ENT_YR_REV_CUST_MTRC",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CUST_MTRC",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CUST_MTRC",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "cust_prfl_sample",
          "deps": [
            {
              "out": "ENT_YR_REV_CUST_MTRC",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CUST_MTRC",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CUST_MTRC",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CUST_MTRC",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795412747043
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 96. `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`

- **File name:** `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`
- **File type:** `.hive`
- **Size:** 1,470 bytes
- **SHA-256:** `a8219ada9008a84309ebc720f8f3e4bccd4c08cb7271014a2a103e334973161a`

````sql
SELECT 
  *
  , CASE 
    WHEN (YRLY_CNTPTY_DR_CNT > 150 OR YRLY_CNTPTY_CR_CNT > 150) 
    AND TRIM(CNTPTY_V_FINAL_AL) != 'NA' 
      THEN 1 
    WHEN YRLY_CNTPTY_CR_AMT > 25000 
    AND CNTPTY_MULE_MLEX_INFO_SOURCE in ('MULE', 'MLEX') 
    AND CNTPTY_MULE_MLEX_RESOLUTION = 'TH'
    AND TRIM(CNTPTY_V_FINAL_AL) != 'NA' 
      THEN 1 
    ELSE 0 
  END AS FL_2_SUSPC_CNTPTY_CUSTLEVEL
FROM 
(
  SELECT 
    cal_dt
    , gcif 
    , ucif 
    , wrkf_id  
    , cust_id 
    , rview_prd 
    , cntpty 
    , SUM(YRLY_CNTPTY_DR_AMT) AS YRLY_CNTPTY_DR_AMT
    , SUM(YRLY_CNTPTY_DR_CNT) AS YRLY_CNTPTY_DR_CNT
    , SUM(YRLY_CNTPTY_CR_AMT) AS YRLY_CNTPTY_CR_AMT
    , SUM(YRLY_CNTPTY_CR_CNT) AS YRLY_CNTPTY_CR_CNT
    , n_cntpty_nm_match
    , CNTPTY_CUST_NM_MATCH_IND
    , cntpty_ucif 
    , CNTPTY_GCIF
    , CNTPTY_V_INDUSTRY_DESC
    , CNTPTY_V_FINAL_AL
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
  FROM 
  (
    SELECT *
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
    , cust_id 
    , rview_prd 
    , cntpty 
    , n_cntpty_nm_match
    , CNTPTY_CUST_NM_MATCH_IND
    , cntpty_ucif 
    , CNTPTY_GCIF
    , CNTPTY_V_INDUSTRY_DESC
    , CNTPTY_V_FINAL_AL
    , CNTPTY_MULE_MLEX_INFO_SOURCE
    , CNTPTY_MULE_MLEX_RESOLUTION
) sub ; 
````

### 97. `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json`

- **File name:** `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json`
- **File type:** `.json`
- **Size:** 1,723 bytes
- **SHA-256:** `90a15bcdc4a462db052ae1bdb2bb0c10a89e0d636394cbaa6831b8182e8518ef`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_TXN_SUM",
          "deps": [
            {
              "out": "ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1795079609734
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 98. `compute_eSTR_tagging_copy.json`

- **File name:** `compute_eSTR_tagging_copy.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_eSTR_tagging_copy.json`
- **File type:** `.json`
- **Size:** 2,208 bytes
- **SHA-256:** `85ee6296760c585ade4e2beb1a0e19ca8046175f3ba18d54fde64e3043accde2`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "eSTR_tagging",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "eSTR_tagging_copy",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796810587766
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 99. `compute_experian_info.hive`

- **File name:** `compute_experian_info.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_experian_info.hive`
- **File type:** `.hive`
- **Size:** 2,275 bytes
- **SHA-256:** `12df1b49d84ac9c396bb8704d450956812a19840ac092fdb37b894be7e4135d4`

````sql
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
````

### 100. `compute_experian_info.json`

- **File name:** `compute_experian_info.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_experian_info.json`
- **File type:** `.json`
- **Size:** 1,440 bytes
- **SHA-256:** `b375b12bf8732d1fa88095b187cd5988192dec2f50f7fe3bab28ccdb370fe5a1`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_FINANCIAL_COMPANY",
          "deps": []
        },
        {
          "ref": "CDDC_INFO_COMPANY",
          "deps": []
        },
        {
          "ref": "CDDC_OFFICER_COMPANY",
          "deps": []
        },
        {
          "ref": "CDDC_SHAREHOLDER_COMPANY",
          "deps": []
        },
        {
          "ref": "CDDC_BRANCH_BUSINESS",
          "deps": []
        },
        {
          "ref": "CDDC_INFO_BUSINESS",
          "deps": []
        },
        {
          "ref": "CDDC_OWNER_BUSINESS",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "experian_info",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793865310861
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 101. `compute_gcif_listing.json`

- **File name:** `compute_gcif_listing.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_gcif_listing.json`
- **File type:** `.json`
- **Size:** 2,243 bytes
- **SHA-256:** `1b368040ca780548d72ed92cd5e6bf96eac1dc4d3b86fb1851d441d478ce7c88`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "gcif_listing",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1793873094962
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 102. `compute_historical_estr_custlvl.hive`

- **File name:** `compute_historical_estr_custlvl.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_historical_estr_custlvl.hive`
- **File type:** `.hive`
- **Size:** 648 bytes
- **SHA-256:** `79e8772d3bb380a37b48ffe447cfa939bfe472fee38d88ba24daf778da75c284`

````sql
SELECT 
    gcif
    , ucif
    , MAX(review_date) as last_review_date
    , COLLECT_LIST(review_date) as review_dates_list
    , COLLECT_LIST(RAISE_ESTR) as estr_tagging_list
    , CASE 
         WHEN ARRAY_CONTAINS(COLLECT_LIST(RAISE_ESTR), 'Y')
             THEN 1
         ELSE 0 
      END AS estr_raised_ind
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
````

### 103. `compute_historical_estr_custlvl.json`

- **File name:** `compute_historical_estr_custlvl.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_historical_estr_custlvl.json`
- **File type:** `.json`
- **Size:** 1,667 bytes
- **SHA-256:** `03d58d5914536b625b746798465206c7edc26f0670ebaa6430d7c34434d30847`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "eSTR_tagging_copy",
          "deps": [
            {
              "out": "historical_estr_custlvl",
              "idim": "year",
              "odim": "year",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "historical_estr_custlvl",
              "idim": "month",
              "odim": "month",
              "func": "equals",
              "params": {},
              "expandVariables": false
            },
            {
              "out": "historical_estr_custlvl",
              "idim": "day",
              "odim": "day",
              "func": "equals",
              "params": {},
              "expandVariables": false
            }
          ]
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "historical_estr_custlvl",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796810646788
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 104. `compute_mo_acct_bal_hive.json`

- **File name:** `compute_mo_acct_bal_hive.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_mo_acct_bal_hive.json`
- **File type:** `.json`
- **Size:** 1,199 bytes
- **SHA-256:** `691d0a6f2170b5a85d56df5bc28341a60180cffd663faccb6008b1c50f2b1eef`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "MO_ACCT_BAL",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "mo_acct_bal_hive",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794362032091
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 105. `compute_mo_acct_bal_hive.sql`

- **File name:** `compute_mo_acct_bal_hive.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_mo_acct_bal_hive.sql`
- **File type:** `.sql`
- **Size:** 311 bytes
- **SHA-256:** `b44ca4b12dcf253997811389b2046d9112f8e61b6fea2c29303003b7e509813d`

````sql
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
````

### 106. `compute_mo_acct_lmt_hive.json`

- **File name:** `compute_mo_acct_lmt_hive.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_mo_acct_lmt_hive.json`
- **File type:** `.json`
- **Size:** 1,199 bytes
- **SHA-256:** `d6c8a74f6afa99130d39bdd5d92773b1ae62e57761ffad7bfe4d906c7aec39c8`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "MO_ACCT_LMT",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "mo_acct_lmt_hive",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794900136514
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 107. `compute_mo_acct_lmt_hive.sql`

- **File name:** `compute_mo_acct_lmt_hive.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_mo_acct_lmt_hive.sql`
- **File type:** `.sql`
- **Size:** 305 bytes
- **SHA-256:** `3208b96ee545d3b00c30f2136d8e5887ce48e5c899b2c5e0974fdf692324d742`

````sql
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
````

### 108. `compute_prod_mo_snap_hive_uat.json`

- **File name:** `compute_prod_mo_snap_hive_uat.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.json`
- **File type:** `.json`
- **Size:** 1,209 bytes
- **SHA-256:** `40e1b5f20d849f7fbf1397622c7ac4213403a7fe8d546c028404b3f4c07939e9`

````json
{
  "type": "sql_query",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "allowMultipleConnections": false,
    "displayExecutionPlan": true,
    "sqlPipelineParams": {
      "pipelineAllowStart": true,
      "pipelineAllowMerge": true
    },
    "dynamicRepeatErrorHandling": "FAIL_WHEN_ERROR",
    "variablesExpansionLoopConfig": {
      "enabled": false,
      "mode": "CREATE_VARIABLE_FOR_EACH_COLUMN",
      "replacements": []
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "PROD_MO_SNAP_UAT",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "prod_mo_snap_hive_uat",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796822473642
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 109. `compute_prod_mo_snap_hive_uat.sql`

- **File name:** `compute_prod_mo_snap_hive_uat.sql`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_prod_mo_snap_hive_uat.sql`
- **File type:** `.sql`
- **Size:** 793 bytes
- **SHA-256:** `3baa0256b2bffd2765af1fec79c0e16c42a495f53a5eec38580c18a6bce70be7`

````sql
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
````

### 110. `compute_review_acct_uat.hive`

- **File name:** `compute_review_acct_uat.hive`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_review_acct_uat.hive`
- **File type:** `.hive`
- **Size:** 1,009 bytes
- **SHA-256:** `bbd35fe95208243a7573f38fcd3c8688c3944d00c9a2bb74cff14ea950d2abb1`

````sql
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
````

### 111. `compute_review_acct_uat.json`

- **File name:** `compute_review_acct_uat.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_review_acct_uat.json`
- **File type:** `.json`
- **Size:** 1,531 bytes
- **SHA-256:** `8fe1bd4856538296c5b005de5f697da1e9a8d2a78287dc5f8397fb06ac4e2ae7`

````json
{
  "type": "hive",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "CUST_PRFL_DLY_SNAP",
          "deps": [
            {
              "idim": "year",
              "func": "all_available",
              "params": {},
              "expandVariables": false
            },
            {
              "idim": "month",
              "func": "all_available",
              "params": {},
              "expandVariables": false
            },
            {
              "idim": "day",
              "func": "all_available",
              "params": {},
              "expandVariables": false
            }
          ]
        },
        {
          "ref": "acct_mo_snap_hive_uat",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "review_acct_uat",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796826513390
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 112. `compute_review_acct_uat_teradata.json`

- **File name:** `compute_review_acct_uat_teradata.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_review_acct_uat_teradata.json`
- **File type:** `.json`
- **Size:** 962 bytes
- **SHA-256:** `1bc12588a8525e6de949248ed5b87556ae47d1a13de8456cdfeecc1506e9c5a6`

````json
{
  "type": "python",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "envSelection": {
      "envMode": "INHERIT"
    },
    "containerSelection": {
      "containerMode": "INHERIT"
    },
    "skipPrerunValidate": false
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "review_acct_uat",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "review_acct_uat_teradata",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796828195931
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 113. `compute_review_acct_uat_teradata.py`

- **File name:** `compute_review_acct_uat_teradata.py`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_review_acct_uat_teradata.py`
- **File type:** `.py`
- **Size:** 405 bytes
- **SHA-256:** `4c72a984ef247c595c0c3264334d1ecc51ee69533adc474f5d082c8a18ba7e7b`

````python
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
````

### 114. `compute_Sensitive_Keywords_hive.json`

- **File name:** `compute_Sensitive_Keywords_hive.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_Sensitive_Keywords_hive.json`
- **File type:** `.json`
- **Size:** 2,220 bytes
- **SHA-256:** `645fff5b73ba9e16319b548e83d3faa3fd83ca58839b9a76a8992624258754f4`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "Sensitive_Keywords",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "Sensitive_Keywords_hive",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1794492039824
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 115. `compute_WRTUP_REF_COPY.json`

- **File name:** `compute_WRTUP_REF_COPY.json`
- **Folder path:** `/aar_project/aar_entities/production/recipes`
- **Full path:** `/aar_project/aar_entities/production/recipes/compute_WRTUP_REF_COPY.json`
- **File type:** `.json`
- **Size:** 2,202 bytes
- **SHA-256:** `dd6fc906ccf666a213632604b8b4d2a25d5551c440d2deb91d955f0e31e06bc3`

````json
{
  "type": "sync",
  "neverRecomputeExistingPartitions": false,
  "params": {
    "schemaMode": "STRICT_SYNC",
    "forcePipelineableForTests": false,
    "engineParams": {
      "maxThreads": 4,
      "tdchParams": {
        "splitMode": "DEFAULT",
        "numberOfExecutors": 2
      },
      "synapseParams": {
        "usePolybase": false
      },
      "sparkSQL": {
        "overwriteOutputSchema": false,
        "useGlobalMetastore": false,
        "readParams": {
          "mode": "AUTO",
          "autoModeRepartitionInto": 10,
          "map": {}
        },
        "sparkConfig": {
          "inheritConf": "Standard",
          "conf": []
        },
        "executionEngine": "SPARK_SUBMIT",
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true,
        "skipPrerunValidate": false
      },
      "impala": {
        "forceStreamMode": true
      },
      "hive": {
        "inheritConf": "default",
        "hiveconf": [],
        "executionEngine": "HIVESERVER2",
        "addDkuUdf": false,
        "skipPrerunValidate": false
      },
      "sqlPipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "cdePipelineParams": {
        "pipelineAllowStart": true,
        "pipelineAllowMerge": true
      },
      "redshiftParams": {
        "writeDatesInParquet": true
      },
      "lowerCaseSchemaIfEngineRequiresIt": false,
      "containerSelection": {
        "containerMode": "INHERIT"
      }
    }
  },
  "customMeta": {
    "kv": {}
  },
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "inputs": {
    "main": {
      "items": [
        {
          "ref": "WRTUP_REF",
          "deps": []
        }
      ]
    }
  },
  "outputs": {
    "main": {
      "items": [
        {
          "ref": "WRTUP_REF_COPY",
          "appendMode": false
        }
      ]
    }
  },
  "labels": [],
  "creationTag": {
    "versionNumber": 0,
    "lastModifiedBy": {
      "login": "00156936"
    },
    "lastModifiedOn": 1796624626064
  },
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

## Folder: `/aar_project/aar_entities/production/zones`

### 116. `1H1Wrtr.json`

- **File name:** `1H1Wrtr.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/1H1Wrtr.json`
- **File type:** `.json`
- **Size:** 962 bytes
- **SHA-256:** `519658a2162a06f84b9ad68066f07b3c52b0466bc81b079a5579db5a3c48c9d1`

````json
{
  "name": "CNTPTY TXN",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_YR_REV_CNTPTY_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_YR_REV_CNTPTY_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_YR_REV_CNTPTY_CR_RNK",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_YR_REV_CNTPTY_CR_RNK",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 117. `a1svzp6.json`

- **File name:** `a1svzp6.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/a1svzp6.json`
- **File type:** `.json`
- **Size:** 2,064 bytes
- **SHA-256:** `51a76da0596bc12fb03ba89db6a7ed4c7fa25282f725ae1194513e06304e3852`

````json
{
  "name": "Consistency Zone",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_MO_DOMESTIC_CA_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_DOMESTIC_CA_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENT_MO_DOMESTIC_SA_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_REMT_CTRY_CNSTY",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_REMT_CTRY_DIST_CNSTY",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_REMT_CTRY_DIST_CNSTY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENT_REMT_CTRY_CNSTY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENT_REMT_TXN_DTL",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_REMT_TXN_DTL",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_MO_DOMESTIC_SA_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_MO_DOMESTIC_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_DOMESTIC_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENT_YR_DOMESTIC_CNSTY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_YR_DOMESTIC_CNSTY",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_MO_DOMESTIC_CNSTY",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_DOMESTIC_CNSTY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "eSTR_tagging",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_eSTR_tagging_copy",
      "objectType": "RECIPE"
    },
    {
      "objectId": "eSTR_tagging_copy",
      "objectType": "DATASET"
    },
    {
      "objectId": "historical_estr_custlvl",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_historical_estr_custlvl",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 118. `default.json`

- **File name:** `default.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/default.json`
- **File type:** `.json`
- **Size:** 174 bytes
- **SHA-256:** `47cb817c2d398e4dd3ce47de4572a28703164b704bbc47bdb6c4be7ef2ac6c13`

````json
{
  "name": "Default",
  "color": "#D1D8DA",
  "items": [],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 119. `dTDuI1b.json`

- **File name:** `dTDuI1b.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/dTDuI1b.json`
- **File type:** `.json`
- **Size:** 1,188 bytes
- **SHA-256:** `0350d1dc722ca6874215333306e313ac1ce19f2468fdc42a3d1403cbd0c664c1`

````json
{
  "name": "Source Table - Manual",
  "color": "#0F786B",
  "items": [
    {
      "objectId": "CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_gcif_listing",
      "objectType": "RECIPE"
    },
    {
      "objectId": "gcif_listing",
      "objectType": "DATASET"
    },
    {
      "objectId": "ACCT",
      "objectType": "DATASET"
    },
    {
      "objectId": "Sensitive_Keywords",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_Sensitive_Keywords_hive",
      "objectType": "RECIPE"
    },
    {
      "objectId": "Sensitive_Keywords_hive",
      "objectType": "DATASET"
    },
    {
      "objectId": "country_list",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_country_list_hive",
      "objectType": "RECIPE"
    },
    {
      "objectId": "country_list_hive",
      "objectType": "DATASET"
    }
  ],
  "shared": [
    {
      "objectId": "industry_type_mapping_cleaned",
      "objectType": "DATASET",
      "projectKey": "CDDC_AAR_ENTITIES"
    }
  ],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 120. `groRnDr.json`

- **File name:** `groRnDr.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/groRnDr.json`
- **File type:** `.json`
- **Size:** 1,289 bytes
- **SHA-256:** `27146ad193c33936cccfe9097b183c2caa2c3eaa26e24d75c19b98038f431a09`

````json
{
  "name": "FINAL_OUTPUT",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_GENERATED_RULE",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_GENERATED_RULE",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_RULE_PIECE",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_RULE_PIECE",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_ACCT_COMMENT",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_ACCT_COMMENT",
      "objectType": "RECIPE"
    },
    {
      "objectId": "WRTUP_REF",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_WRTUP_REF_COPY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "WRTUP_REF_COPY",
      "objectType": "DATASET"
    },
    {
      "objectId": "CUST_TAGLEVEL_COMMENT",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CUST_TAGLEVEL_COMMENT",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_AAR_CUST_REVIEW_SUMMARY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "AAR_CUST_REVIEW_SUMMARY",
      "objectType": "DATASET"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 121. `HDWU9D9.json`

- **File name:** `HDWU9D9.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/HDWU9D9.json`
- **File type:** `.json`
- **Size:** 372 bytes
- **SHA-256:** `7c46c85a00dc8d562c16bf9eccc901e464100d62f756710fa10ce250da7b097e`

````json
{
  "name": "CUST_ACCT_REL_DLY_SNAP",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "CUST_ACCT_REL_DLY_SNAP",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CUST_ACCT_REL_DLY_SNAP",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 122. `HTZannn.json`

- **File name:** `HTZannn.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/HTZannn.json`
- **File type:** `.json`
- **Size:** 1,489 bytes
- **SHA-256:** `9445813d03acb6d677b29c645e57489040fcfce575ddda8bcba1883d822a3f80`

````json
{
  "name": "SOURCE TABLES TMP - UAT",
  "color": "#C82423",
  "items": [
    {
      "objectId": "ACCT_MO_SNAP_UAT",
      "objectType": "DATASET"
    },
    {
      "objectId": "PROD_MO_SNAP_UAT",
      "objectType": "DATASET"
    },
    {
      "objectId": "CUST_MO_SNAP_UAT",
      "objectType": "DATASET"
    },
    {
      "objectId": "cust_mo_snap_hive_uat",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_cust_mo_snap_hive_uat",
      "objectType": "RECIPE"
    },
    {
      "objectId": "acct_mo_snap_hive_uat",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_acct_mo_snap_hive_uat",
      "objectType": "RECIPE"
    },
    {
      "objectId": "prod_mo_snap_hive_uat",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_prod_mo_snap_hive_uat",
      "objectType": "RECIPE"
    },
    {
      "objectId": "review_acct_uat",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_review_acct_uat",
      "objectType": "RECIPE"
    },
    {
      "objectId": "review_acct_uat_teradata",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_review_acct_uat_teradata",
      "objectType": "RECIPE"
    },
    {
      "objectId": "annual_adb_uat",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_annual_adb_uat",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 123. `NEv2Bs4.json`

- **File name:** `NEv2Bs4.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/NEv2Bs4.json`
- **File type:** `.json`
- **Size:** 371 bytes
- **SHA-256:** `0e0da59a39b4bb11722ffe26413dd9ecb45b1d2ea46b13143e715ffa59caf03a`

````json
{
  "name": "MO_SUSPC_LN_HP_ASES",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_MO_SUSPC_LN_HP_ASES",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_SUSPC_LN_HP_ASES",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 124. `omFY1DV.json`

- **File name:** `omFY1DV.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/omFY1DV.json`
- **File type:** `.json`
- **Size:** 3,148 bytes
- **SHA-256:** `f733a278664e2bd34a7676f1ee61741a9726178793379a5b851b2106e5f6edf9`

````json
{
  "name": "Source Table - REDW",
  "color": "#D03713",
  "items": [
    {
      "objectId": "si553048_trt_industry",
      "objectType": "DATASET"
    },
    {
      "objectId": "si553004_trt_party_corp_profile",
      "objectType": "DATASET"
    },
    {
      "objectId": "si553013_trt_party_financials",
      "objectType": "DATASET"
    },
    {
      "objectId": "si553017_trt_party_party_relationship",
      "objectType": "DATASET"
    },
    {
      "objectId": "cust_mo_snap",
      "objectType": "DATASET"
    },
    {
      "objectId": "BUSINESS_DATE_CONTROL",
      "objectType": "DATASET"
    },
    {
      "objectId": "si943002_cddc_aar_case_gcif",
      "objectType": "DATASET"
    },
    {
      "objectId": "si553016_trt_party_local",
      "objectType": "DATASET"
    },
    {
      "objectId": "si553014_trt_party_global",
      "objectType": "DATASET"
    },
    {
      "objectId": "acct_mo_snap",
      "objectType": "DATASET"
    },
    {
      "objectId": "si640006_d_cpdcrd",
      "objectType": "DATASET"
    },
    {
      "objectId": "si640012_d_cpdstmt",
      "objectType": "DATASET"
    },
    {
      "objectId": "si109010_loan_ilaext",
      "objectType": "DATASET"
    },
    {
      "objectId": "si109012_loan_lnsext",
      "objectType": "DATASET"
    },
    {
      "objectId": "prod_mo_snap",
      "objectType": "DATASET"
    },
    {
      "objectId": "MO_ACCT_BAL",
      "objectType": "DATASET"
    },
    {
      "objectId": "mo_acct_bal_hive",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_mo_acct_bal_hive",
      "objectType": "RECIPE"
    },
    {
      "objectId": "si943001_ref_fcc_bank_origin_txn_code_1",
      "objectType": "DATASET"
    },
    {
      "objectId": "si943001_ref_fcc_bank_origin_txn_code_2",
      "objectType": "DATASET"
    },
    {
      "objectId": "si115004_remt_iwttext",
      "objectType": "DATASET"
    },
    {
      "objectId": "si115002_remt_fttext",
      "objectType": "DATASET"
    },
    {
      "objectId": "si100001_cbs_medtl",
      "objectType": "DATASET"
    },
    {
      "objectId": "MO_ACCT_LMT",
      "objectType": "DATASET"
    },
    {
      "objectId": "mo_acct_lmt_hive",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_mo_acct_lmt_hive",
      "objectType": "RECIPE"
    },
    {
      "objectId": "si553022_trt_party_watchlist_match",
      "objectType": "DATASET"
    },
    {
      "objectId": "cdd_mo_acct_bal",
      "objectType": "DATASET"
    },
    {
      "objectId": "mo_acct_bal_transit",
      "objectType": "DATASET"
    },
    {
      "objectId": "mo_acct_lmt_transit",
      "objectType": "DATASET"
    },
    {
      "objectId": "tran_ref_core",
      "objectType": "DATASET"
    },
    {
      "objectId": "si106006_svg_safjrn",
      "objectType": "DATASET"
    },
    {
      "objectId": "si943004_ref_fcc_sensitive_kw",
      "objectType": "DATASET"
    }
  ],
  "shared": [
    {
      "objectId": "si943001_ref_fcc_bank_origin_txn_code",
      "objectType": "DATASET"
    }
  ],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 125. `paEAF0I.json`

- **File name:** `paEAF0I.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/paEAF0I.json`
- **File type:** `.json`
- **Size:** 360 bytes
- **SHA-256:** `eec3fd814fc9147cc56b314f4f2e06ea897e5909cd7540345b6954d965347307`

````json
{
  "name": "ENT_ACCT_RISK_PRFL",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_ACCT_RISK_PRFL",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_ACCT_RISK_PRFL",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 126. `QUfz3DD.json`

- **File name:** `QUfz3DD.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/QUfz3DD.json`
- **File type:** `.json`
- **Size:** 2,242 bytes
- **SHA-256:** `02468581cf7a56afd82a6e60939c3271b5d7debc079bd38af9dece4818459f07`

````json
{
  "name": "EXPERIAN_INFO",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "CDDC_INFO_COMPANY_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "CDDC_OFFICER_COMPANY_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "CDDC_SHAREHOLDER_COMPANY_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "CDDC_INFO_BUSINESS_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "CDDC_BRANCH_BUSINESS_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "CDDC_OWNER_BUSINESS_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "CDDC_FINANCIAL_COMPANY_20261028",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_BRANCH_BUSINESS",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_BRANCH_BUSINESS",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_OFFICER_COMPANY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_OFFICER_COMPANY",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_INFO_COMPANY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_INFO_COMPANY",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_INFO_BUSINESS",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_INFO_BUSINESS",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_FINANCIAL_COMPANY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_FINANCIAL_COMPANY",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_OWNER_BUSINESS",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_OWNER_BUSINESS",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CDDC_SHAREHOLDER_COMPANY",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CDDC_SHAREHOLDER_COMPANY",
      "objectType": "DATASET"
    },
    {
      "objectId": "experian_info",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_experian_info",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 127. `SKF9jRF.json`

- **File name:** `SKF9jRF.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/SKF9jRF.json`
- **File type:** `.json`
- **Size:** 360 bytes
- **SHA-256:** `c5a12fae89298cac8297d66bb9ea97e32e89193789cb3aab6067d3358bda4cb0`

````json
{
  "name": "CUST_PRFL_DLY_SNAP",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "CUST_PRFL_DLY_SNAP",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CUST_PRFL_DLY_SNAP",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 128. `SOUYekS.json`

- **File name:** `SOUYekS.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/SOUYekS.json`
- **File type:** `.json`
- **Size:** 1,369 bytes
- **SHA-256:** `5180da1abcb41ff1f56b25d62a38c16467c14e767646f4f28fc5ee30a2dbe518`

````json
{
  "name": "Delete Later",
  "color": "#C54F00",
  "items": [
    {
      "objectId": "ENT_YR_DOMESTIC_CASA_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_YR_DOMESTIC_CASA_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_MO_DOMESTIC_CASA_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
      "objectType": "DATASET"
    },
    {
      "objectId": "ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_domestic_monthly_consistent_ind_acctlevel",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENT_MO_DOMESTIC_CASA_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "cust_prfl_sample",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_cust_prfl_sample",
      "objectType": "RECIPE"
    },
    {
      "objectId": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 129. `Ureh1P9.json`

- **File name:** `Ureh1P9.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/Ureh1P9.json`
- **File type:** `.json`
- **Size:** 360 bytes
- **SHA-256:** `c00b583d1f2d61177a69903d13da818dcdca013b635f273fc883b4bbf707d4ae`

````json
{
  "name": "END_CUST_RISK_PRFL",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_CUST_RISK_PRFL",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_CUST_RISK_PRFL",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 130. `vmgjAjK.json`

- **File name:** `vmgjAjK.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/vmgjAjK.json`
- **File type:** `.json`
- **Size:** 1,411 bytes
- **SHA-256:** `d32cd709598e2da4feb7deb0ee47492fb1aa684780152837b7e3a7e724434c4f`

````json
{
  "name": "TXN Zone",
  "color": "#4B8021",
  "items": [
    {
      "objectId": "ENT_DLY_ACCT_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_DLY_ACCT_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_MO_REV_ACCT_MTRC",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_REV_ACCT_MTRC",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_YR_REV_ACCT_MTRC",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_YR_REV_ACCT_MTRC",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_DLY_CUST_TXN_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_DLY_CUST_TXN_SUM",
      "objectType": "RECIPE"
    },
    {
      "objectId": "compute_ENT_YR_REV_CUST_MTRC",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_YR_REV_CUST_MTRC",
      "objectType": "DATASET"
    }
  ],
  "shared": [
    {
      "objectId": "si115002_remt_fttext",
      "objectType": "DATASET"
    },
    {
      "objectId": "si115004_remt_iwttext",
      "objectType": "DATASET"
    },
    {
      "objectId": "CUST_ACCT_REL_DLY_SNAP_SAMPLE",
      "objectType": "DATASET"
    },
    {
      "objectId": "country_list_hive",
      "objectType": "DATASET"
    }
  ],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 131. `WdzDGsV.json`

- **File name:** `WdzDGsV.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/WdzDGsV.json`
- **File type:** `.json`
- **Size:** 372 bytes
- **SHA-256:** `86bd43af05ca7e01d85d7f3b3e64da58dc1f993303d1c93fcaf4d81063e84c50`

````json
{
  "name": "ENT_MO_SUSPC_CARD_ASES",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_MO_SUSPC_CARD_ASES",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_SUSPC_CARD_ASES",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 132. `xgaIzr5.json`

- **File name:** `xgaIzr5.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/xgaIzr5.json`
- **File type:** `.json`
- **Size:** 690 bytes
- **SHA-256:** `ee87d8bb4e91a3fb7444de427554fca1d9347ca800c6a0f955ddbcd9f7d93eb9`

````json
{
  "name": "ENT_DV_TXN_DTL",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_DV_TXN_DTL_SA",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_DV_TXN_DTL_SA",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_DV_TXN_DTL_CA",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_DV_TXN_DTL_CA",
      "objectType": "RECIPE"
    },
    {
      "objectId": "ENT_DV_TXN_DTL",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_DV_TXN_DTL",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 133. `Y04VBpe.json`

- **File name:** `Y04VBpe.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/Y04VBpe.json`
- **File type:** `.json`
- **Size:** 354 bytes
- **SHA-256:** `843fda80e9e13d7d7227ecfd2f832660436e0f33ec5b2940267b0757b6bc6869`

````json
{
  "name": "ENT_ACCT_REV_REF",
  "color": "#C82423",
  "items": [
    {
      "objectId": "ENT_ACCT_REV_REF",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_ACCT_REV_REF",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 134. `Y9rcgwX.json`

- **File name:** `Y9rcgwX.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/Y9rcgwX.json`
- **File type:** `.json`
- **Size:** 366 bytes
- **SHA-256:** `97cab4c97219d191f80c621343c53b6b1a04026050e7c32c71d9abdeda86384c`

````json
{
  "name": "ENT_MO_ACCT_ACTV_SUM",
  "color": "#8C2DA7",
  "items": [
    {
      "objectId": "ENT_MO_ACCT_ACTV_SUM",
      "objectType": "DATASET"
    },
    {
      "objectId": "compute_ENT_MO_ACCT_ACTV_SUM",
      "objectType": "RECIPE"
    }
  ],
  "shared": [],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````

### 135. `ydSCrs9.json`

- **File name:** `ydSCrs9.json`
- **Folder path:** `/aar_project/aar_entities/production/zones`
- **Full path:** `/aar_project/aar_entities/production/zones/ydSCrs9.json`
- **File type:** `.json`
- **Size:** 451 bytes
- **SHA-256:** `62fd6eb7411f56c8e78c9303ef864d645f3bb6e3c417934ebedc92e0ef9ac0b5`

````json
{
  "name": "TEST",
  "color": "#31439C",
  "items": [
    {
      "objectId": "compute_BUSINESS_DATE_CONTROL_HIVE2",
      "objectType": "RECIPE"
    },
    {
      "objectId": "BUSINESS_DATE_CONTROL_HIVE",
      "objectType": "DATASET"
    }
  ],
  "shared": [
    {
      "objectId": "BUSINESS_DATE_CONTROL",
      "objectType": "DATASET"
    }
  ],
  "position": {},
  "tags": [],
  "customFields": {},
  "checklists": {
    "checklists": []
  }
}
````
