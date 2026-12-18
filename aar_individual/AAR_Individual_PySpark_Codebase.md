# AAR Individual PySpark Codebase

> Consolidated source-code reference generated from the complete `aar_individual_pyspark` folder.

## Source

- **Source folder name:** `aar_individual_pyspark`
- **Source folder path:** `/aar_project/aar_individual/aar_individual_pyspark`
- **Generated on:** `2026-12-10`
- **Packages:** `22`
- **Files:** `88`
- **File types:** `22` Python, `44` SQL, `22` JSON

## Folder Structure

```text
aar_individual_pyspark/
├── PKG_AAR_ACCT_ACTV_MO_SNAP/
│   ├── pyspark/
│   │   ├── PKG_AAR_ACCT_ACTV_MO_SNAP.json
│   │   ├── PKG_AAR_ACCT_ACTV_MO_SNAP.py
│   ├── query/
│   │   ├── PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql
│   │   ├── PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql
├── PKG_AAR_CUST_REVIEW_SUMMARY/
│   ├── pyspark/
│   │   ├── PKG_AAR_CUST_REVIEW_SUMMARY.json
│   │   ├── PKG_AAR_CUST_REVIEW_SUMMARY.py
│   ├── query/
│   │   ├── PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql
│   │   ├── PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql
├── PKG_AAR_INDIV_CUST_PROFILE/
│   ├── pyspark/
│   │   ├── PKG_AAR_INDIV_CUST_PROFILE.json
│   │   ├── PKG_AAR_INDIV_CUST_PROFILE.py
│   ├── query/
│   │   ├── PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql
│   │   ├── PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql
├── PKG_ACCT_REV_REF/
│   ├── pyspark/
│   │   ├── PKG_ACCT_REV_REF.json
│   │   ├── PKG_ACCT_REV_REF.py
│   ├── query/
│   │   ├── PKG_ACCT_REV_REF_Begin_Mapping_Command.sql
│   │   ├── PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql
├── PKG_ACCT_RISK_PRFL/
│   ├── pyspark/
│   │   ├── PKG_ACCT_RISK_PRFL.json
│   │   ├── PKG_ACCT_RISK_PRFL.py
│   ├── query/
│   │   ├── PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql
│   │   ├── PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql
├── PKG_CNTPTY_CNSTY_ASES/
│   ├── pyspark/
│   │   ├── PKG_CNTPTY_CNSTY_ASES.json
│   │   ├── PKG_CNTPTY_CNSTY_ASES.py
│   ├── query/
│   │   ├── PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql
│   │   ├── PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql
├── PKG_CUST_ACCT_REL_DLY_SNAP/
│   ├── pyspark/
│   │   ├── PKG_CUST_ACCT_REL_DLY_SNAP.json
│   │   ├── PKG_CUST_ACCT_REL_DLY_SNAP.py
│   ├── query/
│   │   ├── PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql
│   │   ├── PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql
├── PKG_CUST_PRFL_DLY_SNAP/
│   ├── pyspark/
│   │   ├── PKG_CUST_PRFL_DLY_SNAP.json
│   │   ├── PKG_CUST_PRFL_DLY_SNAP.py
│   ├── query/
│   │   ├── PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql
│   │   ├── PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql
├── PKG_CUST_RISK_PRFL/
│   ├── pyspark/
│   │   ├── PKG_CUST_RISK_PRFL.json
│   │   ├── PKG_CUST_RISK_PRFL.py
│   ├── query/
│   │   ├── PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql
│   │   ├── PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql
├── PKG_DLY_ACCT_TXN_SUM/
│   ├── pyspark/
│   │   ├── PKG_DLY_ACCT_TXN_SUM.json
│   │   ├── PKG_DLY_ACCT_TXN_SUM.py
│   ├── query/
│   │   ├── PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql
│   │   ├── PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql
├── PKG_DV_TXN_DTL/
│   ├── pyspark/
│   │   ├── PKG_DV_TXN_DTL.json
│   │   ├── PKG_DV_TXN_DTL.py
│   ├── query/
│   │   ├── PKG_DV_TXN_DTL_Begin_Mapping_Command.sql
│   │   ├── PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql
├── PKG_MO_ACCT_ACTV_SUM/
│   ├── pyspark/
│   │   ├── PKG_MO_ACCT_ACTV_SUM.json
│   │   ├── PKG_MO_ACCT_ACTV_SUM.py
│   ├── query/
│   │   ├── PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql
│   │   ├── PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql
├── PKG_MO_CNTPTY_ACTV_SUM/
│   ├── pyspark/
│   │   ├── PKG_MO_CNTPTY_ACTV_SUM.json
│   │   ├── PKG_MO_CNTPTY_ACTV_SUM.py
│   ├── query/
│   │   ├── PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql
│   │   ├── PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql
├── PKG_MO_REV_ACCT_MTRC/
│   ├── pyspark/
│   │   ├── PKG_MO_REV_ACCT_MTRC.json
│   │   ├── PKG_MO_REV_ACCT_MTRC.py
│   ├── query/
│   │   ├── PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql
│   │   ├── PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql
├── PKG_MO_REV_CNTPTY_TXN_SUM/
│   ├── pyspark/
│   │   ├── PKG_MO_REV_CNTPTY_TXN_SUM.json
│   │   ├── PKG_MO_REV_CNTPTY_TXN_SUM.py
│   ├── query/
│   │   ├── PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql
│   │   ├── PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql
├── PKG_MO_SUSPC_CC_ASES/
│   ├── pyspark/
│   │   ├── PKG_MO_SUSPC_CC_ASES.json
│   │   ├── PKG_MO_SUSPC_CC_ASES.py
│   ├── query/
│   │   ├── PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql
│   │   ├── PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql
├── PKG_MO_SUSPC_LN_HP_ASES/
│   ├── pyspark/
│   │   ├── PKG_MO_SUSPC_LN_HP_ASES.json
│   │   ├── PKG_MO_SUSPC_LN_HP_ASES.py
│   ├── query/
│   │   ├── PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql
│   │   ├── PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql
├── PKG_REMT_TXN_DTL/
│   ├── pyspark/
│   │   ├── PKG_REMT_TXN_DTL.json
│   │   ├── PKG_REMT_TXN_DTL.py
│   ├── query/
│   │   ├── PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql
│   │   ├── PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql
├── PKG_YR_REV_ACCT_MTRC/
│   ├── pyspark/
│   │   ├── PKG_YR_REV_ACCT_MTRC.json
│   │   ├── PKG_YR_REV_ACCT_MTRC.py
│   ├── query/
│   │   ├── PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql
│   │   ├── PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql
├── PKG_YR_REV_CNTPTY_CR_RNK/
│   ├── pyspark/
│   │   ├── PKG_YR_REV_CNTPTY_CR_RNK.json
│   │   ├── PKG_YR_REV_CNTPTY_CR_RNK.py
│   ├── query/
│   │   ├── PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql
│   │   ├── PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql
├── PKG_YR_REV_CNTPTY_DR_RNK/
│   ├── pyspark/
│   │   ├── PKG_YR_REV_CNTPTY_DR_RNK.json
│   │   ├── PKG_YR_REV_CNTPTY_DR_RNK.py
│   ├── query/
│   │   ├── PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql
│   │   ├── PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql
├── PKG_YR_REV_CNTPTY_TXN_SUM/
│   ├── pyspark/
│   │   ├── PKG_YR_REV_CNTPTY_TXN_SUM.json
│   │   ├── PKG_YR_REV_CNTPTY_TXN_SUM.py
│   ├── query/
│   │   ├── PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql
│   │   ├── PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql
```

## Complete File Inventory

| # | Package | Folder | File name | Full path | Size (bytes) |
|---:|---|---|---|---|---:|
| 1 | `PKG_AAR_ACCT_ACTV_MO_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark` | `PKG_AAR_ACCT_ACTV_MO_SNAP.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP.json` | 183 |
| 2 | `PKG_AAR_ACCT_ACTV_MO_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark` | `PKG_AAR_ACCT_ACTV_MO_SNAP.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP.py` | 3242 |
| 3 | `PKG_AAR_ACCT_ACTV_MO_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query` | `PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query/PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql` | 233 |
| 4 | `PKG_AAR_ACCT_ACTV_MO_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query` | `PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query/PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql` | 2225 |
| 5 | `PKG_AAR_CUST_REVIEW_SUMMARY` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark` | `PKG_AAR_CUST_REVIEW_SUMMARY.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark/PKG_AAR_CUST_REVIEW_SUMMARY.json` | 191 |
| 6 | `PKG_AAR_CUST_REVIEW_SUMMARY` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark` | `PKG_AAR_CUST_REVIEW_SUMMARY.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark/PKG_AAR_CUST_REVIEW_SUMMARY.py` | 3243 |
| 7 | `PKG_AAR_CUST_REVIEW_SUMMARY` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query` | `PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query/PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql` | 235 |
| 8 | `PKG_AAR_CUST_REVIEW_SUMMARY` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query` | `PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query/PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql` | 96926 |
| 9 | `PKG_AAR_INDIV_CUST_PROFILE` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark` | `PKG_AAR_INDIV_CUST_PROFILE.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark/PKG_AAR_INDIV_CUST_PROFILE.json` | 187 |
| 10 | `PKG_AAR_INDIV_CUST_PROFILE` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark` | `PKG_AAR_INDIV_CUST_PROFILE.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark/PKG_AAR_INDIV_CUST_PROFILE.py` | 3243 |
| 11 | `PKG_AAR_INDIV_CUST_PROFILE` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query` | `PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query/PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql` | 234 |
| 12 | `PKG_AAR_INDIV_CUST_PROFILE` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query` | `PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query/PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql` | 961 |
| 13 | `PKG_ACCT_REV_REF` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark` | `PKG_ACCT_REV_REF.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark/PKG_ACCT_REV_REF.json` | 147 |
| 14 | `PKG_ACCT_REV_REF` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark` | `PKG_ACCT_REV_REF.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark/PKG_ACCT_REV_REF.py` | 3282 |
| 15 | `PKG_ACCT_REV_REF` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query` | `PKG_ACCT_REV_REF_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query/PKG_ACCT_REV_REF_Begin_Mapping_Command.sql` | 224 |
| 16 | `PKG_ACCT_REV_REF` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query` | `PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query/PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql` | 3299 |
| 17 | `PKG_ACCT_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark` | `PKG_ACCT_RISK_PRFL.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark/PKG_ACCT_RISK_PRFL.json` | 155 |
| 18 | `PKG_ACCT_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark` | `PKG_ACCT_RISK_PRFL.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark/PKG_ACCT_RISK_PRFL.py` | 3235 |
| 19 | `PKG_ACCT_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query` | `PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query/PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql` | 226 |
| 20 | `PKG_ACCT_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query` | `PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query/PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql` | 68336 |
| 21 | `PKG_CNTPTY_CNSTY_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark` | `PKG_CNTPTY_CNSTY_ASES.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark/PKG_CNTPTY_CNSTY_ASES.json` | 167 |
| 22 | `PKG_CNTPTY_CNSTY_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark` | `PKG_CNTPTY_CNSTY_ASES.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark/PKG_CNTPTY_CNSTY_ASES.py` | 3287 |
| 23 | `PKG_CNTPTY_CNSTY_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query` | `PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query/PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql` | 229 |
| 24 | `PKG_CNTPTY_CNSTY_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query` | `PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query/PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql` | 2890 |
| 25 | `PKG_CUST_ACCT_REL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark` | `PKG_CUST_ACCT_REL_DLY_SNAP.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark/PKG_CUST_ACCT_REL_DLY_SNAP.json` | 187 |
| 26 | `PKG_CUST_ACCT_REL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark` | `PKG_CUST_ACCT_REL_DLY_SNAP.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark/PKG_CUST_ACCT_REL_DLY_SNAP.py` | 3292 |
| 27 | `PKG_CUST_ACCT_REL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query` | `PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query/PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql` | 234 |
| 28 | `PKG_CUST_ACCT_REL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query` | `PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query/PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql` | 14132 |
| 29 | `PKG_CUST_PRFL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark` | `PKG_CUST_PRFL_DLY_SNAP.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark/PKG_CUST_PRFL_DLY_SNAP.json` | 171 |
| 30 | `PKG_CUST_PRFL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark` | `PKG_CUST_PRFL_DLY_SNAP.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark/PKG_CUST_PRFL_DLY_SNAP.py` | 3288 |
| 31 | `PKG_CUST_PRFL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query` | `PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query/PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql` | 230 |
| 32 | `PKG_CUST_PRFL_DLY_SNAP` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query` | `PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query/PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql` | 10280 |
| 33 | `PKG_CUST_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark` | `PKG_CUST_RISK_PRFL.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark/PKG_CUST_RISK_PRFL.json` | 155 |
| 34 | `PKG_CUST_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark` | `PKG_CUST_RISK_PRFL.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark/PKG_CUST_RISK_PRFL.py` | 3284 |
| 35 | `PKG_CUST_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query` | `PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query/PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql` | 226 |
| 36 | `PKG_CUST_RISK_PRFL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query` | `PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query/PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql` | 16557 |
| 37 | `PKG_DLY_ACCT_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark` | `PKG_DLY_ACCT_TXN_SUM.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark/PKG_DLY_ACCT_TXN_SUM.json` | 163 |
| 38 | `PKG_DLY_ACCT_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark` | `PKG_DLY_ACCT_TXN_SUM.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark/PKG_DLY_ACCT_TXN_SUM.py` | 3237 |
| 39 | `PKG_DLY_ACCT_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query` | `PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query/PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql` | 228 |
| 40 | `PKG_DLY_ACCT_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query` | `PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query/PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql` | 4540 |
| 41 | `PKG_DV_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark` | `PKG_DV_TXN_DTL.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark/PKG_DV_TXN_DTL.json` | 139 |
| 42 | `PKG_DV_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark` | `PKG_DV_TXN_DTL.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark/PKG_DV_TXN_DTL.py` | 3280 |
| 43 | `PKG_DV_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query` | `PKG_DV_TXN_DTL_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query/PKG_DV_TXN_DTL_Begin_Mapping_Command.sql` | 222 |
| 44 | `PKG_DV_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query` | `PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query/PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql` | 86223 |
| 45 | `PKG_MO_ACCT_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark` | `PKG_MO_ACCT_ACTV_SUM.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark/PKG_MO_ACCT_ACTV_SUM.json` | 163 |
| 46 | `PKG_MO_ACCT_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark` | `PKG_MO_ACCT_ACTV_SUM.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark/PKG_MO_ACCT_ACTV_SUM.py` | 3286 |
| 47 | `PKG_MO_ACCT_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query` | `PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query/PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql` | 228 |
| 48 | `PKG_MO_ACCT_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query` | `PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query/PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql` | 1687 |
| 49 | `PKG_MO_CNTPTY_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark` | `PKG_MO_CNTPTY_ACTV_SUM.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark/PKG_MO_CNTPTY_ACTV_SUM.json` | 171 |
| 50 | `PKG_MO_CNTPTY_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark` | `PKG_MO_CNTPTY_ACTV_SUM.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark/PKG_MO_CNTPTY_ACTV_SUM.py` | 3288 |
| 51 | `PKG_MO_CNTPTY_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query` | `PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query/PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql` | 230 |
| 52 | `PKG_MO_CNTPTY_ACTV_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query` | `PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query/PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql` | 6791 |
| 53 | `PKG_MO_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark` | `PKG_MO_REV_ACCT_MTRC.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark/PKG_MO_REV_ACCT_MTRC.json` | 163 |
| 54 | `PKG_MO_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark` | `PKG_MO_REV_ACCT_MTRC.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark/PKG_MO_REV_ACCT_MTRC.py` | 3237 |
| 55 | `PKG_MO_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query` | `PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query/PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql` | 228 |
| 56 | `PKG_MO_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query` | `PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query/PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql` | 47119 |
| 57 | `PKG_MO_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark` | `PKG_MO_REV_CNTPTY_TXN_SUM.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark/PKG_MO_REV_CNTPTY_TXN_SUM.json` | 183 |
| 58 | `PKG_MO_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark` | `PKG_MO_REV_CNTPTY_TXN_SUM.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark/PKG_MO_REV_CNTPTY_TXN_SUM.py` | 3291 |
| 59 | `PKG_MO_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query` | `PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query/PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql` | 233 |
| 60 | `PKG_MO_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query` | `PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query/PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql` | 5188 |
| 61 | `PKG_MO_SUSPC_CC_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark` | `PKG_MO_SUSPC_CC_ASES.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark/PKG_MO_SUSPC_CC_ASES.json` | 163 |
| 62 | `PKG_MO_SUSPC_CC_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark` | `PKG_MO_SUSPC_CC_ASES.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark/PKG_MO_SUSPC_CC_ASES.py` | 3286 |
| 63 | `PKG_MO_SUSPC_CC_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query` | `PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query/PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql` | 228 |
| 64 | `PKG_MO_SUSPC_CC_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query` | `PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query/PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql` | 6607 |
| 65 | `PKG_MO_SUSPC_LN_HP_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark` | `PKG_MO_SUSPC_LN_HP_ASES.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark/PKG_MO_SUSPC_LN_HP_ASES.json` | 175 |
| 66 | `PKG_MO_SUSPC_LN_HP_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark` | `PKG_MO_SUSPC_LN_HP_ASES.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark/PKG_MO_SUSPC_LN_HP_ASES.py` | 3289 |
| 67 | `PKG_MO_SUSPC_LN_HP_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query` | `PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query/PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql` | 231 |
| 68 | `PKG_MO_SUSPC_LN_HP_ASES` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query` | `PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query/PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql` | 8716 |
| 69 | `PKG_REMT_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark` | `PKG_REMT_TXN_DTL.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark/PKG_REMT_TXN_DTL.json` | 147 |
| 70 | `PKG_REMT_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark` | `PKG_REMT_TXN_DTL.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark/PKG_REMT_TXN_DTL.py` | 3282 |
| 71 | `PKG_REMT_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query` | `PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query/PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql` | 224 |
| 72 | `PKG_REMT_TXN_DTL` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query` | `PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query/PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql` | 7992 |
| 73 | `PKG_YR_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark` | `PKG_YR_REV_ACCT_MTRC.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark/PKG_YR_REV_ACCT_MTRC.json` | 163 |
| 74 | `PKG_YR_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark` | `PKG_YR_REV_ACCT_MTRC.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark/PKG_YR_REV_ACCT_MTRC.py` | 3237 |
| 75 | `PKG_YR_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query` | `PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query/PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql` | 228 |
| 76 | `PKG_YR_REV_ACCT_MTRC` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query` | `PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query/PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql` | 17640 |
| 77 | `PKG_YR_REV_CNTPTY_CR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark` | `PKG_YR_REV_CNTPTY_CR_RNK.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark/PKG_YR_REV_CNTPTY_CR_RNK.json` | 179 |
| 78 | `PKG_YR_REV_CNTPTY_CR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark` | `PKG_YR_REV_CNTPTY_CR_RNK.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark/PKG_YR_REV_CNTPTY_CR_RNK.py` | 3290 |
| 79 | `PKG_YR_REV_CNTPTY_CR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query` | `PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query/PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql` | 232 |
| 80 | `PKG_YR_REV_CNTPTY_CR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query` | `PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query/PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql` | 7158 |
| 81 | `PKG_YR_REV_CNTPTY_DR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark` | `PKG_YR_REV_CNTPTY_DR_RNK.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark/PKG_YR_REV_CNTPTY_DR_RNK.json` | 179 |
| 82 | `PKG_YR_REV_CNTPTY_DR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark` | `PKG_YR_REV_CNTPTY_DR_RNK.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark/PKG_YR_REV_CNTPTY_DR_RNK.py` | 3290 |
| 83 | `PKG_YR_REV_CNTPTY_DR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query` | `PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query/PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql` | 232 |
| 84 | `PKG_YR_REV_CNTPTY_DR_RNK` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query` | `PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query/PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql` | 7502 |
| 85 | `PKG_YR_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark` | `PKG_YR_REV_CNTPTY_TXN_SUM.json` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark/PKG_YR_REV_CNTPTY_TXN_SUM.json` | 183 |
| 86 | `PKG_YR_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark` | `PKG_YR_REV_CNTPTY_TXN_SUM.py` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark/PKG_YR_REV_CNTPTY_TXN_SUM.py` | 3291 |
| 87 | `PKG_YR_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query` | `PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query/PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql` | 233 |
| 88 | `PKG_YR_REV_CNTPTY_TXN_SUM` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query` | `PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql` | `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query/PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql` | 2100 |

---

## Source Files

## PKG_AAR_ACCT_ACTV_MO_SNAP

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP`

### PKG_AAR_ACCT_ACTV_MO_SNAP.json

- **File name:** `PKG_AAR_ACCT_ACTV_MO_SNAP.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP.json`
- **File type:** `JSON`
- **Size:** `183` bytes

```json
{
    "Begin_Mapping_Command": "PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql",
    "Load_AAR_ACCT_ACTV_MO_SNAP": "PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql"
}
```

### PKG_AAR_ACCT_ACTV_MO_SNAP.py

- **File name:** `PKG_AAR_ACCT_ACTV_MO_SNAP.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP.py`
- **File type:** `PY`
- **Size:** `3242` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_AAR_ACCT_ACTV_MO_SNAP' 
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql

- **File name:** `PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query/PKG_AAR_ACCT_ACTV_MO_SNAP_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `233` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`AAR_ACCT_ACTV_MO_SNAP` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql

- **File name:** `PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_ACCT_ACTV_MO_SNAP/query/PKG_AAR_ACCT_ACTV_MO_SNAP_Load_AAR_ACCT_ACTV_MO_SNAP.sql`
- **File type:** `SQL`
- **Size:** `2225` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","aar_acct_actv_mo_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(dep_amt AS DECIMAL(18,6)) dep_amt,
    CAST(dep_cnt AS BIGINT) dep_cnt,
    CAST(wdrw_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(wdrw_cnt AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(desc AS STRING) desc,
    CAST(tot_cnt AS BIGINT) tot_cnt,
    CAST(tot_amt AS DECIMAL(18,6)) tot_amt,
    CAST(cat AS STRING) cat,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","mo_acct_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

UNION ALL

SELECT 
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(dep_amt AS DECIMAL(18,6)) dep_amt,
    CAST(dep_cnt AS BIGINT) dep_cnt,
    CAST(wdrw_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(wdrw_cnt AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(desc AS STRING) desc,
    CAST(tot_cnt AS BIGINT) tot_cnt,
    CAST(tot_amt AS DECIMAL(18,6)) tot_amt,
    CAST(cat AS STRING) cat,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","mo_cntpty_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
```

## PKG_AAR_CUST_REVIEW_SUMMARY

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY`

### PKG_AAR_CUST_REVIEW_SUMMARY.json

- **File name:** `PKG_AAR_CUST_REVIEW_SUMMARY.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark/PKG_AAR_CUST_REVIEW_SUMMARY.json`
- **File type:** `JSON`
- **Size:** `191` bytes

```json
{
    "Begin_Mapping_Command": "PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql",
    "Load_AAR_CUST_REVIEW_SUMMARY": "PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql"
}
```

### PKG_AAR_CUST_REVIEW_SUMMARY.py

- **File name:** `PKG_AAR_CUST_REVIEW_SUMMARY.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/pyspark/PKG_AAR_CUST_REVIEW_SUMMARY.py`
- **File type:** `PY`
- **Size:** `3243` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_AAR_CUST_REVIEW_SUMMARY'
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql

- **File name:** `PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query/PKG_AAR_CUST_REVIEW_SUMMARY_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `235` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`AAR_CUST_REVIEW_SUMMARY` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql

- **File name:** `PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_CUST_REVIEW_SUMMARY/query/PKG_AAR_CUST_REVIEW_SUMMARY_Load_AAR_CUST_REVIEW_SUMMARY.sql`
- **File type:** `SQL`
- **Size:** `96926` bytes

```sql
WITH cust_acct AS (
    SELECT
        -- CUST
        c.cal_dt,
        c.gcif,
        c.ucif,
        c.wrkf_id,
        c.cust_id,
        c.rview_prd,
        `tot_rview_mo`,
        c.prod_hldng_type AS prod_hldng,
        nm,
        dob,
        age,
        incm_rng_desc,
        occp,
        occp_sectr,
        emplr,
        `mm2h_ind`,
        `drmt_cust_ind`,
        sal_src,
        sal_mtch_by,
        ltst_txn_dt,
        tot_sal_txn_cnt,
        sal_ern_ind,
        `cust_whitelst_ind`,
    	
        -- ACCT
        acct_num,
        frm_acct_num,
        a.prod_hldng_type,
        rview_mo,
        mo_sal,
        anl_sal,
        
        -- BR
        tot_yrly_cr_amt,
    	tot_yrly_clean_cr_amt,
    	clean_yrly_dep_cnt,
    	max_yrly_cntpty_dr_cnt,
    	cntpty_dr_cnt_rank_list,
    	tot_yrly_cash_cr_amt,
    	tot_cash_rltd_wdrw_amt,
    	tot_chq_dep_amt,
    	tot_chq_wdrw_amt,
    	unrec_ratio,
    	tot_yrly_cash_dep_in_rng_amt,
    	tot_yrly_cash_dep_in_rng_cnt,
    	uniq_cntpty_cr_cnt,
    	cntpty_cr_cnt_rank_list,
    	tot_yrly_ewlt_cr_amt,
    	tot_yrly_ewlt_cr_cnt,
    	tot_yrly_ewlt_dr_amt,
    	tot_yrly_ewlt_dr_cnt,
    	incm_recency_ind,
    	whitelst_salr_ind,
    	sens_gmbl_man_ind,
    	sens_mony_lend_ind,
    	sens_tf_ind,
    	max_mo_cr_amt,
    	max_mo_dr_amt,
    	hr_ctry_ind,
    	hr_ctry_list,
    	active_acct_txn_cnt,
    	acct_txn_cnt,
    	drmt_acct_ind,
    	bank_init_man_drmt_ind,
    	tot_mo_cust_cr_cnt,
    	tot_mo_cust_dr_cnt,
    	tot_mo_cust_salr_cr_cnt,
    	tot_mo_cust_rcur_dr_cnt,
    	jnt_acct_ind,
    	fl_1_clean_cr_ratio,
    	fl_1_top_clean_dep,
    	fl_2_spike_cr_amt_list,
    	fl_2_spike_cr_ratio,
    	fl_2_spike_cr_mo_list,
    	fl_3_spike_dr_mo_list,
    	fl_5_me_jump_mo_list,
    	fl_6_high_me_bal_vs_incm_mo,
    	fl_6_me_bal_vs_incm_ratio,
    	fl_6_high_me_bal_vs_incm_prev_mo,
    	fl_7_cash_vs_sal_ratio,
    	fl_8_cash_wdrw_vs_dep_ratio,
    	fl_9_chq_vs_sal_ratio,
    	fl_10_chq_wdrw_vs_dep_ratio,
    	fl_12_cash_dep_cnt_list,
    	fl_12_cash_dep_mo_list,
    	fl_13_immdt_wdrw_amt_list,
    	fl_13_immdt_wdrw_mo_list,
    	fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    	fl_15_frgn_tt_cr_mo_list,
    	fl_15_frgn_tt_cr_kywd_list,
    	fl_16_frgn_tt_dr_mo_list,
    	fl_16_frgn_tt_dr_kywd_list,
    	fl_18_high_days_small_dep_cnt,
    	fl_18_high_days_small_dep_list,
    	fl_21_abnml_ewlt_inflw_mo_list,
    	fl_22_abnml_ewlt_outflw_mo_list,
    
    	-- BR
    	fl_busn_rule_acct_1_yes,
    	fl_busn_rule_acct_1_no,
    	fl_busn_rule_acct_2_yes,
    	fl_busn_rule_acct_2_no,
    	fl_busn_rule_acct_3_yes,
    	fl_busn_rule_acct_3_no,
    	fl_busn_rule_acct_4_yes,
    	fl_busn_rule_acct_4_no,
    	fl_busn_rule_acct_4a_yes,
    	fl_busn_rule_acct_4b_yes,
    	fl_busn_rule_acct_4c_yes,
    	fl_busn_rule_acct_4d_yes,
    	fl_busn_rule_acct_4e_yes,
    	fl_busn_rule_acct_4f_yes,
    	fl_busn_rule_acct_5_yes,
    	fl_busn_rule_acct_5_no,
    	fl_busn_rule_acct_6_yes,
    	fl_busn_rule_acct_6_no,
    	fl_busn_rule_acct_7_yes,
    	fl_busn_rule_acct_7_no,
    	fl_busn_rule_acct_8_yes,
    	fl_busn_rule_acct_8_no,
    	fl_busn_rule_acct_9_yes,
    	fl_busn_rule_acct_9_no,
    	fl_busn_rule_acct_10_yes,
    	fl_busn_rule_acct_10_no,
    	fl_busn_rule_acct_11_yes,
    	fl_busn_rule_acct_11_no,
    	fl_busn_rule_acct_12_yes,
    	fl_busn_rule_acct_12_no,
    	fl_busn_rule_acct_13_yes,
    	fl_busn_rule_acct_13_no,
    	fl_busn_rule_acct_14_yes,
    	fl_busn_rule_acct_14_no,
    	fl_busn_rule_acct_15_yes,
    	fl_busn_rule_acct_15_no,
    	fl_busn_rule_acct_16_yes,
    	fl_busn_rule_acct_16_no,
    	fl_busn_rule_acct_17_yes,
    	fl_busn_rule_acct_17_no,
    	fl_busn_rule_acct_18_yes,
    	fl_busn_rule_acct_18_no,
    	fl_busn_rule_acct_19_yes,
    	fl_busn_rule_acct_19_no,
    	fl_busn_rule_acct_20_yes,
    	fl_busn_rule_acct_20_no,
    	fl_busn_rule_acct_21_yes,
    	fl_busn_rule_acct_21_no,
    	fl_busn_rule_acct_22_yes,
    	fl_busn_rule_acct_22_no,
    	
    	--WL
    	fl_whitelst_1_low_rsk_cust,
    	fl_whitelst_2_bnk_init_txn,
    	fl_whitelst_3_min_actv,
    	fl_whitelst_4_rcur_util,
    	fl_whitelst_5_jnt_acct,
    
    	-- OOS
    	fl_oos_suspc_cc_yes,
    	fl_oos_suspc_cc_no,
    	fl_oos_fd_yes,
    	fl_oos_fd_no,
    	fl_oos_suspc_ln_yes,
    	fl_oos_suspc_ln_no,
    	fl_oos_suspc_hp_yes,
    	fl_oos_suspc_hp_no,
    	fl_oos_cr_lmt_amt,
    	fl_oos_curr_bal_amt,
    	fl_oos_pct_bal_chg
    
    FROM
    (
        SELECT 
            cal_dt,
    		gcif,
    		ucif,
    		wrkf_id,
    		cust_id,
    		rview_prd,
    		acct_num,
    		frm_acct_num,
    		prod_hldng_type,
    		rview_mo,
    		mo_sal,
    		anl_sal,
    		tot_yrly_cr_amt,
    		tot_yrly_clean_cr_amt,
    		clean_yrly_dep_cnt,
    		max_yrly_cntpty_dr_cnt,
    		cntpty_dr_cnt_rank_list,
    		tot_yrly_cash_cr_amt,
    		tot_cash_rltd_wdrw_amt,
    		tot_chq_dep_amt,
    		tot_chq_wdrw_amt,
    		unrec_ratio,
    		tot_yrly_cash_dep_in_rng_amt,
    		tot_yrly_cash_dep_in_rng_cnt,
    		uniq_cntpty_cr_cnt,
    		cntpty_cr_cnt_rank_list,
    		tot_yrly_ewlt_cr_amt,
    		tot_yrly_ewlt_cr_cnt,
    		tot_yrly_ewlt_dr_amt,
    		tot_yrly_ewlt_dr_cnt,
    		incm_recency_ind,
    		whitelst_salr_ind,
    		sens_gmbl_man_ind,
    		sens_mony_lend_ind,
    		sens_tf_ind,
    		max_mo_cr_amt,
    		max_mo_dr_amt,
    		hr_ctry_ind,
    		hr_ctry_list,
    		active_acct_txn_cnt,
    		acct_txn_cnt,
    		drmt_acct_ind,
    		bank_init_man_drmt_ind,
    		tot_mo_cust_cr_cnt,
    		tot_mo_cust_dr_cnt,
    		tot_mo_cust_salr_cr_cnt,
    		tot_mo_cust_rcur_dr_cnt,
    		jnt_acct_ind,
    		tot_rview_mo,
    		fl_1_clean_cr_ratio,
    		fl_1_top_clean_dep,
    		fl_2_spike_cr_amt_list,
    		fl_2_spike_cr_ratio,
    		fl_2_spike_cr_mo_list,
    		fl_3_spike_dr_mo_list,
    		fl_5_me_jump_mo_list,
    		fl_6_high_me_bal_vs_incm_mo,
    		fl_6_me_bal_vs_incm_ratio,
    		fl_6_high_me_bal_vs_incm_prev_mo,
    		fl_7_cash_vs_sal_ratio,
    		fl_8_cash_wdrw_vs_dep_ratio,
    		fl_9_chq_vs_sal_ratio,
    		fl_10_chq_wdrw_vs_dep_ratio,
    		fl_12_cash_dep_cnt_list,
    		fl_12_cash_dep_mo_list,
    		fl_13_immdt_wdrw_amt_list,
    		fl_13_immdt_wdrw_mo_list,
    		fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    		fl_15_frgn_tt_cr_mo_list,
    		fl_15_frgn_tt_cr_kywd_list,
    		fl_16_frgn_tt_dr_mo_list,
    		fl_16_frgn_tt_dr_kywd_list,
    		fl_18_high_days_small_dep_cnt,
    		fl_18_high_days_small_dep_list,
    		fl_21_abnml_ewlt_inflw_mo_list,
    		fl_22_abnml_ewlt_outflw_mo_list,
    		fl_busn_rule_acct_1_yes,
    		fl_busn_rule_acct_1_no,
    		fl_busn_rule_acct_2_yes,
    		fl_busn_rule_acct_2_no,
    		fl_busn_rule_acct_3_yes,
    		fl_busn_rule_acct_3_no,
    		fl_busn_rule_acct_4_yes,
    		fl_busn_rule_acct_4_no,
    		fl_busn_rule_acct_4a_yes,
    		fl_busn_rule_acct_4b_yes,
    		fl_busn_rule_acct_4c_yes,
    		fl_busn_rule_acct_4d_yes,
    		fl_busn_rule_acct_4e_yes,
    		fl_busn_rule_acct_4f_yes,
    		fl_busn_rule_acct_5_yes,
    		fl_busn_rule_acct_5_no,
    		fl_busn_rule_acct_6_yes,
    		fl_busn_rule_acct_6_no,
    		fl_busn_rule_acct_7_yes,
    		fl_busn_rule_acct_7_no,
    		fl_busn_rule_acct_8_yes,
    		fl_busn_rule_acct_8_no,
    		fl_busn_rule_acct_9_yes,
    		fl_busn_rule_acct_9_no,
    		fl_busn_rule_acct_10_yes,
    		fl_busn_rule_acct_10_no,
    		fl_busn_rule_acct_11_yes,
    		fl_busn_rule_acct_11_no,
    		fl_busn_rule_acct_12_yes,
    		fl_busn_rule_acct_12_no,
    		fl_busn_rule_acct_13_yes,
    		fl_busn_rule_acct_13_no,
    		fl_busn_rule_acct_14_yes,
    		fl_busn_rule_acct_14_no,
    		fl_busn_rule_acct_15_yes,
    		fl_busn_rule_acct_15_no,
    		fl_busn_rule_acct_16_yes,
    		fl_busn_rule_acct_16_no,
    		fl_busn_rule_acct_17_yes,
    		fl_busn_rule_acct_17_no,
    		fl_busn_rule_acct_18_yes,
    		fl_busn_rule_acct_18_no,
    		fl_busn_rule_acct_19_yes,
    		fl_busn_rule_acct_19_no,
    		fl_busn_rule_acct_20_yes,
    		fl_busn_rule_acct_20_no,
    		fl_busn_rule_acct_21_yes,
    		fl_busn_rule_acct_21_no,
    		fl_busn_rule_acct_22_yes,
    		fl_busn_rule_acct_22_no,
    
    		fl_oos_suspc_cc_yes,
    		fl_oos_suspc_cc_no,
    		fl_oos_fd_yes,
    		fl_oos_fd_no,
    		fl_oos_suspc_ln_yes,
    		fl_oos_suspc_ln_no,
    		fl_oos_suspc_hp_yes,
    		fl_oos_suspc_hp_no,
    		fl_oos_cr_lmt_amt,
    		fl_oos_curr_bal_amt,
    		fl_oos_pct_bal_chg
        FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        AND `rview_mo` = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}-{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
    ) a
    INNER JOIN
    (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            rview_prd,
            prod_hldng_type,
            nm,
            dob,
            age,
            incm_rng_desc,
            occp,
            occp_sectr,
            emplr,
            `mm2h_ind`,
            drmt_cust_ind,
            `cust_whitelst_ind`,
            sal_src,
            sal_mtch_by,
            ltst_txn_dt,
            tot_sal_txn_cnt,
            sal_ern_ind,
            fl_whitelst_1_low_rsk_cust,
    		fl_whitelst_2_bnk_init_txn,
    		fl_whitelst_3_min_actv,
    		fl_whitelst_4_rcur_util,
    		fl_whitelst_5_jnt_acct
        FROM getObjectName("L","cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) c
    ON a.gcif = c.gcif
),
wrtup AS (
    SELECT
        id,
        `cat`,
        `grnlt`,
        param_no,
        `param_nm`,
        fl,
        sub_fl,
        `br_strong_prdct`,
        `trigr_col`,
        `trigr_val`,
        `sts`,
        `scrp`,
        `dec_place`,
        `fl_wrtup`,
        gos,
        `oos_cncld`
    FROM getObjectName("L","s943015_aar_ref_writeup","BDC_Hive.my_eprd_tb_stg","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
),
gen_rl AS (
    SELECT
    	generated_rule.gcif,
        MAX(generated_rule.ucif) AS ucif,
    	MAX(generated_rule.`wrkf_id`) AS `wrkf_id`,
        MAX(generated_rule.`nm`) AS nm,
        MAX(generated_rule.`dob`) AS `dob`,
        MAX(generated_rule.`age`) AS `age`,
        MAX(generated_rule.`incm_rng_desc`) AS `incm_rng_desc`,
        MAX(generated_rule.`occp`) AS `occp`,
        MAX(generated_rule.`occp_sectr`) AS `occp_sectr`,
        MAX(generated_rule.`emplr`) AS `emplr`,
        MAX(generated_rule.`mm2h_ind`) AS `mm2h`,
        MAX(generated_rule.`drmt_cust_ind`) AS `is_drmt_cust`,
        MAX(generated_rule.`cust_whitelst_ind`) AS `is_cust_wl`,
    	MAX(generated_rule.`prod_hldng`) AS `prod_hldng`,
    	MAX(generated_rule.`drmt_acct_ind`) AS is_drmt_acct,
    	generated_rule.acct_num,
    	MAX(generated_rule.`frm_acct_num`) AS formatted_acct_num,
        MAX(generated_rule.`prod_hldng_type`) AS `prod_hldng_type`,
    	MAX(generated_rule.sal_mtch_by) AS sal_mtch_by,
    	MAX(generated_rule.sal_src) AS sal_src,
    	MAX(generated_rule.sal_ern_ind) AS sal_ern_ind,
        MAX(generated_rule.`rview_mo`) AS `rview_mo`,
    	MAX(generated_rule.rview_prd) AS rview_prd, 
        MAX(generated_rule.`tot_rview_mo`) AS `tot_rview_mo`,
    	MAX(generated_rule.`tot_sal_txn_cnt`) AS tot_sal_tran_cnt,
    	MAX(generated_rule.`ltst_txn_dt`) AS ltst_tran_dt,
    	generated_rule.`cat`,
    	generated_rule.`sts`,
    	generated_rule.flag,
    	generated_rule.sub_flag,
    	generated_rule.flag_writeup,
        generated_rule.`br_strong_prdct`,
    	generated_rule.gos,
    	generated_rule.`oos_cncld`,
    
    	MIN(generated_rule.id) AS piece_sort_id,
    
    	CASE
    		WHEN generated_rule.`cat` = 'WL'
    			 AND generated_rule.`sts` = 'flagged'
    			THEN '[WHITELIST]'
    
    		WHEN generated_rule.`cat` = 'DM'
    			THEN ''
    
    		WHEN generated_rule.`sts` = 'flagged'
    			THEN '[RED FLAG]'
    
    		WHEN generated_rule.`sts` = 'neutral'
    			THEN '[NORMAL]'
    
    		ELSE '[NORMAL]'
    	END AS comment_tag,
    
    	CASE
    		WHEN generated_rule.`cat` = 'WL'
    			 AND generated_rule.`sts` = 'flagged'
    			THEN 1
    		
    		WHEN generated_rule.`cat` = 'DM'
    			THEN 2
    
    		WHEN generated_rule.`sts` = 'flagged'
    			THEN 3
    
    		WHEN generated_rule.`sts` = 'neutral'
    			THEN 4
    
    		ELSE 9
    	END AS tag_priority,
    
    	CASE
    		WHEN generated_rule.`cat` = 'OOS'
    			THEN CONCAT
    			(
    				'(',
    				MAX(generated_rule.`prod_hldng_type`),
    				'): ',
    				REGEXP_REPLACE
    				(
    					CONCAT_WS
    					(
    						' ',
    						SORT_ARRAY
    						(
    							COLLECT_LIST
    							(
    								CONCAT
    								(
    									LPAD(CAST(generated_rule.id AS STRING), 5, '0'),
    									'#@#',
    									generated_rule.generated_script
    								)
    							)
    						)
    					),
    					'(^| )[0-9]{{5}}#@#',
    					'$1'
    				)
    			)
    
    		ELSE REGEXP_REPLACE
    		(
    			CONCAT_WS
    			(
    				' ',
    				SORT_ARRAY
    				(
    					COLLECT_LIST
    					(
    						CONCAT
    						(
    							LPAD(CAST(generated_rule.id AS STRING), 5, '0'),
    							'#@#',
    							generated_rule.generated_script
    						)
    					)
    				)
    			),
    			'(^| )[0-9]{{5}}#@#',
    			'$1'
    		)
    	END AS piece_text
    FROM
    	(
    		SELECT
                --CUST info
    			s.`gcif`,
                s.`ucif`,
                s.`nm`,
                s.`age`,
                s.`dob`,
                s.`incm_rng_desc`,
                s.`occp`,
                s.`occp_sectr`,
                s.`emplr`,
                s.`mm2h_ind`,
                s.`prod_hldng`,
                s.`drmt_cust_ind`,
                s.`cust_whitelst_ind`,
                s.`sal_mtch_by`,
                s.`sal_src`,
                s.`sal_ern_ind`,
                s.`tot_sal_txn_cnt`,
                s.`rview_mo`,
                s.`rview_prd`,
                s.`tot_rview_mo`,
                s.`ltst_txn_dt`,
            
                -- ACCT info
                --s.`cal_dt`,
                s.`wrkf_id`,
                s.`prod_hldng_type`,
                s.`drmt_acct_ind`,
                s.`acct_num`,
                s.`frm_acct_num`,
                
                -- RULE info
    			w.id,
    			w.`cat`,
    			w.`grnlt`,
    			w.param_no,
    			w.`param_nm`,
    			w.fl AS flag,
    			w.sub_fl AS sub_flag,
                w.`br_strong_prdct`,
    			w.`trigr_col`,
    			w.`trigr_val`,
    			w.`sts`,
    			w.`scrp`,
    			w.`dec_place` AS dec_places,
    			w.`fl_wrtup` AS flag_writeup,
    			w.gos,
    			w.`oos_cncld`,
    
    			CASE
    				WHEN w.param_nm IS NULL
    					 OR TRIM(w.param_nm) = ''
    					 OR w.scrp NOT LIKE '%<<%'
    					THEN w.scrp
    
    				ELSE REGEXP_REPLACE
    				(
    					w.scrp,
						CONCAT('\\<\\<', w.param_nm, '\\>\\>'),
    					CASE
    						WHEN p.param_value IS NULL
    							 OR TRIM(p.param_value) = ''
    							THEN ''
    
    						WHEN w.`dec_place` = 'AMOUNT_2DP'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.00) AS DOUBLE), 2)
    
    						WHEN w.`dec_place` = 'PERCENT_2DP'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.00) AS DOUBLE) * 100, 2)
    
    						WHEN w.`dec_place` = 'RATIO'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.00) AS DOUBLE), 2)
    
    						WHEN w.`dec_place` = 'RATIO_1DP'
    							THEN FORMAT_NUMBER(CAST(COALESCE(p.param_value, 0.0) AS DOUBLE), 1)
    
    						ELSE CAST(p.param_value AS STRING)
    					END
    				)
    			END AS generated_script
    		--FROM `dataiku_db`.`aar_individual_account_fs` s
            FROM 
            (
                SELECT
                    --CUST info
                    a.`gcif`,
                    a.`ucif`,
                    a.`nm`,
                    a.`age`,
                    a.`dob`,
                    a.`incm_rng_desc`,
                    a.`occp`,
                    a.`occp_sectr`,
                    a.`emplr`,
                    a.`mm2h_ind`,
                    a.`prod_hldng`,
                    a.drmt_cust_ind,
                    a.`cust_whitelst_ind`,
                    a.`sal_mtch_by`,
                    a.`sal_src`,
                    a.`sal_ern_ind`,
                    a.`tot_sal_txn_cnt`,
                    a.`rview_mo`,
                    a.`rview_prd`,
                    a.`tot_rview_mo`,
                    a.`ltst_txn_dt`,
    
                    -- ACCT info
                    --a.`cal_dt`,
                    a.`wrkf_id`,
                    a.`prod_hldng_type`,
                    a.drmt_acct_ind,
                    a.`acct_num`,
                    a.`frm_acct_num`
                
                FROM cust_acct a    
            ) s
    
    		INNER JOIN
    		(
    			SELECT
    				t_base.gcif,
    				t_base.acct_num,
    				t_base.frm_acct_num,
    				t.trigger_col_name,
    				t.trigger_col_value
                FROM 
                (
                    SELECT
                        a.gcif,
                        a.acct_num,
                        a.frm_acct_num,
                    
                        a.drmt_acct_ind,
                    
                        a.fl_busn_rule_acct_1_yes,
                        a.fl_busn_rule_acct_2_yes,
                        a.fl_busn_rule_acct_3_yes,
                        a.fl_busn_rule_acct_4a_yes,
                        a.fl_busn_rule_acct_4b_yes,
                        a.fl_busn_rule_acct_4c_yes,
                        a.fl_busn_rule_acct_4d_yes,
                        a.fl_busn_rule_acct_4e_yes,
                        a.fl_busn_rule_acct_4f_yes,
                        a.fl_busn_rule_acct_5_yes,
                        a.fl_busn_rule_acct_6_yes,
                        a.fl_busn_rule_acct_7_yes,
                        a.fl_busn_rule_acct_8_yes,
                        a.fl_busn_rule_acct_9_yes,
                        a.fl_busn_rule_acct_10_yes,
                        a.fl_busn_rule_acct_11_yes,
                        a.fl_busn_rule_acct_12_yes,
                        a.fl_busn_rule_acct_13_yes,
                        a.fl_busn_rule_acct_14_yes,
                        a.fl_busn_rule_acct_15_yes,
                        a.fl_busn_rule_acct_16_yes,
                        a.fl_busn_rule_acct_17_yes,
                        a.fl_busn_rule_acct_18_yes,
                        a.fl_busn_rule_acct_19_yes,
                        a.fl_busn_rule_acct_20_yes,
                        a.fl_busn_rule_acct_21_yes,
                        a.fl_busn_rule_acct_22_yes,
    
                        a.fl_busn_rule_acct_1_no,
                        a.fl_busn_rule_acct_2_no,
                        a.fl_busn_rule_acct_3_no,
                        a.fl_busn_rule_acct_4_no,
                        a.fl_busn_rule_acct_5_no,
                        a.fl_busn_rule_acct_6_no,
                        a.fl_busn_rule_acct_7_no,
                        a.fl_busn_rule_acct_8_no,
                        a.fl_busn_rule_acct_9_no,
                        a.fl_busn_rule_acct_10_no,
                        a.fl_busn_rule_acct_11_no,
                        a.fl_busn_rule_acct_12_no,
                        a.fl_busn_rule_acct_13_no,
                        a.fl_busn_rule_acct_14_no,
                        a.fl_busn_rule_acct_15_no,
                        a.fl_busn_rule_acct_16_no,
                        a.fl_busn_rule_acct_17_no,
                        a.fl_busn_rule_acct_18_no,
                        a.fl_busn_rule_acct_19_no,
                        a.fl_busn_rule_acct_20_no,
                        a.fl_busn_rule_acct_21_no,
                        a.fl_busn_rule_acct_22_no,
    
                        a.fl_whitelst_1_low_rsk_cust,
                        a.fl_whitelst_2_bnk_init_txn,
                        a.fl_whitelst_3_min_actv,
                        a.fl_whitelst_4_rcur_util,
                        a.fl_whitelst_5_jnt_acct,
    
                        a.fl_oos_suspc_hp_yes,
                        a.fl_oos_suspc_ln_yes,
                        a.fl_oos_suspc_cc_yes,
                        a.fl_oos_fd_yes,
                        a.fl_oos_suspc_hp_no,
                        a.fl_oos_suspc_ln_no,
                        a.fl_oos_suspc_cc_no,
                        a.fl_oos_fd_no
    
                    FROM cust_acct a    
                ) t_base
    
    			LATERAL VIEW STACK
    			(
    				63,
    				
    				-- dormant 
    				'drmt_acct_ind', CAST(drmt_acct_ind AS STRING),
    				
    				-- BR 
    				'fl_busn_rule_acct_1_yes', CAST(fl_busn_rule_acct_1_yes AS STRING),
                    'fl_busn_rule_acct_2_yes', CAST(fl_busn_rule_acct_2_yes AS STRING),
                    'fl_busn_rule_acct_3_yes', CAST(fl_busn_rule_acct_3_yes AS STRING),
                    'fl_busn_rule_acct_4a_yes', CAST(fl_busn_rule_acct_4a_yes AS STRING),
                    'fl_busn_rule_acct_4b_yes', CAST(fl_busn_rule_acct_4b_yes AS STRING),
                    'fl_busn_rule_acct_4c_yes', CAST(fl_busn_rule_acct_4c_yes AS STRING),
                    'fl_busn_rule_acct_4d_yes', CAST(fl_busn_rule_acct_4d_yes AS STRING),
                    'fl_busn_rule_acct_4e_yes', CAST(fl_busn_rule_acct_4e_yes AS STRING),
                    'fl_busn_rule_acct_4f_yes', CAST(fl_busn_rule_acct_4f_yes AS STRING),
                    'fl_busn_rule_acct_5_yes', CAST(fl_busn_rule_acct_5_yes AS STRING),
                    'fl_busn_rule_acct_6_yes', CAST(fl_busn_rule_acct_6_yes AS STRING),
                    'fl_busn_rule_acct_7_yes', CAST(fl_busn_rule_acct_7_yes AS STRING),
                    'fl_busn_rule_acct_8_yes', CAST(fl_busn_rule_acct_8_yes AS STRING),
                    'fl_busn_rule_acct_9_yes', CAST(fl_busn_rule_acct_9_yes AS STRING),
                    'fl_busn_rule_acct_10_yes', CAST(fl_busn_rule_acct_10_yes AS STRING),
                    'fl_busn_rule_acct_11_yes', CAST(fl_busn_rule_acct_11_yes AS STRING),
                    'fl_busn_rule_acct_12_yes', CAST(fl_busn_rule_acct_12_yes AS STRING),
                    'fl_busn_rule_acct_13_yes', CAST(fl_busn_rule_acct_13_yes AS STRING),
                    'fl_busn_rule_acct_14_yes', CAST(fl_busn_rule_acct_14_yes AS STRING),
                    'fl_busn_rule_acct_15_yes', CAST(fl_busn_rule_acct_15_yes AS STRING),
                    'fl_busn_rule_acct_16_yes', CAST(fl_busn_rule_acct_16_yes AS STRING),
                    'fl_busn_rule_acct_17_yes', CAST(fl_busn_rule_acct_17_yes AS STRING),
                    'fl_busn_rule_acct_18_yes', CAST(fl_busn_rule_acct_18_yes AS STRING),
                    'fl_busn_rule_acct_19_yes', CAST(fl_busn_rule_acct_19_yes AS STRING),
                    'fl_busn_rule_acct_20_yes', CAST(fl_busn_rule_acct_20_yes AS STRING),
                    'fl_busn_rule_acct_21_yes', CAST(fl_busn_rule_acct_21_yes AS STRING),
                    'fl_busn_rule_acct_22_yes', CAST(fl_busn_rule_acct_22_yes AS STRING),
    
    				'fl_busn_rule_acct_1_no', CAST(fl_busn_rule_acct_1_no AS STRING),
                    'fl_busn_rule_acct_2_no', CAST(fl_busn_rule_acct_2_no AS STRING),
                    'fl_busn_rule_acct_3_no', CAST(fl_busn_rule_acct_3_no AS STRING),
                    'fl_busn_rule_acct_4_no', CAST(fl_busn_rule_acct_4_no AS STRING),
                    'fl_busn_rule_acct_5_no', CAST(fl_busn_rule_acct_5_no AS STRING),
                    'fl_busn_rule_acct_6_no', CAST(fl_busn_rule_acct_6_no AS STRING),
                    'fl_busn_rule_acct_7_no', CAST(fl_busn_rule_acct_7_no AS STRING),
                    'fl_busn_rule_acct_8_no', CAST(fl_busn_rule_acct_8_no AS STRING),
                    'fl_busn_rule_acct_9_no', CAST(fl_busn_rule_acct_9_no AS STRING),
                    'fl_busn_rule_acct_10_no', CAST(fl_busn_rule_acct_10_no AS STRING),
                    'fl_busn_rule_acct_11_no', CAST(fl_busn_rule_acct_11_no AS STRING),
                    'fl_busn_rule_acct_12_no', CAST(fl_busn_rule_acct_12_no AS STRING),
                    'fl_busn_rule_acct_13_no', CAST(fl_busn_rule_acct_13_no AS STRING),
                    'fl_busn_rule_acct_14_no', CAST(fl_busn_rule_acct_14_no AS STRING),
                    'fl_busn_rule_acct_15_no', CAST(fl_busn_rule_acct_15_no AS STRING),
                    'fl_busn_rule_acct_16_no', CAST(fl_busn_rule_acct_16_no AS STRING),
                    'fl_busn_rule_acct_17_no', CAST(fl_busn_rule_acct_17_no AS STRING),
                    'fl_busn_rule_acct_18_no', CAST(fl_busn_rule_acct_18_no AS STRING),
                    'fl_busn_rule_acct_19_no', CAST(fl_busn_rule_acct_19_no AS STRING),
                    'fl_busn_rule_acct_20_no', CAST(fl_busn_rule_acct_20_no AS STRING),
                    'fl_busn_rule_acct_21_no', CAST(fl_busn_rule_acct_21_no AS STRING),
                    'fl_busn_rule_acct_22_no', CAST(fl_busn_rule_acct_22_no AS STRING),
    				
    				-- WL
    				'fl_whitelst_1_low_rsk_cust', CAST(fl_whitelst_1_low_rsk_cust AS STRING),
                    'fl_whitelst_2_bnk_init_txn', CAST(fl_whitelst_2_bnk_init_txn AS STRING),
                    'fl_whitelst_3_min_actv', CAST(fl_whitelst_3_min_actv AS STRING),
                    'fl_whitelst_4_rcur_util', CAST(fl_whitelst_4_rcur_util AS STRING),
                    'fl_whitelst_5_jnt_acct', CAST(fl_whitelst_5_jnt_acct AS STRING),
    				
    				-- OOS
    				'fl_oos_suspc_hp_yes', CAST(fl_oos_suspc_hp_yes AS STRING),
                    'fl_oos_suspc_ln_yes', CAST(fl_oos_suspc_ln_yes AS STRING),
                    'fl_oos_suspc_cc_yes', CAST(fl_oos_suspc_cc_yes AS STRING),
                    'fl_oos_fd_yes', CAST(fl_oos_fd_yes AS STRING),
                    'fl_oos_suspc_hp_no', CAST(fl_oos_suspc_hp_no AS STRING),
                    'fl_oos_suspc_ln_no', CAST(fl_oos_suspc_ln_no AS STRING),
                    'fl_oos_suspc_cc_no', CAST(fl_oos_suspc_cc_no AS STRING),
                    'fl_oos_fd_no', CAST(fl_oos_fd_no AS STRING)
    
    			) t AS trigger_col_name, trigger_col_value
    		) t
    			ON s.gcif = t.gcif
    		   AND s.acct_num = t.acct_num
    
    		INNER JOIN wrtup w
    			ON w.`trigr_col` = t.trigger_col_name
    		   AND CAST(w.`trigr_val` AS STRING) = t.trigger_col_value
    		LEFT JOIN
    		(
    			SELECT
    				p_base.gcif,
    				p_base.acct_num,
    				p_base.frm_acct_num,
    				p.param_name,
    				p.param_value
                FROM
                ( 
                    SELECT
                        a.gcif,
                        a.acct_num,
                        a.frm_acct_num,
                        a.tot_yrly_cr_amt,
                        a.tot_yrly_clean_cr_amt,
                        a.fl_1_clean_cr_ratio,
                        a.fl_1_top_clean_dep,
                        a.fl_2_spike_cr_mo_list,
                        a.fl_2_spike_cr_amt_list,
                        a.fl_2_spike_cr_ratio,
                        a.fl_3_spike_dr_mo_list,
                        a.clean_yrly_dep_cnt,
                        a.occp,
                        a.cntpty_dr_cnt_rank_list,
                        a.fl_5_me_jump_mo_list,
                        a.fl_6_high_me_bal_vs_incm_prev_mo,
                        a.fl_6_me_bal_vs_incm_ratio,
                        a.fl_6_high_me_bal_vs_incm_mo,
                        a.tot_yrly_cash_cr_amt,
                        a.fl_7_cash_vs_sal_ratio,
                        a.tot_cash_rltd_wdrw_amt,
                        a.fl_8_cash_wdrw_vs_dep_ratio,
                        a.tot_chq_dep_amt,
                        a.fl_9_chq_vs_sal_ratio,
                        a.tot_chq_wdrw_amt,
                        a.fl_10_chq_wdrw_vs_dep_ratio,
                        a.unrec_ratio,
                        a.tot_yrly_cash_dep_in_rng_cnt,
                        a.tot_yrly_cash_dep_in_rng_amt,
                        a.fl_13_immdt_wdrw_amt_list,
                        a.fl_13_immdt_wdrw_mo_list,
                        a.fl_14_wdrw_affct_me_drop_40_pct_mo_list,
                        a.fl_15_frgn_tt_cr_mo_list,
                        a.fl_15_frgn_tt_cr_kywd_list,
                        a.fl_16_frgn_tt_dr_mo_list,
                        a.fl_16_frgn_tt_dr_kywd_list,
                        a.uniq_cntpty_cr_cnt,
                        a.cntpty_cr_cnt_rank_list,
                        a.fl_18_high_days_small_dep_cnt,
                        a.fl_18_high_days_small_dep_list,
                        a.age,
                        a.fl_21_abnml_ewlt_inflw_mo_list,
                        a.tot_yrly_ewlt_cr_amt,
                        a.tot_yrly_ewlt_cr_cnt,
                        a.fl_22_abnml_ewlt_outflw_mo_list,
                        a.tot_yrly_ewlt_dr_amt,
                        a.tot_yrly_ewlt_dr_cnt,
                        a.fl_oos_pct_bal_chg,
                        a.fl_oos_cr_lmt_amt,
                        a.fl_oos_curr_bal_amt
    
                    FROM cust_acct a                    
                ) p_base
    
    			LATERAL VIEW STACK
    			(
    				47,
    				
    				-- BR1
    				'tot_yrly_clean_cr_amt', CAST(tot_yrly_clean_cr_amt AS STRING),
    				-- BR1, BR19
    				'tot_yrly_cr_amt', CAST(tot_yrly_cr_amt AS STRING),
    				'fl_1_clean_cr_ratio', CAST(fl_1_clean_cr_ratio AS STRING),
                    'fl_1_top_clean_dep', CAST(fl_1_top_clean_dep AS STRING),
    				
    				-- BR2
    				'fl_2_spike_cr_mo_list', CAST(fl_2_spike_cr_mo_list AS STRING),
                    'fl_2_spike_cr_amt_list', CAST(fl_2_spike_cr_amt_list AS STRING),
                    'fl_2_spike_cr_ratio', CAST(fl_2_spike_cr_ratio AS STRING),
    				
    				-- BR3
    				'fl_3_spike_dr_mo_list', CAST(fl_3_spike_dr_mo_list AS STRING),
    				
    				-- BR4
    				'cntpty_dr_cnt_rank_list', CAST(cntpty_dr_cnt_rank_list AS STRING),
    				'clean_yrly_dep_cnt', CAST(clean_yrly_dep_cnt AS STRING),
    				
    				-- BR4, BR17, BR19
    				'occp', CAST(occp AS STRING),
    				
    				-- BR5
    				'fl_5_me_jump_mo_list', CAST(fl_5_me_jump_mo_list AS STRING),
    				
    				-- BR6
    				'fl_6_high_me_bal_vs_incm_prev_mo', CAST(fl_6_high_me_bal_vs_incm_prev_mo AS STRING),
                    'fl_6_me_bal_vs_incm_ratio', CAST(fl_6_me_bal_vs_incm_ratio AS STRING),
                    'fl_6_high_me_bal_vs_incm_mo', CAST(fl_6_high_me_bal_vs_incm_mo AS STRING),
    				
    				-- BR7
    				'tot_yrly_cash_cr_amt', CAST(tot_yrly_cash_cr_amt AS STRING),
                    'fl_7_cash_vs_sal_ratio', CAST(fl_7_cash_vs_sal_ratio AS STRING),
    
    				-- BR8
    				'tot_cash_rltd_wdrw_amt', CAST(tot_cash_rltd_wdrw_amt AS STRING),
                    'fl_8_cash_wdrw_vs_dep_ratio', CAST(fl_8_cash_wdrw_vs_dep_ratio AS STRING),
    				
    				-- BR9
    				'tot_chq_dep_amt', CAST(tot_chq_dep_amt AS STRING),
                    'fl_9_chq_vs_sal_ratio', CAST(fl_9_chq_vs_sal_ratio AS STRING),
    				
    				-- BR10
    				'tot_chq_wdrw_amt', CAST(tot_chq_wdrw_amt AS STRING),
                    'fl_10_chq_wdrw_vs_dep_ratio', CAST(fl_10_chq_wdrw_vs_dep_ratio AS STRING),
    				
    				-- BR11
    				'unrec_ratio', CAST(unrec_ratio AS STRING),
    				
    				-- BR12
    				'tot_yrly_cash_dep_in_rng_cnt', CAST(tot_yrly_cash_dep_in_rng_cnt AS STRING),
                    'tot_yrly_cash_dep_in_rng_amt', CAST(tot_yrly_cash_dep_in_rng_amt AS STRING),
    				
    				-- BR13
    				'fl_13_immdt_wdrw_amt_list', CAST(fl_13_immdt_wdrw_amt_list AS STRING),
                    'fl_13_immdt_wdrw_mo_list', CAST(fl_13_immdt_wdrw_mo_list AS STRING),
    				
    				-- BR14
    				'fl_14_wdrw_affct_me_drop_40_pct_mo_list', CAST(fl_14_wdrw_affct_me_drop_40_pct_mo_list AS STRING),
    				
    				-- BR15
    				'fl_15_frgn_tt_cr_mo_list', CAST(fl_15_frgn_tt_cr_mo_list AS STRING),
                    'fl_15_frgn_tt_cr_kywd_list', CAST(fl_15_frgn_tt_cr_kywd_list AS STRING),
    				
    				-- BR16
    				'fl_16_frgn_tt_dr_mo_list', CAST(fl_16_frgn_tt_dr_mo_list AS STRING),
                    'fl_16_frgn_tt_dr_kywd_list', CAST(fl_16_frgn_tt_dr_kywd_list AS STRING),
    			
    				-- BR17
    				'uniq_cntpty_cr_cnt', CAST(uniq_cntpty_cr_cnt AS STRING),
                    'cntpty_cr_cnt_rank_list', CAST(cntpty_cr_cnt_rank_list AS STRING),
    				
    				-- BR18
    				'fl_18_high_days_small_dep_cnt', CAST(fl_18_high_days_small_dep_cnt AS STRING),
                    'fl_18_high_days_small_dep_list', CAST(fl_18_high_days_small_dep_list AS STRING),
    				
    				-- BR19
    				'age', CAST(age AS STRING),
    				
    				'fl_21_abnml_ewlt_inflw_mo_list', CAST(fl_21_abnml_ewlt_inflw_mo_list AS STRING),
                    'tot_yrly_ewlt_cr_amt', CAST(tot_yrly_ewlt_cr_amt AS STRING),
                    'tot_yrly_ewlt_cr_cnt', CAST(tot_yrly_ewlt_cr_cnt AS STRING),
    				
    				-- BR22
    				'fl_22_abnml_ewlt_outflw_mo_list', CAST(fl_22_abnml_ewlt_outflw_mo_list AS STRING),
                    'tot_yrly_ewlt_dr_amt', CAST(tot_yrly_ewlt_dr_amt AS STRING),
                    'tot_yrly_ewlt_dr_cnt', CAST(tot_yrly_ewlt_dr_cnt AS STRING),
    				
    				-- OOS_SUS_LOAN , OOS_SUS_HP
    				'fl_oos_pct_bal_chg', CAST(fl_oos_pct_bal_chg AS STRING),
                    'fl_oos_cr_lmt_amt', CAST(fl_oos_cr_lmt_amt AS STRING),
                    'fl_oos_curr_bal_amt', CAST(fl_oos_curr_bal_amt AS STRING)
    
    
    			) p AS param_name, param_value
    		) p
    			ON s.gcif = p.gcif
    		   AND s.acct_num = p.acct_num
    		   AND w.`param_nm` = p.param_name
    
    		WHERE w.`scrp` IS NOT NULL
    		  AND TRIM(w.`scrp`) <> ''
    		  AND w.`cat` IN ('DM', 'BR', 'WL', 'OOS')
    	) generated_rule
    GROUP BY
    	generated_rule.gcif,
    	generated_rule.acct_num,
    	generated_rule.`cat`,
    	generated_rule.`sts`,
    	generated_rule.`flag`,
    	generated_rule.`sub_flag`,
    	generated_rule.`flag_writeup`,
        generated_rule.`br_strong_prdct`,
    	generated_rule.gos,
    	generated_rule.`oos_cncld`
),
rl_pce AS (
    SELECT
        -- ============================================================
        -- CUST LEVEL DEMO
        -- ============================================================
        rule_piece.gcif,
    
        MAX(rule_piece.ucif) AS ucif,
        MAX(rule_piece.wrkf_id) AS wrkf_id,
        MAX(rule_piece.nm) AS nm,
        MAX(rule_piece.dob) AS dob,
        MAX(rule_piece.age) AS age,
        MAX(rule_piece.incm_rng_desc) AS incm_rng_desc,
        MAX(rule_piece.occp) AS occp,
        MAX(rule_piece.occp_sectr) AS occp_sectr,
        MAX(rule_piece.emplr) AS emplr,
        MAX(rule_piece.mm2h) AS mm2h,
        MAX(rule_piece.is_drmt_cust) AS is_drmt_cust,
        MAX(rule_piece.is_cust_wl) AS is_cust_wl,
        MAX(rule_piece.prod_hldng) AS prod_hldng,
        MAX(rule_piece.rview_prd) AS rview_prd,
        MAX(rule_piece.rview_mo) AS rview_mo,
        MAX(rule_piece.`tot_rview_mo`) AS `tot_rview_mo`,
    
        -- ============================================================
        -- CUST LEVEL SALARY
        -- ============================================================
        MAX(rule_piece.tot_sal_tran_cnt) AS tot_sal_tran_cnt,
        MAX(rule_piece.ltst_tran_dt) AS ltst_tran_dt,
        MAX(rule_piece.sal_mtch_by) AS sal_mtch_by,
        MAX(rule_piece.sal_src) AS sal_src,
        MAX(rule_piece.sal_ern_ind) AS sal_ern_ind,
    
        -- ============================================================
        -- ACCT LEVEL
        -- ============================================================
        MAX(rule_piece.is_drmt_acct) AS is_drmt_acct,
        rule_piece.acct_num,
        MAX(rule_piece.formatted_acct_num) AS formatted_acct_num,
        MAX(rule_piece.prod_hldng_type) AS prod_hldng_type,
    
        rule_piece.comment_tag,
        rule_piece.tag_priority,
    
        -- ============================================================
        -- SECTION TEXT
        -- ============================================================
        CONCAT
        (
            CASE
                WHEN rule_piece.comment_tag = '[DORMANT]'
                    THEN ''
                ELSE CONCAT
                (
                    rule_piece.comment_tag,
                    '\n- '
                )
            END,
    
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
                                    CAST(rule_piece.piece_sort_id AS STRING),
                                    5,
                                    '0'
                                ),
                                '#@#',
                                rule_piece.piece_text
                            )
                        )
                    )
                ),
    
                '(^|\n- )[0-9]{{5}}#@#',
                '$1'
            )
        ) AS section_text,
    
        -- ============================================================
        -- BR FLAG
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'BR'
                     AND rule_piece.sts = 'flagged'
                    THEN 1
                ELSE 0
            END
        ) AS has_br_flagged,
        
        -- ============================================================
        -- STRONG PREDICTOR BR FLAG
        -- ============================================================
        
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'BR'
                     AND rule_piece.sts = 'flagged'
                     AND rule_piece.`br_strong_prdct` = '1' 
                    THEN 1
                ELSE 0
            END
        ) AS has_str_br_flagged,
        
    
        -- ============================================================
        -- OOS FLAG
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'OOS'
                     AND rule_piece.sts = 'flagged'
                    THEN 1
                ELSE 0
            END
        ) AS has_oos_flagged,
    
        -- ============================================================
        -- WHITELIST FLAG
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'WL'
                     AND rule_piece.sts = 'flagged'
                    THEN 1
                ELSE 0
            END
        ) AS has_wl_flagged,
    
        -- ============================================================
        -- MOST FREQUENT FLAGGED GOS
        --
        -- Account number is intentionally not concatenated here.
        -- It will be concatenated in the SS stage.
        -- ============================================================
        MAX(
            CASE 
                WHEN rule_piece.`prod_hldng_type` = 'CASA'
                    THEN
                        COALESCE
                        (
                            most_frequent_gos.gos_reason,
                            'No ground of suspicion'
                        )
                 ELSE NULL
            END
        ) AS gos_reason,
        
        
        -- ============================================================
        -- FLAG WRITE-UP
        -- ============================================================
        REGEXP_REPLACE
        (
            CONCAT_WS
            (
                '\n',
    
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN rule_piece.cat = 'BR'
                                 AND rule_piece.sts = 'flagged'
                                 AND rule_piece.flag_writeup IS NOT NULL
                                 AND TRIM(rule_piece.flag_writeup) <> ''
                            THEN CONCAT
                            (
                                LPAD
                                (
                                    REGEXP_EXTRACT
                                    (
                                        rule_piece.flag_writeup,
                                        'Rule-([0-9]+)',
                                        1
                                    ),
                                    5,
                                    '0'
                                ),
                                '|',
                                rule_piece.flag_writeup
                            )
                        END
                    )
                )
            ),
    
            '[0-9]{{5}}\\|',
            ''
        ) AS flag_writeup,
    
        -- ============================================================
        -- OOS FURTHER REVIEW
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'OOS'
                     AND rule_piece.oos_cncld = 'Further Review'
                    THEN 1
                ELSE 0
            END
        ) AS has_oos_further_review,
    
        -- ============================================================
        -- HAS ANY OOS
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.cat = 'OOS'
                    THEN 1
                ELSE 0
            END
        ) AS has_oos_any,
    
        -- ============================================================
        -- FIXED DEPOSIT
        -- ============================================================
        MAX
        (
            CASE
                WHEN rule_piece.prod_hldng_type = 'Fixed Deposit'
                    THEN 1
                ELSE 0
            END
        ) AS has_fd
    
    FROM
        gen_rl rule_piece
    
    -- =================================================================
    -- SELECT MOST FREQUENT FLAGGED GOS PER GCIF + ACCOUNT
    -- =================================================================
    LEFT JOIN
    (
        SELECT
            gos_ranked.gcif,
            gos_ranked.acct_num,
            gos_ranked.gos AS gos_reason
    
        FROM
        (
            SELECT
                gos_count.gcif,
                gos_count.acct_num,
                gos_count.gos,
                gos_count.gos_count,
    
                ROW_NUMBER() OVER
                (
                    PARTITION BY
                        gos_count.gcif,
                        gos_count.acct_num
    
                    ORDER BY
                        gos_count.gos_count DESC,
                        gos_count.gos ASC
                ) AS gos_rank
    
            FROM
            (
                SELECT
                    generated_rule.gcif,
                    generated_rule.acct_num,
                    TRIM(generated_rule.gos) AS gos,
                    COUNT(*) AS gos_count
    
                FROM
                    gen_rl generated_rule
    
                  -- Only count flagged BR rows
                  WHERE generated_rule.cat = 'BR'
                  AND generated_rule.sts = 'flagged'
    
                  -- Exclude empty GOS values
                  AND generated_rule.gos IS NOT NULL
                  AND TRIM(generated_rule.gos) <> ''
    
                GROUP BY
                    generated_rule.gcif,
                    generated_rule.acct_num,
                    TRIM(generated_rule.gos)
            ) gos_count
        ) gos_ranked
    
        WHERE gos_ranked.gos_rank = 1
    ) most_frequent_gos
    
        ON  rule_piece.gcif = most_frequent_gos.gcif
        AND rule_piece.acct_num = most_frequent_gos.acct_num
    
    GROUP BY
        rule_piece.gcif,
        rule_piece.acct_num,
        rule_piece.comment_tag,
        rule_piece.tag_priority
),
sts_sec AS (
    SELECT
        -- ============================================================
        -- CUST DEMO LEVEL
        -- ============================================================
        status_section.gcif,
        status_section.wrkf_id,
        status_section.ucif,
        status_section.nm,
        status_section.dob,
        status_section.age,
        status_section.incm_rng_desc,
        status_section.occp,
        status_section.occp_sectr,
        status_section.emplr,
        status_section.mm2h,
        status_section.is_drmt_cust,
        status_section.is_cust_wl,
        status_section.prod_hldng,
    
        -- ============================================================
        -- CUST SAL LEVEL
        -- ============================================================
        status_section.sal_mtch_by,
        status_section.sal_src,
        status_section.sal_ern_ind,
        status_section.rview_prd,
        status_section.rview_mo,
        status_section.tot_rview_mo,
        status_section.tot_sal_tran_cnt,
        status_section.ltst_tran_dt,
    
        -- ============================================================
        -- ACCT LEVEL
        -- ============================================================
        status_section.acct_num,
        status_section.formatted_acct_num,
        status_section.is_drmt_acct,
    
        -- ============================================================
        -- ACCOUNT COMMENT BLOCK
        --
        -- Dormant + no flagged BR:
        --     Show dormant section only.
        --
        -- All other cases:
        --     Exclude dormant section.
        --     Include customer whitelist and normal account sections.
        -- ============================================================
        CONCAT
        (
            status_section.formatted_acct_num,
            ':',
            '\n',
    
            CASE
                WHEN status_section.dormant_only_flag = 1
                THEN
                    COALESCE
                    (
                        NULLIF
                        (
                            TRIM(status_section.dormant_section_text),
                            ''
                        ),
                        '- This account is dormant, no further investigation needed.'
                    )
    
                ELSE
                    CONCAT_WS
                    (
                        '\n\n',
    
                        CASE
                            WHEN customer_whitelist.customer_whitelist_block
                                     IS NOT NULL
                                 AND TRIM
                                     (
                                         customer_whitelist.customer_whitelist_block
                                     ) <> ''
                            THEN customer_whitelist.customer_whitelist_block
                        END,
    
                        CASE
                            WHEN status_section.account_section_text IS NOT NULL
                                 AND TRIM
                                     (
                                         status_section.account_section_text
                                     ) <> ''
                            THEN status_section.account_section_text
                        END
                    )
            END
        ) AS acct_comment_block,
    
        -- ============================================================
        -- ACCOUNT FLAGS
        -- ============================================================
        status_section.has_br_flagged,
        status_section.has_str_br_flagged,
        status_section.has_oos_flagged,
    
        CASE
            WHEN customer_whitelist.customer_has_wl_flagged = 1
            THEN 1
            ELSE 0
        END AS has_wl_flagged,
    
        -- ============================================================
        -- GOS REASON
        --
        -- Dormant + no flagged BR:
        --     No ground of suspicion.
        --
        -- All other cases:
        --     Existing account-level GOS with account prefix.
        -- ============================================================
        CASE
            WHEN status_section.dormant_only_flag = 1
            THEN 
                CONCAT(
                        status_section.formatted_acct_num,
                        ' : ',
                        'No ground of suspicion'
                      )
    
            ELSE status_section.gos_reason
        END AS gos_reason,
    
        status_section.flag_writeup,
        status_section.has_oos_further_review,
        status_section.has_oos_any,
        status_section.has_fd
    
    FROM
    (
        -- ============================================================
        -- ACCOUNT-LEVEL AGGREGATION
        -- ============================================================
        SELECT
            -- ========================================================
            -- CUST DEMO LEVEL
            -- ========================================================
            rule_piece.gcif,
            rule_piece.wrkf_id,
    
            MAX(rule_piece.ucif) AS ucif,
            MAX(rule_piece.nm) AS nm,
            MAX(rule_piece.dob) AS dob,
            MAX(rule_piece.age) AS age,
            MAX(rule_piece.incm_rng_desc) AS incm_rng_desc,
            MAX(rule_piece.occp) AS occp,
            MAX(rule_piece.occp_sectr) AS occp_sectr,
            MAX(rule_piece.emplr) AS emplr,
            MAX(rule_piece.mm2h) AS mm2h,
            MAX(rule_piece.is_drmt_cust) AS is_drmt_cust,
            MAX(rule_piece.is_cust_wl) AS is_cust_wl,
            MAX(rule_piece.prod_hldng) AS prod_hldng,
    
            -- ========================================================
            -- CUST SAL LEVEL
            -- ========================================================
            MAX(rule_piece.sal_mtch_by) AS sal_mtch_by,
            MAX(rule_piece.sal_src) AS sal_src,
            MAX(rule_piece.sal_ern_ind) AS sal_ern_ind,
    
            rule_piece.rview_prd,
            rule_piece.rview_mo,
    
            MAX(rule_piece.tot_rview_mo) AS tot_rview_mo,
            MAX(rule_piece.tot_sal_tran_cnt) AS tot_sal_tran_cnt,
            MAX(rule_piece.ltst_tran_dt) AS ltst_tran_dt,
    
            -- ========================================================
            -- ACCT LEVEL
            -- ========================================================
            rule_piece.acct_num,
    
            MAX(rule_piece.formatted_acct_num)
                AS formatted_acct_num,
    
            -- Normalize dormant indicator to numeric 1/0.
            MAX
            (
                CASE
                    WHEN TRIM
                         (
                             CAST(rule_piece.is_drmt_acct AS STRING)
                         ) IN
                         (
                             '1',
                             '1.0'
                         )
                    THEN 1
                    ELSE 0
                END
            ) AS is_drmt_acct,
    
            -- ========================================================
            -- DORMANT-ONLY FLAG
            --
            -- Account qualifies only when:
            --     1. At least one RP row shows dormant account = 1.
            --     2. No RP row has has_br_flagged = 1.
            -- ========================================================
            CASE
                WHEN MAX
                     (
                         CASE
                             WHEN TRIM
                                  (
                                      CAST
                                      (
                                          rule_piece.is_drmt_acct AS STRING
                                      )
                                  ) IN
                                  (
                                      '1',
                                      '1.0'
                                  )
                             THEN 1
                             ELSE 0
                         END
                     ) = 1
    
                     AND MAX
                     (
                         CASE
                             WHEN COALESCE
                                  (
                                      rule_piece.has_br_flagged,
                                      0
                                  ) = 1
                             THEN 1
                             ELSE 0
                         END
                     ) = 0
    
                THEN 1
                ELSE 0
            END AS dormant_only_flag,
    
            -- ========================================================
            -- DORMANT SECTION TEXT
            --
            -- RP currently represents the dormant section with:
            --     comment_tag = NULL/blank
            --
            -- The narrative check is included as a safeguard.
            -- ========================================================
            REGEXP_REPLACE
            (
                CONCAT_WS
                (
                    '\n\n',
    
                    SORT_ARRAY
                    (
                        COLLECT_SET
                        (
                            CASE
                                WHEN
                                (
                                    COALESCE
                                    (
                                        TRIM(rule_piece.comment_tag),
                                        ''
                                    ) = ''
    
                                    OR LOWER
                                       (
                                           TRIM(rule_piece.section_text)
                                       ) LIKE
                                       '%this account is dormant%'
                                )
    
                                AND rule_piece.section_text IS NOT NULL
                                AND TRIM(rule_piece.section_text) <> ''
    
                                THEN CONCAT
                                (
                                    LPAD
                                    (
                                        CAST
                                        (
                                            COALESCE
                                            (
                                                rule_piece.tag_priority,
                                                0
                                            ) AS STRING
                                        ),
                                        2,
                                        '0'
                                    ),
                                    '#@#',
                                    TRIM(rule_piece.section_text)
                                )
                            END
                        )
                    )
                ),
    
                '(^|\n)[0-9]{{2}}#@#',
                '$1'
            ) AS dormant_section_text,
    
            -- ========================================================
            -- NORMAL ACCOUNT SECTION TEXT
            --
            -- This explicitly excludes:
            --
            --     1. NULL or blank comment_tag rows.
            --     2. [WHITELIST] rows.
            --     3. Any section containing the dormant narrative.
            --
            -- This prevents the dormant sentence from leaking into
            -- RED FLAG, NORMAL or OOS processing.
            -- ========================================================
            REGEXP_REPLACE
            (
                CONCAT_WS
                (
                    '\n\n',
    
                    SORT_ARRAY
                    (
                        COLLECT_LIST
                        (
                            CASE
                                WHEN
                                    -- Exclude NULL, blank and whitespace tags.
                                    COALESCE
                                    (
                                        TRIM(rule_piece.comment_tag),
                                        ''
                                    ) <> ''
    
                                    -- Exclude customer-level whitelist.
                                    AND UPPER
                                        (
                                            TRIM(rule_piece.comment_tag)
                                        ) <> '[WHITELIST]'
    
                                    -- Require usable section text.
                                    AND rule_piece.section_text IS NOT NULL
    
                                    AND TRIM
                                        (
                                            rule_piece.section_text
                                        ) <> ''
    
                                    -- Additional safeguard against dormant text.
                                    AND LOWER
                                        (
                                            TRIM(rule_piece.section_text)
                                        ) NOT LIKE
                                        '%this account is dormant%'
    
                                THEN CONCAT
                                (
                                    LPAD
                                    (
                                        CAST
                                        (
                                            COALESCE
                                            (
                                                rule_piece.tag_priority,
                                                0
                                            ) AS STRING
                                        ),
                                        2,
                                        '0'
                                    ),
                                    '#@#',
                                    TRIM(rule_piece.section_text)
                                )
                            END
                        )
                    )
                ),
    
                '(^|\n)[0-9]{{2}}#@#',
                '$1'
            ) AS account_section_text,
    
            -- ========================================================
            -- BR FLAG
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_br_flagged,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_br_flagged,
    
     
            -- ========================================================
            -- STRONG BR FLAG
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.`has_str_br_flagged`,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS `has_str_br_flagged`, 
        
    
            -- ========================================================
            -- OOS FLAG
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_oos_flagged,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_oos_flagged,
    
            -- ========================================================
            -- GOS REASON
            --
            -- Existing account-level processing is retained.
            -- The dormant-only override is applied in the outer SELECT.
            -- ========================================================
            CONCAT_WS
            (
                ', ',
    
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN rule_piece.gos_reason IS NOT NULL
                                 AND TRIM(rule_piece.gos_reason) <> ''
                            THEN CONCAT
                            (
                                rule_piece.formatted_acct_num,
                                ' : ',
                                rule_piece.gos_reason
                            )
                        END
                    )
                )
            ) AS gos_reason,
    
            -- ========================================================
            -- FLAG WRITE-UP
            -- ========================================================
            CONCAT_WS
            (
                '\n',
    
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN rule_piece.flag_writeup IS NOT NULL
                                 AND TRIM(rule_piece.flag_writeup) <> ''
                            THEN rule_piece.flag_writeup
                        END
                    )
                )
            ) AS flag_writeup,
    
            -- ========================================================
            -- OOS FURTHER REVIEW
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_oos_further_review,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_oos_further_review,
    
            -- ========================================================
            -- HAS ANY OOS
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_oos_any,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_oos_any,
    
            -- ========================================================
            -- FIXED DEPOSIT
            -- ========================================================
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_fd,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS has_fd
    
        FROM
        (
            SELECT
                gcif,
                ucif,
                wrkf_id,
                nm,
                dob,
                age,
                incm_rng_desc,
                occp,
                occp_sectr,
                emplr,
                mm2h,
                is_drmt_cust,
                is_cust_wl,
                prod_hldng,
                is_drmt_acct,
                acct_num,
                formatted_acct_num,
                rview_prd,
                rview_mo,
                tot_rview_mo,
                tot_sal_tran_cnt,
                ltst_tran_dt,
                sal_mtch_by,
                sal_src,
                sal_ern_ind,
                comment_tag,
                tag_priority,
                section_text,
                has_br_flagged,
                has_str_br_flagged,
                has_oos_flagged,
                has_wl_flagged,
                gos_reason,
                flag_writeup,
                has_oos_further_review,
                has_oos_any,
                has_fd
    
            FROM rl_pce
        ) rule_piece
    
        GROUP BY
            rule_piece.gcif,
            rule_piece.wrkf_id,
            rule_piece.rview_prd,
            rule_piece.rview_mo,
            rule_piece.acct_num
    
    ) status_section
    
    LEFT JOIN
    (
        -- ============================================================
        -- CUSTOMER-LEVEL WHITELIST AGGREGATION
        --
        -- Whitelist descriptions are consolidated across all accounts
        -- belonging to the same customer, workflow and review period.
        -- ============================================================
        SELECT
            rule_piece.gcif,
            rule_piece.wrkf_id,
            rule_piece.rview_prd,
            rule_piece.rview_mo,
    
            CONCAT
            (
                '[WHITELIST]',
                '\n- ',
    
                REGEXP_REPLACE
                (
                    CONCAT_WS
                    (
                        '\n- ',
    
                        SORT_ARRAY
                        (
                            COLLECT_SET
                            (
                                CONCAT
                                (
                                    LPAD
                                    (
                                        CAST
                                        (
                                            COALESCE
                                            (
                                                rule_piece.tag_priority,
                                                0
                                            ) AS STRING
                                        ),
                                        2,
                                        '0'
                                    ),
                                    '#@#',
    
                                    REGEXP_REPLACE
                                    (
                                        rule_piece.section_text,
                                        '^\\[WHITELIST\\]\\n- ',
                                        ''
                                    )
                                )
                            )
                        )
                    ),
    
                    '(^|\n- )[0-9]{{2}}#@#',
                    '$1'
                )
            ) AS customer_whitelist_block,
    
            MAX
            (
                CASE
                    WHEN COALESCE
                         (
                             rule_piece.has_wl_flagged,
                             0
                         ) = 1
                    THEN 1
                    ELSE 0
                END
            ) AS customer_has_wl_flagged
    
        FROM
        (
            SELECT
                gcif,
                ucif,
                wrkf_id,
                nm,
                dob,
                age,
                incm_rng_desc,
                occp,
                occp_sectr,
                emplr,
                mm2h,
                is_drmt_cust,
                is_cust_wl,
                prod_hldng,
                is_drmt_acct,
                acct_num,
                formatted_acct_num,
                rview_prd,
                rview_mo,
                tot_rview_mo,
                tot_sal_tran_cnt,
                ltst_tran_dt,
                sal_mtch_by,
                sal_src,
                sal_ern_ind,
                comment_tag,
                tag_priority,
                section_text,
                has_br_flagged,
                has_oos_flagged,
                has_wl_flagged,
                gos_reason,
                flag_writeup,
                has_oos_further_review,
                has_oos_any,
                has_fd
    
            FROM rl_pce
        ) rule_piece
    
        WHERE UPPER
              (
                  TRIM(rule_piece.comment_tag)
              ) = '[WHITELIST]'
    
          AND rule_piece.section_text IS NOT NULL
          AND TRIM(rule_piece.section_text) <> ''
    
        GROUP BY
            rule_piece.gcif,
            rule_piece.wrkf_id,
            rule_piece.rview_prd,
            rule_piece.rview_mo
    
    ) customer_whitelist
    
        ON  status_section.gcif
                = customer_whitelist.gcif
    
        AND status_section.wrkf_id
                = customer_whitelist.wrkf_id
    
        AND status_section.rview_prd
                = customer_whitelist.rview_prd
    
        AND status_section.rview_mo
                = customer_whitelist.rview_mo

),
cmt_rview AS 
(

    SELECT
        CAST(cmt.wrkf_id AS STRING) AS wrkf_id,
        CAST(cmt.ucif AS STRING) AS ucif, 
        CAST(cmt.cust_info AS STRING) AS cust_info,
        CAST(cmt.ta_comment_combined AS STRING) AS ta_comt_cmbn,
        CAST(cmt.gos_reason_combined AS STRING) AS gos_rsn_cmbn,
        CAST(cmt.conclusion AS STRING) AS cncld,
        CAST(cmt.flag_writeup AS STRING) AS fl_writeup,
    
        -- =========================================================
        -- FINAL STATUS
        -- Derived from the customer-level conclusion
        -- =========================================================
        CASE
            -- Whitelisted
            WHEN cmt.conclusion = 'CASA only: Whitelisted'
            THEN 'Whitelisted'
    
            -- Non-suspicious
            WHEN cmt.conclusion IN
            (
                'CASA only: Non-Suspicious',
                'CASA + other product holding: Non-Suspicious',
                'Other product holding only: Non-Suspicious',
                'No product holding'
            )
            THEN 'Non-Suspicious'
    
            -- Suspicious
            WHEN cmt.conclusion IN
            (
                'CASA only: Suspicious CASA/Profile',
    
                'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS',
                'CASA + other product holding: Suspicious OOS',
                'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD',
                'CASA + other product holding: Suspicious OOS - Further Review Required for FD',
                'CASA + other product holding: Suspicious CASA/Profile',
                'CASA + other product holding: Suspicious CASA/Profile - Further Review Required for FD',
                'CASA + other product holding: Further Review Required for FD',
    
                'Other product holding only: Suspicious CASA/Profile - Suspicious OOS',
                'Other product holding only: Suspicious OOS',
                'Other product holding only: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD',
                'Other product holding only: Suspicious OOS - Further Review Required for FD',
                'Other product holding only: Suspicious CASA/Profile',
                'Other product holding only: Suspicious CASA/Profile - Further Review Required for FD',
                'Other product holding only: Further Review Required for FD'
            )
            THEN 'Suspicious'
    
            -- Unexpected or newly introduced conclusion
            ELSE NULL
        END AS fnl_sts,
    
        cmt.v_institutional_code AS v_inst_cd
    
    FROM
    (
        SELECT
            ss.wrkf_id,
            ss.ucif,
            ss.gcif,
    
            -- =========================================================
            -- CUSTOMER INFORMATION
            -- =========================================================
            CONCAT
            (
                -- Base customer information text
                CASE
                    WHEN COALESCE(ss.prod_hldng, '0') = '0'
                         OR ss.prod_hldng =
                            'No CASA but have other product holding'
                    THEN CONCAT
                    (
                        'Subject is ',
                        COALESCE(CAST(ss.age AS STRING), 'N/A'),
                        ' years old, occupation declared as ',
                        COALESCE(ss.occp, 'N/A'),
                        ', with income range ',
                        COALESCE(ss.incm_rng_desc, 'N/A'),
                        '. '
                    )
    
                    ELSE CONCAT
                    (
                        'Subject is ',
                        COALESCE(CAST(ss.age AS STRING), 'N/A'),
                        ' years old, occupation declared as ',
                        COALESCE(ss.occp, 'N/A'),
                        ', with income range ',
                        COALESCE(ss.incm_rng_desc, 'N/A'),
                        '. Review period ending ',
                        COALESCE(CAST(ss.rview_mo AS STRING), 'N/A'),
                        ' is active covering ',
                        COALESCE
                        (
                            CAST(MAX(ss.tot_rview_mo) AS STRING),
                            'N/A'
                        ),
                        ' months. '
                    )
                END,
    
                -- Salary and employer narrative
                CASE
                    WHEN ss.sal_mtch_by = 'employer'
                    THEN CONCAT
                    (
                        'Subject received monthly payrolls from ',
                        COALESCE(ss.emplr, 'N/A'),
                        '.'
                    )
    
                    WHEN ss.sal_mtch_by = 'self-employed'
                    THEN
                        'Subject is a "SELF-EMPLOYED", receiving multiple deposits from own account deemed as salary.'
    
                    WHEN ss.sal_mtch_by = 'keyword'
                    THEN CONCAT
                    (
                        CASE
                            WHEN ss.emplr IS NULL
                                 OR TRIM(ss.emplr) = ''
                                 OR ss.emplr =
                                    'Current Employer Information is INSUFFICIENT'
                            THEN
                                'Current Employer Information is INSUFFICIENT. '
    
                            ELSE CONCAT
                            (
                                'Current Employer is ',
                                ss.emplr,
                                '. '
                            )
                        END,
    
                        COALESCE
                        (
                            CAST(MAX(ss.tot_sal_tran_cnt) AS STRING),
                            'N/A'
                        ),
                        ' salary credits in the past 6 months, observed from ',
                        COALESCE
                        (
                            CAST(MAX(ss.ltst_tran_dt) AS STRING),
                            'N/A'
                        ),
                        ', based on narrative keyword "',
                        UPPER
                        (
                            COALESCE(ss.sal_src, 'N/A')
                        ),
                        '".'
                    )
    
                    ELSE
                        CASE
                            WHEN ss.emplr IS NULL
                                 OR TRIM(ss.emplr) = ''
                                 OR ss.emplr = 'UNEMPLOYED'
                            THEN
                                'Subject has INSUFFICIENT EMPLOYER INFORMATION and has not received any salary credit from any party.'
    
                            ELSE CONCAT
                            (
                                'Subject has NOT received any salary credit in the past 6 months from the declared employer (',
                                ss.emplr,
                                ') or any other party.'
                            )
                        END
                END,
    
                -- MM2H narrative
                CASE
                    WHEN COALESCE(ss.mm2h, 0) = 1
                    THEN ' Subject is MM2H.'
                    ELSE ''
                END
            ) AS cust_info,
    
            -- =========================================================
            -- COMBINED ACCOUNT DESCRIPTIONS
            --
            -- Each acct_comment_block already contains:
            -- 1. The customer-level whitelist description.
            -- 2. The account-specific descriptions.
            --
            -- COLLECT_LIST is retained because each account must preserve
            -- its complete comment block, including the duplicated
            -- customer-level whitelist text.
            -- =========================================================
            CONCAT_WS
            (
                '\n\n',
                SORT_ARRAY
                (
                    COLLECT_LIST
                    (
                        CASE
                            WHEN ss.acct_comment_block IS NOT NULL
                                 AND TRIM(ss.acct_comment_block) <> ''
                            THEN ss.acct_comment_block
                        END
                    )
                )
            ) AS ta_comment_combined,
    
            -- =========================================================
            -- COMBINED GOS REASONS
            -- =========================================================
            CONCAT_WS
            (
                ', ',
                SORT_ARRAY
                (
                    COLLECT_SET
                    (
                        CASE
                            WHEN ss.gos_reason IS NOT NULL
                                 AND TRIM(ss.gos_reason) <> ''
                            THEN ss.gos_reason
                        END
                    )
                )
            ) AS gos_reason_combined,
    
            -- =========================================================
            -- CUSTOMER CONCLUSION
            -- Python conditions and choices converted to Hive SQL
            -- =========================================================
            CASE
                -- =====================================================
                -- 1. CASA ONLY
                -- =====================================================
    
                -- CASA only, customer whitelisted and no irregularities
                WHEN MAX(ss.prod_hldng) = 'CASA only'
                     AND MAX(COALESCE(ss.is_cust_wl, 0)) = 1
                     --AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA only: Whitelisted'
    
                -- CASA only and irregularities detected
                WHEN MAX(ss.prod_hldng) = 'CASA only'
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA only: Suspicious CASA/Profile'
    
                -- CASA only and no irregularities detected
                WHEN MAX(ss.prod_hldng) = 'CASA only'
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                     AND MAX(COALESCE(ss.has_br_flagged, 0)) = 1   
                THEN
                    'CASA only: Non-Suspicious'
    
                -- =====================================================
                -- 2. CASA AND OTHER PRODUCT HOLDING
                -- OOS further review and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Suspicious OOS'
    
                -- =====================================================
                -- 3. CASA AND OTHER PRODUCT HOLDING
                -- OOS further review and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Suspicious OOS - Further Review Required for FD'
    
                -- =====================================================
                -- 4. CASA AND OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Non-Suspicious'
    
                -- =====================================================
                -- 5. CASA AND OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'CASA + other product holding: Suspicious CASA/Profile - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'CASA and other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'CASA + other product holding: Further Review Required for FD'
    
                -- =====================================================
                -- 6. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS further review and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile - Suspicious OOS'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Suspicious OOS'
    
                -- =====================================================
                -- 7. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS further review and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile - Suspicious OOS - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 1
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Suspicious OOS - Further Review Required for FD'
    
                -- =====================================================
                -- 8. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and no FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 0
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Non-Suspicious'
    
                -- =====================================================
                -- 9. NO CASA, BUT OTHER PRODUCT HOLDING
                -- OOS non-suspicious or NULL and FD
                -- =====================================================
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 1
                THEN
                    'Other product holding only: Suspicious CASA/Profile - Further Review Required for FD'
    
                WHEN MAX(ss.prod_hldng) =
                         'No CASA but have other product holding'
                     AND MAX(COALESCE(ss.has_oos_further_review, 0)) = 0
                     AND MAX(COALESCE(ss.has_fd, 0)) = 1
                     AND MAX(COALESCE(ss.has_str_br_flagged, 0)) = 0
                THEN
                    'Other product holding only: Further Review Required for FD'
    
                -- =====================================================
                -- 10. NO PRODUCT HOLDING
                -- No product holding cases
                -- =====================================================
                WHEN MAX(ss.prod_hldng) =
                         'No product holding'
                THEN
                    MAX(ss.prod_hldng)
                
            END AS conclusion,
    
            -- =========================================================
            -- FLAG WRITEUP
            -- Remove the three-digit sorting prefix after sorting
            -- =========================================================
            REGEXP_REPLACE
            (
                MAX(gr_flag.flag_writeup),
                '([0-9]{{3}})\\|\\|\\|',
                ''
            ) AS flag_writeup,
    
            NULL AS v_institutional_code
    
        FROM
        (
            -- =========================================================
            -- ACCOUNT SOURCE: SECTION_STATUS OUTPUT
            -- =========================================================
            SELECT
                section_status.wrkf_id,
                section_status.gcif,
                section_status.ucif,
                section_status.nm,
                section_status.dob,
                section_status.age,
                section_status.incm_rng_desc,
                section_status.occp,
                section_status.occp_sectr,
                section_status.emplr,
                section_status.mm2h,
                section_status.is_drmt_cust,
                section_status.is_cust_wl,
                section_status.prod_hldng,
                section_status.sal_mtch_by,
                section_status.sal_src,
                section_status.sal_ern_ind,
                section_status.rview_prd,
                section_status.rview_mo,
                section_status.tot_rview_mo,
                section_status.tot_sal_tran_cnt,
                section_status.ltst_tran_dt,
    
                section_status.acct_num,
                section_status.formatted_acct_num,
    
                section_status.acct_comment_block,
                section_status.has_br_flagged,
                section_status.has_str_br_flagged,
                section_status.has_oos_flagged,
                section_status.has_wl_flagged,
                section_status.gos_reason,
                section_status.flag_writeup,
                section_status.has_oos_further_review,
                section_status.has_oos_any,
                section_status.has_fd
    
            FROM sts_sec section_status
        ) ss
    
        LEFT JOIN
        (
            -- =========================================================
            -- CUSTOMER-LEVEL FLAG WRITEUP
            -- Sort numerically by rule number using a padded prefix
            -- =========================================================
            SELECT
                gr.gcif,
    
                CONCAT_WS
                (
                    '\n',
                    SORT_ARRAY
                    (
                        COLLECT_SET
                        (
                            CONCAT
                            (
                                LPAD
                                (
                                    CAST
                                    (
                                        REGEXP_EXTRACT
                                        (
                                            gr.flag_writeup,
                                            'Rule-([0-9]+)',
                                            1
                                        ) AS STRING
                                    ),
                                    3,
                                    '0'
                                ),
                                '|||',
                                TRIM(gr.flag_writeup)
                            )
                        )
                    )
                ) AS flag_writeup
    
            FROM gen_rl gr
    
            WHERE gr.flag_writeup IS NOT NULL
              AND TRIM(gr.flag_writeup) <> ''
    
            GROUP BY
                gr.gcif
        ) gr_flag
            ON ss.gcif = gr_flag.gcif
    
        GROUP BY
            ss.wrkf_id,
            ss.ucif,
            ss.gcif,
            ss.age,
            ss.occp,
            ss.incm_rng_desc,
            ss.sal_mtch_by,
            ss.emplr,
            ss.sal_src,
            ss.mm2h,
            ss.prod_hldng,
            ss.rview_mo
    
    ) cmt
)

INSERT OVERWRITE TABLE getObjectName("L","aar_cust_review_summary","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT 
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(ucif AS STRING) ucif, 
    CAST(cust_info AS STRING) cust_info,
    CAST(ta_comt_cmbn AS STRING) ta_comt_cmbn,
    CAST(gos_rsn_cmbn AS STRING) gos_rsn_cmbn,
    CAST(cncld AS STRING) cncld,
    CAST(fl_writeup AS STRING) fl_writeup,
    CAST(fnl_sts AS STRING) fnl_sts,
    CAST(v_inst_cd AS STRING) v_inst_cd,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM cmt_rview
```

## PKG_AAR_INDIV_CUST_PROFILE

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE`

### PKG_AAR_INDIV_CUST_PROFILE.json

- **File name:** `PKG_AAR_INDIV_CUST_PROFILE.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark/PKG_AAR_INDIV_CUST_PROFILE.json`
- **File type:** `JSON`
- **Size:** `187` bytes

```json
{
    "Begin_Mapping_Command": "PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql",
    "Load_AAR_INDIV_CUST_PROFILE": "PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql"
}
```

### PKG_AAR_INDIV_CUST_PROFILE.py

- **File name:** `PKG_AAR_INDIV_CUST_PROFILE.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/pyspark/PKG_AAR_INDIV_CUST_PROFILE.py`
- **File type:** `PY`
- **Size:** `3243` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_AAR_INDIV_CUST_PROFILE' 
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql

- **File name:** `PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query/PKG_AAR_INDIV_CUST_PROFILE_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `234` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`AAR_INDIV_CUST_PROFILE` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql

- **File name:** `PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_AAR_INDIV_CUST_PROFILE/query/PKG_AAR_INDIV_CUST_PROFILE_Load_AAR_INDIV_CUST_PROFILE.sql`
- **File type:** `SQL`
- **Size:** `961` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","aar_indiv_cust_profile","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(nm AS STRING) nm,
    CAST(dob AS STRING) dob,
    CAST(incm_rng_desc AS STRING) incm_rng,
    CAST(occp AS STRING) occp,
    CAST(occp_sectr AS STRING) occp_sectr,
    CAST(emplr AS STRING) emplr,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
```

## PKG_ACCT_REV_REF

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF`

### PKG_ACCT_REV_REF.json

- **File name:** `PKG_ACCT_REV_REF.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark/PKG_ACCT_REV_REF.json`
- **File type:** `JSON`
- **Size:** `147` bytes

```json
{
    "Begin_Mapping_Command": "PKG_ACCT_REV_REF_Begin_Mapping_Command.sql",
    "Load_ACCT_REV_REF": "PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql"
}
```

### PKG_ACCT_REV_REF.py

- **File name:** `PKG_ACCT_REV_REF.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/pyspark/PKG_ACCT_REV_REF.py`
- **File type:** `PY`
- **Size:** `3282` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_ACCT_REV_REF' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_ACCT_REV_REF_Begin_Mapping_Command.sql

- **File name:** `PKG_ACCT_REV_REF_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query/PKG_ACCT_REV_REF_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `224` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`ACCT_REV_REF` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql

- **File name:** `PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_REV_REF/query/PKG_ACCT_REV_REF_Load_ACCT_REV_REF.sql`
- **File type:** `SQL`
- **Size:** `3299` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day)
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(mo_sal AS DECIMAL(18,6)) mo_sal,
    CAST(anl_sal AS DECIMAL(18,6)) anl_sal,    
    CAST(acct_id AS BIGINT) acct_id, --for joining with mo_acct_bal & mo_acct_lmt
    CAST(acct_num AS STRING) acct_num,
    CAST(acct_type AS STRING) acct_type,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(stdnt_ind AS TINYINT) stdnt_ind,
    CAST(housemaker_ind AS TINYINT) housemaker_ind,
    CAST(unemployed_ind AS TINYINT) unemployed_ind,
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(DATE_FORMAT (me_dt, 'yyyy-MM') AS STRING) rview_mo,
    CAST(DATE_FORMAT(me_dt, 'yyyy') AS STRING) txn_yr, --for joining with mo_acct_bal & mo_acct_lmt
    CAST(DATE_FORMAT(me_dt, 'MM') AS STRING) txn_mo, --for joining with mo_acct_bal & mo_acct_lmt
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ACCT_REV_REF'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
    (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            rview_prd,
            mo_sal,
            anl_sal,
            acct_id,
            acct_num,
            acct_type,
            prod_hldng_type,
            EXPLODE(
                SEQUENCE(
                    TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
                    TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                    INTERVAL 1 MONTH
                )
            ) AS me_dt,
            stdnt_ind,
            housemaker_ind,
            unemployed_ind,
            stdnt_ovr_26_age_ind,
            busn_occp_ind,
            whitelst_salr_ind,
            mo_sal_blw_20k_ind,
            chief_exec_ind,
            prft_mrgn,
            incm_recency_ind            
        FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
        AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
        AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) base;
```

## PKG_ACCT_RISK_PRFL

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL`

### PKG_ACCT_RISK_PRFL.json

- **File name:** `PKG_ACCT_RISK_PRFL.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark/PKG_ACCT_RISK_PRFL.json`
- **File type:** `JSON`
- **Size:** `155` bytes

```json
{
    "Begin_Mapping_Command": "PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql",
    "Load_ACCT_RISK_PRFL": "PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql"
}
```

### PKG_ACCT_RISK_PRFL.py

- **File name:** `PKG_ACCT_RISK_PRFL.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/pyspark/PKG_ACCT_RISK_PRFL.py`
- **File type:** `PY`
- **Size:** `3235` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_ACCT_RISK_PRFL' 
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql

- **File name:** `PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query/PKG_ACCT_RISK_PRFL_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `226` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`ACCT_RISK_PRFL` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql

- **File name:** `PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_ACCT_RISK_PRFL/query/PKG_ACCT_RISK_PRFL_Load_ACCT_RISK_PRFL.sql`
- **File type:** `SQL`
- **Size:** `68336` bytes

```sql
WITH flag_1_cntpty_cte AS (
SELECT
    base.gcif,
    base.acct_num,
    base.tot_yrly_clean_cr_amt,
    CASE
        WHEN base.anl_sal > 0
        THEN base.tot_yrly_clean_cr_amt / base.anl_sal
        ELSE NULL
    END AS fl_1_clean_cr_ratio,
    base.fl_1_top_clean_dep,
    CASE
        WHEN (
                (base.busn_occp_ind = 0 AND base.mo_sal_blw_20k_ind = 1)
                OR base.cnstt_cpty_amt_ind = 0
             )
             AND NOT (
                base.stdnt_ind = 1
                AND base.tot_customer_clean_cr_amt < 24000
             )
             AND NOT (
                base.housemaker_ind = 1
                AND base.cust_uniq_cpty_cnt <= 10
                AND base.tot_customer_clean_cr_amt < 24000
             )
             AND base.tot_yrly_clean_cr_amt > (3 * base.anl_sal)
        THEN 1
        ELSE 0
    END AS fl_1_clean_dep_gt3x
FROM (
    SELECT
        aam.gcif,
        aam.acct_num,
        aam.tot_yrly_clean_cr_amt,
        am.stdnt_ind,
        am.housemaker_ind,
        am.anl_sal,
        am.busn_occp_ind,
        am.mo_sal_blw_20k_ind,
        cpty.cnstt_cpty_amt_ind,
        cpty.fl_1_top_clean_dep,
        cust.tot_customer_clean_cr_amt,
        cust.cust_uniq_cpty_cnt
    FROM (
        SELECT
            gcif,
            acct_num,
            CAST(REGEXP_REPLACE(tot_yrly_clean_cr_amt, ',', '')AS DOUBLE) AS tot_yrly_clean_cr_amt
        FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) aam

    LEFT JOIN (
        SELECT
            gcif,
            acct_num,
            MAX(stdnt_ind) AS stdnt_ind,
            MAX(housemaker_ind) AS housemaker_ind,
            MAX(anl_sal) AS anl_sal,
            MAX(busn_occp_ind) AS busn_occp_ind,
            MAX(mo_sal_blw_20k_ind) AS mo_sal_blw_20k_ind
        FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        GROUP BY
            gcif,
            acct_num
    ) am
        ON aam.gcif = am.gcif
       AND aam.acct_num = am.acct_num

    LEFT JOIN (

        SELECT
            acp.gcif,
            acp.acct_num,
            CASE
                WHEN
                    SUM(
                        CASE
                            WHEN ct.cnstt_ind = 1
                            THEN acp.yrly_cntpty_incm_cr_amt
                            ELSE 0
                        END
                    ) > 0
                    AND
                    SUM(
                        CASE
                            WHEN ct.cnstt_ind = 1
                            THEN acp.yrly_cntpty_incm_cr_amt
                            ELSE 0
                        END
                    ) = MAX(aam2.tot_yrly_cr_amt)
                THEN 1
                ELSE 0
            END AS cnstt_cpty_amt_ind,
            MAX(top3.fl_1_top_clean_dep) AS fl_1_top_clean_dep

        FROM (
            SELECT *
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) acp
		
        LEFT JOIN (
            SELECT
                cp.gcif,
                cp.acct_num,
                cp.cntpty,
                cp.fx_incm_cat,
                cp.cntpty_incm_cr_amt,
                CASE
                    WHEN COUNT(DISTINCT cp.rview_mo)
                         = MAX(am.acct_mth_cnt)
                    THEN 1
                    ELSE 0
                END AS cnstt_ind
            FROM getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") cp

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    COUNT(DISTINCT rview_mo) AS acct_mth_cnt
                FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                GROUP BY
                    gcif,
                    acct_num
            ) am
                ON cp.gcif = am.gcif
               AND cp.acct_num = am.acct_num
            WHERE cp.cntpty_incm_cr_amt > 0
            AND cp.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND cp.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND cp.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
			
            GROUP BY
                cp.gcif,
                cp.acct_num,
                cp.cntpty,
                cp.fx_incm_cat,
                cp.cntpty_incm_cr_amt
        ) ct
            ON acp.gcif = ct.gcif
           AND acp.acct_num = ct.acct_num
           AND acp.cntpty = ct.cntpty
           AND COALESCE(
                   acp.fx_incm_cat,
                   'N/A'
               ) = COALESCE(
                   ct.fx_incm_cat,
                   'N/A'
               )

        LEFT JOIN (
            SELECT
                gcif,
                acct_num,
                CAST(REGEXP_REPLACE(tot_yrly_cr_amt, ',', '')AS DOUBLE) AS tot_yrly_cr_amt
            FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) aam2
            ON acp.gcif = aam2.gcif
           AND acp.acct_num = aam2.acct_num

        LEFT JOIN (
            SELECT
                gcif,
                acct_num,
                CONCAT_WS(
                    ', ',
                    COLLECT_LIST(cntpty)
                ) AS fl_1_top_clean_dep
            FROM (
                SELECT
                    gcif,
                    acct_num,
                    cntpty,
                    ROW_NUMBER() OVER (
                        PARTITION BY gcif, acct_num
                        ORDER BY yrly_cntpty_incm_cr_amt DESC
                    ) AS rn
                FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) t
            WHERE rn <= 3
            GROUP BY
                gcif,
                acct_num
        ) top3
            ON acp.gcif = top3.gcif
           AND acp.acct_num = top3.acct_num
        GROUP BY
            acp.gcif,
            acp.acct_num
    ) cpty
        ON aam.gcif = cpty.gcif
       AND aam.acct_num = cpty.acct_num

    LEFT JOIN (
        SELECT
            clean.gcif,
            clean.tot_customer_clean_cr_amt,
            cp.cust_uniq_cpty_cnt
        FROM (
            SELECT
                gcif,
                SUM(CAST(REGEXP_REPLACE(tot_yrly_clean_cr_amt, ',', '')AS DOUBLE)) AS tot_customer_clean_cr_amt
            FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY
                gcif
        ) clean

        LEFT JOIN (
            SELECT
                gcif,
                COUNT(DISTINCT cntpty) AS cust_uniq_cpty_cnt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY
                gcif
        ) cp
            ON clean.gcif = cp.gcif
    ) cust
        ON aam.gcif = cust.gcif
) base
)

INSERT OVERWRITE TABLE getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    CAST(frm_acct_num AS STRING) frm_acct_num,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(tot_yrly_cr_amt AS STRING) tot_yrly_cr_amt,
    CAST(tot_yrly_clean_cr_amt AS STRING) tot_yrly_clean_cr_amt,
    CAST(clean_yrly_dep_cnt AS BIGINT) clean_yrly_dep_cnt,
    CAST(max_yrly_cntpty_dr_cnt AS BIGINT) max_yrly_cntpty_dr_cnt,
    CAST(cntpty_dr_cnt_rank_list AS STRING) cntpty_dr_cnt_rank_list,
    CAST(tot_yrly_cash_cr_amt AS STRING) tot_yrly_cash_cr_amt,
    CAST(tot_cash_rltd_wdrw_amt AS STRING) tot_cash_rltd_wdrw_amt,
    CAST(tot_chq_dep_amt AS STRING) tot_chq_dep_amt,
    CAST(tot_chq_wdrw_amt AS STRING) tot_chq_wdrw_amt,
    CAST(unrec_ratio AS STRING) unrec_ratio,
    CAST(tot_yrly_cash_dep_in_rng_amt AS STRING) tot_yrly_cash_dep_in_rng_amt,
    CAST(tot_yrly_cash_dep_in_rng_cnt AS STRING) tot_yrly_cash_dep_in_rng_cnt,
    CAST(uniq_cntpty_cr_cnt AS BIGINT) uniq_cntpty_cr_cnt,
    CAST(cntpty_cr_cnt_rank_list AS STRING) cntpty_cr_cnt_rank_list,
    CAST(tot_yrly_ewlt_cr_amt AS STRING) tot_yrly_ewlt_cr_amt,
    CAST(tot_yrly_ewlt_cr_cnt AS BIGINT) tot_yrly_ewlt_cr_cnt,
    CAST(tot_yrly_ewlt_dr_amt AS STRING) tot_yrly_ewlt_dr_amt,
    CAST(tot_yrly_ewlt_dr_cnt AS BIGINT) tot_yrly_ewlt_dr_cnt,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_mony_lend_ind AS TINYINT) sens_mony_lend_ind,
    CAST(sens_tf_ind AS TINYINT) sens_tf_ind,
    CAST(max_mo_cr_amt AS DECIMAL(20,2)) max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(20,2)) max_mo_dr_amt,
    CAST(hr_ctry_ind AS TINYINT) hr_ctry_ind,
    CAST(hr_ctry_list AS STRING) hr_ctry_list,
    CAST(active_acct_txn_cnt AS BIGINT) active_acct_txn_cnt,
    CAST(acct_txn_cnt AS BIGINT) acct_txn_cnt,
    CAST(drmt_acct_ind AS TINYINT) drmt_acct_ind,
    CAST(bank_init_man_drmt_ind AS TINYINT) bank_init_man_drmt_ind,
    CAST(tot_mo_cust_cr_cnt AS BIGINT) tot_mo_cust_cr_cnt,
    CAST(tot_mo_cust_dr_cnt AS BIGINT) tot_mo_cust_dr_cnt,
    CAST(tot_mo_cust_salr_cr_cnt AS BIGINT) tot_mo_cust_salr_cr_cnt,
    CAST(tot_mo_cust_rcur_dr_cnt AS BIGINT) tot_mo_cust_rcur_dr_cnt,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(tot_rview_mo AS INT) tot_rview_mo,
    CAST(fl_1_clean_cr_ratio AS STRING) fl_1_clean_cr_ratio,
    CAST(fl_1_top_clean_dep AS STRING) fl_1_top_clean_dep,
    CAST(fl_2_spike_cr_amt_list AS STRING) fl_2_spike_cr_amt_list,
    CAST(fl_2_spike_cr_ratio AS STRING) fl_2_spike_cr_ratio,
    CAST(fl_2_spike_cr_mo_list AS STRING) fl_2_spike_cr_mo_list,
    CAST(fl_3_spike_dr_mo_list AS STRING) fl_3_spike_dr_mo_list,
    CAST(fl_5_me_jump_mo_list AS STRING) fl_5_me_jump_mo_list,
    CAST(fl_6_high_me_bal_vs_incm_mo AS STRING) fl_6_high_me_bal_vs_incm_mo,
    CAST(fl_6_me_bal_vs_incm_ratio AS STRING) fl_6_me_bal_vs_incm_ratio,
    CAST(fl_6_high_me_bal_vs_incm_prev_mo AS STRING) fl_6_high_me_bal_vs_incm_prev_mo,
    CAST(fl_7_cash_vs_sal_ratio AS STRING) fl_7_cash_vs_sal_ratio,
    CAST(fl_8_cash_wdrw_vs_dep_ratio AS STRING) fl_8_cash_wdrw_vs_dep_ratio,
    CAST(fl_9_chq_vs_sal_ratio AS STRING) fl_9_chq_vs_sal_ratio,
    CAST(fl_10_chq_wdrw_vs_dep_ratio AS STRING) fl_10_chq_wdrw_vs_dep_ratio,
    CAST(fl_12_cash_dep_cnt_list AS STRING) fl_12_cash_dep_cnt_list,
    CAST(fl_12_cash_dep_mo_list AS STRING) fl_12_cash_dep_mo_list,
    CAST(fl_13_immdt_wdrw_amt_list AS STRING) fl_13_immdt_wdrw_amt_list,
    CAST(fl_13_immdt_wdrw_mo_list AS STRING) fl_13_immdt_wdrw_mo_list,
    CAST(fl_14_wdrw_affct_me_drop_40_pct_mo_list AS STRING) fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    CAST(fl_15_frgn_tt_cr_mo_list AS STRING) fl_15_frgn_tt_cr_mo_list,
    CAST(fl_15_frgn_tt_cr_kywd_list AS STRING) fl_15_frgn_tt_cr_kywd_list,
    CAST(fl_16_frgn_tt_dr_mo_list AS STRING) fl_16_frgn_tt_dr_mo_list,
    CAST(fl_16_frgn_tt_dr_kywd_list AS STRING) fl_16_frgn_tt_dr_kywd_list,
    CAST(fl_18_high_days_small_dep_cnt AS STRING) fl_18_high_days_small_dep_cnt,
    CAST(fl_18_high_days_small_dep_list AS STRING) fl_18_high_days_small_dep_list,
    CAST(fl_21_abnml_ewlt_inflw_mo_list AS STRING) fl_21_abnml_ewlt_inflw_mo_list,
    CAST(fl_22_abnml_ewlt_outflw_mo_list AS STRING) fl_22_abnml_ewlt_outflw_mo_list,
    CAST(fl_busn_rule_acct_1_yes AS TINYINT) fl_busn_rule_acct_1_yes,
    CAST(fl_busn_rule_acct_1_no AS TINYINT) fl_busn_rule_acct_1_no,
    CAST(fl_busn_rule_acct_2_yes AS TINYINT) fl_busn_rule_acct_2_yes,
    CAST(fl_busn_rule_acct_2_no AS TINYINT) fl_busn_rule_acct_2_no,
    CAST(fl_busn_rule_acct_3_yes AS TINYINT) fl_busn_rule_acct_3_yes,
    CAST(fl_busn_rule_acct_3_no AS TINYINT) fl_busn_rule_acct_3_no,
    CAST(fl_busn_rule_acct_4_yes AS TINYINT) fl_busn_rule_acct_4_yes,
    CAST(fl_busn_rule_acct_4_no AS TINYINT) fl_busn_rule_acct_4_no,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4a' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4a_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4b' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4b_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4c' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4c_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4d' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4d_yes,
    CAST(
		CASE
			WHEN prod_hldng_type = 'CASA'
				THEN
					CASE
						WHEN fl_4_condition = '4e' THEN 1
						ELSE 0
					END
			ELSE NULL
		END AS TINYINT
	) fl_busn_rule_acct_4e_yes,
    CAST(
		CASE
        WHEN prod_hldng_type = 'CASA'
            THEN
                CASE
                    WHEN fl_4_condition = '4f' THEN 1
                    ELSE 0
                END
        ELSE NULL
    END AS TINYINT
	) fl_busn_rule_acct_4f_yes,
    CAST(fl_busn_rule_acct_5_yes AS TINYINT) fl_busn_rule_acct_5_yes,
    CAST(fl_busn_rule_acct_5_no AS TINYINT) fl_busn_rule_acct_5_no,
    CAST(fl_busn_rule_acct_6_yes AS TINYINT) fl_busn_rule_acct_6_yes,
    CAST(fl_busn_rule_acct_6_no AS TINYINT) fl_busn_rule_acct_6_no,
    CAST(fl_busn_rule_acct_7_yes AS TINYINT) fl_busn_rule_acct_7_yes,
    CAST(fl_busn_rule_acct_7_no AS TINYINT) fl_busn_rule_acct_7_no,
    CAST(fl_busn_rule_acct_8_yes AS TINYINT) fl_busn_rule_acct_8_yes,
    CAST(fl_busn_rule_acct_8_no AS TINYINT) fl_busn_rule_acct_8_no,
    CAST(fl_busn_rule_acct_9_yes AS TINYINT) fl_busn_rule_acct_9_yes,
    CAST(fl_busn_rule_acct_9_no AS TINYINT) fl_busn_rule_acct_9_no,
    CAST(fl_busn_rule_acct_10_yes AS TINYINT) fl_busn_rule_acct_10_yes,
    CAST(fl_busn_rule_acct_10_no AS TINYINT) fl_busn_rule_acct_10_no,
    CAST(fl_busn_rule_acct_11_yes AS TINYINT) fl_busn_rule_acct_11_yes,
    CAST(fl_busn_rule_acct_11_no AS TINYINT) fl_busn_rule_acct_11_no,
    CAST(fl_busn_rule_acct_12_yes AS TINYINT) fl_busn_rule_acct_12_yes,
    CAST(fl_busn_rule_acct_12_no AS TINYINT) fl_busn_rule_acct_12_no,
    CAST(fl_busn_rule_acct_13_yes AS TINYINT) fl_busn_rule_acct_13_yes,
    CAST(fl_busn_rule_acct_13_no AS TINYINT) fl_busn_rule_acct_13_no,
    CAST(fl_busn_rule_acct_14_yes AS TINYINT) fl_busn_rule_acct_14_yes,
    CAST(fl_busn_rule_acct_14_no AS TINYINT) fl_busn_rule_acct_14_no,
    CAST(fl_busn_rule_acct_15_yes AS TINYINT) fl_busn_rule_acct_15_yes,
    CAST(fl_busn_rule_acct_15_no AS TINYINT) fl_busn_rule_acct_15_no,
    CAST(fl_busn_rule_acct_16_yes AS TINYINT) fl_busn_rule_acct_16_yes,
    CAST(fl_busn_rule_acct_16_no AS TINYINT) fl_busn_rule_acct_16_no,
    CAST(fl_busn_rule_acct_17_yes AS TINYINT) fl_busn_rule_acct_17_yes,
    CAST(fl_busn_rule_acct_17_no AS TINYINT) fl_busn_rule_acct_17_no,
    CAST(fl_busn_rule_acct_18_yes AS TINYINT) fl_busn_rule_acct_18_yes,
    CAST(fl_busn_rule_acct_18_no AS TINYINT) fl_busn_rule_acct_18_no,
    CAST(fl_busn_rule_acct_19_yes AS TINYINT) fl_busn_rule_acct_19_yes,
    CAST(fl_busn_rule_acct_19_no AS TINYINT) fl_busn_rule_acct_19_no,
    CAST(fl_busn_rule_acct_20_yes AS TINYINT) fl_busn_rule_acct_20_yes,
    CAST(fl_busn_rule_acct_20_no AS TINYINT) fl_busn_rule_acct_20_no,
    CAST(fl_busn_rule_acct_21_yes AS TINYINT) fl_busn_rule_acct_21_yes,
    CAST(fl_busn_rule_acct_21_no AS TINYINT) fl_busn_rule_acct_21_no,
    CAST(fl_busn_rule_acct_22_yes AS TINYINT) fl_busn_rule_acct_22_yes,
    CAST(fl_busn_rule_acct_22_no AS TINYINT) fl_busn_rule_acct_22_no,
    CAST(
		CASE
			WHEN mo_sal IS NOT NULL
			 AND whitelst_salr_ind = 1
			 AND max_mo_cr_amt <= (2 * mo_sal)
			 AND max_mo_dr_amt <= (2 * mo_sal)
			 AND sens_gmbl_man_ind = 0
			 AND sens_mony_lend_ind = 0
			 AND sens_tf_ind = 0
			 AND hr_ctry_ind = 0
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_whitelst_1_low_rsk_cust_acct,
    CAST(
		CASE
			WHEN SUBSTR(acct_num,1,1) = 1
			 AND jnt_acct_ind = 1
			 AND yrly_allowed_cr_ind = 1
			 AND yrly_allowed_dr_ind = 1
			 AND tot_yrly_cr_cnt > 0
			 AND tot_yrly_dr_cnt > 0
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_whitelst_5_jnt_acct,
    CAST(fl_oos_suspc_cc_yes AS TINYINT) fl_oos_suspc_cc_yes,
    CAST(fl_oos_suspc_cc_no AS TINYINT) fl_oos_suspc_cc_no,
    CAST(fl_oos_fd_yes AS TINYINT) fl_oos_fd_yes,
    CAST(fl_oos_fd_no AS TINYINT) fl_oos_fd_no,
    CAST(fl_oos_suspc_ln_yes AS TINYINT) fl_oos_suspc_ln_yes,
    CAST(fl_oos_suspc_ln_no AS TINYINT) fl_oos_suspc_ln_no, 
    CAST(fl_oos_suspc_hp_yes AS TINYINT) fl_oos_suspc_hp_yes,
    CAST(fl_oos_suspc_hp_no AS TINYINT) fl_oos_suspc_hp_no,
    CAST(fl_oos_cr_lmt_amt AS DECIMAL(20,2)) fl_oos_cr_lmt_amt,
    CAST(fl_oos_curr_bal_amt AS DECIMAL(20,2)) fl_oos_curr_bal_amt,
    CAST(fl_oos_pct_bal_chg AS DECIMAL(20,2)) fl_oos_pct_bal_chg,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ACCT_RISK_PRFL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num,
        frm_acct_num,
        prod_hldng_type,
        rview_mo,
        mo_sal,
        anl_sal,

        --COMMENT METRICS
        --BR1, BR4, BR19
        tot_yrly_cr_amt,
        --BR1
        tot_yrly_clean_cr_amt,
        --BR4
        clean_yrly_dep_cnt,
        --BR4
        max_yrly_cntpty_dr_cnt,
        --BR4
        cntpty_dr_cnt_rank_list,
        --BR7
        tot_yrly_cash_cr_amt,
        --BR8
        tot_cash_rltd_wdrw_amt,
        --BR9
        tot_chq_dep_amt,
        --BR10
        tot_chq_wdrw_amt,
        --BR11
        unrec_ratio,
        --BR12
        tot_yrly_cash_dep_in_rng_amt,
        tot_yrly_cash_dep_in_rng_cnt,
        --BR17
        uniq_cntpty_cr_cnt,
        cntpty_cr_cnt_rank_list,
        --BR21
        tot_yrly_ewlt_cr_amt,
        tot_yrly_ewlt_cr_cnt,
        --BR22
        tot_yrly_ewlt_dr_amt,
        tot_yrly_ewlt_dr_cnt,

        --WHITELIST_METRICS
        -- fl_whitelist_1_low_risk_customer
        incm_recency_ind,
        whitelst_salr_ind,
        sens_gmbl_man_ind,
        sens_mony_lend_ind,
        sens_tf_ind,
        max_mo_cr_amt, --WL3 use also
        max_mo_dr_amt,
        hr_ctry_ind,
        hr_ctry_list, --not sure use or not, kiv

        -- fl_whitelist_2_bank_initiated_txn
        active_acct_txn_cnt,
        acct_txn_cnt,
        drmt_acct_ind,

        CASE
            WHEN bank_init_man_ind = 1
              OR drmt_acct_ind = 1
            THEN 1
            ELSE 0
        END AS bank_init_man_drmt_ind,

        -- fl_whitelist_3_minimal_activity
        --max_mo_cr_non_bank_amt,
        --max_mo_dr_non_bank_amt,

        -- fl_whitelist_4_recurring_utilities
        tot_mo_cust_cr_cnt,
        tot_mo_cust_dr_cnt,
        tot_mo_cust_salr_cr_cnt,
        tot_mo_cust_rcur_dr_cnt,

        --CASE
            --WHEN tot_mo_cust_cr_cnt = tot_mo_cust_salaried_cr_cnt
             --AND tot_mo_cust_dr_cnt = tot_mo_cust_recurring_dr_cnt
             --AND tot_mo_cust_cr_cnt = 1
            --THEN 1
            --ELSE 0
        --END AS rcur_util,

        -- fl_whitelist_5_joint_accounts
        jnt_acct_ind,
        yrly_allowed_cr_ind,
        yrly_allowed_dr_ind,
        tot_yrly_cr_cnt,
        tot_yrly_dr_cnt,

        tot_rview_mo,

        --COMMENTS
        --BR1 COMMENT
        fl_1_clean_cr_ratio,
        fl_1_top_clean_dep,
        --BR2 COMMENT
        fl_2_spike_cr_amt_list,
        fl_2_spike_cr_ratio,
        fl_2_spike_cr_mo_list,
        --BR3 COMMENT
        fl_3_spike_dr_mo_list,
        --BR5 COMMENT
        fl_5_me_jump_mo_list,
        --BR6 COMMENT
        fl_6_high_me_bal_vs_incm_mo,
        fl_6_me_bal_vs_incm_ratio,
        fl_6_high_me_bal_vs_incm_prev_mo,
        --BR7 COMMENT
        fl_7_cash_vs_sal_ratio,
        --BR8 COMMENT
        fl_8_cash_wdrw_vs_dep_ratio,
        --BR9 COMMENT
        fl_9_chq_vs_sal_ratio,
        --BR10 COMMENT
        fl_10_chq_wdrw_vs_dep_ratio,
        --BR12 COMMENT
        fl_12_cash_dep_cnt_list,
        fl_12_cash_dep_mo_list,
        --BR13 COMMENT
        fl_13_immdt_wdrw_amt_list, --withdrawal but they want deposit so they would raise CR later
        fl_13_immdt_wdrw_mo_list,
        --BR14 COMMENT
        fl_14_wdrw_affct_me_drop_40_pct_mo_list,
        --BR15 COMMENT
        fl_15_frgn_tt_cr_mo_list,
        fl_15_frgn_tt_cr_kywd_list,
        --BR16 COMMENT
        fl_16_frgn_tt_dr_mo_list,
        fl_16_frgn_tt_dr_kywd_list,
        --BR18 COMMENT
        fl_18_high_days_small_dep_cnt,
        fl_18_high_days_small_dep_list,
        --BR21 COMMENT
        fl_21_abnml_ewlt_inflw_mo_list,
        --BR22 COMMENT
        fl_22_abnml_ewlt_outflw_mo_list,

        --fl_INDICATORS
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_1_clean_dep_gt3x_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_1_yes,
        CASE
           WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_1_clean_dep_gt3x_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_1_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN 
                    CASE
                        WHEN fl_2_spike_cr_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_2_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN 
                    CASE
                        WHEN fl_2_spike_cr_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_2_no,

        -- CASE
            -- WHEN fl_3_spike_dr = 1
            -- THEN 1
            -- ELSE 0
        -- END AS fl_busn_rule_acct_3_yes,
        -- CASE
            -- WHEN fl_3_spike_dr = 0
            -- THEN 1
            -- ELSE 0
        -- END AS fl_busn_rule_acct_3_no,
        --DISCREPANCY EDIT
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN spike_dr_mo_cnt > 2
                             AND busn_occp_ind = 0
                             AND mo_sal_blw_20k_ind = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_3_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN NOT (
                                 spike_dr_mo_cnt > 2
                                 AND busn_occp_ind = 0
                                 AND mo_sal_blw_20k_ind = 1
                             )
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_3_no,

        --fl_4_high_dep_cnt, --subfl for comment
        --fl_4_high_dr_cnt, --subfl for comment
         CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_4_dep_greater_than_threshold = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_4_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_4_dep_greater_than_threshold = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_4_no,

        -- SUBflS FOR fl 4 COMMENT 
        -- Ordered CASE follows the original Python if/elif priority
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        -- 4a: Exempt occupation, deposits above 240, no withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(busn_occp_ind, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 240
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) < 96
                        THEN '4a'

                        -- 4b: Exempt occupation, deposits below 240, has withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(busn_occp_ind, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) < 240
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4b'

                        -- 4c: Exempt occupation, deposits above 240, has withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(busn_occp_ind, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 240
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4c'

                        -- 4d: Deposits above 120, no withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 120
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) < 96
                        THEN '4d'

                        -- 4e: Deposits above 120, has withdrawal
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(clean_yrly_dep_cnt, 0) > 120
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4e'

                        -- 4f: Has withdrawal only
                        WHEN COALESCE(fl_4_dep_greater_than_threshold, 0) = 1
                             AND COALESCE(max_yrly_cntpty_dr_cnt, 0) > 96
                        THEN '4f'

                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_4_condition,
         -- SUBflS FOR fl 4 COMMENT 

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_5_me_50pct_yr_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_5_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_5_me_50pct_yr_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_5_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_6_high_me_bal_vs_incm_final= 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_6_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_6_high_me_bal_vs_incm_final= 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_6_no,

         CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_7_abnml_cash_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_7_yes,
       CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_7_abnml_cash_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_7_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_8_cash_wd_50_pct_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_8_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_8_cash_wd_50_pct_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_8_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_9_chq_dep_per_yr_30000_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_9_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_9_chq_dep_per_yr_30000_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_9_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_10_chq_wd_50_pct_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_10_yes,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_10_chq_wd_50_pct_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_10_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_11_unrec_gt30pct = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_11_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_11_unrec_gt30pct = 0
                        THEN 1
                        ELSE 0
                    END
        END AS fl_busn_rule_acct_11_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_12_yrly_cash_dep_in_rng_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_12_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_12_yrly_cash_dep_in_rng_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_12_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_13_yrly_immdt_wd_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_13_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_13_yrly_immdt_wd_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_13_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_14_wd_affct_me_drop_40pct_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_14_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_14_wd_affct_me_drop_40pct_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_14_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_15_frgn_tt_cr_spike_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_15_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_15_frgn_tt_cr_spike_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_15_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_16_frgn_tt_dr_spike_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_16_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_16_frgn_tt_dr_spike_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_16_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_17_many_counterparty = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_17_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_17_many_counterparty = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_17_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_18_gmbl_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_18_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_18_gmbl_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_18_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_19_outdated_cust_info_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_19_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_19_outdated_cust_info_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_19_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_20_high_yrly_prft_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_20_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_20_high_yrly_prft_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_20_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_21_abnml_ewallet_inflow_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_21_yes,
        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_21_abnml_ewallet_inflow_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_21_no,

        CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_22_abnml_ewallet_outflow_final = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_22_yes,
         CASE
            WHEN prod_hldng_type = 'CASA'
                THEN
                    CASE
                        WHEN fl_22_abnml_ewallet_outflow_final = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_busn_rule_acct_22_no,

        --OOS_fl
        CASE
            WHEN prod_hldng_type = 'Credit Card'
                THEN
                    CASE
                        WHEN fl_oos_sus_credit_card = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_suspc_cc_yes,
        CASE
            WHEN prod_hldng_type = 'Credit Card'
                THEN
                    CASE
                        WHEN fl_oos_sus_credit_card = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_suspc_cc_no,

        CASE
            WHEN prod_hldng_type = 'Fixed Deposit'
                THEN
                    CASE
                        WHEN fl_oos_fixed_deposit = 1
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_fd_yes,
        CASE
            WHEN prod_hldng_type = 'Fixed Deposit'
                THEN
                    CASE
                        WHEN fl_oos_fixed_deposit = 0
                        THEN 1
                        ELSE 0
                    END
            ELSE NULL
        END AS fl_oos_fd_no,

        CASE
            WHEN prod_hldng_type = 'Loan'
                THEN
                    CASE
                        WHEN fl_oos_sus_loan = 1
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_ln_yes,
        CASE
            WHEN prod_hldng_type = 'Loan'
                THEN
                    CASE
                        WHEN fl_oos_sus_loan = 0
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_ln_no, 

        CASE
            WHEN prod_hldng_type = 'Hire Purchase'
                THEN
                    CASE
                        WHEN fl_oos_sus_hp = 1
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_hp_yes,
        CASE
            WHEN prod_hldng_type = 'Hire Purchase'
                THEN
                    CASE
                        WHEN fl_oos_sus_hp = 0
                        THEN 1
                        ELSE NULL
                    END
            ELSE NULL
        END AS fl_oos_suspc_hp_no ,

        cr_lmt_amt AS fl_oos_cr_lmt_amt,
        curr_bal_amt AS fl_oos_curr_bal_amt,
        var_pct AS fl_oos_pct_bal_chg

    FROM (
        SELECT
            lvl1.*,

            COUNT(lvl1.rview_mo) OVER (
                PARTITION BY lvl1.gcif, lvl1.acct_num
            ) AS tot_rview_mo,

            CASE
                WHEN lvl1.cc_ind = 1
                THEN CONCAT(
                        REPEAT('X', LENGTH(CAST(lvl1.acct_num AS STRING)) - 4),
                        SUBSTR(CAST(lvl1.acct_num AS STRING), -4)
                )
                ELSE CONCAT(
                        SUBSTR(CAST(lvl1.acct_num AS STRING), 1, 1),
                        '-',
                        SUBSTR(CAST(lvl1.acct_num AS STRING), -4)
                )
            END AS frm_acct_num,

            --CASE
                --WHEN lvl1.cnstt_cntpty_amt_ind = 0
                    --AND NOT (
                        --lvl1.stdnt_ind = 1
                        --AND lvl1.tot_yrly_clean_cr_amt <= 24000
                    --)
                    --AND NOT (
                        --lvl1.housemaker_ind = 1
                        --AND lvl1.yrly_cntpty_cr_cnt <= 10
                        --AND lvl1.tot_yrly_clean_cr_amt <= 24000
                    --)
                    --AND lvl1.tot_yrly_clean_cr_amt > (3 * lvl1.anl_sal)
                --THEN 1
                --ELSE 0
            --END AS fl_1_clean_dep_gt3x,

            COALESCE(lvl1.fl_1_clean_dep_gt3x, 0) AS fl_1_clean_dep_gt3x_final,
            COALESCE(lvl1.fl_2_spike_cr, 0) AS fl_2_spike_cr_final,

            -- CASE
                -- WHEN lvl1.spike_dr_mo_cnt > 2
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- ELSE 0
            -- END AS fl_3_spike_dr,

            --DISCREPANCY EDIT
            SUM(spike_dr_mo_ind) OVER (
                PARTITION BY gcif, acct_num
            ) AS spike_dr_mo_cnt,

            --DISCREPANCY EDIT
            CONCAT_WS(
                ',',
                SORT_ARRAY(
                    COLLECT_SET(
                        CASE
                            WHEN spike_dr_mo_ind = 1
                            THEN rview_mo
                        END
                    ) OVER (
                        PARTITION BY gcif, acct_num
                    )
                )
            ) AS fl_3_spike_dr_mo_list, --need to see Spark support window function in COLLECT_SET or not

            -- CASE
                -- WHEN lvl1.clean_yrly_dep_cnt > 120
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- WHEN lvl1.clean_yrly_dep_cnt > 240
                -- THEN 1
                -- ELSE 0
            -- END AS fl_4_high_dep_cnt, --subfl for comment

            --DISCREPANCY EDIT
            --CASE
                --WHEN lvl1.clean_yrly_dep_cnt > 120
                    --AND lvl1.busn_occp_ind = 0
                    --AND lvl1.mo_sal_blw_20k_ind = 1
                --THEN 1
                --WHEN lvl1.clean_yrly_dep_cnt >= 240
                --THEN 1
                --ELSE 0
            --END AS fl_4_high_dep_cnt, --subfl for comment

            --CASE
                --WHEN lvl1.max_yrly_cntpty_dr_cnt > 96
                --THEN 1
                --ELSE 0
            --END AS fl_4_high_dr_cnt, --subfl for comment

            -- CASE
                -- WHEN lvl1.clean_yrly_dep_cnt > 120
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- WHEN lvl1.clean_yrly_dep_cnt > 240
                -- THEN 1
                -- WHEN lvl1.max_yrly_cntpty_dr_cnt > 96
                -- THEN 1
                -- ELSE 0
            -- END AS fl_4_dep_greater_than_threshold,

            --DISCREPANCY EDIT
            CASE
                WHEN lvl1.clean_yrly_dep_cnt > 120
                    AND lvl1.busn_occp_ind = 0
                    AND lvl1.mo_sal_blw_20k_ind = 1
                THEN 1
                WHEN lvl1.clean_yrly_dep_cnt >= 240
                THEN 1
                WHEN lvl1.max_yrly_cntpty_dr_cnt > 96
                THEN 1
                ELSE 0
            END AS fl_4_dep_greater_than_threshold,



            COALESCE(lvl1.fl_5_me_50_pct_yr, 0) AS fl_5_me_50pct_yr_final,
            COALESCE(lvl1.fl_6_high_me_bal_vs_incm, 0) AS fl_6_high_me_bal_vs_incm_final,
            COALESCE(lvl1.fl_7_abnml_cash, 0) AS fl_7_abnml_cash_final,
            COALESCE(lvl1.fl_8_cash_wdrw_50_pct, 0) AS fl_8_cash_wd_50_pct_final,
            COALESCE(lvl1.fl_9_chq_dep_per_yr_30000, 0) AS fl_9_chq_dep_per_yr_30000_final,
            COALESCE(lvl1.fl_10_chq_wdrw_50_pct, 0) AS fl_10_chq_wd_50_pct_final,

            CASE
                WHEN lvl1.cnstt_cntpty_amt_ind = 0
                    AND lvl1.unrec_ratio > 0.3
                    AND lvl1.unrec_cntpty_cr_amt >= 10000
                    AND lvl1.busn_occp_ind = 0
                    AND lvl1.mo_sal_blw_20k_ind = 1
                THEN 1
                ELSE 0
            END AS fl_11_unrec_gt30pct,

            COALESCE(lvl1.fl_12_yrly_cash_dep_in_rng, 0) AS fl_12_yrly_cash_dep_in_rng_final,
            COALESCE(lvl1.fl_13_yrly_immdt_wdrw, 0) AS fl_13_yrly_immdt_wd_final,
            COALESCE(lvl1.fl_14_wdrw_affct_me_drop_40_pct, 0) AS fl_14_wd_affct_me_drop_40pct_final,
            COALESCE(lvl1.fl_15_frgn_tt_cr_spike, 0) AS fl_15_frgn_tt_cr_spike_final,
            COALESCE(lvl1.fl_16_frgn_tt_dr_spike, 0) AS fl_16_frgn_tt_dr_spike_final,

            --DISCREPANCY EDIT
            CASE
                WHEN uniq_cntpty_cr_cnt > 20
                     AND (
                            cnstt_cntpty_amt_ind = 0
                            OR (busn_occp_ind = 0 AND mo_sal_blw_20k_ind = 1)
                         )
                THEN 1
                ELSE 0
            END AS fl_17_many_counterparty,

            -- CASE
                -- WHEN lvl1.cnstt_cntpty_amt_ind = 0
                    -- AND lvl1.uniq_cntpty_cr_cnt > 20
                    -- AND lvl1.busn_occp_ind = 0
                    -- AND lvl1.mo_sal_blw_20k_ind = 1
                -- THEN 1
                -- ELSE 0
            -- END AS fl_17_many_counterparty,

            COALESCE(lvl1.fl_18_gmbl, 0) AS fl_18_gmbl_final,
            COALESCE(lvl1.fl_19_outdt_cust_info, 0) AS fl_19_outdated_cust_info_final,
            COALESCE(lvl1.fl_20_high_yrly_prft, 0) AS fl_20_high_yrly_prft_final,
            COALESCE(lvl1.fl_21_abnml_ewlt_inflw, 0) AS fl_21_abnml_ewallet_inflow_final,
            COALESCE(lvl1.fl_22_abnml_ewlt_outflw, 0) AS fl_22_abnml_ewallet_outflow_final,

            SUM(lvl1.tot_mo_cr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_cr_cnt,

            SUM(lvl1.tot_mo_dr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_dr_cnt,

            SUM(lvl1.tot_mo_salr_cr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_salr_cr_cnt,

            SUM(lvl1.tot_mo_rcur_dr_cnt) OVER (
                PARTITION BY gcif, rview_mo
            ) AS tot_mo_cust_rcur_dr_cnt

        FROM (
            SELECT
                mth.cal_dt,
                mth.gcif,
                mth.ucif,
                mth.wrkf_id,
                mth.cust_id,
                mth.rview_prd,
                mth.acct_num,
                --mth.prod_hldng_type, -- 27/10/26
                CASE
                    WHEN mth.prod_hldng_type = 'Other'
                    THEN 
                        CASE
                            /* Highest Priority */
                            WHEN COALESCE(cc.cc_ind, 0) = 1
                            THEN 'Credit Card'

                            /* Next Priority */
                            WHEN COALESCE(ln.hp_acct_ind, 0) = 1
                            THEN 'Hire Purchase'

                            /* Next Priority */
                            WHEN COALESCE(ln.ln_acct_ind, 0) = 1
                            THEN 'Loan'

                            /* Remaining accounts */
                            WHEN SUBSTR(COALESCE(mth.acct_num, ''), 1, 1) = '2'
                            THEN 'Fixed Deposit'

                            ELSE 'Other'
                        END
                    ELSE mth.prod_hldng_type
                END AS prod_hldng_type,
                mth.rview_mo,

                --ws.spike_dr_mo_cnt,
                am.unrec_ratio,
                am.unrec_cntpty_cr_amt,
                am.busn_occp_ind,
                am.mo_sal_blw_20k_ind,
                am.mo_sal,
                am.anl_sal,
                am.stdnt_ind,
                am.housemaker_ind,
                am.prft_mrgn,
                am.incm_recency_ind,
                aam.jnt_acct_ind,
                ccr.uniq_cntpty_cr_cnt,
                cpty.yrly_cntpty_cr_cnt,--might need to be removed
                cpty.yrly_cntpty_dr_cnt,--might need to be removed
                cpty.cnstt_cntpty_amt_ind,

                f1.fl_1_clean_dep_gt3x,
                aam.fl_2_spike_cr,            
                aam.fl_5_me_50_pct_yr,
                aam.fl_6_high_me_bal_vs_incm,
                aam.fl_7_abnml_cash,
                aam.fl_8_cash_wdrw_50_pct,
                aam.fl_9_chq_dep_per_yr_30000,
                aam.fl_10_chq_wdrw_50_pct,
                aam.fl_12_yrly_cash_dep_in_rng,
                aam.fl_13_yrly_immdt_wdrw,
                aam.fl_14_wdrw_affct_me_drop_40_pct,
                aam.fl_15_frgn_tt_cr_spike,
                aam.fl_16_frgn_tt_dr_spike,
                aam.fl_18_gmbl,
                aam.fl_19_outdt_cust_info,
                aam.fl_20_high_yrly_prft,
                aam.fl_21_abnml_ewlt_inflw,
                aam.fl_22_abnml_ewlt_outflw,

                aam.max_mo_cr_amt,
                aam.max_mo_dr_amt,
                --BR1
                aam.tot_yrly_cr_amt,
                aam.tot_yrly_clean_cr_amt,
                aam.fl_1_clean_cr_ratio,
                f1.fl_1_top_clean_dep,
                --BR2
                aam.fl_2_spike_cr_amt_list,
                aam.fl_2_spike_cr_ratio,
                aam.fl_2_spike_cr_mo_list,
                --BR3
                --ws.fl_3_spike_dr_mo_list,
                --DISCREPANCY EDIT
                CASE
                    WHEN am.tot_mo_dr_amt > 3 * aam.avg_yrly_dr_amt
                    THEN 1
                    ELSE 0
                END AS spike_dr_mo_ind,
                --BR4
                aam.clean_yrly_dep_cnt,
                cdr.max_yrly_cntpty_dr_cnt,
                --cdr.cntpty_dr_cnt_rank_list, -- ORI 27/10/26
                REPLACE(
                    REPLACE(
                        REPLACE(cdr.cntpty_dr_cnt_rank_list, '[', '('),
                        ']', ')'
                    ),
                    '|',
                    ', '
                ) AS cntpty_dr_cnt_rank_list,
                --BR5
                aam.fl_5_me_jump_mo_list,
                --BR6
                am.high_me_bal_vs_incm_mo AS fl_6_high_me_bal_vs_incm_mo,
                am.me_bal_vs_incm_ratio AS fl_6_me_bal_vs_incm_ratio,
                am.high_me_bal_vs_incm_prev_mo AS fl_6_high_me_bal_vs_incm_prev_mo,
                --BR7
                aam.tot_yrly_cash_cr_amt,
                aam.fl_7_cash_vs_sal_ratio,
                --BR8
                aam.tot_cash_rltd_wdrw_amt,
                aam.fl_8_cash_wdrw_vs_dep_ratio,
                --BR9
                aam.tot_chq_dep_amt,
                aam.fl_9_chq_vs_sal_ratio,
                --BR10
                aam.tot_chq_wdrw_amt,
                aam.fl_10_chq_wdrw_vs_dep_ratio,
                --BR12
                aam.fl_12_cash_dep_cnt_list,
                aam.fl_12_cash_dep_mo_list,
                aam.tot_yrly_cash_dep_in_rng_amt,
                aam.tot_yrly_cash_dep_in_rng_cnt,
                --BR13
                aam.fl_13_immdt_wdrw_amt_list, --withdrawal but they want deposit so they would raise CR later
                aam.fl_13_immdt_wdrw_mo_list,
                --BR14
                aam.fl_14_wdrw_affct_me_drop_40_pct_mo_list,
                --BR15
                aam.fl_15_frgn_tt_cr_mo_list,
                aam.fl_15_frgn_tt_cr_kywd_list,
                --BR16
                aam.fl_16_frgn_tt_dr_mo_list,
                aam.fl_16_frgn_tt_dr_kywd_list,
                --BR17
                --ccr.uniq_cntpty_cr_cnt, --upper
                ccr.max_yrly_cntpty_cr_cnt,
                --ccr.cntpty_cr_cnt_rank_list, -- ORI 27/10/26
                REPLACE(
                    REPLACE(
                        REPLACE(ccr.cntpty_cr_cnt_rank_list, '[', '('),
                        ']', ')'
                    ),
                    '|',
                    ', '
                ) AS cntpty_cr_cnt_rank_list,
                --BR18
                aam.fl_18_high_days_small_dep_cnt,
                aam.fl_18_high_days_small_dep_list,
                --BR21
                aam.fl_21_abnml_ewlt_inflw_mo_list,
                aam.tot_yrly_ewlt_cr_amt,
                aam.tot_yrly_ewlt_cr_cnt,
                --BR22
                aam.fl_22_abnml_ewlt_outflw_mo_list,
                aam.tot_yrly_ewlt_dr_amt,
                aam.tot_yrly_ewlt_dr_cnt,

                -- fl_whitelist_1_low_risk_customer
                am.whitelst_salr_ind,
                am.sens_gmbl_man_ind,
                am.sens_mony_lend_ind,
                am.sens_tf_ind,
                COALESCE(rmt.hr_ctry_ind, 0) AS hr_ctry_ind,
                rmt.hr_ctry_list,
                -- fl_whitelist_2_bank_initiated_txn
                aam.active_acct_txn_cnt,
                aam.acct_txn_cnt,

                CASE
                    WHEN aam.active_acct_txn_cnt = 0
                    THEN 1
                    ELSE 0
                END AS drmt_acct_ind,

                aam.bank_init_man_ind,

                -- fl_whitelist_3_minimal_activity
                --aam.max_mo_cr_non_bank_amt,
                --aam.max_mo_dr_non_bank_amt,
                -- fl_whitelist_4_recurring_utilities
                am.tot_mo_cr_cnt,
                am.tot_mo_dr_cnt,
                am.tot_mo_salr_cr_cnt,
                am.tot_mo_rcur_dr_cnt,
                -- fl_whitelist_5_joint_accounts
                aam.tot_yrly_cr_cnt,
                aam.tot_yrly_dr_cnt,
				aam.yrly_allowed_cr_ind,
				aam.yrly_allowed_dr_ind,

                --CASE
                    --WHEN extr_prty_txn_cnt >= 1
                    --THEN 'HAS_EXTERNAL'
                    --ELSE 'RELATED_ONLY'
                --END AS account_tag,

                -- OOS 
                cc.cc_ind,

                cc.fl_oos_suspc_cc AS fl_oos_sus_credit_card,
            --changed here

				CASE 
					WHEN am.acct_num LIKE '2%' then 1 
					ELSE 0 
				END AS fl_oos_fixed_deposit,


            --    CASE
              --      WHEN am.is_fd_acct = 1
              --      THEN 1
               --     ELSE 0
              --  END AS fl_oos_fixed_deposit,

                CASE
                    WHEN ln.ln_acct_ind = 1 THEN
                        CASE 
                            WHEN ln.fl_oos_suspc_ln_hp = 1 THEN 1
                            ELSE 0
                        END
                    ELSE NULL
                END AS fl_oos_sus_loan,

                CASE
                    WHEN ln.hp_acct_ind = 1 THEN
                        CASE 
                            WHEN ln.fl_oos_suspc_ln_hp = 1 THEN 1
                            ELSE 0
                        END
                    ELSE NULL
                END AS fl_oos_sus_hp,

                ln.cr_lmt_amt,
                ln.curr_bal_amt,
                ln.var_pct

            FROM (
                SELECT *
                FROM getObjectName("L","acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE acct_num IS NOT NULL 
                AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) mth

            LEFT JOIN (
                SELECT *
                FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) am
                ON mth.gcif = am.gcif
               AND mth.acct_num = am.acct_num
               AND mth.rview_mo = am.rview_mo

            LEFT JOIN (
                SELECT
                    *,

                    COALESCE(tot_yrly_active_cr_cnt, 0)
                  + COALESCE(tot_yrly_active_dr_cnt, 0) AS active_acct_txn_cnt,

                    COALESCE(tot_yrly_cr_cnt, 0)
                  + COALESCE(tot_yrly_dr_cnt, 0) AS acct_txn_cnt

                FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) aam
               ON mth.gcif = aam.gcif
               AND mth.acct_num = aam.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    uniq_cntpty_cr_cnt,
                    cntpty_cr_cnt_rank_list,
                    max_yrly_cntpty_cr_cnt
                FROM getObjectName("L","yr_rev_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) ccr
                ON mth.gcif = ccr.gcif
               AND mth.acct_num = ccr.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    cntpty_dr_cnt_rank_list,
                    max_yrly_cntpty_dr_cnt
                FROM getObjectName("L","yr_rev_cntpty_dr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) cdr
                ON mth.gcif = cdr.gcif
               AND mth.acct_num = cdr.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    ln_acct_ind,
                    hp_acct_ind,
                    cr_lmt_amt,
                    curr_bal_amt,
                    var_pct,
                    fl_oos_suspc_ln_hp
                FROM getObjectName("L","mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) ln        
                ON mth.gcif = ln.gcif
               AND mth.acct_num = ln.acct_num

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    --rview_mo,
                    1 as cc_ind,
                    fl_oos_suspc_cc
                FROM getObjectName("L","mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) cc        
                ON mth.gcif = cc.gcif
               AND mth.acct_num = cc.acct_num
          --     AND mth.rview_mo = cc.rview_mo

            LEFT JOIN (
                SELECT
                    gcif,
                    acct_num,
                    1 AS hr_ctry_ind,
                    CONCAT_WS(
                        ',',
                        SORT_ARRAY(
                            COLLECT_SET(hr_ctry)
                        )
                    ) AS hr_ctry_list
                FROM getObjectName("L","remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                GROUP BY
                    gcif,
                    acct_num
            ) rmt
                ON mth.gcif = rmt.gcif
               AND mth.acct_num = rmt.acct_num

            LEFT JOIN (
                SELECT *
                FROM flag_1_cntpty_cte
            ) f1
                ON mth.gcif = f1.gcif
               AND mth.acct_num = f1.acct_num

            LEFT JOIN (
                SELECT
                    acp.gcif,
                    acp.acct_num,
                    -- MIN(
                        -- CASE
                            -- WHEN ct.cnstt_ind = 1
                                -- AND aam.tot_yrly_cr_amt = acp.yrly_cpty_incm_cr_amt
                            -- THEN 1
                            -- ELSE 0
                        -- END
                    -- ) AS cnstt_cntpty_amt_ind,
                    --DISCREPANCY EDIT
                    CASE
                        WHEN
                            SUM(
                                CASE
                                    WHEN ct.cnstt_ind = 1
                                    THEN acp.yrly_cntpty_rcur_cr_amt
                                    ELSE 0
                                END
                            ) > 0
                            AND
                            SUM(
                                CASE
                                    WHEN ct.cnstt_ind = 1
                                    THEN --acp.yrly_cpty_incm_cr_amt
                                    acp.yrly_cntpty_rcur_cr_amt
                                    ELSE 0
                                END
                            ) = MAX(CAST(REGEXP_REPLACE(aam.tot_yrly_cr_amt, ',', '') AS DOUBLE))
                        THEN 1
                        ELSE 0
                    END AS cnstt_cntpty_amt_ind,
                    SUM(acp.yrly_cntpty_cr_cnt) AS yrly_cntpty_cr_cnt, 
                    MAX(acp.yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt 
                FROM (
                    SELECT * 
                    FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) acp

                LEFT JOIN (
                    SELECT *
                    FROM getObjectName("L","cntpty_cnsty_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) ct
                    ON acp.gcif = ct.gcif
                   AND acp.acct_num = ct.acct_num
                   AND acp.cntpty = ct.cntpty
                   AND COALESCE(acp.fx_incm_cat,'N/A') = COALESCE(ct.fx_incm_cat,'N/A')

                LEFT JOIN (
                    SELECT *
                    FROM getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) aam
                    ON acp.gcif = aam.gcif
                   AND acp.acct_num = aam.acct_num

                GROUP BY
                    acp.gcif,
                    acp.acct_num
            ) cpty
                ON mth.gcif = cpty.gcif
               AND mth.acct_num = cpty.acct_num
        ) lvl1
    ) base
) main
```

## PKG_CNTPTY_CNSTY_ASES

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES`

### PKG_CNTPTY_CNSTY_ASES.json

- **File name:** `PKG_CNTPTY_CNSTY_ASES.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark/PKG_CNTPTY_CNSTY_ASES.json`
- **File type:** `JSON`
- **Size:** `167` bytes

```json
{
    "Begin_Mapping_Command": "PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql",
    "Load_CNTPTY_CNSTY_ASES": "PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql"
}
```

### PKG_CNTPTY_CNSTY_ASES.py

- **File name:** `PKG_CNTPTY_CNSTY_ASES.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/pyspark/PKG_CNTPTY_CNSTY_ASES.py`
- **File type:** `PY`
- **Size:** `3287` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_CNTPTY_CNSTY_ASES' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql

- **File name:** `PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query/PKG_CNTPTY_CNSTY_ASES_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `229` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`CNTPTY_CNSTY_ASES` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql

- **File name:** `PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CNTPTY_CNSTY_ASES/query/PKG_CNTPTY_CNSTY_ASES_Load_CNTPTY_CNSTY_ASES.sql`
- **File type:** `SQL`
- **Size:** `2890` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","cntpty_cnsty_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd ,
    CAST(acct_num AS STRING) acct_num,
    CAST(cntpty AS STRING) cntpty,
    CAST(fx_incm_cat AS STRING) fx_incm_cat,
    CAST(cntpty_rcur_cr_amt AS DECIMAL(18,6)) cntpty_rcur_cr_amt,
    CAST(cntpty_mo_cnt AS BIGINT) cntpty_mo_cnt,
    CAST(acct_mo_cnt AS BIGINT) acct_mo_cnt,
    CAST(
		CASE
			WHEN cntpty_mo_cnt = acct_mo_cnt
			THEN 1
			ELSE 0
		END AS TINYINT
	) cnstt_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CNTPTY_CNSTY_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        cp.cal_dt,
        cp.gcif,
        cp.ucif,
        cp.wrkf_id,
        cp.cust_id,
        cp.rview_prd,
        cp.acct_num,
        cp.cntpty,
        cp.fx_incm_cat,
        cntpty_rcur_cr_amt,

        COUNT(DISTINCT cp.rview_mo) AS cntpty_mo_cnt,
        am.acct_mo_cnt

    FROM getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") cp

    LEFT JOIN (
        SELECT
            gcif,
            acct_num,
            COUNT(DISTINCT rview_mo) AS acct_mo_cnt
        FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        GROUP BY
            gcif,
            acct_num
    ) am
    
        ON cp.gcif = am.gcif
       AND cp.acct_num = am.acct_num
    
    WHERE cp.cntpty_rcur_cr_amt > 0
	AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

    GROUP BY
        cp.cal_dt,
        cp.gcif,
        cp.ucif,
        cp.wrkf_id,
        cp.cust_id,
        cp.rview_prd,
        cp.acct_num,
        cp.cntpty,
        cp.fx_incm_cat,
        cp.cntpty_rcur_cr_amt,
        am.acct_mo_cnt

) base
```

## PKG_CUST_ACCT_REL_DLY_SNAP

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP`

### PKG_CUST_ACCT_REL_DLY_SNAP.json

- **File name:** `PKG_CUST_ACCT_REL_DLY_SNAP.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark/PKG_CUST_ACCT_REL_DLY_SNAP.json`
- **File type:** `JSON`
- **Size:** `187` bytes

```json
{
    "Begin_Mapping_Command": "PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql",
    "Load_CUST_ACCT_REL_DLY_SNAP": "PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql"
}
```

### PKG_CUST_ACCT_REL_DLY_SNAP.py

- **File name:** `PKG_CUST_ACCT_REL_DLY_SNAP.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/pyspark/PKG_CUST_ACCT_REL_DLY_SNAP.py`
- **File type:** `PY`
- **Size:** `3292` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_CUST_ACCT_REL_DLY_SNAP' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql

- **File name:** `PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query/PKG_CUST_ACCT_REL_DLY_SNAP_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `234` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`CUST_ACCT_REL_DLY_SNAP` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql

- **File name:** `PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_ACCT_REL_DLY_SNAP/query/PKG_CUST_ACCT_REL_DLY_SNAP_Load_CUST_ACCT_REL_DLY_SNAP.sql`
- **File type:** `SQL`
- **Size:** `14132` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    (TO_DATE(acct.me_dt)) me_dt,
    CAST(cust_info.gcif AS STRING) gcif,
    CAST(cust_info.ucif AS BIGINT) ucif,
    CAST(cust_info.wrkf_id AS STRING) wrkf_id,
    CAST(cust_info.cust_id AS STRING) cust_id,
    CAST(cust_info.rview_prd AS STRING) rview_prd ,
    CAST(cust_info.nm AS STRING) nm,
    CAST(cust_info.v_prty_clas AS STRING) v_prty_clas,
    (TO_DATE(cust_info.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(cust_info.txn_end_dt)) txn_end_dt,
    CAST(cust_info.emplr AS STRING) emplr,
    CAST(cust_info.mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(cust_info.anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(cust_info.mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(cust_info.incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(cust_info.stdnt_ind AS TINYINT) stdnt_ind,
    CAST(cust_info.housemaker_ind AS TINYINT) housemaker_ind,
    CAST(cust_info.unemployed_ind AS TINYINT) unemployed_ind,
    CAST(cust_info.stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(cust_info.busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(cust_info.chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(cust_info.whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(cust_info.prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(acct.acct_id AS BIGINT) acct_id,
    CAST(acct.acct_type AS STRING) acct_type,
    CAST(acct.parnt_acct_id AS BIGINT) parnt_acct_id,
    CAST(acct.acct_sts AS STRING) acct_sts,
    CAST(acct.prod_id AS BIGINT) prod_id,
    CAST(acct.prmry_cust_id AS BIGINT) prmry_cust_id,
    CAST(acct.acct_clsd_ind AS STRING) acct_clsd_ind,
    (TO_DATE(acct.acct_clsd_dt)) acct_clsd_dt,
    CAST(acct.acct_num AS STRING) acct_num,
    (TO_DATE(acct.acct_opnd_dt)) acct_opnd_dt,
    CAST(
		CASE
			WHEN COALESCE(
				DATEDIFF(
					acct.acct_clsd_dt,
					acct.acct_opnd_dt
				),
				DATEDIFF(
					cust_info.txn_end_dt,
					acct.acct_opnd_dt
				)
			) < 0
			THEN NULL
			ELSE COALESCE(
				DATEDIFF(
					acct.acct_clsd_dt,
					acct.acct_opnd_dt
				),
				DATEDIFF(
					cust_info.txn_end_dt,
					acct.acct_opnd_dt
				)
			)
		END AS INT
	) acct_age_days,
    CAST(acct.acct_sub_type AS STRING) acct_sub_type,
    CAST(acct.ent_cd AS STRING) ent_cd,
    CAST(acct.prod_lob AS STRING) prod_lob,
    CAST(
		CASE
			WHEN REGEXP_REPLACE(
					 TRIM(acct.acct_num),
					 '-',
					 ''
				 ) RLIKE '^[015][0-9]{{11}}$'
			THEN 'CASA'
			WHEN REGEXP_REPLACE(
					 TRIM(acct.acct_num),
					 '-',
					 ''
				 ) RLIKE '^[0-9]+$'
				 AND NOT REGEXP_REPLACE(
					 TRIM(acct.acct_num),
					 '-',
					 ''
				 ) RLIKE '^[015][0-9]{{11}}$'
			THEN 'Other'
			ELSE 'INVALID'
		END AS STRING
	) prod_hldng_type,
    CAST(
		CASE
			WHEN acct.sal_ind = 'Y' THEN 1
			ELSE 0
		END AS TINYINT
	) sal_ind,
    CAST(
		CASE
			WHEN acct.jnt_acct_ind = 'Y' THEN 1
			ELSE 0
		END AS TINYINT
	) jnt_acct_ind,
    CAST(rl.jnt_holder_list AS ARRAY<STRING>) jnt_hld_list,
    CAST(rl.primary_gcif_ind AS TINYINT) prim_gcif_ind,
    CAST(rl.secondary_gcif_ind AS TINYINT) sec_gcif_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_ACCT_REL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT *
    FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust_info
 
LEFT JOIN
(
    SELECT
        acct_ranked.rel_cust_id,
        acct_ranked.acct_id,
        acct_ranked.acct_num,
        acct_ranked.prmry_cust_id,
        acct_ranked.parnt_acct_id,
        acct_ranked.acct_type,
        acct_ranked.prod_id,
        acct_ranked.acct_sts,
        acct_ranked.acct_clsd_ind,
        acct_ranked.acct_opnd_dt,
        acct_ranked.aa_aprvd_dt,
        acct_ranked.acct_clsd_dt,
        acct_ranked.acct_sub_type,
        acct_ranked.ent_cd,
        acct_ranked.prod_lob,
        acct_ranked.sal_ind,
        acct_ranked.me_dt,
        acct_ranked.jnt_acct_ind
 
    FROM
    (
        SELECT
            cust_acct.cust_id AS rel_cust_id,
            acct_src.acct_id,
            acct_src.acct_num,
            acct_src.prmry_cust_id,
            acct_src.parnt_acct_id,
            acct_src.acct_type,
            acct_src.prod_id,
            acct_src.acct_sts,
            acct_src.acct_clsd_ind,
            acct_src.acct_opnd_dt,
            acct_src.aa_aprvd_dt,
            acct_src.acct_clsd_dt,
            acct_src.acct_sub_type,
            acct_src.ent_cd,
            acct_src.prod_lob,
            acct_src.sal_ind,
            acct_src.me_dt,
            acct_src.jnt_acct_ind,
 
            ROW_NUMBER() OVER
            (
                PARTITION BY
                    cust_acct.cust_id,
                    acct_src.acct_id
                ORDER BY
                    CASE
                        WHEN acct_src.acct_clsd_dt IS NOT NULL
                        THEN 1
                        ELSE 2
                    END,
                    acct_src.acct_clsd_dt DESC,
                    acct_src.me_dt DESC
            ) AS rn
 
        FROM
        (
            SELECT DISTINCT
                primary_acct.cust_id,
                primary_acct.acct_id
 
            FROM
            (
                SELECT
                    acct_primary.prmry_cust_id AS cust_id,
                    acct_primary.acct_id
 
                FROM getObjectName("L","acct_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE") acct_primary
 
                INNER JOIN
                (
                    SELECT DISTINCT
                        cust_id
                    FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE
                      cust_id IS NOT NULL
                      AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) primary_cust_population
                    ON acct_primary.prmry_cust_id =
                       primary_cust_population.cust_id
            ) primary_acct
 
            UNION
 
            SELECT DISTINCT
                related_acct.cust_id,
                related_acct.acct_id
 
            FROM
            (
                SELECT
                    rel_ranked.cust_id,
                    rel_ranked.acct_id
 
                FROM
                (
                    SELECT
                        rel_union.cust_id,
                        rel_union.acct_id,
                        rel_union.rel_type,
                        rel_union.cal_dt,
 
                        ROW_NUMBER() OVER
                        (
                            PARTITION BY
                                rel_union.cust_id,
                                rel_union.acct_id
                            ORDER BY
                                rel_union.cal_dt DESC
                        ) AS rn
 
                    FROM
                    (
                        SELECT
                            prmry_cust_id AS cust_id,
                            acct_id,
                            rel_type,
                            cal_dt
                        FROM getObjectName("L","acct_to_cust_rl_dly_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
                        WHERE prmry_cust_id IS NOT NULL
                          AND rel_type <> 'SOLE PROPRIETOR'
                          AND rel_type <> 'MANDATE'
 
                        UNION
 
                        SELECT
                            src_cust_id AS cust_id,
                            acct_id,
                            rel_type,
                            cal_dt
                        FROM getObjectName("L","acct_to_cust_rl_dly_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
                        WHERE src_cust_id IS NOT NULL
                          AND rel_type <> 'SOLE PROPRIETOR'
                          AND rel_type <> 'MANDATE'
                    ) rel_union
 
                    INNER JOIN
                    (
                        SELECT DISTINCT
                            cust_id
                        FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                        WHERE  cust_id IS NOT NULL
                          AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
						  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
						  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                    ) related_cust_population
                        ON rel_union.cust_id =
                           related_cust_population.cust_id
                ) rel_ranked
 
                WHERE rel_ranked.rn = 1
            ) related_acct
        ) cust_acct
 
        INNER JOIN getObjectName("L","acct_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE") acct_src
            ON cust_acct.acct_id = acct_src.acct_id
 
        WHERE
            SUBSTR(
                REGEXP_REPLACE(
                    TRIM(acct_src.acct_num),
                    '-',
                    ''
                ),
                1,
                1
            ) IN ('0', '1', '2', '4', '5', '7')
 
            AND
            (
                SUBSTR(
                    REGEXP_REPLACE(
                        TRIM(acct_src.acct_num),
                        '-',
                        ''
                    ),
                    1,
                    1
                ) <> '2'
 
                OR acct_src.acct_sub_type =
                   'FIXED DEPOSIT - ACCOUNT'
            )
 
            AND
            (
                SUBSTR(
                    REGEXP_REPLACE(
                        TRIM(acct_src.acct_num),
                        '-',
                        ''
                    ),
                    1,
                    1
                ) <> '7'
 
                OR acct_src.acct_sub_type IN
                (
                    'FOREIGN CURRENCY ACCOUNT - MASTER',
                    'HIRE PURCHASE',
                    'GOLD INVESTMENT ACCOUNT',
                    'MAYBANK ISLAMIC GOLD ACCOUNT - I',
                    'SILVER INVESTMENT ACCOUNT',
                    'FOREIGN CURRENY LOAN - MASTER'
                )
            )
 
            AND UPPER(
                    TRIM(acct_src.acct_sub_type)
                ) NOT LIKE
                '%DEPOSIT - MAYA - GOAL SAVINGS PLAN%'
		
		    AND UPPER(TRIM(ACCT_TYPE)) <> 'UNIT TRUST'
    ) acct_ranked
 
    WHERE acct_ranked.rn = 1
 
      AND
      (
          acct_ranked.acct_sts IS NULL
          OR UPPER(
                 TRIM(acct_ranked.acct_sts)
             ) <> 'CLOSE'
      )
 
      AND acct_ranked.acct_clsd_dt IS NULL
) acct
    ON cust_info.cust_id = acct.rel_cust_id
 
LEFT JOIN
(
    SELECT
        acct_rel.acct_id,
 
        COLLECT_SET(
            CASE
                WHEN acct_rel.rel_type IN
                (
                    'SECONDARY GCIF CUSTOMER',
                    'YIPPIE>18 YRS'
                )
                AND UPPER(
                        TRIM(cust.cust_nm)
                    ) <> '** STAFF **'
                AND TRIM(
                        COALESCE(cust.cust_nm, '')
                    ) <> ''
                THEN SUBSTR(
                    TRIM(
                        REGEXP_REPLACE(
                            UPPER(cust.cust_nm),
                            '\\s+',
                            ' '
                        )
                    ),
                    1,
                    20
                )
            END
        ) AS jnt_holder_list,
 
        MAX(
            CASE
                WHEN acct_rel.rel_type =
                     'PRIMARY GCIF CUSTOMER'
                THEN 1
                ELSE 0
            END
        ) AS primary_gcif_ind,
 
        MAX(
            CASE
                WHEN acct_rel.rel_type IN
                (
                    'SECONDARY GCIF CUSTOMER',
                    'YIPPIE>18 YRS'
                )
                THEN 1
                ELSE 0
            END
        ) AS secondary_gcif_ind
 
    FROM getObjectName("L","acct_to_cust_rl_dly_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE") acct_rel
	
    LEFT JOIN
    (
        SELECT DISTINCT
            cust_id,
            cust_nm
        FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
    ) cust
        ON acct_rel.prmry_cust_id = cust.cust_id
 
    WHERE acct_rel.rel_type IN
      (
          'PRIMARY GCIF CUSTOMER',
          'SECONDARY GCIF CUSTOMER',
          'YIPPIE>18 YRS'
      )
 
    GROUP BY
        acct_rel.acct_id
) rl
    ON acct.acct_id = rl.acct_id
 
WHERE cust_info.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND cust_info.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND cust_info.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}';
```

## PKG_CUST_PRFL_DLY_SNAP

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP`

### PKG_CUST_PRFL_DLY_SNAP.json

- **File name:** `PKG_CUST_PRFL_DLY_SNAP.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark/PKG_CUST_PRFL_DLY_SNAP.json`
- **File type:** `JSON`
- **Size:** `171` bytes

```json
{
    "Begin_Mapping_Command": "PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql",
    "Load_CUST_PRFL_DLY_SNAP": "PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql"
}
```

### PKG_CUST_PRFL_DLY_SNAP.py

- **File name:** `PKG_CUST_PRFL_DLY_SNAP.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/pyspark/PKG_CUST_PRFL_DLY_SNAP.py`
- **File type:** `PY`
- **Size:** `3288` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_CUST_PRFL_DLY_SNAP' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql

- **File name:** `PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query/PKG_CUST_PRFL_DLY_SNAP_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `230` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`CUST_PRFL_DLY_SNAP` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql

- **File name:** `PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_PRFL_DLY_SNAP/query/PKG_CUST_PRFL_DLY_SNAP_Load_CUST_PRFL_DLY_SNAP.sql`
- **File type:** `SQL`
- **Size:** `10280` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CONCAT_WS(
        ' - ',
        CAST(TRAN_START_DT AS STRING),
        CAST(TRAN_END_DT AS STRING)
    ) AS rview_prd,
    CAST(manual_gcif.gcif AS STRING) gcif,
    CAST(party_local.v_ucif_id as BIGINT) ucif,
    CAST(cust.cust_id AS STRING) cust_id,
    CAST(party_global.name AS STRING) nm,
    (TO_DATE(party_global.dob)) dob,
    CAST(party_global.age AS INT) age, 
    CAST(manual_gcif.v_party_class AS STRING) v_prty_clas,
    CAST(manual_gcif.workflow_id AS STRING) wrkf_id,
    CAST(manual_gcif.v_workflow_type AS STRING) v_wrkf_type,
    CAST(manual_gcif.workflow_create_dt AS DATE) wrkf_crt_dt,
    CAST(manual_gcif.tran_start_dt AS DATE) txn_strt_dt,
    CAST(manual_gcif.tran_end_dt AS DATE) txn_end_dt,
    CAST(income_range.v_income_range_desc AS STRING) incm_rng_desc,
    CAST(party_local.d_last_review_date AS DATE) incm_last_updt,
    CAST(income_range.monthly_salary AS DECIMAL(20,2)) mo_sal,
    CAST(
		CASE
			WHEN income_range.monthly_salary IS NULL THEN 0
			ELSE income_range.monthly_salary * 12
		END AS DECIMAL(20,2)
	) anl_sal,
    CAST(
		CASE
			WHEN income_range.monthly_salary < 20000 THEN 1
			ELSE 0
		END AS TINYINT
	) mo_sal_blw_20k_ind,
    CAST(party_local.ok_income_recency AS TINYINT) incm_recency_ind,
    CAST(occupation.v_occ_desc AS STRING) occp,
    CAST(occupation_sector.v_occ_sector_desc AS STRING) occp_sectr,
    CAST(party_local.v_occ_sector_code AS STRING) occp_sectr_cd,
    CAST(party_local.v_employer_name AS STRING) emplr,
    CAST(employment_type.v_employment_type_desc AS STRING) emp_type,
    CAST(CASE
        WHEN resident_status.v_resident_status_code = 'MM2H' THEN 1
        ELSE 0
    END AS TINYINT) mm2h_ind,
    CAST(profit_margin.profit_margin AS DECIMAL(18,6)) prft_mrgn,
    CAST(occupation.business_occupation_ind AS TINYINT) busn_occp_ind,
    CAST(occupation.student_ind AS TINYINT) stdnt_ind,
    CAST(occupation.housemaker_ind AS TINYINT) housemaker_ind,
    CAST(employment_type.unemployed_ind AS TINYINT) unemployed_ind,
    CAST(CASE
        WHEN occupation.student_ind = 1
         AND party_global.age > 26
        THEN 1
        ELSE 0
    END AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(occupation.managing_director_and_chief_executive_ind AS TINYINT) chief_exec_ind,
    CAST(CASE
        WHEN employment_type.v_employment_type_desc IN (
            'PRIVATE EMPLOYEE',
            'GOVERNMENT EMPLOYEE'
        ) THEN 1
        ELSE 0
    END AS TINYINT) whitelst_salr_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_PRFL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
	SELECT 
		DISTINCT
		LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS UCIF,
		LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS GCIF,
		v_party_class,
		workflow_id,
		v_workflow_type,
		workflow_create_dt,
		tran_start_dt,
		tran_end_dt
	FROM getObjectName("L","si943002_cddc_aar_case_gcif","BDC_Hive.my_eprd_tb_si","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) manual_gcif 

	LEFT JOIN (
		SELECT
			LPAD(CAST(party_global.v_ucif_id AS STRING), 16, '0') as v_ucif_id,
			party_global.v_regd_party_name AS name,
			party_global.d_dob AS dob,
			CAST(
				FLOOR(
					MONTHS_BETWEEN(
					    TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'),
						CAST(party_global.d_dob AS DATE)
					) / 12
				) AS INT
			) AS age
		FROM getObjectName("L","si553014_trt_party_global","BDC_Hive.sg_eprd_tb_si","D","HIVE") party_global
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) party_global
		ON manual_gcif.UCIF = party_global.v_ucif_id
    
    LEFT JOIN
    (
		SELECT
			party_local.v_ucif_id,
			party_local.v_employer_name,
			party_local.v_monthly_income_range,
			party_local.d_last_review_date,
			party_local.v_occ_code,
			party_local.v_occ_sector_code,
			party_local.v_employment_type_code,
			party_local.v_resident_status,
		 
			CASE
				WHEN DATEDIFF(
					current_date(),
					party_local.d_last_review_date
				) <= 365
				THEN 1
				ELSE 0
			END AS ok_income_recency

		FROM getObjectName("L","si553016_trt_party_local","BDC_Hive.sg_eprd_tb_si","D","HIVE") party_local
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	)  party_local
		ON  manual_gcif.UCIF = party_local.v_ucif_id
		
	LEFT JOIN (
		SELECT
			cust_id,
			LPAD(gcif, 9, '0') AS gcif
		FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
	) cust
		ON manual_gcif.gcif = cust.gcif

	LEFT JOIN (
		SELECT
			income_range.v_income_range_code,
			income_range.v_income_range_desc,

			CASE
				WHEN income_range.v_income_range_desc IS NULL THEN 0

				WHEN UPPER(income_range.v_income_range_desc) LIKE 'ABOVE RM%'
				THEN CAST(
					REGEXP_REPLACE(
						REGEXP_EXTRACT(
							UPPER(income_range.v_income_range_desc),
							'(\\d[\\d,]*)',
							1
						),
						',',
						''
					) AS INT
				)

				WHEN UPPER(income_range.v_income_range_desc) LIKE '%TO%'
				THEN CAST(
					REGEXP_REPLACE(
						REGEXP_EXTRACT(
							UPPER(income_range.v_income_range_desc),
							'TO RM (\\d[\\d,]*)',
							1
						),
						',',
						''
					) AS INT
				)

				ELSE CAST(
					REGEXP_REPLACE(
						REGEXP_EXTRACT(
							UPPER(income_range.v_income_range_desc),
							'(\\d[\\d,]*)',
							1
						),
						',',
						''
					) AS INT
				)
			END AS monthly_salary

		FROM getObjectName("L","si553047_trt_income_range","BDC_Hive.sg_eprd_tb_si","D","HIVE") income_range
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) income_range
		ON party_local.v_monthly_income_range =
		   income_range.v_income_range_code
       
    LEFT JOIN (
		SELECT
			occupation.v_occ_code,
			occupation.v_occ_desc,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%SOLE-PROPRIETOR%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%DIRECTOR%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSMAN%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSWOMAN%'
				THEN 1
				ELSE 0
			END AS business_occupation_ind,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%SOLE-PROPRIETOR%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%MANAGING DIRECTORS AND CHIEF EXECUTIVES%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSMAN%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSWOMAN%'
				THEN 1
				ELSE 0
			END AS managing_director_and_chief_executive_ind,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%STUDENT%' THEN 1
				ELSE 0
			END AS student_ind,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%HOUSEWIFE%' THEN 1
				WHEN UPPER(occupation.v_occ_desc) LIKE '%HOUSEHUSBAND%' THEN 1
				ELSE 0
			END AS housemaker_ind

		FROM getObjectName("L","si553059_trt_occupation","BDC_Hive.sg_eprd_tb_si","D","HIVE") occupation
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) occupation
		ON party_local.v_occ_code = occupation.v_occ_code
		
    LEFT JOIN(
		SELECT
			V_OCC_SEC_CODE,
			PROFIT_MARGIN
		FROM getObjectName("L","si943003_ref_fcc_occ_profit_margin","BDC_Hive.my_eprd_tb_si","D","HIVE")
	) profit_margin
		ON party_local.v_occ_sector_code =
		   profit_margin.V_OCC_SEC_CODE
       
    LEFT JOIN (
        SELECT
			occupation_sector.v_occ_sector_code,
			occupation_sector.v_occ_sector_desc
		FROM getObjectName("L","si553060_trt_occupation_sector","BDC_Hive.sg_eprd_tb_si","D","HIVE") occupation_sector
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) occupation_sector
		ON party_local.v_occ_sector_code =
		   occupation_sector.v_occ_sector_code
		   
    LEFT JOIN (
		SELECT
			employment_type.v_employment_type_code,
			employment_type.v_employment_type_desc,

			CASE
				WHEN UPPER(employment_type.v_employment_type_desc)
					 LIKE '%UNEMPLOYED%'
				THEN 1

				WHEN UPPER(employment_type.v_employment_type_desc)
					 LIKE '%NOT%EMPLOYED%'
				THEN 1

				ELSE 0
			END AS unemployed_ind

		FROM getObjectName("L","si553034_trt_employment_type","BDC_Hive.sg_eprd_tb_si","D","HIVE") employment_type
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) employment_type
		ON party_local.v_employment_type_code =
		   employment_type.v_employment_type_code

	LEFT JOIN (
		SELECT
			resident_status.v_resident_status_code
		FROM getObjectName("L","si553082_trt_resident_status","BDC_Hive.sg_eprd_tb_si","D","HIVE") resident_status
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) resident_status
		ON party_local.v_resident_status = resident_status.v_resident_status_code
;
```

## PKG_CUST_RISK_PRFL

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL`

### PKG_CUST_RISK_PRFL.json

- **File name:** `PKG_CUST_RISK_PRFL.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark/PKG_CUST_RISK_PRFL.json`
- **File type:** `JSON`
- **Size:** `155` bytes

```json
{
    "Begin_Mapping_Command": "PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql",
    "Load_CUST_RISK_PRFL": "PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql"
}
```

### PKG_CUST_RISK_PRFL.py

- **File name:** `PKG_CUST_RISK_PRFL.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/pyspark/PKG_CUST_RISK_PRFL.py`
- **File type:** `PY`
- **Size:** `3284` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_CUST_RISK_PRFL' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql

- **File name:** `PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query/PKG_CUST_RISK_PRFL_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `226` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`CUST_RISK_PRFL` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql

- **File name:** `PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_CUST_RISK_PRFL/query/PKG_CUST_RISK_PRFL_Load_CUST_RISK_PRFL.sql`
- **File type:** `SQL`
- **Size:** `16557` bytes

```sql
WITH salary_earner_cte AS (
	SELECT
		lvl3.gcif,
		lvl3.sal_src,
		lvl3.sal_mtch_by,
		lvl3.latest_txn_date,
		lvl3.total_payroll_txn_count,
		1 AS salary_earner_ind
	FROM (
		SELECT
			lvl2.*,
			ROW_NUMBER() OVER (
				PARTITION BY lvl2.gcif
				ORDER BY
					lvl2.selection_priority,
					CASE
						WHEN lvl2.selection_priority = 2
						THEN lvl2.latest_txn_date
					END DESC,
					CASE
						WHEN lvl2.selection_priority = 2
						THEN lvl2.total_payroll_txn_count
					END DESC
			) AS rn
		FROM (
			SELECT
				lvl1.*,
				CASE
					WHEN MAX(
						CASE
							WHEN lvl1.sal_mtch_by IN ('self-employed', 'employer')
							THEN 1
							ELSE 0
						END
					) OVER (
						PARTITION BY lvl1.gcif
					) = 1
					THEN
						CASE
							WHEN lvl1.sal_mtch_by IN ('self-employed', 'employer')
							THEN 1
							ELSE 3
						END
					ELSE 2
				END AS selection_priority
			FROM (
				SELECT
					base.gcif,
					base.sal_src,
					CASE
						WHEN MAX(
							CASE
								WHEN base.sal_mtch_by = 'self-employed'
								THEN 1
								ELSE 0
							END
						) = 1
						THEN 'self-employed'
						WHEN MAX(
							CASE
								WHEN base.sal_mtch_by = 'employer'
								THEN 1
								ELSE 0
							END
						) = 1
						THEN 'employer'
						ELSE 'keyword'
					END AS sal_mtch_by,
					MAX(base.latest_txn_date) AS latest_txn_date,
					SUM(
						CASE
							WHEN base.txn_dt >= ADD_MONTHS(base.latest_txn_date, -6)
							 AND base.txn_dt <= base.latest_txn_date
							THEN 1
							ELSE 0
						END
					) AS total_payroll_txn_count
				FROM (
					SELECT
						gcif,
						sal_src,
						sal_mtch_by,
						txn_dt,
						MAX(txn_dt) OVER (
							PARTITION BY
								gcif,
								sal_src
						) AS latest_txn_date 
					--not sure use tran_dt or transaction_datetime cause end outcome only want date but transaction_datetime is more detailled
					FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
					WHERE sal_src IS NOT NULL
					  AND dr_cr_ind = 'C'
					  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
				) base
				GROUP BY
					base.gcif,
					base.sal_src
			) lvl1
			WHERE lvl1.total_payroll_txn_count >= 3
		) lvl2
	) lvl3
	WHERE lvl3.rn = 1
)

INSERT OVERWRITE TABLE getObjectName("L","cust_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE

SELECT
    -- ACCT FS --
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(acct_fs.gcif AS STRING) gcif,
    CAST(acct_fs.ucif AS BIGINT) ucif,
    CAST(acct_fs.wrkf_id AS STRING) wrkf_id,
    CAST(acct_fs.cust_id AS STRING) cust_id,
    CAST(acct_fs.rview_prd AS STRING) rview_prd,
    CAST(acct_fs.prod_hldng_type AS STRING) prod_hldng_type,

    -- CUST INFO --
    CAST(cust_if.nm AS STRING) nm,
    (TO_DATE(cust_if.dob)) dob,
    CAST(cust_if.age AS INT) age,
    CAST(cust_if.incm_rng_desc AS STRING) incm_rng_desc,
    CAST(cust_if.occp AS STRING) occp,
    CAST(cust_if.occp_sectr AS STRING) occp_sectr,
    CAST(cust_if.emplr AS STRING) emplr,
    CAST(cust_if.mm2h_ind AS STRING) mm2h_ind,
    CAST(acct_fs.drmt_cust_ind AS TINYINT) drmt_cust_ind,

    -- CUST WL --
    CAST(cust_wl.cust_whitelst_ind AS TINYINT) cust_whitelst_ind,

    -- SALARY CTE--
    CAST(sal.sal_src AS STRING) sal_src,
    CAST(sal.sal_mtch_by AS STRING) sal_mtch_by,
    CAST(sal.latest_txn_date AS DATE) ltst_txn_dt,
    CAST(sal.total_payroll_txn_count AS BIGINT) tot_sal_txn_cnt,
    CAST(sal.salary_earner_ind AS TINYINT) sal_ern_ind,

    -- ACCT FS --
    CAST(acct_fs.fl_1_dep_incm_msmch AS TINYINT) fl_1_dep_incm_msmch,
    CAST(acct_fs.fl_2_dep_spike_drop AS TINYINT) fl_2_dep_spike_drop,
    CAST(acct_fs.fl_3_wdrw_spike_drop AS TINYINT) fl_3_wdrw_spike_drop,
    CAST(acct_fs.fl_4_excs_txn_cnt AS TINYINT) fl_4_excs_txn_cnt,
    CAST(acct_fs.fl_5_bal_fluc AS TINYINT) fl_5_bal_fluc,
    CAST(acct_fs.fl_6_bal_prfl_msmch AS TINYINT) fl_6_bal_prfl_msmch,
    CAST(acct_fs.fl_7_abnml_csh_dep AS TINYINT) fl_7_abnml_csh_dep,
    CAST(acct_fs.fl_8_abnml_csh_wdrw AS TINYINT) fl_8_abnml_csh_wdrw,
    CAST(acct_fs.fl_9_abnml_chq_dep AS TINYINT) fl_9_abnml_chq_dep,
    CAST(acct_fs.fl_10_abnml_chq_wdrw AS TINYINT) fl_10_abnml_chq_wdrw,
    CAST(acct_fs.fl_11_suspc_cntpty AS TINYINT) fl_11_suspc_cntpty,
    CAST(acct_fs.fl_12_strct_txn AS TINYINT) fl_12_strct_txn,
    CAST(acct_fs.fl_13_immdt_wdrw AS TINYINT) fl_13_immdt_wdrw,
    CAST(acct_fs.fl_14_wdrw_affct_bal AS TINYINT) fl_14_wdrw_affct_bal,
    CAST(acct_fs.fl_15_irreg_inwrd_rmt AS TINYINT) fl_15_irreg_inwrd_rmt,
    CAST(acct_fs.fl_16_irreg_outwrd_rmt AS TINYINT) fl_16_irreg_outwrd_rmt,
    CAST(acct_fs.fl_17_many_dep AS TINYINT) fl_17_many_dep,
    CAST(acct_fs.fl_18_onln_gmbl AS TINYINT) fl_18_onln_gmbl,
    CAST(acct_fs.fl_19_outdt_cust_info AS TINYINT) fl_19_outdt_cust_info,
    CAST(acct_fs.fl_20_busn_to_own_acct AS TINYINT) fl_20_busn_to_own_acct,
    CAST(acct_fs.fl_21_abnml_wlt_inflw AS TINYINT) fl_21_abnml_wlt_inflw,
    CAST(acct_fs.fl_22_abnml_wlt_outflw AS TINYINT) fl_22_abnml_wlt_outflw,

    CAST(cust_wl.fl_whitelst_1_low_rsk_cust AS TINYINT) fl_whitelst_1_low_rsk_cust,
    CAST(cust_wl.fl_whitelst_2_bnk_init_txn AS TINYINT) fl_whitelst_2_bnk_init_txn,
    CAST(cust_wl.fl_whitelst_3_min_actv AS TINYINT) fl_whitelst_3_min_actv,
    CAST(cust_wl.fl_whitelst_4_rcur_util AS TINYINT) fl_whitelst_4_rcur_util,
    CAST(cust_wl.fl_whitelst_5_jnt_acct AS TINYINT) fl_whitelst_5_jnt_acct,

    CAST(acct_fs.fl_oos_suspc_cr_crd AS TINYINT) fl_oos_suspc_cr_crd,
    CAST(acct_fs.fl_oos_fd AS TINYINT) fl_oos_fd,
    CAST(acct_fs.fl_oos_suspc_ln AS TINYINT) fl_oos_suspc_ln,
    CAST(acct_fs.fl_oos_suspc_hp AS TINYINT) fl_oos_suspc_hp,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_RISK_PRFL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE

FROM   
(
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,

        MIN(drmt_acct_ind) AS drmt_cust_ind,

        CASE
            WHEN MAX(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) = 1
             AND MAX(CASE WHEN prod_hldng_type IN ('Credit Card',
                                                   'Hire Purchase',
                                                   'Fixed Deposit',
                                                   'Loan')
                          THEN 1 ELSE 0 END) = 0
                THEN 'CASA only'

            WHEN MAX(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) = 0
             AND MAX(CASE WHEN prod_hldng_type IN ('Credit Card',
                                                   'Hire Purchase',
                                                   'Fixed Deposit',
                                                   'Loan')
                          THEN 1 ELSE 0 END) = 1
                THEN 'No CASA but have other product holding'

            WHEN MAX(CASE WHEN prod_hldng_type = 'CASA' THEN 1 ELSE 0 END) = 1
             AND MAX(CASE WHEN prod_hldng_type IN ('Credit Card',
                                                   'Hire Purchase',
                                                   'Fixed Deposit',
                                                   'Loan')
                          THEN 1 ELSE 0 END) = 1
                THEN 'CASA and other product holding'

            ELSE 'No product holding'
        END AS prod_hldng_type,

        MAX(fl_busn_rule_acct_1_yes) AS fl_1_dep_incm_msmch,
        MAX(fl_busn_rule_acct_2_yes) AS fl_2_dep_spike_drop,
        MAX(fl_busn_rule_acct_3_yes) AS fl_3_wdrw_spike_drop,
        MAX(fl_busn_rule_acct_4_yes) AS fl_4_excs_txn_cnt,
        MAX(fl_busn_rule_acct_5_yes) AS fl_5_bal_fluc,
        MAX(fl_busn_rule_acct_6_yes) AS fl_6_bal_prfl_msmch,
        MAX(fl_busn_rule_acct_7_yes) AS fl_7_abnml_csh_dep,
        MAX(fl_busn_rule_acct_8_yes) AS fl_8_abnml_csh_wdrw,
        MAX(fl_busn_rule_acct_9_yes) AS fl_9_abnml_chq_dep,
        MAX(fl_busn_rule_acct_10_yes) AS fl_10_abnml_chq_wdrw,
        MAX(fl_busn_rule_acct_11_yes) AS fl_11_suspc_cntpty,
        MAX(fl_busn_rule_acct_12_yes) AS fl_12_strct_txn,
        MAX(fl_busn_rule_acct_13_yes) AS fl_13_immdt_wdrw,
        MAX(fl_busn_rule_acct_14_yes) AS fl_14_wdrw_affct_bal,
        MAX(fl_busn_rule_acct_15_yes) AS fl_15_irreg_inwrd_rmt,
        MAX(fl_busn_rule_acct_16_yes) AS fl_16_irreg_outwrd_rmt,
        MAX(fl_busn_rule_acct_17_yes) AS fl_17_many_dep,
        MAX(fl_busn_rule_acct_18_yes) AS fl_18_onln_gmbl,
        MAX(fl_busn_rule_acct_19_yes) AS fl_19_outdt_cust_info,
        MAX(fl_busn_rule_acct_20_yes) AS fl_20_busn_to_own_acct,
        MAX(fl_busn_rule_acct_21_yes) AS fl_21_abnml_wlt_inflw,
        MAX(fl_busn_rule_acct_22_yes) AS fl_22_abnml_wlt_outflw,

        MAX(fl_oos_suspc_cc_yes) AS fl_oos_suspc_cr_crd,
        MAX(fl_oos_fd_yes) AS fl_oos_fd,
        MAX(fl_oos_suspc_ln_yes) AS fl_oos_suspc_ln,
        MAX(fl_oos_suspc_hp_yes) AS fl_oos_suspc_hp

    FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd
) acct_fs

LEFT JOIN (
    SELECT
        acct_wl.gcif,

        MIN(acct_wl.flag_whitelst_1_low_rsk_cust) AS fl_whitelst_1_low_rsk_cust,
        MIN(acct_wl.flag_whitelst_2_bnk_init_tran) AS fl_whitelst_2_bnk_init_txn,
        MIN(acct_wl.flag_whitelst_3_min_actv) AS fl_whitelst_3_min_actv,
        MIN(acct_wl.flag_whitelst_4_rcur_util) AS fl_whitelst_4_rcur_util,
        MIN(acct_wl.flag_whitelst_5_jnt_acct) AS fl_whitelst_5_jnt_acct,

        MIN(acct_wl.acct_wl_ind) AS cust_whitelst_ind

    FROM (
        SELECT
            rule_wl.gcif,
            rule_wl.acct_num,
            rule_wl.flag_whitelst_1_low_rsk_cust,
            rule_wl.flag_whitelst_2_bnk_init_tran,
            rule_wl.flag_whitelst_3_min_actv,
            rule_wl.flag_whitelst_4_rcur_util,
            rule_wl.flag_whitelst_5_jnt_acct,

            CASE
                WHEN rule_wl.flag_whitelst_1_low_rsk_cust = 1
                  OR rule_wl.flag_whitelst_2_bnk_init_tran = 1
                  OR rule_wl.flag_whitelst_3_min_actv = 1
                  OR rule_wl.flag_whitelst_4_rcur_util = 1
                  OR rule_wl.flag_whitelst_5_jnt_acct = 1
                THEN 1
                ELSE 0
            END AS acct_wl_ind

        FROM ( 
            SELECT
                awl.gcif,
                awl.acct_num,
                awl.bank_init_man_drmt_ind,
                awl.flag_whitelst_1_low_rsk_cust,
                awl.flag_whitelst_5_jnt_acct,

                cwl.active_cust_txn_cnt,
                cwl.cust_txn_cnt,
                cwl.drmt_cust_ind,
                cwl.flag_whitelst_3_min_actv,
                cwl.flag_whitelst_4_rcur_util,

                CASE
                    WHEN cwl.cust_txn_cnt > 0
                     AND cwl.drmt_cust_ind = 0
                     AND awl.bank_init_man_drmt_ind = 1
                    THEN 1
                    ELSE 0
                END AS flag_whitelst_2_bnk_init_tran

            FROM (
                SELECT
                    gcif,
                    acct_num,

                    MAX(bank_init_man_drmt_ind) AS bank_init_man_drmt_ind,
                    MAX(fl_whitelst_1_low_rsk_cust_acct) AS flag_whitelst_1_low_rsk_cust,
                    MAX(fl_whitelst_5_jnt_acct) AS flag_whitelst_5_jnt_acct 

                FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                GROUP BY gcif, acct_num

            ) awl

            LEFT JOIN (
                SELECT
                    drmt.gcif,

                    drmt.active_cust_txn_cnt,
                    drmt.cust_txn_cnt,
                    drmt.drmt_cust_ind,

                    MAX(
                        CASE
                            WHEN drmt.minimal_activity_cust = 1
                              OR (
                                  drmt.active_cust_txn_cnt = 0
                                  AND drmt.cust_txn_cnt = 0
                                  AND drmt.drmt_cust_ind = 0
                              )
                            THEN 1
                            ELSE 0
                        END
                    ) AS flag_whitelst_3_min_actv,

                    MIN(rcur.recurring_utilities) AS flag_whitelst_4_rcur_util

                FROM (
                    SELECT
                        gcif,

                        SUM(active_acct_txn_cnt) AS active_cust_txn_cnt,
                        SUM(acct_txn_cnt) AS cust_txn_cnt,
                        MIN(drmt_acct_ind) AS drmt_cust_ind,

                        MIN(
                            CASE
                                WHEN COALESCE(max_mo_cr_amt, 0) < 1000
                                 AND COALESCE(max_mo_dr_amt, 0) < 1000
                                THEN 1
                                ELSE 0
                            END
                        ) AS minimal_activity_cust

                    FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
					WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                    GROUP BY gcif
                ) drmt

                LEFT JOIN (
                    SELECT
                        gcif,
                        rview_mo,

                        CASE
                            WHEN SUM(tot_mo_cust_cr_cnt) = SUM(tot_mo_cust_salr_cr_cnt)
                             AND SUM(tot_mo_cust_dr_cnt) = SUM(tot_mo_cust_rcur_dr_cnt)
                             AND SUM(tot_mo_cust_salr_cr_cnt) = 1 
                            THEN 1
                            ELSE 0
                        END AS recurring_utilities

                    FROM getObjectName("L","acct_risk_prfl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
					WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                    GROUP BY gcif, rview_mo
                ) rcur
                ON drmt.gcif = rcur.gcif
                GROUP BY
                    drmt.gcif,
                    drmt.active_cust_txn_cnt,
                    drmt.cust_txn_cnt,
                    drmt.drmt_cust_ind

            ) cwl
            ON awl.gcif = cwl.gcif
            WHERE LENGTH(awl.acct_num) = 12

        ) rule_wl

    ) acct_wl
    GROUP BY gcif

) cust_wl
ON acct_fs.gcif = cust_wl.gcif

LEFT JOIN 
(
    SELECT
        gcif,
        nm,
        dob,
        age,
        incm_rng_desc,
        occp,
        occp_sectr,
        emplr,
        mm2h_ind
    FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust_if 
    ON acct_fs.gcif = cust_if.gcif

LEFT JOIN salary_earner_cte sal
    ON acct_fs.gcif = sal.gcif
```

## PKG_DLY_ACCT_TXN_SUM

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM`

### PKG_DLY_ACCT_TXN_SUM.json

- **File name:** `PKG_DLY_ACCT_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark/PKG_DLY_ACCT_TXN_SUM.json`
- **File type:** `JSON`
- **Size:** `163` bytes

```json
{
    "Begin_Mapping_Command": "PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql",
    "Load_DLY_ACCT_TXN_SUM": "PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql"
}
```

### PKG_DLY_ACCT_TXN_SUM.py

- **File name:** `PKG_DLY_ACCT_TXN_SUM.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/pyspark/PKG_DLY_ACCT_TXN_SUM.py`
- **File type:** `PY`
- **Size:** `3237` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_DLY_ACCT_TXN_SUM' 
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql

- **File name:** `PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query/PKG_DLY_ACCT_TXN_SUM_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `228` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`DLY_ACCT_TXN_SUM` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql

- **File name:** `PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DLY_ACCT_TXN_SUM/query/PKG_DLY_ACCT_TXN_SUM_Load_DLY_ACCT_TXN_SUM.sql`
- **File type:** `SQL`
- **Size:** `4540` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(base.rview_prd AS STRING) rview_prd,
    CAST(base.rview_mo AS STRING) rview_mo,
    (TO_DATE(base.txn_dt)) txn_dt,
    CAST(base.chnl AS STRING) chnl,
    CAST(base.gcif AS STRING) gcif,
    CAST(base.ucif AS BIGINT) ucif,
    CAST(base.cust_id AS STRING) cust_id,
    CAST(base.wrkf_id AS STRING) wrkf_id,
    CAST(base.acct_id AS BIGINT) acct_id,
    CAST(base.acct_num AS STRING) acct_num,
    CAST(base.dly_cr_amt AS DECIMAL(18,6)) dly_cr_amt,
    CAST(base.dly_cr_cnt AS BIGINT) dly_cr_cnt,
    CAST(base.dly_dr_amt AS DECIMAL(18,6)) dly_dr_amt,
    CAST(base.dly_dr_cnt AS BIGINT) dly_dr_cnt,
    CAST(base.dly_cash_dep_amt AS DECIMAL(18,6)) dly_cash_dep_amt,
    CAST(base.dly_cash_dep_cnt AS BIGINT) dly_cash_dep_cnt,
    CAST(
		CASE
			WHEN base.dly_cash_dep_amt > 30000
			THEN 1
			ELSE 0
		END AS TINYINT
	) cash_dep_per_day_gt_30000_ind, 
    CAST(base.dly_cash_wdrw_amt AS DECIMAL(18,6)) dly_cash_wdrw_amt,
    CAST(base.dly_cash_wdrw_cnt AS BIGINT) dly_cash_wdrw_cnt,
    CAST(base.dly_small_txn_cr_cnt AS BIGINT) dly_small_txn_cr_cnt,
    CAST(
		CASE
			WHEN base.dly_small_txn_cr_cnt > 10
			THEN 1
			ELSE 0
		END AS TINYINT
	) day_gt_10_dep_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_DLY_ACCT_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        cal_dt,
        rview_prd,
        rview_mo,
        txn_dt,
        chnl,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        acct_id,
        acct_num,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_cr_amt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN 1
                ELSE 0
            END
        ) AS dly_cr_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_dr_amt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN 1
                ELSE 0
            END
        ) AS dly_dr_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND cash_dep_ind = 1
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_cash_dep_amt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND cash_dep_ind = 1
                THEN 1
                ELSE 0
            END
        ) AS dly_cash_dep_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND cash_wdrw_ind = 1 
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS dly_cash_wdrw_amt,
		
        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                 AND cash_wdrw_ind = 1
                THEN 1
                ELSE 0
            END
        ) AS dly_cash_wdrw_cnt,
		
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND small_txn_ind = 1 
                THEN 1
                ELSE 0
            END
        ) AS dly_small_txn_cr_cnt

    FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}' 
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

    GROUP BY
        cal_dt,
        rview_prd,
        rview_mo,
        txn_dt,
        chnl,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        acct_id,
        acct_num
) base;
```

## PKG_DV_TXN_DTL

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL`

### PKG_DV_TXN_DTL.json

- **File name:** `PKG_DV_TXN_DTL.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark/PKG_DV_TXN_DTL.json`
- **File type:** `JSON`
- **Size:** `139` bytes

```json
{
    "Begin_Mapping_Command": "PKG_DV_TXN_DTL_Begin_Mapping_Command.sql",
    "Load_DV_TXN_DTL": "PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql"
}
```

### PKG_DV_TXN_DTL.py

- **File name:** `PKG_DV_TXN_DTL.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/pyspark/PKG_DV_TXN_DTL.py`
- **File type:** `PY`
- **Size:** `3280` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_DV_TXN_DTL' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_DV_TXN_DTL_Begin_Mapping_Command.sql

- **File name:** `PKG_DV_TXN_DTL_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query/PKG_DV_TXN_DTL_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `222` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`DV_TXN_DTL` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql

- **File name:** `PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_DV_TXN_DTL/query/PKG_DV_TXN_DTL_Load_DV_TXN_DTL.sql`
- **File type:** `SQL`
- **Size:** `86223` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(rview_prd AS STRING) rview_prd ,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(txn_id AS BIGINT) txn_id,
    (TO_DATE(txn_dt)) txn_dt,
    CAST(txn_dttm AS TIMESTAMP) txn_dttm,
    CAST(chnl AS STRING) chnl,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(cust_id AS STRING) cust_id,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(acct_id AS BIGINT) acct_id, 
    CAST(acct_num AS STRING) acct_num,
    CAST(mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(stdnt_ind AS TINYINT) stdnt_ind,
    CAST(housemaker_ind AS TINYINT) housemaker_ind,
    CAST(unemployed_ind AS TINYINT) unemployed_ind,
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(acct_age_days AS INT) acct_age_days,
    CAST(acct_sub_type AS STRING) acct_sub_type,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(jnt_hld AS ARRAY<STRING>) jnt_hld,
    CAST(cntpty AS STRING) cntpty,
    CAST(prty_clas AS STRING) prty_clas,
    CAST(dr_cr_ind AS STRING) dr_cr_ind,
    CAST(emplr_nm AS STRING) emplr_nm,
    CAST(emplr_mtch_ind AS TINYINT) emplr_mtch_ind,
    CAST(txn_cat AS STRING) txn_cat,
    CAST(txn_desc AS STRING) txn_desc,
    CAST(amt AS DECIMAL(18,6)) amt,
    CAST(sal_whitelst_ind AS TINYINT) sal_whitelst_ind,
    CAST(sal_mtch_by AS STRING) sal_mtch_by,
    CAST(slf_empld_ind AS TINYINT) slf_empld_ind,
    CAST(empd_ind AS TINYINT) empd_ind,
    CAST(sal_kywd AS STRING) sal_kywd,
    CAST(sal_src AS STRING) sal_src,
    CAST(incm_rltd_ind AS TINYINT) incm_rltd_ind,
    CAST(fx_incm_cat AS STRING) fx_incm_cat,
    CAST(statutory_pay_desc_ind AS TINYINT) statutory_pay_desc_ind,
    CAST(statutory_pay_cntpty_ind AS TINYINT) statutory_pay_cntpty_ind,
    CAST(preauth_ind AS TINYINT) preauth_ind,
    CAST(qr_cash_ind AS TINYINT) qr_cash_ind,
    CAST(txn_expt_ind AS TINYINT) txn_expt_ind,
    CAST(rntal_ind AS TINYINT) rntal_ind,
    CAST(cash_rltd_ind AS TINYINT) cash_rltd_ind,
    CAST(cash_dep_ind AS TINYINT) cash_dep_ind,
    CAST(cash_wdrw_ind AS TINYINT) cash_wdrw_ind,
    CAST(cash_dep_in_rng_ind AS TINYINT) cash_dep_in_rng_ind, 
    CAST(cash_dep_amt AS DECIMAL(18,6)) cash_dep_amt,
    CAST(frgn_txn_ind AS TINYINT) frgn_txn_ind,
    CAST(frgn_kywd AS STRING) frgn_kywd,
    CAST(sens_word_ind AS TINYINT) sens_word_ind,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_mony_lend_ind AS TINYINT) sens_mony_lend_ind,
    CAST(sens_tf_ind AS TINYINT) sens_tf_ind,
    CAST(ewlt_amt_txn_ind AS TINYINT) ewlt_amt_txn_ind,
    CAST(ewlt_cnt_txn_ind AS TINYINT) ewlt_cnt_txn_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(bank_init_key_ind AS TINYINT) bank_init_key_ind,
    CAST(util_dr_ind AS TINYINT) util_dr_ind,
    CAST(intrabnk_ind AS TINYINT) intrabnk_ind,
    CAST(allowed_cr_ind AS TINYINT) allowed_cr_ind,
    CAST(allowed_dr_ind AS TINYINT) allowed_dr_ind,
    CAST(cashback_ind AS TINYINT) cashback_ind,
    CAST(small_txn_ind AS TINYINT) small_txn_ind,
    CAST(lrg_dep_ind AS TINYINT) lrg_dep_ind,
    CAST(prft_ind AS TINYINT) prft_ind,
    CAST(int_ind AS TINYINT) int_ind,
    CAST(dvd_ind AS TINYINT) dvd_ind,
    CAST(amanah_saham_ind AS TINYINT) amanah_saham_ind,
    CAST(chq_ind AS TINYINT) chq_ind,
    CAST(immdt_wdrw_ind AS TINYINT) immdt_wdrw_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_DV_TXN_DTL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        lvl2.cal_dt,
        lvl2.rview_prd,
        lvl2.RVIEW_MO,
        lvl2.txn_id,
        lvl2.txn_dt,
        lvl2.txn_dttm,
        lvl2.chnl,
        lvl2.gcif,
        lvl2.ucif,
        lvl2.cust_id,
        lvl2.wrkf_id,
        lvl2.mo_sal,
        lvl2.anl_sal,
        lvl2.mo_sal_blw_20k_ind,
        lvl2.busn_occp_ind,
        lvl2.chief_exec_ind,
        lvl2.whitelst_salr_ind,
        lvl2.stdnt_ind,
        lvl2.housemaker_ind,
        lvl2.unemployed_ind,
        lvl2.stdnt_ovr_26_age_ind,
        lvl2.prft_mrgn,
        lvl2.incm_recency_ind,
        lvl2.acct_id,
        lvl2.acct_num,
        lvl2.acct_age_days,
        lvl2.acct_sub_type,
        lvl2.jnt_acct_ind,
        lvl2.jnt_hld,
        lvl2.cntpty,
        lvl2.prty_clas,
        lvl2.dr_cr_ind,
        lvl2.emplr_nm,
        lvl2.emplr_mtch_ind,
        lvl2.txn_cat,
        lvl2.txn_desc,
        lvl2.amt,
        lvl2.sal_whitelst_ind,
        lvl2.sal_mtch_by,
        lvl2.slf_empld_ind,
        lvl2.empd_ind,
        lvl2.sal_kywd,
        lvl2.sal_src,
        lvl2.incm_rltd_ind,
        lvl2.fx_incm_cat,
        lvl2.statutory_pay_desc_ind,
        lvl2.statutory_pay_cntpty_ind,
        lvl2.preauth_ind,
        lvl2.qr_cash_ind,
        lvl2.txn_expt_ind,
        lvl2.rntal_ind,
        lvl2.cash_rltd_ind,
        lvl2.cash_dep_ind,
        lvl2.cash_wdrw_ind,
        lvl2.cash_dep_in_rng_ind,
        lvl2.cash_dep_amt,
        lvl2.frgn_txn_ind,
        lvl2.frgn_kywd,
        lvl2.sens_word_ind,
        lvl2.sens_gmbl_man_ind,
        lvl2.sens_mony_lend_ind,
        lvl2.sens_tf_ind,
        lvl2.ewlt_amt_txn_ind,
        lvl2.ewlt_cnt_txn_ind,
        lvl2.bank_init_man_ind,
        lvl2.bank_init_key_ind,
        lvl2.util_dr_ind,
        lvl2.intrabnk_ind,
        lvl2.allowed_cr_ind,
        lvl2.allowed_dr_ind,
        lvl2.cashback_ind,
        lvl2.small_txn_ind,
        lvl2.lrg_dep_ind,
        lvl2.prft_ind,
        lvl2.int_ind,
        lvl2.dvd_ind,
        lvl2.amanah_saham_ind,
        lvl2.chq_ind,

        CASE
            WHEN lvl2.lrg_dep_ind = 1
             AND lvl2.cash_wd_within_3d_ind = 1
            THEN 1
            ELSE 0
        END AS immdt_wdrw_ind

    FROM (
        SELECT
            lvl1.cal_dt,
            lvl1.rview_prd,
            DATE_FORMAT(lvl1.txn_dt, 'yyyy-MM') AS RVIEW_MO,
            lvl1.txn_id,
            lvl1.txn_dt,
            lvl1.txn_dttm,
            lvl1.chnl,
            lvl1.gcif,
            lvl1.ucif,
            lvl1.cust_id,
            lvl1.wrkf_id,
            lvl1.mo_sal,
            lvl1.anl_sal,
            lvl1.mo_sal_blw_20k_ind,
            lvl1.busn_occp_ind,
            lvl1.chief_exec_ind,
            lvl1.whitelst_salr_ind,
            lvl1.stdnt_ind,
            lvl1.housemaker_ind,
            lvl1.unemployed_ind,
            lvl1.stdnt_ovr_26_age_ind,
            lvl1.prft_mrgn,
            lvl1.incm_recency_ind,
            lvl1.acct_id,
            lvl1.acct_num,
            lvl1.acct_sub_type,
            lvl1.acct_age_days,
            lvl1.jnt_acct_ind,
            lvl1.jnt_hld,
            lvl1.cntpty,

            CASE
                WHEN lvl1.intrabnk_ind = 1
                 AND TRIM(COALESCE(lvl1.counterparty_prefix, '')) <> ''
                 AND COALESCE(
                        ARRAY_CONTAINS(
                            lvl1.jnt_hld,
                            lvl1.counterparty_prefix
                        ),
                        FALSE
                     )
                THEN 'RELATED_PARTY'
                ELSE 'EXTERNAL_PARTY'
            END AS prty_clas,

            lvl1.dr_cr_ind,
            lvl1.emplr_nm,
            lvl1.emplr_mtch_ind,
            lvl1.txn_cat,
            lvl1.txn_desc,
            lvl1.amt,
            lvl1.sal_whitelst_ind,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN 'self-employed'
                WHEN lvl1.empd_ind = 1 THEN 'employer'
                WHEN lvl1.sal_kywd IS NOT NULL THEN 'keyword'
                ELSE NULL
            END AS sal_mtch_by,

            lvl1.slf_empld_ind,
            lvl1.empd_ind,
            lvl1.sal_kywd,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN lvl1.nm
                WHEN lvl1.empd_ind = 1 THEN lvl1.emplr_nm
                WHEN lvl1.sal_kywd IS NOT NULL THEN lvl1.sal_kywd
                ELSE NULL
            END AS sal_src,

            lvl1.incm_rltd_ind,
            lvl1.fx_incm_cat,
            lvl1.statutory_pay_desc_ind,
            lvl1.statutory_pay_cntpty_ind,
            lvl1.preauth_ind,
            lvl1.qr_cash_ind,
            lvl1.txn_expt_ind,
            lvl1.rntal_ind,
            lvl1.cash_rltd_ind,
            lvl1.cash_dep_ind,
            lvl1.cash_wdrw_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt BETWEEN 20000 AND 25000
                THEN 1
                ELSE 0
            END AS cash_dep_in_rng_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                THEN lvl1.amt
                ELSE 0
            END AS cash_dep_amt,

            CASE
                WHEN lvl1.amt > 0
                 AND lvl1.frgn_kywd IS NOT NULL
                THEN 1
                ELSE 0
            END AS frgn_txn_ind,

            lvl1.frgn_kywd,

            CASE
                WHEN sk_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.pattern
                THEN 1
                ELSE 0
            END AS sens_word_ind,

            CASE
                WHEN sk_p.gambling_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.gambling_pattern
                THEN 1
                ELSE 0
            END AS sens_gmbl_man_ind,

            CASE
                WHEN sk_p.lending_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.lending_pattern
                THEN 1
                ELSE 0
            END AS sens_mony_lend_ind,

            CASE
                WHEN sk_p.terrorism_financing_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.terrorism_financing_pattern
                THEN 1
                ELSE 0
            END AS sens_tf_ind,

            lvl1.ewlt_amt_txn_ind,
            lvl1.ewlt_cnt_txn_ind,

            CASE
                WHEN bt_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE bt_p.pattern
                THEN 1
                ELSE 0
            END AS bank_init_man_ind,

            lvl1.bank_init_key_ind,
            lvl1.util_dr_ind,
            lvl1.intrabnk_ind,
            lvl1.allowed_cr_ind,
            lvl1.allowed_dr_ind,
            lvl1.cashback_ind,
            lvl1.small_txn_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt > 20000
                THEN 1
                ELSE 0
            END AS lrg_dep_ind,

            lvl1.prft_ind,
            lvl1.int_ind,
            lvl1.dvd_ind,
            lvl1.amanah_saham_ind,
            lvl1.chq_ind,

            CASE
                WHEN LEAD(lvl1.cash_wdrw_ind) OVER (
                     PARTITION BY lvl1.wrkf_id,
                                  lvl1.acct_num
                         ORDER BY lvl1.txn_dttm
                     ) = 1
                 AND DATEDIFF(
                     TO_DATE(
                         LEAD(lvl1.txn_dttm) OVER (
                             PARTITION BY lvl1.wrkf_id,
                                          lvl1.acct_num
                                 ORDER BY lvl1.txn_dttm
                         )
                     ),
                     TO_DATE(lvl1.txn_dttm)
                ) <= 3
                THEN 1
                ELSE 0
            END AS cash_wd_within_3d_ind

        FROM (
            SELECT
                base.cal_dt,
                base.gcif,
                base.ucif,
                base.cust_id,
                base.nm,
                base.wrkf_id,
                base.rview_prd,
                base.mo_sal,
                base.anl_sal,
                base.mo_sal_blw_20k_ind,
                base.busn_occp_ind,
                base.chief_exec_ind,
                base.whitelst_salr_ind,
                base.stdnt_ind,
                base.housemaker_ind,
                base.unemployed_ind,
                base.stdnt_ovr_26_age_ind,
                base.prft_mrgn,
                base.incm_recency_ind,
                base.txn_id,

                CAST(
                    FROM_UNIXTIME(
                        UNIX_TIMESTAMP(
                            base.jdate,
                            'ddMMyy'
                        )
                    ) AS DATE
                ) AS txn_dt,

                CAST(
                    FROM_UNIXTIME(
                        UNIX_TIMESTAMP(
                            CONCAT(
                                base.jdate,
                                ' ',
                                base.jtime
                            ),
                            'ddMMyy HHmmss'
                        )
                    ) AS TIMESTAMP
                ) AS txn_dttm,

                'SAVING' AS chnl,
                base.acct_id,
                base.jacct AS acct_num,
                base.acct_sub_type,
                base.acct_age_days,
                base.jnt_acct_ind,
                base.jnt_hld_list AS jnt_hld,
                base.amt,
                base.cntpty,
                base.counterparty_prefix,
                base.emplr_nm,
                base.txn_cat,
                base.txn_desc,
                base.jcid AS dr_cr_ind,

                CASE
                    WHEN base.employer_prefix NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND base.counterparty_prefix = base.employer_prefix
                    THEN 1
                    ELSE 0
                END AS emplr_mtch_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(GAJI|SALARY|ALLOWANCES|PAYROLL|CLAIM|COMMISSION|KOMISYEN|WAGES|WAGE|REMUNERATION|DIRECTOR FEE)'
                    THEN 1
                    ELSE 0
                END AS sal_whitelst_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer = base.up_name
                    THEN 1
                    ELSE 0
                END AS slf_empld_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer <> base.up_name
                    THEN 1
                    ELSE 0
                END AS empd_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'GAJI') > 0
                        THEN 'GAJI'
                    WHEN INSTR(base.txn_desc, 'SALARY') > 0
                        THEN 'SALARY'
                    WHEN INSTR(base.txn_desc, 'ALLOWANCES') > 0
                        THEN 'ALLOWANCES'
                    WHEN INSTR(base.txn_desc, 'PAYROLL') > 0
                        THEN 'PAYROLL'
                    WHEN INSTR(base.txn_desc, 'CLAIM') > 0
                        THEN 'CLAIM'
                    WHEN INSTR(base.txn_desc, 'COMMISSION') > 0
                        THEN 'COMMISSION'
                    WHEN INSTR(base.txn_desc, 'KOMISYEN') > 0
                        THEN 'KOMISYEN'
                    WHEN INSTR(base.txn_desc, 'WAGES') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'WAGE') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'REMUNERATION') > 0
                        THEN 'REMUNERATION'
                    WHEN INSTR(base.txn_desc, 'DIRECTOR FEE') > 0
                        THEN 'DIRECTOR FEE'
                    ELSE NULL
                END AS sal_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(SALARY|GAJI|RENTAL|SEWA|ALLOWANCE|PENSION)'
                    THEN 1
                    ELSE 0
                END AS incm_rltd_ind,

                CASE
                    WHEN base.txn_desc RLIKE '(SALARY|GAJI)'
                        THEN 'SALARY'
                    WHEN base.txn_desc RLIKE '(RENTAL|SEWA)'
                        THEN 'RENTAL'
                    WHEN base.txn_desc RLIKE '(ALLOWANCE)'
                        THEN 'ALLOWANCE'
                    WHEN base.txn_desc RLIKE '(PENSION)'
                        THEN 'PENSION'
                    ELSE NULL
                END AS fx_incm_cat,

                --CASE
                --    WHEN base.txn_desc RLIKE
                --        '(KWSP|LHDN|TABUNG HAJI|ASB|CARSOME)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_desc_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.txn_desc RLIKE
                        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_desc_ind,

                --CASE
                --    WHEN base.counterparty_clean RLIKE
                --        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_cntpty_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.counterparty_clean RLIKE
                        '(KWSP|EPF|LHDN|KWSP CONTRIBUTION|EPF CONTRIBUTION|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_cntpty_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'REV PREAUTH MYDEBIT'
                         ) > 0
                      OR INSTR(
                            base.txn_desc,
                            'PRE-AUTH REFUND'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS preauth_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'QR CASH REWARDS'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS qr_cash_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(PROFIT PAID|INTEREST PAID|DEBIT ADVICE|INTEREST PAYMENT|PROFIT EARNED|DIVIDEND PAID)'
                    THEN 1
                    ELSE 0
                END AS txn_expt_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'RENTAL'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS rntal_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'CASH'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS cash_rltd_ind,

                CASE
                    WHEN base.jcid = 'C'
                     AND (
                            INSTR(base.txn_desc, 'CASH DEPOSIT') > 0
                         OR INSTR(base.txn_desc, 'CDM CASH DEPOSIT') > 0
                     )
                    THEN 1
                    ELSE 0
                END AS cash_dep_ind,

                CASE
                    WHEN base.jcid = 'D'
                     AND base.txn_desc RLIKE
                        '(CASH WITHDRAWAL|ATM CASH[-]?OUT|ATM WITHDRAWAL|WITHDRAWAL AT MEPS|WITHDRAWAL/?FASTCASH|CARDLESS WITHDRAWAL)'
                    THEN 1
                    ELSE 0
                END AS cash_wdrw_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'TT IN') > 0
                        THEN 'TT IN'
                    WHEN INSTR(base.txn_desc, 'TT CREDIT') > 0
                        THEN 'TT CREDIT'
                    WHEN INSTR(base.txn_desc, 'INWARD TT') > 0
                        THEN 'INWARD TT'
                    WHEN INSTR(base.txn_desc, 'FOREIGN TT') > 0
                        THEN 'FOREIGN TT'
                    WHEN INSTR(base.txn_desc, 'SWIFT TRANSFER') > 0
                        THEN 'SWIFT TRANSFER'
                    WHEN INSTR(base.txn_desc, 'WESTERN UNION') > 0
                        THEN 'WESTERN UNION'
                    WHEN INSTR(base.txn_desc, 'MONEYGRAM') > 0
                        THEN 'MONEYGRAM'
                    WHEN INSTR(base.txn_desc, 'MERCHANTRADE') > 0
                        THEN 'MERCHANTRADE'
                    WHEN INSTR(base.txn_desc, 'REMIT') > 0
                        THEN 'REMIT'
                    WHEN INSTR(base.txn_desc, 'WISE') > 0
                        THEN 'WISE'
                    ELSE NULL
                END AS frgn_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET TOP-UP|BOOST RELOAD|TOUCH.?N GO ADD FUNDS|SHOPEEPAY RELOAD)'
                    THEN 1
                    ELSE 0
                END AS ewlt_amt_txn_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET PAYMENT|BOOST PAYMENT|TNG EWALLET|GRABPAY)'
                    THEN 1
                    ELSE 0
                END AS ewlt_cnt_txn_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(INTEREST|PROFIT|DIVIDEND PAID|CASHBACK|WELCOME TO MAYBANK|DEBIT ADVICE|ADMINISTRATIVE FEE|ADMIN FEE)'
                    THEN 1
                    ELSE 0
                END AS bank_init_key_ind,

                CASE
                    WHEN base.jcid = 'D'
                     AND base.txn_desc RLIKE
                        '(ESI PAYMENT DEBIT|DEBIT ACCOUNT\\s*-\\s*SI|CMS DIRECT DEBIT)'
                    THEN 1
                    ELSE 0
                END AS util_dr_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(TRANSFER\\s+FROM\\s+A/C|FUND\\s+TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS intrabnk_ind,

                CASE
                    WHEN base.jcid = 'C'
                     AND base.txn_desc RLIKE
                        '(FUND\\s+TRANSFER\\s+TO\\s+A/C|TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_cr_ind,

                CASE
                    WHEN base.jcid = 'D'
                     AND base.txn_desc RLIKE
                        '(TRANSFER\\s+FROM\\s+A/C|TRANSFER\\s+FR\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_dr_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'TTW CAMPAIGN CASHBACK'
                         ) > 0
                      OR INSTR(
                            base.txn_desc,
                            'CPG'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS cashback_ind,

                CASE
                    WHEN base.jcid = 'C'
                     AND base.amt > 0
                     AND base.amt < 100
                    THEN 1
                    ELSE 0
                END AS small_txn_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'PROFIT'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS prft_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'INTEREST'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS int_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'DIVIDEND'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS dvd_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'AMANAH SAHAM'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS amanah_saham_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'CHQ'
                         ) > 0
                      OR INSTR(
                            base.txn_desc,
                            'CHEQUE'
                         ) > 0
                    THEN 1
                    ELSE 0
                END AS chq_ind

            FROM (
                SELECT
                    cust_acct.gcif,
                    cust_acct.cust_id,
                    cust_acct.ucif,
                    cust_acct.wrkf_id,
                    cust_acct.nm,
                    cust_acct.cal_dt,

                    UPPER(
                        COALESCE(
                            cust_acct.nm,
                            ''
                        )
                    ) AS up_name,

                    cust_acct.acct_id,
                    cust_acct.acct_num,
                    cust_acct.acct_sub_type,
                    cust_acct.txn_strt_dt,
                    cust_acct.txn_end_dt,
                    cust_acct.rview_prd,
                    cust_acct.acct_age_days,
                    cust_acct.mo_sal,
                    cust_acct.anl_sal,
                    cust_acct.mo_sal_blw_20k_ind,
                    cust_acct.busn_occp_ind,
                    cust_acct.chief_exec_ind,
                    cust_acct.whitelst_salr_ind,
                    cust_acct.stdnt_ind,
                    cust_acct.housemaker_ind,
                    cust_acct.unemployed_ind,
                    cust_acct.stdnt_ovr_26_age_ind,
                    cust_acct.prft_mrgn,
                    cust_acct.incm_recency_ind,
                    cust_acct.emplr AS emplr_nm,

                    UPPER(
                        COALESCE(
                            cust_acct.emplr,
                            ''
                        )
                    ) AS up_employer,

                    TRIM(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(
                                UPPER(
                                    COALESCE(
                                        SUBSTR(
                                            TRIM(cust_acct.emplr),
                                            1,
                                            20
                                        ),
                                        ''
                                    )
                                ),
                                '[^A-Z0-9 ]',
                                ' '
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS employer_prefix,

                    cust_acct.jnt_acct_ind,
                    cust_acct.jnt_hld_list,
                    svg.tran_src_cd_id AS txn_id,
                    svg.jacct,
                    svg.jdate,
                    svg.jtime,
                    svg.jtamt AS amt,
                    --svg.jsdrname AS cntpty, -- 27/10/26
                    TRIM(
                        REGEXP_REPLACE(
                            REPLACE(
                                UPPER(COALESCE(svg.jsdrname, '')),
                                '*',
                                ''
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS cntpty,

                    TRIM(
                        REGEXP_REPLACE(
                            UPPER(
                                COALESCE(
                                    svg.jsdrname,
                                    ''
                                )
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS counterparty_clean,

                    SUBSTR(
                        TRIM(
                            REGEXP_REPLACE(
                                REGEXP_REPLACE(
                                    UPPER(
                                        COALESCE(
                                            svg.jsdrname,
                                            ''
                                        )
                                    ),
                                    '[^A-Z0-9\\-\\/ ]',
                                    ''
                                ),
                                '\\s+',
                                ' '
                            )
                        ),
                        1,
                        20
                    ) AS counterparty_prefix,

                    svg.jcid,

                    UPPER(
                        CONCAT_WS(
                            ' ',
                            svg.jtcdesc,
                            CAST(svg.jtamt AS STRING),
                            svg.jsdrname,
                            svg.jpymtdtl,
                            svg.jcustref
                        )
                    ) AS txn_desc,

                    svg.jtcdesc as txn_cat

                FROM (
                    SELECT
                        cal_dt,
                        gcif,
                        ucif,
                        cust_id,
                        nm,
                        wrkf_id,
                        acct_id,
                        acct_num,
                        acct_sub_type,
                        txn_strt_dt,
                        txn_end_dt,
                        rview_prd,
                        acct_age_days,
                        mo_sal,
                        anl_sal,
                        mo_sal_blw_20k_ind,
                        busn_occp_ind,
                        chief_exec_ind,
                        whitelst_salr_ind,
                        stdnt_ind,
                        housemaker_ind,
                        unemployed_ind,
                        stdnt_ovr_26_age_ind,
                        prft_mrgn,
                        incm_recency_ind,
                        emplr,
                        jnt_acct_ind,
                        jnt_hld_list

                    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")

                    WHERE LENGTH(acct_num)=12 
                      AND SUBSTR(acct_num,1,1) IN ('0','1','5')
                      AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) cust_acct

                inner JOIN (
                    SELECT
                        tran_src_cd_id,
                        jacct,
                        jdate,
                        jtime,
                        jtamt,
                        jsdrname,
                        jcid,
                        jtcdesc,
                        jpymtdtl,
                        jcustref

                    FROM getObjectName("L","si106006_svg_safjrn","BDC_Hive.my_eprd_tb_si","D","HIVE")
                    WHERE jcid <> 'I'
                    AND (
                        (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                            AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'

                            AND (
                                month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                    AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                )
                            )

                            AND (
                                month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                    AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                )
                            )
                        )

                        OR (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                            AND (
                                (
                                    year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'

                                    AND (
                                        month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                            AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                        )
                                    )
                                )

                                OR (
                                    year > '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                                    AND year < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                                )

                                OR (
                                    year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                                    AND (
                                        month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                            AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                        )
                                    )
                                )
                            )
                        )
                    )
                ) svg
                    ON cust_acct.acct_num = svg.jacct

            ) base

        ) lvl1

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Gambling'
                                     AND TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS gambling_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Money Lending'
                             AND TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Money Lending'
                                     AND TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS lending_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Terrorism Financing'
                             AND TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Terrorism Financing'
                                     AND TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS terrorism_financing_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(
                                    COALESCE(
                                        sensitive_keywords,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(
                                            COALESCE(
                                                sensitive_keywords,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(sensitive_keywords)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern

            FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE") a

            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) sk_p

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(
                                    COALESCE(
                                        tran_desc,
                                        ''
                                    )
                                 ) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(
                                            COALESCE(
                                                tran_desc,
                                                ''
                                            )
                                         ) <> ''
                                    THEN UPPER(
                                            TRIM(tran_desc)
                                         )
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern

            FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") a

            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) bt_p

    ) lvl2

    UNION ALL

    SELECT
        lvl2.cal_dt,
        lvl2.rview_prd,
        lvl2.RVIEW_MO,
        lvl2.txn_id,
        lvl2.txn_dt,
        lvl2.txn_dttm,
        lvl2.chnl,
        lvl2.gcif,
        lvl2.ucif,
        lvl2.cust_id,
        lvl2.wrkf_id,
        lvl2.mo_sal,
        lvl2.anl_sal,
        lvl2.mo_sal_blw_20k_ind,
        lvl2.busn_occp_ind,
        lvl2.chief_exec_ind,
        lvl2.whitelst_salr_ind,
        lvl2.stdnt_ind,
        lvl2.housemaker_ind,
        lvl2.unemployed_ind,
        lvl2.stdnt_ovr_26_age_ind,
        lvl2.prft_mrgn,
        lvl2.incm_recency_ind,
        lvl2.acct_id,
        lvl2.acct_num,
        lvl2.acct_age_days,
        lvl2.acct_sub_type,
        lvl2.jnt_acct_ind,
        lvl2.jnt_hld,
        lvl2.cntpty,
        lvl2.prty_clas,
        lvl2.dr_cr_ind,
        lvl2.emplr_nm,
        lvl2.emplr_mtch_ind,
        lvl2.txn_cat,
        lvl2.txn_desc,
        lvl2.amt,
        lvl2.sal_whitelst_ind,
        lvl2.sal_mtch_by,
        lvl2.slf_empld_ind,
        lvl2.empd_ind,
        lvl2.sal_kywd,
        lvl2.sal_src,
        lvl2.incm_rltd_ind,
        lvl2.fx_incm_cat,
        lvl2.statutory_pay_desc_ind,
        lvl2.statutory_pay_cntpty_ind,
        lvl2.preauth_ind,
        lvl2.qr_cash_ind,
        lvl2.txn_expt_ind,
        lvl2.rntal_ind,
        lvl2.cash_rltd_ind,
        lvl2.cash_dep_ind,
        lvl2.cash_wdrw_ind,
        lvl2.cash_dep_in_rng_ind,
        lvl2.cash_dep_amt,
        lvl2.frgn_txn_ind,
        lvl2.frgn_kywd,
        lvl2.sens_word_ind,
        lvl2.sens_gmbl_man_ind,
        lvl2.sens_mony_lend_ind,
        lvl2.sens_tf_ind,
        lvl2.ewlt_amt_txn_ind,
        lvl2.ewlt_cnt_txn_ind,
        lvl2.bank_init_man_ind,
        lvl2.bank_init_key_ind,
        lvl2.util_dr_ind,
        lvl2.intrabnk_ind,
        lvl2.allowed_cr_ind,
        lvl2.allowed_dr_ind,
        lvl2.cashback_ind,
        lvl2.small_txn_ind,
        lvl2.lrg_dep_ind,
        lvl2.prft_ind,
        lvl2.int_ind,
        lvl2.dvd_ind,
        lvl2.amanah_saham_ind,
        lvl2.chq_ind,

        CASE
            WHEN lvl2.lrg_dep_ind = 1
             AND lvl2.cash_wd_within_3d_ind = 1
            THEN 1
            ELSE 0
        END AS immdt_wdrw_ind

    FROM (
        SELECT
            lvl1.cal_dt,
            lvl1.rview_prd,
            lvl1.RVIEW_MO,
            lvl1.txn_id,
            lvl1.txn_dt,
            lvl1.txn_dttm,
            lvl1.chnl,
            lvl1.gcif,
            lvl1.ucif,
            lvl1.cust_id,
            lvl1.nm,
            lvl1.wrkf_id,
            lvl1.mo_sal,
            lvl1.anl_sal,
            lvl1.mo_sal_blw_20k_ind,
            lvl1.busn_occp_ind,
            lvl1.chief_exec_ind,
            lvl1.whitelst_salr_ind,
            lvl1.stdnt_ind,
            lvl1.housemaker_ind,
            lvl1.unemployed_ind,
            lvl1.stdnt_ovr_26_age_ind,
            lvl1.prft_mrgn,
            lvl1.incm_recency_ind,
            lvl1.acct_id,
            lvl1.acct_num,
            lvl1.acct_sub_type,
            lvl1.acct_age_days,
            lvl1.jnt_acct_ind,
            lvl1.jnt_hld,
            lvl1.cntpty,

            CASE
                WHEN lvl1.intrabnk_ind = 1
                 AND TRIM(COALESCE(lvl1.counterparty_prefix, '')) <> ''
                 AND COALESCE(
                        ARRAY_CONTAINS(
                            lvl1.jnt_hld,
                            lvl1.counterparty_prefix
                        ),
                        FALSE
                     )
                THEN 'RELATED_PARTY'
                ELSE 'EXTERNAL_PARTY'
            END AS prty_clas,

            lvl1.dr_cr_ind,
            lvl1.emplr_nm,
            lvl1.emplr_mtch_ind,
            lvl1.txn_cat,
            lvl1.txn_desc,
            lvl1.amt,
            lvl1.sal_whitelst_ind,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN 'self-employed'
                WHEN lvl1.empd_ind = 1 THEN 'employer'
                WHEN lvl1.sal_kywd IS NOT NULL THEN 'keyword'
                ELSE NULL
            END AS sal_mtch_by,

            lvl1.slf_empld_ind,
            lvl1.empd_ind,
            lvl1.sal_kywd,

            CASE
                WHEN lvl1.slf_empld_ind = 1 THEN lvl1.nm
                WHEN lvl1.empd_ind = 1 THEN lvl1.emplr_nm
                WHEN lvl1.sal_kywd IS NOT NULL THEN lvl1.sal_kywd
                ELSE NULL
            END AS sal_src,

            lvl1.incm_rltd_ind,
            lvl1.fx_incm_cat,
            lvl1.statutory_pay_desc_ind,
            lvl1.statutory_pay_cntpty_ind,
            lvl1.preauth_ind,
            lvl1.qr_cash_ind,
            lvl1.txn_expt_ind,
            lvl1.rntal_ind,
            lvl1.cash_rltd_ind,
            lvl1.cash_dep_ind,
            lvl1.cash_wdrw_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt BETWEEN 20000 AND 25000
                THEN 1
                ELSE 0
            END AS cash_dep_in_rng_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                THEN lvl1.amt
                ELSE 0
            END AS cash_dep_amt,

            CASE
                WHEN lvl1.amt > 0
                 AND lvl1.frgn_kywd IS NOT NULL
                THEN 1
                ELSE 0
            END AS frgn_txn_ind,

            lvl1.frgn_kywd,

            CASE
                WHEN sk_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.pattern
                THEN 1
                ELSE 0
            END AS sens_word_ind,

            CASE
                WHEN sk_p.gambling_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.gambling_pattern
                THEN 1
                ELSE 0
            END AS sens_gmbl_man_ind,

            CASE
                WHEN sk_p.lending_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.lending_pattern
                THEN 1
                ELSE 0
            END AS sens_mony_lend_ind,

            CASE
                WHEN sk_p.terrorism_financing_pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE sk_p.terrorism_financing_pattern
                THEN 1
                ELSE 0
            END AS sens_tf_ind,

            lvl1.ewlt_amt_txn_ind,
            lvl1.ewlt_cnt_txn_ind,

            CASE
                WHEN bt_p.pattern IS NOT NULL
                 AND lvl1.txn_desc RLIKE bt_p.pattern
                THEN 1
                ELSE 0
            END AS bank_init_man_ind,

            lvl1.bank_init_key_ind,
            lvl1.util_dr_ind,
            lvl1.intrabnk_ind,
            lvl1.allowed_cr_ind,
            lvl1.allowed_dr_ind,
            lvl1.cashback_ind,
            lvl1.small_txn_ind,

            CASE
                WHEN lvl1.cash_dep_ind = 1
                 AND lvl1.amt > 20000
                THEN 1
                ELSE 0
            END AS lrg_dep_ind,

            lvl1.prft_ind,
            lvl1.int_ind,
            lvl1.dvd_ind,
            lvl1.amanah_saham_ind,
            lvl1.chq_ind,

            CASE
                WHEN LEAD(lvl1.cash_wdrw_ind) OVER (
                     PARTITION BY lvl1.wrkf_id,
                                  lvl1.acct_num
                         ORDER BY lvl1.txn_dttm
                     ) = 1
                 AND DATEDIFF(
                     TO_DATE(
                         LEAD(lvl1.txn_dttm) OVER (
                             PARTITION BY lvl1.wrkf_id,
                                          lvl1.acct_num
                                 ORDER BY lvl1.txn_dttm
                         )
                     ),
                     TO_DATE(lvl1.txn_dttm)
                ) <= 3
                THEN 1
                ELSE 0
            END AS cash_wd_within_3d_ind

        FROM (
            SELECT
                base.cal_dt,
                base.gcif,
                base.ucif,
                base.cust_id,
                base.nm,
                base.wrkf_id,
                base.rview_prd,
                base.mo_sal,
                base.anl_sal,
                base.mo_sal_blw_20k_ind,
                base.busn_occp_ind,
                base.chief_exec_ind,
                base.whitelst_salr_ind,
                base.stdnt_ind,
                base.housemaker_ind,
                base.unemployed_ind,
                base.stdnt_ovr_26_age_ind,
                base.prft_mrgn,
                base.incm_recency_ind,
                base.txn_id,
                base.process_date AS txn_dt,

                CAST(
                    FROM_UNIXTIME(
                        UNIX_TIMESTAMP(
                            CONCAT_WS(
                                ' ',
                                CAST(base.process_date AS STRING),
                                LPAD(
                                    CAST(base.process_time AS STRING),
                                    6,
                                    '0'
                                )
                            ),
                            'yyyy-MM-dd HHmmss'
                        ),
                        'yyyy-MM-dd HH:mm:ss'
                    ) AS TIMESTAMP
                ) AS txn_dttm,

                'CURRENT' AS chnl,
                base.acct_id,
                --CAST(base.acct_number AS STRING) AS acct_num, 
                --leading zero would disappear as acct_number come from medtl, change to below to source from acct_3
                base.acct_num,
                base.acct_sub_type,
                base.acct_age_days,
                base.jnt_acct_ind,
                base.jnt_hld_list AS jnt_hld,
                DATE_FORMAT(base.process_date, 'yyyy-MM') AS RVIEW_MO,
                base.amt,
                base.cntpty,
                base.counterparty_prefix,
                base.emplr_nm,
                base.txn_cat,
                base.txn_desc,

                CASE
                    WHEN base.trans_type_code IN (1, 2) THEN 'D'
                    WHEN base.trans_type_code IN (3, 4) THEN 'C'
                    ELSE NULL
                END AS dr_cr_ind,

                CASE
                    WHEN base.employer_prefix NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND 
                            base.counterparty_prefix = base.employer_prefix

                    THEN 1
                    ELSE 0
                END AS emplr_mtch_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(GAJI|SALARY|ALLOWANCES|PAYROLL|CLAIM|COMMISSION|KOMISYEN|WAGES|WAGE|REMUNERATION|DIRECTOR FEE)'
                    THEN 1
                    ELSE 0
                END AS sal_whitelst_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer = base.up_name
                    THEN 1
                    ELSE 0
                END AS slf_empld_ind,

                CASE
                    WHEN base.up_employer NOT IN (
                            '',
                            'NA',
                            'N/A',
                            'N A',
                            'NONE',
                            'NULL',
                            'NAN'
                         )
                     AND INSTR(
                            base.counterparty_clean,
                            base.up_employer
                         ) > 0
                     AND base.up_employer <> base.up_name
                    THEN 1
                    ELSE 0
                END AS empd_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'GAJI') > 0
                        THEN 'GAJI'
                    WHEN INSTR(base.txn_desc, 'SALARY') > 0
                        THEN 'SALARY'
                    WHEN INSTR(base.txn_desc, 'ALLOWANCES') > 0
                        THEN 'ALLOWANCES'
                    WHEN INSTR(base.txn_desc, 'PAYROLL') > 0
                        THEN 'PAYROLL'
                    WHEN INSTR(base.txn_desc, 'CLAIM') > 0
                        THEN 'CLAIM'
                    WHEN INSTR(base.txn_desc, 'COMMISSION') > 0
                        THEN 'COMMISSION'
                    WHEN INSTR(base.txn_desc, 'KOMISYEN') > 0
                        THEN 'KOMISYEN'
                    WHEN INSTR(base.txn_desc, 'WAGES') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'WAGE') > 0
                        THEN 'WAGE'
                    WHEN INSTR(base.txn_desc, 'REMUNERATION') > 0
                        THEN 'REMUNERATION'
                    WHEN INSTR(base.txn_desc, 'DIRECTOR FEE') > 0
                        THEN 'DIRECTOR FEE'
                    ELSE NULL
                END AS sal_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(SALARY|GAJI|RENTAL|SEWA|ALLOWANCE|PENSION)'
                    THEN 1
                    ELSE 0
                END AS incm_rltd_ind,

                CASE
                    WHEN base.txn_desc RLIKE '(SALARY|GAJI)'
                        THEN 'SALARY'
                    WHEN base.txn_desc RLIKE '(RENTAL|SEWA)'
                        THEN 'RENTAL'
                    WHEN base.txn_desc RLIKE '(ALLOWANCE)'
                        THEN 'ALLOWANCE'
                    WHEN base.txn_desc RLIKE '(PENSION)'
                        THEN 'PENSION'
                    ELSE NULL
                END AS fx_incm_cat,

                --CASE
                --    WHEN base.txn_desc RLIKE
                --        '(KWSP|LHDN|TABUNG HAJI|ASB|CARSOME)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_desc_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.txn_desc RLIKE
                        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_desc_ind,

                --CASE
                --    WHEN base.counterparty_clean RLIKE
                --        '(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                --    THEN 1
                --    ELSE 0
                --END AS statutory_pay_cntpty_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.counterparty_clean RLIKE
                        '(KWSP|EPF|LHDN|KWSP CONTRIBUTION|EPF CONTRIBUTION|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|REFUND)'
                    THEN 1
                    ELSE 0
                END AS statutory_pay_cntpty_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'REV PREAUTH MYDEBIT') > 0
                      OR INSTR(base.txn_desc, 'PRE-AUTH REFUND') > 0
                    THEN 1
                    ELSE 0
                END AS preauth_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'QR CASH REWARDS') > 0
                    THEN 1
                    ELSE 0
                END AS qr_cash_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(PROFIT PAID|INTEREST PAID|DEBIT ADVICE|INTEREST PAYMENT|PROFIT EARNED|DIVIDEND PAID)'
                    THEN 1
                    ELSE 0
                END AS txn_expt_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'RENTAL') > 0
                    THEN 1
                    ELSE 0
                END AS rntal_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'CASH') > 0
                    THEN 1
                    ELSE 0
                END AS cash_rltd_ind,

                CASE
                    WHEN base.trans_type_code IN (3, 4)
                     AND (
                            INSTR(base.txn_desc, 'CASH DEPOSIT') > 0
                         OR INSTR(base.txn_desc, 'CDM CASH DEPOSIT') > 0
                     )
                    THEN 1
                    ELSE 0
                END AS cash_dep_ind,

                CASE
                    WHEN base.trans_type_code IN (1, 2)
                     AND base.txn_desc RLIKE
                        '(CASH WITHDRAWAL|ATM CASH[-]?OUT|ATM WITHDRAWAL|WITHDRAWAL AT MEPS|WITHDRAWAL/?FASTCASH|CARDLESS WITHDRAWAL)'
                    THEN 1
                    ELSE 0
                END AS cash_wdrw_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'TT IN') > 0
                        THEN 'TT IN'
                    WHEN INSTR(base.txn_desc, 'TT CREDIT') > 0
                        THEN 'TT CREDIT'
                    WHEN INSTR(base.txn_desc, 'INWARD TT') > 0
                        THEN 'INWARD TT'
                    WHEN INSTR(base.txn_desc, 'FOREIGN TT') > 0
                        THEN 'FOREIGN TT'
                    WHEN INSTR(base.txn_desc, 'SWIFT TRANSFER') > 0
                        THEN 'SWIFT TRANSFER'
                    WHEN INSTR(base.txn_desc, 'WESTERN UNION') > 0
                        THEN 'WESTERN UNION'
                    WHEN INSTR(base.txn_desc, 'MONEYGRAM') > 0
                        THEN 'MONEYGRAM'
                    WHEN INSTR(base.txn_desc, 'MERCHANTRADE') > 0
                        THEN 'MERCHANTRADE'
                    WHEN INSTR(base.txn_desc, 'REMIT') > 0
                        THEN 'REMIT'
                    WHEN INSTR(base.txn_desc, 'WISE') > 0
                        THEN 'WISE'
                    ELSE NULL
                END AS frgn_kywd,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET TOP-UP|BOOST RELOAD|TOUCH.?N GO ADD FUNDS|SHOPEEPAY RELOAD)'
                    THEN 1
                    ELSE 0
                END AS ewlt_amt_txn_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(E-WALLET|E-WALLET PAYMENT|BOOST PAYMENT|TNG EWALLET|GRABPAY)'
                    THEN 1
                    ELSE 0
                END AS ewlt_cnt_txn_ind,

                --CASE
                    --WHEN base.txn_desc RLIKE
                    --    '(INTEREST|PROFIT|DIVIDEND PAID|CASHBACK|WELCOME TO MAYBANK|DEBIT ADVICE|ADMINISTRATIVE FEE|ADMIN FEE)'
                    --THEN 1
                    --ELSE 0
                --END AS bank_init_key_ind,

                --DISCREPANCY EDIT
                CASE
                    WHEN base.txn_desc RLIKE
                        '(INTEREST|PROFIT|DIVIDEND\s+PAID|CASHBACK|WELCOME\s+TO\s+MAYBANK|DEBIT\s+ADVICE|ADMINISTRATIVE\s+FEE)'
                    THEN 1
                    ELSE 0
                END AS bank_init_key_ind,

                CASE
                    WHEN base.trans_type_code IN (1, 2)
                     AND base.txn_desc RLIKE
                        '(ESI PAYMENT DEBIT|DEBIT ACCOUNT\\s*-\\s*SI|CMS DIRECT DEBIT)'
                    THEN 1
                    ELSE 0
                END AS util_dr_ind,

                CASE
                    WHEN base.txn_desc RLIKE
                        '(TRANSFER\\s+FR\\s+A/C|TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS intrabnk_ind,

                CASE
                    WHEN base.trans_type_code IN (3, 4) --base.dr_cr_ind = 'C'
                     AND base.txn_desc RLIKE
                        '(FUND\\s+TRANSFER\\s+TO\\s+A/C|TRANSFER\\s+TO\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_cr_ind,

                CASE
                    WHEN base.trans_type_code IN (1, 2)--base.dr_cr_ind = 'D'
                     AND base.txn_desc RLIKE
                        '(TRANSFER\\s+FROM\\s+A/C|TRANSFER\\s+FR\\s+A/C)'
                    THEN 1
                    ELSE 0
                END AS allowed_dr_ind,

                CASE
                    WHEN INSTR(
                            base.txn_desc,
                            'TTW CAMPAIGN CASHBACK'
                         ) > 0
                      OR INSTR(base.txn_desc, 'CPG') > 0
                    THEN 1
                    ELSE 0
                END AS cashback_ind,

                CASE
                    WHEN base.trans_type_code IN (3, 4)
                     AND base.amt > 0
                     AND base.amt < 100
                    THEN 1
                    ELSE 0
                END AS small_txn_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'PROFIT') > 0
                    THEN 1
                    ELSE 0
                END AS prft_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'INTEREST') > 0
                    THEN 1
                    ELSE 0
                END AS int_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'DIVIDEND') > 0
                    THEN 1
                    ELSE 0
                END AS dvd_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'AMANAH SAHAM') > 0
                    THEN 1
                    ELSE 0
                END AS amanah_saham_ind,

                CASE
                    WHEN INSTR(base.txn_desc, 'CHQ') > 0
                      OR INSTR(base.txn_desc, 'CHEQUE') > 0
                    THEN 1
                    ELSE 0
                END AS chq_ind

            FROM (
                SELECT
                    cust_acct.gcif,
                    cust_acct.cust_id,
                    cust_acct.ucif,
                    cust_acct.wrkf_id,
                    cust_acct.nm,
                    cust_acct.cal_dt,
                    UPPER(COALESCE(cust_acct.nm, '')) AS up_name,
                    cust_acct.acct_id,
                    cust_acct.acct_num,
                    cust_acct.acct_sub_type,
                    cust_acct.acct_age_days,
                    cust_acct.txn_strt_dt,
                    cust_acct.txn_end_dt,
                    cust_acct.rview_prd,
                    cust_acct.mo_sal,
                    cust_acct.anl_sal,
                    cust_acct.mo_sal_blw_20k_ind,
                    cust_acct.busn_occp_ind,
                    cust_acct.chief_exec_ind,
                    cust_acct.whitelst_salr_ind,
                    cust_acct.stdnt_ind,
                    cust_acct.housemaker_ind,
                    cust_acct.unemployed_ind,
                    cust_acct.stdnt_ovr_26_age_ind,
                    cust_acct.prft_mrgn,
                    cust_acct.incm_recency_ind,
                    cust_acct.emplr AS emplr_nm,
                    UPPER(COALESCE(cust_acct.emplr, '')) AS up_employer,

                    TRIM(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(
                                UPPER(
                                    COALESCE(
                                        SUBSTR(
                                            TRIM(cust_acct.emplr),
                                            1,
                                            20
                                        ),
                                        ''
                                    )
                                ),
                                '[^A-Z0-9 ]',
                                ' '
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS employer_prefix,

                    cust_acct.jnt_acct_ind,
                    cust_acct.jnt_hld_list,
                    medtl.tran_src_cd_id AS txn_id,
                    medtl.customer_number,
                    medtl.acct_number,
                    medtl.process_date,
                    medtl.process_time,
                    medtl.amount AS amt,
                    --medtl.counterparty_name AS cntpty, -- 27/10/26
                    TRIM(
                        REGEXP_REPLACE(
                            REPLACE(
                                UPPER(COALESCE(medtl.counterparty_name, '')),
                                '*',
                                ''
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS cntpty,

                    TRIM(
                        REGEXP_REPLACE(
                            UPPER(
                                COALESCE(
                                    medtl.counterparty_name,
                                    ''
                                )
                            ),
                            '\\s+',
                            ' '
                        )
                    ) AS counterparty_clean,

                    SUBSTR(
                        TRIM(
                            REGEXP_REPLACE(
                                REGEXP_REPLACE(
                                    UPPER(
                                        COALESCE(
                                            medtl.counterparty_name,
                                            ''
                                        )
                                    ),
                                    '[^A-Z0-9\\-\\/ ]',
                                    ''
                                ),
                                '\\s+',
                                ' '
                            )
                        ),
                        1,
                        20
                    ) AS counterparty_prefix,

                    medtl.trans_type_code,

                    --UPPER(
                    --    CONCAT_WS(
                    --        ' ',
                    --        CONCAT_WS(
                    --            '\t\t\t',
                    --            tran_ref.tran_desc,
                    --            CAST(medtl.amount AS STRING)
                    --        ),
                    --        medtl.desc_1
                    --    )
                    --) AS txn_desc,

                    --DISCREPANCY EDIT
                    UPPER(
                        CONCAT_WS(
                            ' ',
                            CONCAT_WS(
                                '\t\t\t',
                                tran_ref.tran_desc,
                                CAST(medtl.amount AS STRING)
                            ),
                            medtl.counterparty_name,
                            medtl.oth_pymt_dtls,
                            medtl.recipient_ref,
                            medtl.serial_number
                        ) 
                    ) AS txn_desc,
                    tran_ref.tran_desc as txn_cat,

                    medtl.trans_source_code,
                    medtl.external_trans_code,
                    medtl.product

                FROM (
                    SELECT
                        gcif,
                        ucif,
                        cust_id,
                        nm,
                        cal_dt,
                        wrkf_id,
                        acct_id,
                        acct_num,
                        CAST(acct_num AS BIGINT) AS acct_num_bigint,
                        acct_sub_type,
                        txn_strt_dt,
                        txn_end_dt,
                        rview_prd,
                        acct_age_days,
                        mo_sal,
                        anl_sal,
                        mo_sal_blw_20k_ind,
                        busn_occp_ind,
                        chief_exec_ind,
                        whitelst_salr_ind,
                        stdnt_ind,
                        housemaker_ind,
                        unemployed_ind,
                        stdnt_ovr_26_age_ind,
                        prft_mrgn,
                        incm_recency_ind,
                        emplr,
                        jnt_acct_ind,
                        jnt_hld_list

                    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")

                    WHERE LENGTH(acct_num)=12 
                      AND SUBSTR(acct_num,1,1) IN ('0','1','5')
                      AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) cust_acct

                INNER JOIN (
                    SELECT
                        tran_src_cd_id,
                        customer_number,
                        acct_number,
                        process_date,
                        process_time,
                        amount,
                        counterparty_name,
                        trans_type_code,
                        desc_1,
                        oth_pymt_dtls,
                        recipient_ref,
                        serial_number,
                        trans_source_code,
                        external_trans_code,
                        product,
                        year,
                        month,
                        day

                    FROM getObjectName("L","si100001_cbs_medtl","BDC_Hive.my_eprd_tb_si","D","HIVE")

                    WHERE trans_type_code <> 5
                    AND (
                        (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                            AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                            AND (
                                month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                    AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                )
                            )

                            AND (
                                month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                OR (
                                    month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                    AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                )
                            )
                        )

                        OR (
                            '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                            AND (
                                (
                                    year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' 
                                    AND (
                                        month > '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
                                            AND day >= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
                                        )
                                    )
                                )

                                OR (
                                    year > '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
                                    AND year < '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                                )

                                OR (
                                    year = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

                                    AND (
                                        month < '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                        OR (
                                            month = '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
                                            AND day <= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
                                        )
                                    )
                                )
                            )
                        )
                    )
                ) medtl
                    ON cust_acct.acct_num_bigint = medtl.acct_number
					--cust_acct.acct_num = medtl.acct_number
            --medtl acct_number is bigint so we need to cast the smaller dataset 
            --which is cust_acct to the same datatype then only it can join
            --or else leading zero account would be excluded

                LEFT JOIN (
                    SELECT DISTINCT
                        src_chnl_cd,
                        tran_cd,
                        prod_type,
                        tran_desc
                    FROM getObjectName("L","tran_ref_core","BDC_Hive.my_eprd_tb_utl","D","HIVE")
                ) tran_ref
                    ON medtl.trans_source_code = tran_ref.src_chnl_cd
                   AND medtl.external_trans_code = tran_ref.tran_cd
                   AND medtl.product = tran_ref.prod_type

            ) base

        ) lvl1

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Gambling'
                             AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Gambling'
                                     AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS gambling_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Illegal Money Lending'
                             AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Illegal Money Lending'
                                     AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS lending_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN category = 'Terrorism Financing'
                             AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN category = 'Terrorism Financing'
                                     AND TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS terrorism_financing_pattern,

                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(COALESCE(sensitive_keywords,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(COALESCE(sensitive_keywords,'')) <> ''
                                    THEN UPPER(TRIM(sensitive_keywords))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern
            FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE") a
					
            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943004_ref_fcc_sensitive_kw","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) sk_p

        CROSS JOIN (
            SELECT
                CASE
                    WHEN COUNT(
                        CASE
                            WHEN TRIM(COALESCE(tran_desc,'')) <> ''
                            THEN 1
                        END
                    ) > 0
                    THEN CONCAT(
                        '(',
                        CONCAT_WS(
                            '|',
                            COLLECT_SET(
                                CASE
                                    WHEN TRIM(COALESCE(tran_desc,'')) <> ''
                                    THEN UPPER(TRIM(tran_desc))
                                END
                            )
                        ),
                        ')'
                    )
                    ELSE NULL
                END AS pattern

            FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE") a

            INNER JOIN (
                SELECT
                    year,
                    month,
                    day
                FROM getObjectName("L","si943001_ref_fcc_bank_origin_txn_code","BDC_Hive.my_eprd_tb_si","D","HIVE")
                ORDER BY
                    year DESC,
                    month DESC,
                    day DESC
                LIMIT 1
            ) latest
                ON  a.year  = latest.year
                AND a.month = latest.month
                AND a.day   = latest.day
        ) bt_p

    ) lvl2

) combined_txn;
```

## PKG_MO_ACCT_ACTV_SUM

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM`

### PKG_MO_ACCT_ACTV_SUM.json

- **File name:** `PKG_MO_ACCT_ACTV_SUM.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark/PKG_MO_ACCT_ACTV_SUM.json`
- **File type:** `JSON`
- **Size:** `163` bytes

```json
{
    "Begin_Mapping_Command": "PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql",
    "Load_MO_ACCT_ACTV_SUM": "PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql"
}
```

### PKG_MO_ACCT_ACTV_SUM.py

- **File name:** `PKG_MO_ACCT_ACTV_SUM.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/pyspark/PKG_MO_ACCT_ACTV_SUM.py`
- **File type:** `PY`
- **Size:** `3286` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_MO_ACCT_ACTV_SUM' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql

- **File name:** `PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query/PKG_MO_ACCT_ACTV_SUM_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `228` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`MO_ACCT_ACTV_SUM` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql

- **File name:** `PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_ACCT_ACTV_SUM/query/PKG_MO_ACCT_ACTV_SUM_Load_MO_ACCT_ACTV_SUM.sql`
- **File type:** `SQL`
- **Size:** `1687` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","mo_acct_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(tot_mo_cr_amt AS DECIMAL(18,6)) dep_amt,
    CAST(tot_mo_cr_cnt AS BIGINT) dep_cnt,
    CAST(tot_mo_dr_amt AS DECIMAL(18,6)) wdrw_amt,
    CAST(tot_mo_dr_cnt AS BIGINT) wdrw_cnt,
    CAST(NULL AS STRING) cntpty,
    CAST(NULL AS STRING) `desc`,
    CAST(NULL AS DECIMAL(18,6)) tot_amt,
    CAST(NULL AS BIGINT) tot_cnt,
    'acct_summ' AS `cat`,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_PRFL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
;
```

## PKG_MO_CNTPTY_ACTV_SUM

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM`

### PKG_MO_CNTPTY_ACTV_SUM.json

- **File name:** `PKG_MO_CNTPTY_ACTV_SUM.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark/PKG_MO_CNTPTY_ACTV_SUM.json`
- **File type:** `JSON`
- **Size:** `171` bytes

```json
{
    "Begin_Mapping_Command": "PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql",
    "Load_MO_CNTPTY_ACTV_SUM": "PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql"
}
```

### PKG_MO_CNTPTY_ACTV_SUM.py

- **File name:** `PKG_MO_CNTPTY_ACTV_SUM.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/pyspark/PKG_MO_CNTPTY_ACTV_SUM.py`
- **File type:** `PY`
- **Size:** `3288` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_MO_CNTPTY_ACTV_SUM' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql

- **File name:** `PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query/PKG_MO_CNTPTY_ACTV_SUM_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `230` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`MO_CNTPTY_ACTV_SUM` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql

- **File name:** `PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_CNTPTY_ACTV_SUM/query/PKG_MO_CNTPTY_ACTV_SUM_Load_MO_CNTPTY_ACTV_SUM.sql`
- **File type:** `SQL`
- **Size:** `6791` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","mo_cntpty_actv_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day)
------------- CNTPTY ---------------
-- cntpty debit
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(NULL AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'debit' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
AND dr_cr_ind = 'D'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,   
    acct_num,
    cntpty,
    txn_cat

UNION ALL
-- cntpty credit
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(cntpty AS STRING) cntpty,
    CAST(NULL AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'credit' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE dr_cr_ind = 'C'
AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,   
    acct_num,
    cntpty,
    txn_cat

UNION ALL
------------- TXN_DESC ---------------
-- TXN DESC DEBIT
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(NULL AS STRING) cntpty,
    CAST(txn_cat AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'withdrawal' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
AND dr_cr_ind = 'D'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,
    acct_num,
    txn_cat

UNION ALL
-- TXN DESC CREDIT
SELECT 
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(acct_num AS STRING) acct_num,
    CAST(NULL AS STRING) rview_mo,
    CAST(NULL AS DECIMAL(18,6)) dep_amt,
    CAST(NULL AS BIGINT) dep_cnt,
    CAST(NULL AS DECIMAL(18,6)) wdrw_amt,
    CAST(NULL AS BIGINT) wdrw_cnt,
    CAST(NULL AS STRING) cntpty,
    CAST(txn_cat AS STRING) `desc`,
    CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt,
    CAST(COUNT(txn_id) AS BIGINT) tot_cnt,
    'deposit' AS cat,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_CNTPTY_ACTV_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE dr_cr_ind = 'C'
AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
GROUP BY
    cal_dt,
    wrkf_id,
    ucif,
    gcif,
    acct_num,
    txn_cat
```

## PKG_MO_REV_ACCT_MTRC

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC`

### PKG_MO_REV_ACCT_MTRC.json

- **File name:** `PKG_MO_REV_ACCT_MTRC.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark/PKG_MO_REV_ACCT_MTRC.json`
- **File type:** `JSON`
- **Size:** `163` bytes

```json
{
    "Begin_Mapping_Command": "PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql",
    "Load_MO_REV_ACCT_MTRC": "PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql"
}
```

### PKG_MO_REV_ACCT_MTRC.py

- **File name:** `PKG_MO_REV_ACCT_MTRC.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/pyspark/PKG_MO_REV_ACCT_MTRC.py`
- **File type:** `PY`
- **Size:** `3237` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_MO_REV_ACCT_MTRC' 
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql

- **File name:** `PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query/PKG_MO_REV_ACCT_MTRC_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `228` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`MO_REV_ACCT_MTRC` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql

- **File name:** `PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_ACCT_MTRC/query/PKG_MO_REV_ACCT_MTRC_Load_MO_REV_ACCT_MTRC.sql`
- **File type:** `SQL`
- **Size:** `47119` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd , 
    CAST(mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(acct_num AS STRING) acct_num,
    CAST(prod_hldng_type AS STRING) prod_hldng_type,
    CAST(rview_mo AS STRING) rview_mo,
    CAST(stdnt_ind AS TINYINT) stdnt_ind,
    CAST(housemaker_ind AS TINYINT) housemaker_ind,
    CAST(unemployed_ind AS TINYINT) unemployed_ind,
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(bank_init_key_ind AS TINYINT) bank_init_key_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(tot_mo_cr_amt AS DECIMAL(20,2)) tot_mo_cr_amt,
    CAST(tot_mo_dr_amt AS DECIMAL(20,2)) tot_mo_dr_amt,
    CAST(tot_amt AS DECIMAL(20,2)) tot_amt,
    CAST(tot_mo_cr_cnt AS BIGINT) tot_mo_cr_cnt,
    CAST(tot_mo_dr_cnt AS BIGINT) tot_mo_dr_cnt,
    CAST(tot_txn_cnt AS BIGINT) tot_txn_cnt,
    CAST(mo_clean_cr_amt AS DECIMAL(20,2)) mo_clean_cr_amt,
    CAST(mo_non_statutory_cr_amt AS DECIMAL(20,2)) mo_non_statutory_cr_amt,
    CAST(avg_non_statutory_cr_prev_3mo AS DECIMAL(20,2)) avg_non_statutory_cr_prev_3mo,
    CAST(dep_spike_ratio AS DECIMAL(20,2)) dep_spike_ratio,
    CAST(
		CASE
			WHEN mo_non_statutory_cr_amt >= 30000
			AND dep_spike_ratio > 3 
			THEN 1
			WHEN mo_non_statutory_cr_amt < 30000
			THEN 0
			ELSE 0
		END AS TINYINT
	) dep_sudden_spike_fl,
    CAST(clean_mo_dep_cnt AS BIGINT) clean_mo_dep_cnt, 
    CAST(adj_me_bal AS DECIMAL(20,2)) adj_me_bal,
    CAST(prev_me_bal AS DECIMAL(20,2)) prev_me_bal,
    CAST(curr_me_bal AS DECIMAL(20,2)) curr_me_bal,
    CAST(
		CASE
			WHEN lvl2.curr_me_bal <> 0
			THEN (lvl2.next_me_bal - lvl2.curr_me_bal)
				 / ABS(lvl2.curr_me_bal)
			ELSE NULL
		END AS DECIMAL(20,2)
	) pct_me_chg,
    CAST(
		CASE
			WHEN lvl2.prev_me_bal <> 0
			THEN (lvl2.curr_me_bal - lvl2.prev_me_bal) / ABS(lvl2.prev_me_bal)
			ELSE NULL
		END AS DECIMAL(20,2)
	) pct_prev_me_chg,
    CAST(
		CASE
			WHEN lvl2.curr_me_bal <> 0
				 AND ABS(
					 (lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal) --pct_me_chg
				 ) > 0.5
			THEN 1
			ELSE 0
		END AS TINYINT
	) me_bal_fluct_fl,
    CAST(
		CASE
			WHEN lvl2.curr_me_bal > 6 * lvl2.mo_sal
				 OR (lvl2.curr_me_bal <> 0 AND ((lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal)) < -0.6)
			THEN 1
			ELSE 0
		END AS TINYINT
	) high_me_bal_vs_incm_ind,
    CAST( 
		CASE
			WHEN lvl2.curr_me_bal > 6 * lvl2.mo_sal
				 OR (lvl2.curr_me_bal <> 0 AND ((lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal)) < -0.6)
			THEN rview_mo
			ELSE NULL
		END AS STRING
	) high_me_bal_vs_incm_mo,
    CAST( 
		CASE
			WHEN lvl2.curr_me_bal > 6 * lvl2.mo_sal
				 OR (lvl2.curr_me_bal <> 0 AND ((lvl2.next_me_bal - lvl2.curr_me_bal)/ ABS(lvl2.curr_me_bal)) < -0.6)
			THEN prev_mo
			ELSE NULL
		END AS STRING
	) high_me_bal_vs_incm_prev_mo,
	CAST(
		COALESCE(
			CASE
				WHEN mo_sal > 0
				THEN curr_me_bal / mo_sal
				ELSE NULL
			END,
			0.00) 
		AS DECIMAL(20,2)
    ) me_bal_vs_incm_ratio,
    CAST(cash_rltd_wdrw_amt AS DECIMAL(20,2)) cash_rltd_wdrw_amt, 
    CAST(max_cash_dr_txn_amt AS DECIMAL(20,2)) max_cash_dr_txn_amt,
    CAST(cash_dr_txn_cnt AS BIGINT) cash_dr_txn_cnt,
    CAST(cash_dr_txn_tot_amt AS DECIMAL(20,2)) cash_dr_txn_tot_amt,
    CAST(max_cash_cr_txn_amt AS DECIMAL(20,2)) max_cash_cr_txn_amt,
    CAST(cash_cr_txn_cnt AS BIGINT) cash_cr_txn_cnt,
    CAST(cash_cr_txn_tot_amt AS DECIMAL(20,2)) cash_cr_txn_tot_amt,
    CAST(cash_dep_per_day_gt_30000_fl AS TINYINT) cash_dep_per_day_gt_30000_fl,
    CAST(rec_cntpty_amt AS DECIMAL(20,2)) rec_cntpty_amt, 
    CAST(unrec_cntpty_cr_amt AS DECIMAL(20,2)) unrec_cntpty_cr_amt, 
    CAST(COALESCE(unrec_ratio, 0.00) AS DECIMAL(20,2)) unrec_ratio,
    CAST(cash_dep_in_rng_amt AS DECIMAL(20,2)) cash_dep_in_rng_amt, 
    CAST(cash_dep_in_rng_cnt AS BIGINT) cash_dep_in_rng_cnt,
    CAST(cash_dep_in_rng_fl AS TINYINT) cash_dep_in_rng_fl,
    CAST(immdt_wdrw_amt AS DECIMAL(20,2)) immdt_wdrw_amt,
    CAST(immdt_wdrw_amt_list AS STRING) immdt_wdrw_amt_list, 
    CAST(immdt_wdrw_cnt AS BIGINT) immdt_wdrw_cnt, 
    CAST(immdt_wdrw_fl AS TINYINT) immdt_wdrw_fl,  
    CAST( 
		CASE
			WHEN lvl2.prev_me_bal <> 0
				 AND ((lvl2.curr_me_bal - lvl2.prev_me_bal)
					  / ABS(lvl2.prev_me_bal)) < -0.4 --pct_prev_me_chg
				 AND avg_dep_prev_mo > 0
				 AND tot_mo_cr_amt < avg_dep_prev_mo * 0.5
			THEN 1
			ELSE 0
		END AS TINYINT
	) wdrw_affct_me_drop_40_pct_fl,
    CAST(avg_dep_prev_mo AS DECIMAL(20,2)) avg_dep_prev_mo,
    CAST(mo_tt_cr_amt AS DECIMAL(20,2)) mo_tt_cr_amt,
    CAST(frgn_tt_cr_spike_fl AS TINYINT) frgn_tt_cr_spike_fl,
    CAST(frgn_tt_cr_kywd_list AS STRING) frgn_tt_cr_kywd_list,
    CAST(mo_tt_dr_amt AS DECIMAL(20,2)) mo_tt_dr_amt,
    CAST(frgn_tt_dr_spike_fl AS TINYINT) frgn_tt_dr_spike_fl,
    CAST(frgn_tt_dr_kywd_list AS STRING) frgn_tt_dr_kywd_list,
    CAST(high_days_small_dep_cnt AS BIGINT) high_days_small_dep_cnt,
    CAST(days_small_dep_thrsh_excdd_list AS STRING) days_small_dep_thrsh_excdd_list,
    CAST( 
		CASE
			WHEN monthly_dep_10k_ind = 1
			AND prev_monthly_dep_10k_ind = 1
			THEN 1
			ELSE 0
		END AS TINYINT
	) mo_dep_10k_consec_2mo_ind, 
    CAST( 
		CASE
			WHEN(
				stdnt_ind = 1
				OR housemaker_ind = 1
				OR unemployed_ind = 1
				)
				AND monthly_dep_10k_ind = 1
				AND prev_monthly_dep_10k_ind = 1 
			THEN 1
			WHEN stdnt_ovr_26_age_ind = 1
			THEN 1
			ELSE 0
		END AS TINYINT
	) outdt_cust_info_fl,
    CAST(ewlt_cr_amt AS DECIMAL(20,2)) ewlt_cr_amt,
    CAST(ewlt_cr_cnt AS BIGINT) ewlt_cr_cnt,
    CAST(abnml_ewlt_inflw_fl AS TINYINT) abnml_ewlt_inflw_fl,
    CAST(ewlt_dr_amt AS DECIMAL(20,2)) ewlt_dr_amt,
    CAST(ewlt_dr_cnt AS BIGINT) ewlt_dr_cnt,
    CAST(abnml_ewlt_outflw_fl AS TINYINT) abnml_ewlt_outflw_fl,
    CAST(tot_mo_active_cr_cnt AS BIGINT) tot_mo_active_cr_cnt,
    CAST(tot_mo_active_dr_cnt AS BIGINT) tot_mo_active_dr_cnt,
    CAST(tot_mo_salr_cr_cnt AS BIGINT) tot_mo_salr_cr_cnt,
    CAST(tot_mo_rcur_dr_cnt AS BIGINT) tot_mo_rcur_dr_cnt,
    CAST(mo_allowed_cr_ind AS TINYINT) mo_allowed_cr_ind,
    CAST(mo_allowed_dr_ind AS TINYINT) mo_allowed_dr_ind,
    CAST(chq_cr_amt AS DECIMAL(20,2)) chq_cr_amt,
    CAST(chq_cr_cnt AS BIGINT) chq_cr_cnt,
    CAST(chq_dr_amt AS DECIMAL(20,2)) chq_dr_amt,
    CAST(chq_dr_cnt AS BIGINT) chq_dr_cnt,
    CAST(max_acct_mo_dr_amt AS DECIMAL(20,2)) max_acct_mo_dr_amt,
    CAST(max_acct_mo_cr_amt AS DECIMAL(20,2)) max_acct_mo_cr_amt,
    CAST(mo_dr_non_bank_amt AS DECIMAL(20,2)) mo_dr_non_bank_amt,
    CAST(mo_cr_non_bank_amt AS DECIMAL(20,2)) mo_cr_non_bank_amt,
    CAST(sens_gmbl_man_ind AS TINYINT) sens_gmbl_man_ind,
    CAST(sens_mony_lend_ind AS TINYINT) sens_mony_lend_ind,
    CAST(sens_tf_ind AS TINYINT) sens_tf_ind,
    CAST(casa_acct_ind AS TINYINT) casa_acct_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_REV_ACCT_MTRC'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        lvl1.cal_dt,
        lvl1.gcif,
        lvl1.ucif,
        lvl1.wrkf_id,
        lvl1.cust_id,
        lvl1.rview_prd,
        lvl1.mo_sal,
        lvl1.anl_sal,
        lvl1.acct_num,
        lvl1.prod_hldng_type,
        lvl1.rview_mo,
        lvl1.stdnt_ind,
        lvl1.housemaker_ind,
        lvl1.unemployed_ind,
        lvl1.stdnt_ovr_26_age_ind,
        lvl1.busn_occp_ind,
        lvl1.whitelst_salr_ind,    
        lvl1.mo_sal_blw_20k_ind,
        lvl1.chief_exec_ind,
        lvl1.prft_mrgn,
        lvl1.incm_recency_ind,
        lvl1.bank_init_key_ind,
        lvl1.bank_init_man_ind,
        lvl1.jnt_acct_ind,
        lvl1.tot_mo_cr_amt,
        lvl1.tot_mo_dr_amt,
        lvl1.tot_amt,
        --NULL AS tran_type,
        lvl1.tot_mo_cr_cnt,
        lvl1.tot_mo_dr_cnt,
        lvl1.tot_txn_cnt,
        lvl1.mo_clean_cr_amt,
        lvl1.mo_non_statutory_cr_amt,
        lvl1.avg_non_statutory_cr_prev_3mo,

        --DISCREPANCY EDIT
        CASE
            WHEN mo_non_statutory_cr_amt > 0 AND avg_non_statutory_cr_prev_3mo = 0
            THEN 999999999 
            --python can return inf and dep_sudden_spike_fl would be true later, hive would likely throw error, to be similar to python this is the closest approach
            WHEN mo_non_statutory_cr_amt > 0 AND avg_non_statutory_cr_prev_3mo > 0
            THEN
                GREATEST(
                    mo_non_statutory_cr_amt,
                    avg_non_statutory_cr_prev_3mo
                )
                /
                LEAST(
                    mo_non_statutory_cr_amt,
                    avg_non_statutory_cr_prev_3mo
                )
            ELSE NULL
        END AS dep_spike_ratio,

        -- CASE
            -- WHEN avg_non_statutory_cr_prev_3mo > 0
            -- THEN mo_non_statutory_cr_amt / avg_non_statutory_cr_prev_3mo
            -- ELSE NULL
        -- END AS dep_spike_ratio,

        lvl1.clean_mo_dep_cnt,
        lvl1.adj_me_bal,

        LAG(lvl1.adj_me_bal) OVER (
            PARTITION BY acct_num
            ORDER BY rview_mo
        ) AS prev_me_bal,

        lvl1.adj_me_bal AS curr_me_bal, --need?

        --DISCREPANCY EDIT
        LEAD(lvl1.adj_me_bal) OVER (
            PARTITION BY acct_num
            ORDER BY rview_mo
        ) AS next_me_bal,

        lvl1.prev_mo,
        lvl1.cash_rltd_wdrw_amt,
        lvl1.max_cash_dr_txn_amt,
        lvl1.cash_dr_txn_cnt,
        lvl1.cash_dr_txn_tot_amt,
        lvl1.max_cash_cr_txn_amt,
        lvl1.cash_cr_txn_cnt,
        lvl1.cash_cr_txn_tot_amt,
        lvl1.cash_dep_per_day_gt_30000_fl,
        lvl1.rec_cntpty_amt,
        lvl1.unrec_cntpty_cr_amt,
        lvl1.unrec_ratio, 
        lvl1.cash_dep_in_rng_amt,
        lvl1.cash_dep_in_rng_cnt, 
        lvl1.cash_dep_in_rng_fl,
        lvl1.immdt_wdrw_amt,
        lvl1.immdt_wdrw_amt_list,
        lvl1.immdt_wdrw_cnt, 
        lvl1.immdt_wdrw_fl,

        CASE
            WHEN prev_mo_cnt > 0
            THEN prev_cr_amt_sum / prev_mo_cnt
            ELSE NULL
        END AS avg_dep_prev_mo, 

        lvl1.mo_tt_cr_amt,
        lvl1.frgn_tt_cr_kywd_list,

        --DISCREPANCY EDIT
        CASE
            WHEN mo_tt_cr_amt > 0
            AND (
                    (prev_1_monthly_tt_cr > 0 AND mo_tt_cr_amt >= 1.5 * prev_1_monthly_tt_cr)
                 OR (prev_2_monthly_tt_cr > 0 AND mo_tt_cr_amt >= 1.5 * prev_2_monthly_tt_cr)
                 OR (prev_3_monthly_tt_cr > 0 AND mo_tt_cr_amt >= 1.5 * prev_3_monthly_tt_cr)
                 )
            THEN 1
            ELSE 0
        END AS frgn_tt_cr_spike_fl,

        -- CASE
            -- WHEN mo_tt_cr_amt >= 1.5 * prev_1_monthly_tt_cr
              -- OR mo_tt_cr_amt >= 1.5 * prev_2_monthly_tt_cr
              -- OR mo_tt_cr_amt >= 1.5 * prev_3_monthly_tt_cr
            -- THEN 1
            -- ELSE 0
        -- END AS frgn_tt_cr_spike_fl,

        lvl1.mo_tt_dr_amt,
        lvl1.frgn_tt_dr_kywd_list,

        -- CASE
            -- WHEN mo_tt_dr_amt >= 1.5 * prev_1_monthly_tt_dr
              -- OR mo_tt_dr_amt >= 1.5 * prev_2_monthly_tt_dr
              -- OR mo_tt_dr_amt >= 1.5 * prev_3_monthly_tt_dr
            -- THEN 1
            -- ELSE 0
        -- END AS frgn_tt_dr_spike_fl,

        --DISCREPANCY EDIT
        CASE
            WHEN mo_tt_dr_amt > 0
            AND (
                    (prev_1_monthly_tt_dr > 0 AND mo_tt_dr_amt >= 1.5 * prev_1_monthly_tt_dr)
                 OR (prev_2_monthly_tt_dr > 0 AND mo_tt_dr_amt >= 1.5 * prev_2_monthly_tt_dr)
                 OR (prev_3_monthly_tt_dr > 0 AND mo_tt_dr_amt >= 1.5 * prev_3_monthly_tt_dr)
                 )
            THEN 1
            ELSE 0
        END AS frgn_tt_dr_spike_fl,

        lvl1.high_days_small_dep_cnt,
        lvl1.days_small_dep_thrsh_excdd_list,
        lvl1.monthly_dep_10k_ind,

        LAG(lvl1.monthly_dep_10k_ind) OVER (
            PARTITION BY acct_num
            ORDER BY rview_mo
        ) AS prev_monthly_dep_10k_ind, --move to outer layer, additional column needed for BR19, but no need expose to select

        lvl1.ewlt_cr_amt,
        lvl1.ewlt_cr_cnt,
        lvl1.abnml_ewlt_inflw_fl,
        lvl1.ewlt_dr_amt,
        lvl1.ewlt_dr_cnt,
        lvl1.abnml_ewlt_outflw_fl,
        --lvl1.is_drmt_acct,
        lvl1.tot_mo_active_cr_cnt,
        lvl1.tot_mo_active_dr_cnt,
        lvl1.tot_mo_salr_cr_cnt,
        lvl1.tot_mo_rcur_dr_cnt,
        lvl1.mo_allowed_cr_ind,
        lvl1.mo_allowed_dr_ind,
        lvl1.chq_cr_amt,
        lvl1.chq_cr_cnt,
        lvl1.chq_dr_amt,
        lvl1.chq_dr_cnt,
        --lvl1.credit_limit,
        --lvl1.acct_age_days,
        lvl1.max_acct_mo_dr_amt,
        lvl1.max_acct_mo_cr_amt,
        lvl1.mo_dr_non_bank_amt,
        lvl1.mo_cr_non_bank_amt,
        lvl1.sens_gmbl_man_ind,
        --lvl1.is_sensitive_gambling_manual_cnt,
        lvl1.sens_mony_lend_ind,
        --lvl1.is_sensitive_money_lending_cnt,
        lvl1.sens_tf_ind,
        --lvl1.is_sensitive_tf_cnt,
        lvl1.casa_acct_ind
        --lvl1.is_fd_acct
    FROM
    (
        SELECT
            mth.cal_dt,
            mth.gcif,
            mth.ucif,
            mth.wrkf_id,
            mth.cust_id,
            mth.rview_prd,
            mth.mo_sal,
            mth.anl_sal,
            mth.acct_id,
            mth.acct_num,
            base.prod_hldng_type,
            mth.rview_mo,
            mth.stdnt_ind,
            mth.housemaker_ind,
            mth.unemployed_ind,
            mth.stdnt_ovr_26_age_ind,
            mth.busn_occp_ind,
            mth.whitelst_salr_ind,    
            mth.mo_sal_blw_20k_ind,
            mth.chief_exec_ind,
            mth.prft_mrgn,
            mth.incm_recency_ind,
            base.bank_init_key_ind,
            base.bank_init_man_ind,
            base.jnt_acct_ind,
            base.tot_mo_cr_amt,
            base.tot_mo_dr_amt,
            base.tot_amt,
            --base.tran_type,
            base.tot_mo_cr_cnt,
            base.tot_mo_dr_cnt,
            base.tot_txn_cnt,
            base.mo_clean_cr_amt,
            base.mo_non_statutory_cr_amt,

            --DISCREPANCY EDIT
            CASE
                WHEN COUNT(mth.rview_mo) OVER (
                        PARTITION BY mth.acct_num
                        ORDER BY mth.rview_mo
                        ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
                     ) > 0
                THEN
                    SUM(COALESCE(mo_non_statutory_cr_amt,0)) OVER (
                        PARTITION BY mth.acct_num
                        ORDER BY mth.rview_mo
                        ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
                    )
                    /
                    COUNT(mth.rview_mo) OVER (
                        PARTITION BY mth.acct_num
                        ORDER BY mth.rview_mo
                        ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
                    )
            END AS avg_non_statutory_cr_prev_3mo,

            -- SUM(mo_non_statutory_cr_amt) OVER (
                -- PARTITION BY mth.acct_num
                -- ORDER BY mth.rview_mo
                -- ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING
            -- ) / 3 AS avg_non_statutory_cr_prev_3mo,

            base.clean_mo_dep_cnt,

            CASE
                WHEN coalesce(lmt.cr_lmt_utilised_globl_amt, 0) > 0
                    AND lmt.cr_lmt_utilised_globl_amt = bal.bal_outst_globl_amt
                THEN -bal.bal_outst_globl_amt
                ELSE bal.bal_outst_globl_amt
            END AS adj_me_bal,

            LAG(mth.rview_mo) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_mo, --additional column needed for BR6, but no need expose to select

            base.cash_rltd_wdrw_amt,
            base.max_cash_dr_txn_amt,
            base.cash_dr_txn_cnt,
            base.cash_dr_txn_tot_amt,
            base.max_cash_cr_txn_amt,
            base.cash_cr_txn_cnt,
            base.cash_cr_txn_tot_amt,
            base.cash_dep_per_day_gt_30000_fl,
            base.rec_cntpty_amt,
            base.unrec_cntpty_cr_amt,

            CASE
                WHEN base.tot_mo_cr_amt > 0
                THEN base.unrec_cntpty_cr_amt / base.tot_mo_cr_amt
                ELSE NULL
            END AS unrec_ratio,

            base.cash_dep_in_rng_amt,
            base.cash_dep_in_rng_cnt,

            CASE
                WHEN base.cash_dep_in_rng_cnt > 2
                THEN 1
                ELSE 0
            END AS cash_dep_in_rng_fl,

            base.immdt_wdrw_amt,
            base.immdt_wdrw_amt_list,
            base.immdt_wdrw_cnt,

            CASE
                WHEN base.immdt_wdrw_cnt > 3
                THEN 1
                ELSE 0
            END AS immdt_wdrw_fl,

            SUM(base.tot_mo_cr_amt) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
                ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
            ) AS prev_cr_amt_sum, --additional column needed for BR14, but no need expose to select

            COUNT(*) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
                ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
            ) AS prev_mo_cnt, --additional column needed for BR14, but no need expose to select

            base.mo_tt_cr_amt,
            base.frgn_tt_cr_kywd_list,

            LAG(base.mo_tt_cr_amt, 1) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_1_monthly_tt_cr, --additional column needed for BR15, but no need expose to select

            LAG(base.mo_tt_cr_amt, 2) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_2_monthly_tt_cr, --additional column needed for BR15, but no need expose to select

            LAG(base.mo_tt_cr_amt, 3) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_3_monthly_tt_cr, --additional column needed for BR15, but no need expose to select

            base.mo_tt_dr_amt,
            base.frgn_tt_dr_kywd_list,

            LAG(base.mo_tt_dr_amt, 1) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_1_monthly_tt_dr, --additional column needed for BR16, but no need expose to select

            LAG(base.mo_tt_dr_amt, 2) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_2_monthly_tt_dr, --additional column needed for BR16, but no need expose to select

            LAG(base.mo_tt_dr_amt, 3) OVER (
                PARTITION BY mth.acct_num
                ORDER BY mth.rview_mo
            ) AS prev_3_monthly_tt_dr, --additional column needed for BR16, but no need expose to select

            base.high_days_small_dep_cnt,
            base.days_small_dep_thrsh_excdd_list,

            CASE
                WHEN tot_mo_cr_amt > 10000
                THEN 1
                ELSE 0
            END AS monthly_dep_10k_ind, --additional column needed for BR19, but no need expose to select

            ewlt_cr_amt,
            ewlt_cr_cnt,

            CASE
                WHEN ewlt_cr_amt > 5000
                OR ewlt_cr_cnt > 30
                THEN 1
                ELSE 0
            END AS abnml_ewlt_inflw_fl,

            ewlt_dr_amt,
            ewlt_dr_cnt,

            CASE
                WHEN ewlt_dr_amt > 5000
                OR ewlt_dr_cnt > 30
                THEN 1
                ELSE 0
            END AS abnml_ewlt_outflw_fl,

            --base.is_drmt_acct,
            base.tot_mo_active_cr_cnt,
            base.tot_mo_active_dr_cnt,
            base.tot_mo_salr_cr_cnt,
            base.tot_mo_rcur_dr_cnt,
            base.mo_allowed_cr_ind,
            base.mo_allowed_dr_ind,
            base.chq_cr_amt,
            base.chq_cr_cnt,
            base.chq_dr_amt,
            base.chq_dr_cnt,
            --base.credit_limit,
            --base.acct_age_days,
            base.max_acct_mo_dr_amt,
            base.max_acct_mo_cr_amt,
            base.mo_dr_non_bank_amt,
            base.mo_cr_non_bank_amt,
            base.sens_gmbl_man_ind,
            --base.is_sensitive_gambling_manual_cnt,
            base.sens_mony_lend_ind,
            --base.is_sensitive_money_lending_cnt,
            --base.is_sensitive_tf_cnt,
            base.sens_tf_ind,
            base.casa_acct_ind
           -- base.is_fd_acct SHOULD NOT BE HERE
        FROM (
            SELECT * 
            FROM getObjectName("L","acct_rev_ref","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            WHERE acct_num IS NOT NULL
            AND acct_type = 'DEPOSIT ACCOUNT' --filter maybe can change to product_holding_type = 'CASA'
			AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) mth

        LEFT JOIN
        (
            SELECT
                txn.cal_dt,
                txn.gcif,
                txn.ucif,
                txn.wrkf_id,
                txn.cust_id,
                txn.rview_prd,
                txn.acct_id,
                txn.acct_num,
                acc.prod_hldng_type,
                txn.rview_mo,
                MAX(txn.mo_sal) AS mo_sal,
                MAX(txn.anl_sal) AS anl_sal,
                MAX(txn.stdnt_ind) AS stdnt_ind,
                MAX(txn.housemaker_ind) AS housemaker_ind,
                MAX(txn.unemployed_ind) AS unemployed_ind,
                MAX(txn.stdnt_ovr_26_age_ind) AS stdnt_ovr_26_age_ind,
                MAX(txn.busn_occp_ind) AS busn_occp_ind,
                MAX(txn.whitelst_salr_ind) AS whitelst_salr_ind,    
                MAX(txn.mo_sal_blw_20k_ind) AS mo_sal_blw_20k_ind,
                MAX(txn.chief_exec_ind) AS chief_exec_ind,
                MAX(txn.prft_mrgn) AS prft_mrgn,
                MAX(txn.incm_recency_ind) AS incm_recency_ind,
                MAX(txn.bank_init_key_ind) AS bank_init_key_ind,
                --MAX(txn.bank_init_man_ind) AS bank_init_man_ind,
                --DISCREPANCY EDIT
                MIN(txn.bank_init_man_ind) AS bank_init_man_ind, --kelly testing, if not work pls revert back to the above one
               MAX(acc.jnt_acct_ind) AS jnt_acct_ind,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS tot_mo_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS tot_mo_dr_amt,

                SUM(txn.amt) AS tot_amt,

                --tran_type, --logic is account_type? kiv

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_dr_cnt,

                COUNT(*) AS tot_txn_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C' 
                        AND txn.statutory_pay_desc_ind = 0
                        AND txn.amanah_saham_ind = 0
                        AND txn.qr_cash_ind = 0    
                        AND txn.cashback_ind = 0
                        AND txn.preauth_ind = 0
                        AND txn.txn_expt_ind = 0
                        THEN txn.amt
                        ELSE 0 
                    END
                ) AS mo_clean_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.statutory_pay_desc_ind = 0
                        AND txn.amanah_saham_ind = 0
                        THEN txn.amt
                        ELSE 0
                    END
                )AS mo_non_statutory_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cashback_ind = 0
                        AND txn.preauth_ind = 0
                        AND txn.qr_cash_ind = 0
                        AND txn.prft_ind = 0
                        AND txn.int_ind = 0
                        AND txn.dvd_ind = 0
                        AND txn.amanah_saham_ind = 0
                        AND txn.bank_init_man_ind = 0
                        THEN 1
                        ELSE 0
                    END
                )AS clean_mo_dep_cnt,

                SUM(
                    CASE
                        WHEN txn.bank_init_key_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS bank_initiated_key_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_rltd_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_rltd_wdrw_amt,

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_wdrw_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS max_cash_dr_txn_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_wdrw_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS cash_dr_txn_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.cash_wdrw_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_dr_txn_tot_amt,

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS max_cash_cr_txn_amt, --change logic in mapping

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS cash_cr_txn_cnt, --change logic in mapping

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_cr_txn_tot_amt, --change logic in mapping

                MAX(txn_mtrc.cash_dep_per_day_gt_30000_ind) AS cash_dep_per_day_gt_30000_fl,

                SUM(
                    CASE
                        WHEN txn.statutory_pay_cntpty_ind = 1
                        OR txn.emplr_mtch_ind = 1
                        OR txn.preauth_ind = 1
                        OR txn.qr_cash_ind = 1
                        OR txn.rntal_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                )AS rec_cntpty_amt, --not use, kiv

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.statutory_pay_cntpty_ind = 0
                        AND txn.emplr_mtch_ind = 0
                        AND txn.preauth_ind = 0
                        AND txn.qr_cash_ind = 0
                        AND txn.rntal_ind = 0
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS unrec_cntpty_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_in_rng_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS cash_dep_in_rng_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.cash_dep_in_rng_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS cash_dep_in_rng_cnt, 

                SUM(
                    CASE
                        WHEN txn.immdt_wdrw_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                ) AS immdt_wdrw_amt,

                CONCAT_WS(
                    ', RM',
                    COLLECT_LIST(
                        CASE
                            WHEN txn.immdt_wdrw_ind = 1
                            THEN CAST(CAST(ROUND(txn.amt, 2) AS DECIMAL(18,2))AS STRING)
                        END
                    )
                ) AS immdt_wdrw_amt_list,

                SUM(
                    CASE
                        WHEN txn.immdt_wdrw_ind = 1
                        THEN 1
                        ELSE 0
                    END
                ) AS immdt_wdrw_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.frgn_txn_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS mo_tt_cr_amt,

                CONCAT_WS(
                    ',',
                    COLLECT_SET(
                        CASE
                            WHEN txn.dr_cr_ind = 'C'
                                 AND txn.frgn_txn_ind = 1
                            THEN txn.frgn_kywd
                        END
                    )
                ) AS frgn_tt_cr_kywd_list,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.frgn_txn_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS mo_tt_dr_amt,

                CONCAT_WS(
                    ',',
                    COLLECT_SET(
                        CASE
                            WHEN txn.dr_cr_ind = 'D'
                                 AND txn.frgn_txn_ind = 1
                            THEN txn.frgn_kywd
                        END
                    )
                ) AS frgn_tt_dr_kywd_list,

                -- SUM(
                    -- CASE
                        -- WHEN txn_mtrc.day_gt_10_dep_ind = 1
                        -- THEN 1
                        -- ELSE 0
                    -- END
                -- ) AS high_days_small_dep_cnt,

                --DISCREPANCY EDIT
                COUNT(
                    DISTINCT CASE
                        WHEN txn_mtrc.day_gt_10_dep_ind = 1
                        THEN txn_mtrc.txn_dt
                    END
                ) AS high_days_small_dep_cnt,

                CONCAT_WS(
                    ',',
                    COLLECT_SET(
                        CASE
                            WHEN txn_mtrc.day_gt_10_dep_ind = 1
                            THEN CAST(txn_mtrc.txn_dt AS STRING)
                        END
                    )
                ) AS days_small_dep_thrsh_excdd_list,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.ewlt_amt_txn_ind = 1 
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS ewlt_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.ewlt_cnt_txn_ind = 1
                    THEN 1
                    ELSE 0
                    END
                ) AS ewlt_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.ewlt_amt_txn_ind = 1
                    THEN txn.amt
                    ELSE 0
                    END
                ) AS ewlt_dr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.ewlt_cnt_txn_ind = 1
                    THEN 1
                    ELSE 0
                    END
                ) AS ewlt_dr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                         AND txn.bank_init_key_ind = 0
                         --AND txn.bank_init_man_ind = 0  -- idk if using this or not
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_active_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                         AND txn.bank_init_key_ind = 0
                         --AND txn.bank_init_man_ind = 0  -- idk if using this or not
                        THEN 1
                        ELSE 0
                    END
                ) AS tot_mo_active_dr_cnt,

                --MIN(
                    --CASE
                        --WHEN txn.bank_init_man_ind = 1
                          --OR txn.bank_init_key_ind = 1
                        --THEN 1
                        --ELSE 0
                    --END
                --) AS is_drmt_acct, --if acct consists of only bank initiated activities (changed from acct_bank_initiated_only_ind)

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                            AND txn.sal_whitelst_ind = 1 
                        THEN 1
                        ELSE 0
                    END
                )AS tot_mo_salr_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                            AND txn.util_dr_ind = 1 
                        THEN 1
                        ELSE 0
                    END
                )AS tot_mo_rcur_dr_cnt,

                --SUM(
                    --CASE
                        --WHEN txn.prty_clas = 'RELATED_PARTY'
                        --THEN 1
                        --ELSE 0
                    --END
                --)AS rltd_prty_txn_cnt,  -- need or not?

                --SUM(
                    --CASE
                        --WHEN txn.prty_clas = 'EXTERNAL_PARTY'
                        --THEN 1
                        --ELSE 0
                    --END
                --)AS extr_prty_txn_cnt,

                MIN(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN txn.allowed_cr_ind
                    END
                ) AS mo_allowed_cr_ind,

                MIN(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN txn.allowed_dr_ind
                    END
                ) AS mo_allowed_dr_ind,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.chq_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS chq_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.chq_ind = 1
                        THEN 1
                        ELSE 0
                    END
                )AS chq_cr_cnt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.chq_ind = 1
                        THEN txn.amt
                        ELSE 0
                    END
                )AS chq_dr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.chq_ind = 1
                        THEN 1
                        ELSE 0
                    END
                )AS chq_dr_cnt,

                --MAX(lmt.cr_lmt_utilised_globl_amt) AS credit_limit, --require max as the lmt would be the same for each transaction row
                --dly_bal.bal_outst_amt AS curr_bal, --not having dly_acct_bal anymore tho?

                --account_age_days,
                --DATEDIFF(acct.aa_aprvd_dt, acct.acct_opnd_dt) AS account_age_days, --kiv

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        THEN txn.amt
                        ELSE NULL
                    END
                ) AS max_acct_mo_dr_amt,

                MAX(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        THEN txn.amt
                        ELSE NULL
                    END
                ) AS max_acct_mo_cr_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'D'
                        AND txn.bank_init_key_ind = 0
                        THEN txn.amt
                        ELSE 0
                    END
                )AS mo_dr_non_bank_amt,

                SUM(
                    CASE
                        WHEN txn.dr_cr_ind = 'C'
                        AND txn.bank_init_key_ind = 0
                        THEN txn.amt
                        ELSE 0
                    END
                )AS mo_cr_non_bank_amt,

                MAX(txn.sens_gmbl_man_ind) AS sens_gmbl_man_ind,
                --SUM(COALESCE(txn.is_sensitive_gambling_manual_ind, 0)) AS is_sensitive_gambling_manual_cnt,

                MAX(txn.sens_mony_lend_ind) AS sens_mony_lend_ind,
                --SUM(COALESCE(txn.is_sensitive_money_lending_ind, 0)) AS is_sensitive_money_lending_cnt,

                MAX(txn.sens_tf_ind) AS sens_tf_ind,
                --SUM(COALESCE(txn.is_sensitive_tf_ind, 0)) AS is_sensitive_tf_cnt,

                CASE
                    WHEN SUBSTR(txn.acct_num, 1, 1) IN ('0', '1', '5')
                         AND LENGTH(TRIM(txn.acct_num)) = 12
                    THEN 1
                    ELSE 0
                END AS casa_acct_ind

               -- CASE 
                 --   WHEN SUBSTR(txn.acct_num,1,1)='2'
                 --   THEN 1 
                  --  ELSE 0 
             --   END AS is_fd_acct
            FROM (
                SELECT *
                FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            )txn

            LEFT JOIN(
				SELECT
					`acct_num`,
					`jnt_acct_ind`,
					`prod_hldng_type`
				FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
				WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) acc
            on txn.acct_num = acc.acct_num


            LEFT JOIN (
                SELECT
                    txn_dt,
                    acct_num,
                    cash_dep_per_day_gt_30000_ind,
                    day_gt_10_dep_ind,
                    year,
                    month,
                    day
                FROM getObjectName("L","dly_acct_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) txn_mtrc
            ON txn.acct_num = txn_mtrc.acct_num
            AND txn.txn_dt = txn_mtrc.txn_dt
            AND txn.year = txn_mtrc.year
            AND txn.month = txn_mtrc.month
            AND txn.day = txn_mtrc.day

            GROUP BY
                txn.cal_dt,
                txn.gcif,
                txn.ucif,
                txn.wrkf_id,
                txn.cust_id,
                txn.rview_prd,
                txn.acct_id,
                txn.acct_num,
				acc.prod_hldng_type,
                txn.rview_mo
        ) base
        ON mth.acct_num = base.acct_num
        AND mth.rview_mo = base.rview_mo

        LEFT JOIN (
            SELECT
                acct_id,
                me_dt,
                bal_outst_globl_amt,
                year,
                month,
                day
            FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE 
			(
				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
					AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
					AND (
						month
							> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
							AND day
								>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
						)
					)

					AND (
						month
							< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
							AND day
								<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
						)
					)
				)

				OR

				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
						< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
					AND (
						(
							year
								= '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND (
								month
									> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
									AND day
										>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
								)
							)
						)

						OR

						(
							year
								> '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND year
								< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
						)

						OR

						(
							year
								= '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
							AND (
								month
									< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
									AND day
										<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
								)
							)
						)
					)
				)
			)
        ) bal
        ON mth.acct_id = bal.acct_id
        AND mth.txn_yr = bal.year
        AND mth.txn_mo = bal.month --joining on month partition as need outstanding balance for each month

        LEFT JOIN (
            SELECT
                acct_id,
                cal_dt,
                cr_lmt_utilised_globl_amt,
                year,
                month,
                day
            FROM getObjectName("L","cdd_mo_acct_lmt","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE
			(
				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}' = '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
					AND year = '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
					AND (
						month
							> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
							AND day
								>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
						)
					)

					AND (
						month
							< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
						OR (
							month
								= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
							AND day
								<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
						)
					)
				)

				OR

				(
					'{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
						< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'

					AND (
						(
							year
								= '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND (
								month
									> '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_START_DT_MM_STD}'
									AND day
										>= '{FCC_DM.VAR_TRAN_START_DT_DD_STD}'
								)
							)
						)

						OR

						(
							year
								> '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}'
							AND year
								< '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
						)

						OR

						(
							year
								= '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
							AND (
								month
									< '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
								OR (
									month
										= '{FCC_DM.VAR_TRAN_END_DT_MM_STD}'
									AND day
										<= '{FCC_DM.VAR_TRAN_END_DT_DD_STD}'
								)
							)
						)
					)
				)
			)
        ) lmt
        ON mth.acct_id = lmt.acct_id
        AND mth.txn_yr = lmt.year
        AND mth.txn_mo = lmt.month --joining on month partition as need outstanding balance for each month
    ) lvl1
) lvl2;
```

## PKG_MO_REV_CNTPTY_TXN_SUM

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM`

### PKG_MO_REV_CNTPTY_TXN_SUM.json

- **File name:** `PKG_MO_REV_CNTPTY_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark/PKG_MO_REV_CNTPTY_TXN_SUM.json`
- **File type:** `JSON`
- **Size:** `183` bytes

```json
{
    "Begin_Mapping_Command": "PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql",
    "Load_MO_REV_CNTPTY_TXN_SUM": "PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql"
}
```

### PKG_MO_REV_CNTPTY_TXN_SUM.py

- **File name:** `PKG_MO_REV_CNTPTY_TXN_SUM.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/pyspark/PKG_MO_REV_CNTPTY_TXN_SUM.py`
- **File type:** `PY`
- **Size:** `3291` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_MO_REV_CNTPTY_TXN_SUM' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql

- **File name:** `PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query/PKG_MO_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `233` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`MO_REV_CNTPTY_TXN_SUM` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql

- **File name:** `PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_REV_CNTPTY_TXN_SUM/query/PKG_MO_REV_CNTPTY_TXN_SUM_Load_MO_REV_CNTPTY_TXN_SUM.sql`
- **File type:** `SQL`
- **Size:** `5188` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(txn.gcif AS STRING) gcif,
    CAST(ca.ucif AS BIGINT) ucif,
    CAST(ca.wrkf_id AS STRING) wrkf_id,
    CAST(ca.cust_id AS STRING) cust_id,
    CAST(ca.rview_prd AS STRING) rview_prd,
    CAST(txn.acct_num AS STRING) acct_num,
    CAST(txn.rview_mo AS STRING) rview_mo,
    CAST(txn.cntpty AS STRING) cntpty,
    CAST(txn.fx_incm_cat AS STRING) fx_incm_cat,
    CAST(txn.txn_cnt AS BIGINT) txn_cnt,
    CAST(txn.cntpty_dr_amt AS DECIMAL(18,6)) cntpty_dr_amt,
    CAST(txn.cntpty_dr_cnt AS BIGINT) cntpty_dr_cnt,
    CAST(txn.cntpty_cr_amt AS DECIMAL(18,6)) cntpty_cr_amt,
    CAST(txn.cntpty_cr_cnt AS BIGINT) cntpty_cr_cnt,
    CAST(txn.cntpty_incm_cr_amt AS DECIMAL(18,6)) cntpty_incm_cr_amt,
    CAST(txn.cntpty_incm_cr_cnt AS BIGINT) cntpty_incm_cr_cnt,
    CAST(txn.cntpty_rcur_cr_amt AS DECIMAL(18,6)) cntpty_rcur_cr_amt,
    CAST(txn.cntpty_rcur_cr_cnt AS BIGINT) cntpty_rcur_cr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_REV_CNTPTY_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE	
FROM (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num
    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) ca

INNER JOIN (
    SELECT
        gcif,
        acct_num,
        rview_mo,
        cntpty,
        fx_incm_cat,

        COUNT(*) AS txn_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_dr_amt,

        COUNT(
            CASE
                WHEN dr_cr_ind = 'D'
                THEN 1
            END
        ) AS cntpty_dr_cnt,

        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_cr_amt,

        COUNT(
            CASE
                WHEN dr_cr_ind = 'C'
                THEN 1
            END
        ) AS cntpty_cr_cnt,

        -- SUM(
            -- CASE
                -- WHEN dr_cr_ind = 'C'
                 -- AND incm_rltd_ind = 1
                -- THEN COALESCE(amt, 0)
                -- ELSE 0
            -- END
        -- ) AS cntpty_incm_cr_amt,

        -- COUNT(
            -- CASE
                -- WHEN dr_cr_ind = 'C'
                 -- AND incm_rltd_ind = 1
                -- THEN 1
            -- END
        -- ) AS cntpty_incm_cr_cnt

        --DISCREPANCY EDIT
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_desc_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_incm_cr_amt,

        --DISCREPANCY EDIT
        COUNT(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_desc_ind = 0
                 AND qr_cash_ind = 0
                 AND amanah_saham_ind = 0
                THEN 1
            END
        ) AS cntpty_incm_cr_cnt,

        --DISCREPANCY EDIT
        SUM(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_cntpty_ind = 0
                THEN COALESCE(amt, 0)
                ELSE 0
            END
        ) AS cntpty_rcur_cr_amt,

        --DISCREPANCY EDIT
        COUNT(
            CASE
                WHEN dr_cr_ind = 'C'
                 AND incm_rltd_ind = 1
                 AND statutory_pay_cntpty_ind = 0
                THEN 1
            END
        ) AS cntpty_rcur_cr_cnt

	FROM getObjectName("L","dv_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'

    GROUP BY
        gcif,
        acct_num ,
        rview_mo,
        cntpty,
        fx_incm_cat
) txn
    ON ca.acct_num = txn.acct_num;
```

## PKG_MO_SUSPC_CC_ASES

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES`

### PKG_MO_SUSPC_CC_ASES.json

- **File name:** `PKG_MO_SUSPC_CC_ASES.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark/PKG_MO_SUSPC_CC_ASES.json`
- **File type:** `JSON`
- **Size:** `163` bytes

```json
{
    "Begin_Mapping_Command": "PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql",
    "Load_MO_SUSPC_CC_ASES": "PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql"
}
```

### PKG_MO_SUSPC_CC_ASES.py

- **File name:** `PKG_MO_SUSPC_CC_ASES.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/pyspark/PKG_MO_SUSPC_CC_ASES.py`
- **File type:** `PY`
- **Size:** `3286` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_MO_SUSPC_CC_ASES' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql

- **File name:** `PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query/PKG_MO_SUSPC_CC_ASES_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `228` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`MO_SUSPC_CC_ASES` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql

- **File name:** `PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_CC_ASES/query/PKG_MO_SUSPC_CC_ASES_Load_MO_SUSPC_CC_ASES.sql`
- **File type:** `SQL`
- **Size:** `6607` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT DISTINCT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(acct.gcif AS STRING) gcif,
    CAST(acct.acct_num AS STRING) acct_num,
    CAST(acct.acct_sub_type AS STRING) acct_sub_type,
    CAST(
		CASE
			WHEN sus.I_GCIF IS NOT NULL THEN 1
			ELSE 0
		END AS TINYINT
	) fl_oos_suspc_cc,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_SUSPC_CC_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT DISTINCT
        cal_dt,
        gcif,
        acct_num,
        acct_sub_type
    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE acct_num IS NOT NULL
      AND acct_sub_type = 'CREDIT CARD'
	  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) acct

LEFT JOIN
(
    SELECT
        overlimit_mth.I_GCIF,
        COUNT(DISTINCT overlimit_mth.MTH_ID) AS OVERLIMIT_COUNT,
        1 AS flag_oos_sus_cc
    FROM
    (
        SELECT
            monthly_trn.I_GCIF,
            monthly_trn.MTH_ID
        FROM
        (
            SELECT
                dedup_trn.I_GCIF,
                dedup_trn.MTH_ID,
                SUM(dedup_trn.TXN_AMT) AS AMT,
                MIN(
                    CASE
                        WHEN dedup_trn.I_CRLIMIT >= 50000
                        THEN dedup_trn.I_CRLIMIT
                    END
                ) AS ELIGIBLE_CRLIMIT
            FROM
            (
                SELECT
                    joined_trn.I_GCIF,
                    joined_trn.MTH_ID,
                    joined_trn.TXN_AMT,
                    joined_trn.I_CRLIMIT,
                    ROW_NUMBER() OVER
                    (
                        PARTITION BY
                            joined_trn.I_GCIF,
                            joined_trn.COL_TRAN_JDATE,
                            joined_trn.COL_TRN_AMOUNT,
                            joined_trn.I_CARDHOLDER
                        ORDER BY joined_trn.COL_CARDNO
                    ) AS RN
                FROM
                (
                    SELECT
                        card.I_GCIF,
                        card.I_CARDHOLDER,
                        card.I_CRLIMIT,
                        trnx.COL_CARDNO,
                        trnx.COL_TRAN_JDATE,
                        trnx.COL_TRN_AMOUNT,
                        CAST(trnx.COL_TRN_AMOUNT AS DOUBLE) / 100 AS TXN_AMT,
                        DATE_FORMAT(trnx.COL_TRAN_JDATE, 'yyyyMM') AS MTH_ID
                    FROM
                    (
                        SELECT
                            latest_card.I_GCIF,
                            latest_card.I_CARDHOLDER,
                            latest_card.I_CRLIMIT
                        FROM
                        (
                            SELECT
                                I_GCIF,
                                I_CARDHOLDER,
                                CAST(I_CRLIMIT AS DOUBLE) AS I_CRLIMIT,
                                ROW_NUMBER() OVER
                                (
                                    PARTITION BY I_GCIF, I_CARDHOLDER
                                    ORDER BY
                                        CAST(`year` AS INT) DESC,
                                        CAST(`month` AS INT) DESC
                                ) AS RN
                            FROM getObjectName("L","si640006_d_cpdcrd","BDC_Hive.my_eprd_tb_si","D","HIVE")
                            WHERE I_GCIF IS NOT NULL
                              AND I_GCIF > 0
                              AND I_CARDHOLDER IS NOT NULL
                        ) latest_card
                        WHERE latest_card.RN = 1
                    ) card

                    INNER JOIN getObjectName("L","si640012_d_cpdstmt","BDC_Hive.my_eprd_tb_si","D","HIVE") trnx
                        ON CAST(card.I_CARDHOLDER AS BIGINT) = trnx.COL_CARDNO

                    WHERE trnx.COL_TRN_CODE IN
                          ('11', '17', '19', '20', '21', '31', '41', '43')

                      -- AND trnx.COL_TRAN_JDATE >=
                          -- ADD_MONTHS(TRUNC(CURRENT_DATE, 'MM'), -12)

                      -- AND trnx.COL_TRAN_JDATE <
                          -- TRUNC(CURRENT_DATE, 'MM')
						  
						 AND trnx.COL_TRAN_JDATE >=
							ADD_MONTHS(
								TRUNC(CAST('{REDW_3B.VAR_HDFS_Business_Date_STD}' AS DATE), 'MM'),
								-12
								)
						 AND trnx.COL_TRAN_JDATE <
							TRUNC(CAST('{REDW_3B.VAR_HDFS_Business_Date_STD}' AS DATE), 'MM')

                      AND COALESCE(trnx.COL_DESC, '') NOT RLIKE
                          'CASH REBATE|REVERSAL|RESTRUCTURE|WAIVER|CONVERSION|REV OF LC|REV OF FC|AKPK|CASHBACK|CASH BACK'
                ) joined_trn
            ) dedup_trn

            WHERE dedup_trn.RN = 1

            GROUP BY
                dedup_trn.I_GCIF,
                dedup_trn.MTH_ID
        ) monthly_trn

        LEFT SEMI JOIN
        (
            SELECT DISTINCT
                gcif
            FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) cust
            ON CAST(monthly_trn.I_GCIF AS BIGINT) = cust.gcif

        WHERE monthly_trn.AMT >= 50000
          AND monthly_trn.ELIGIBLE_CRLIMIT IS NOT NULL
          AND monthly_trn.AMT > monthly_trn.ELIGIBLE_CRLIMIT
    ) overlimit_mth

    GROUP BY
        overlimit_mth.I_GCIF

    HAVING COUNT(DISTINCT overlimit_mth.MTH_ID) >= 4

) sus
    ON CAST(acct.gcif AS BIGINT) = CAST(sus.I_GCIF AS BIGINT);
```

## PKG_MO_SUSPC_LN_HP_ASES

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES`

### PKG_MO_SUSPC_LN_HP_ASES.json

- **File name:** `PKG_MO_SUSPC_LN_HP_ASES.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark/PKG_MO_SUSPC_LN_HP_ASES.json`
- **File type:** `JSON`
- **Size:** `175` bytes

```json
{
    "Begin_Mapping_Command": "PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql",
    "Load_MO_SUSPC_LN_HP_ASES": "PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql"
}
```

### PKG_MO_SUSPC_LN_HP_ASES.py

- **File name:** `PKG_MO_SUSPC_LN_HP_ASES.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/pyspark/PKG_MO_SUSPC_LN_HP_ASES.py`
- **File type:** `PY`
- **Size:** `3289` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_MO_SUSPC_LN_HP_ASES' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql

- **File name:** `PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query/PKG_MO_SUSPC_LN_HP_ASES_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `231` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`MO_SUSPC_LN_HP_ASES` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql

- **File name:** `PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_MO_SUSPC_LN_HP_ASES/query/PKG_MO_SUSPC_LN_HP_ASES_Load_MO_SUSPC_LN_HP_ASES.sql`
- **File type:** `SQL`
- **Size:** `8716` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    CAST(acct_sub_type AS STRING) acct_sub_type,
    CAST(acct_age_days AS INT) acct_age_days,
    CAST(COALESCE(cr_lmt_amt, 0.00) AS DECIMAL(18,6)) cr_lmt_amt,
    CAST(COALESCE(curr_bal_amt, 0.00) AS DECIMAL(18,6)) curr_bal_amt,
    CAST((cr_lmt_amt - curr_bal_amt) AS DECIMAL(18,6)) var_amt,
	CAST(
		COALESCE(
			CASE
				WHEN cr_lmt_amt IS NOT NULL
				 AND cr_lmt_amt <> 0
				THEN (cr_lmt_amt - curr_bal_amt) / cr_lmt_amt
				ELSE NULL
			END,
			0.00
		) * 100 AS DECIMAL(18,6)
	) var_pct,
    CAST(ln_acct_ind AS TINYINT) ln_acct_ind,
    CAST(hp_acct_ind AS TINYINT) hp_acct_ind,
    CAST(
		CASE
			WHEN (
					ln_acct_ind = 1
					OR hp_acct_ind = 1
				 )
			 AND LENGTH(TRIM(acct_num)) = 12
			 AND acct_age_days <= 730
			 AND cr_lmt_amt IS NOT NULL
			 AND curr_bal_amt IS NOT NULL
			 AND curr_bal_amt < 0.5 * cr_lmt_amt
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_oos_suspc_ln_hp,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_SUSPC_LN_HP_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        ca.cal_dt,
        ca.gcif,
        ca.ucif,
        ca.wrkf_id,
        ca.cust_id,
        ca.rview_prd,
        ca.acct_num,
        ca.acct_sub_type,
        ca.acct_age_days,

        COALESCE(
            ma.CR_LMT_UTILISED_GLOBL_AMT,
            ila.original_advance,
            lns.original_advance
        ) AS cr_lmt_amt,

        COALESCE(
            ma.BAL_OUTST_GLOBL_AMT,
            ila.current_balance,
            lns.current_balance
        ) AS curr_bal_amt,

        CASE
            WHEN SUBSTR(TRIM(ca.acct_num), 1, 1) = '4'
            THEN 1
            ELSE 0
        END AS ln_acct_ind,

        CASE
            WHEN REGEXP_REPLACE(TRIM(ca.acct_num), '^0+', '') LIKE '7%'
             AND ca.acct_sub_type = 'HIRE PURCHASE'
            THEN 1
            ELSE 0
        END AS hp_acct_ind,

        CASE
            WHEN REGEXP_REPLACE(TRIM(ca.acct_num), '^0+', '') LIKE '7%'
             AND ca.acct_sub_type IN (
                'FOREIGN CURRENCY ACCOUNT - MASTER',
                'GOLD INVESTMENT ACCOUNT',
                'MAYBANK ISLAMIC GOLD ACCOUNT - I',
                'SILVER INVESTMENT ACCOUNT',
                'FOREIGN CURRENY LOAN - MASTER'
             )
            THEN 1
            ELSE 0
        END AS miga_acct_ind

    FROM
    (
        SELECT *
        FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE acct_num IS NOT NULL
          AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) ca

    LEFT JOIN
    (
        SELECT
            bal.ACCT_ID,
            bal.BAL_OUTST_GLOBL_AMT,
            lmt.CR_LMT_UTILISED_GLOBL_AMT

        FROM
        (
            SELECT *
            FROM
            (
                SELECT
                    ACCT_ID,
                    BAL_OUTST_GLOBL_AMT,

                    ROW_NUMBER() OVER (
                        PARTITION BY ACCT_ID
                        ORDER BY ME_DT DESC
                    ) AS rn

                FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            ) a
            WHERE rn = 1
        ) bal

        LEFT JOIN
        (
            SELECT *
            FROM
            (
                SELECT
                    ACCT_ID,
                    CR_LMT_UTILISED_GLOBL_AMT,

                    ROW_NUMBER() OVER (
                        PARTITION BY ACCT_ID
                        ORDER BY CAL_DT DESC
                    ) AS rn

                FROM getObjectName("L","cdd_mo_acct_lmt","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            ) b
            WHERE rn = 1
        ) lmt
            ON bal.ACCT_ID = lmt.ACCT_ID

    ) ma
        ON ca.acct_id = ma.acct_id

    LEFT JOIN
    (
        SELECT
            acct_num,
            original_advance,
            current_balance

        FROM
        (
            SELECT
                x.acct_num,
                ila.original_advance,
                ABS(ila.current_balance) AS current_balance,

                ROW_NUMBER() OVER (
                    PARTITION BY x.acct_num
                    ORDER BY CAST(
                        CONCAT(
                            ila.year,
                            '-',
                            LPAD(ila.month, 2, '0'),
                            '-',
                            LPAD(ila.day, 2, '0')
                        ) AS DATE
                    ) DESC
                ) AS rn

            FROM
            (
                SELECT
                    acct_num,
                    txn_end_dt
                FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE acct_num IS NOT NULL
                  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) x

            INNER JOIN getObjectName("L","si109010_loan_ilaext","BDC_Hive.my_eprd_tb_si","D","HIVE") ila
                ON x.acct_num = LPAD(ila.account_number, 12, '0')

            WHERE CAST(
                CONCAT(
                    ila.year,
                    '-',
                    LPAD(ila.month, 2, '0'),
                    '-',
                    LPAD(ila.day, 2, '0')
                ) AS DATE
            ) <= x.txn_end_dt
        ) ila_ranked

        WHERE rn = 1
    ) ila
        ON ca.acct_num = ila.acct_num

    LEFT JOIN
    (
        SELECT
            acct_num,
            original_advance,
            current_balance

        FROM
        (
            SELECT
                x.acct_num,
                lns.original_advance,
                ABS(lns.current_balance) AS current_balance,

                ROW_NUMBER() OVER (
                    PARTITION BY x.acct_num
                    ORDER BY CAST(
                        CONCAT(
                            lns.year,
                            '-',
                            LPAD(lns.month, 2, '0'),
                            '-',
                            LPAD(lns.day, 2, '0')
                        ) AS DATE
                    ) DESC
                ) AS rn

            FROM
            (
                SELECT
                    acct_num,
                    txn_end_dt
                FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE acct_num IS NOT NULL
                  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) x

            INNER JOIN getObjectName("L","si109012_loan_lnsext","BDC_Hive.my_eprd_tb_si","D","HIVE") lns
                ON x.acct_num = LPAD(lns.account_number, 12, '0')

            WHERE CAST(
                CONCAT(
                    lns.year,
                    '-',
                    LPAD(lns.month, 2, '0'),
                    '-',
                    LPAD(lns.day, 2, '0')
                ) AS DATE
            ) <= x.txn_end_dt
        ) lns_ranked

        WHERE rn = 1
    ) lns
        ON ca.acct_num = lns.acct_num

) base

WHERE
    LENGTH(TRIM(acct_num)) = 12
    AND (
        ln_acct_ind = 1
        OR hp_acct_ind = 1
        OR miga_acct_ind = 1
    );
```

## PKG_REMT_TXN_DTL

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL`

### PKG_REMT_TXN_DTL.json

- **File name:** `PKG_REMT_TXN_DTL.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark/PKG_REMT_TXN_DTL.json`
- **File type:** `JSON`
- **Size:** `147` bytes

```json
{
    "Begin_Mapping_Command": "PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql",
    "Load_REMT_TXN_DTL": "PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql"
}
```

### PKG_REMT_TXN_DTL.py

- **File name:** `PKG_REMT_TXN_DTL.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/pyspark/PKG_REMT_TXN_DTL.py`
- **File type:** `PY`
- **Size:** `3282` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_REMT_TXN_DTL' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql

- **File name:** `PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query/PKG_REMT_TXN_DTL_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `224` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`REMT_TXN_DTL` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql

- **File name:** `PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_REMT_TXN_DTL/query/PKG_REMT_TXN_DTL_Load_REMT_TXN_DTL.sql`
- **File type:** `SQL`
- **Size:** `7992` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    (TO_DATE(t.txn_dt)) txn_dt,
    CAST(ca.gcif AS STRING) gcif,
    CAST(ca.ucif AS BIGINT) ucif,
    CAST(ca.wrkf_id AS STRING) wrkf_id,
    CAST(ca.cust_id AS STRING) cust_id,
    CAST(ca.rview_prd AS STRING) rview_prd,
    CAST(ca.acct_num AS STRING) acct_num,
    CAST(t.hr_ctry AS STRING) hr_ctry,
    CAST(t.amt AS DECIMAL(18,6)) amt,
    CAST(t.dr_cr_ind AS STRING) dr_cr_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_REMT_TXN_DTL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        rview_prd,
        acct_num
    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) ca

INNER JOIN (
    SELECT
        filtered.beneacc AS hr_account_no,
        filtered.exec_date AS txn_dt,
        filtered.hr_ctry,
        filtered.amt,
        filtered.dr_cr_ind
    FROM (
        SELECT
            base.beneacc,
            base.exec_date,
            base.full_address,

            CASE
                WHEN full_address RLIKE '(?i)\\b(AFGHANISTAN|AFG)\\b' THEN 'AF'
                WHEN full_address RLIKE '(?i)\\b(ALBANIA|ALB)\\b' THEN 'AL'
                WHEN full_address RLIKE '(?i)\\b(ANTIGUA (&|AND) BARBUDA|ATG)\\b' THEN 'AG'
                WHEN full_address RLIKE '(?i)\\b(BARBADOS|BRB)\\b' THEN 'BB'
                WHEN full_address RLIKE '(?i)\\b(BOTSWANA|BWA)\\b' THEN 'BW'
                WHEN full_address RLIKE '(?i)\\b(BURKINA FASO|BFA)\\b' THEN 'BF'
                WHEN full_address RLIKE '(?i)\\b(CAMBODIA|KHM)\\b' THEN 'KH'
                WHEN full_address RLIKE '(?i)\\b(CHINA|CHN)\\b' THEN 'CN'
                WHEN full_address RLIKE '(?i)\\b(COLOMBIA|COL)\\b' THEN 'CO'
                WHEN full_address RLIKE '(?i)\\b(EGYPT|EGY)\\b' THEN 'EG'
                WHEN full_address RLIKE '(?i)\\b(ETHIOPIA|ETH)\\b' THEN 'ET'
                WHEN full_address RLIKE '(?i)\\b(HAITI|HTI)\\b' THEN 'HT'
                WHEN full_address RLIKE '(?i)\\b(INDONESIA|IDN)\\b' THEN 'ID'
                WHEN full_address RLIKE '(?i)\\b(IRAN|IRN)\\b' THEN 'IR'
                WHEN full_address RLIKE '(?i)\\b(IRAQ|IRQ)\\b' THEN 'IQ'
                WHEN full_address RLIKE '(?i)\\b(ISRAEL|ISR)\\b' THEN 'IL'
                WHEN full_address RLIKE '(?i)\\b(JORDAN|JOR)\\b' THEN 'JO'
                WHEN full_address RLIKE '(?i)\\b(LEBANON|LBN)\\b' THEN 'LB'
                WHEN full_address RLIKE '(?i)\\b(LIBYA|LIBYAN|LIBYAN ARAB JAMAHIRIYA|LBY)\\b' THEN 'LY'
                WHEN full_address RLIKE '(?i)\\b(MADAGASCAR|MDG)\\b' THEN 'MG'
                WHEN full_address RLIKE '(?i)\\b(MAURITANIA|MRT)\\b' THEN 'MR'
                WHEN full_address RLIKE '(?i)\\b(MAURITIUS|MUS)\\b' THEN 'MU'
                WHEN full_address RLIKE '(?i)\\b(MONGOLIA|MNG)\\b' THEN 'MN'
                WHEN full_address RLIKE '(?i)\\b(MOROCCO|MAR)\\b' THEN 'MA'
                WHEN full_address RLIKE '(?i)\\b(MYANMAR|MMR)\\b' THEN 'MM'
                WHEN full_address RLIKE '(?i)\\b(NICARAGUA|NIC)\\b' THEN 'NI'
                WHEN full_address RLIKE '(?i)\\b(NIGERIA|NGA)\\b' THEN 'NG'
                WHEN full_address RLIKE '(?i)\\b(NORTH KOREA|DPRK|THE DEMOCRATIC PEOPLE''S REPUBLIC OF KOREA|PRK)\\b' THEN 'KP'
                WHEN full_address RLIKE '(?i)\\b(PALAU|PLW)\\b' THEN 'PW'
                WHEN full_address RLIKE '(?i)\\b(PALESTINE|PALESTINIAN TERR OCCPD|PALESTINIAN TERRITORIES|PSE)\\b' THEN 'PS'
                WHEN full_address RLIKE '(?i)\\b(QATAR|QAT)\\b' THEN 'QA'
                WHEN full_address RLIKE '(?i)\\b(RUSSIA|RUSSIAN|RUSSIAN FEDERATION|RUS)\\b' THEN 'RU'
                WHEN full_address RLIKE '(?i)\\b(SAMOA|WSM)\\b' THEN 'WS'
                WHEN full_address RLIKE '(?i)\\b(SAUDI ARABIA|SAU)\\b' THEN 'SA'
                WHEN full_address RLIKE '(?i)\\b(SENEGAL|SEN)\\b' THEN 'SN'
                WHEN full_address RLIKE '(?i)\\b(SEYCHELLES|SYC)\\b' THEN 'SC'
                WHEN full_address RLIKE '(?i)\\b(SOMALIA|SOM)\\b' THEN 'SO'
                WHEN full_address RLIKE '(?i)\\b(SRI LANKA|LKA)\\b' THEN 'LK'
                WHEN full_address RLIKE '(?i)\\b(SUDAN|SDN)\\b' THEN 'SD'
                WHEN full_address RLIKE '(?i)\\b(SYRIA|SYRIAN ARAB REPUBLIC|SYR)\\b' THEN 'SY'
                WHEN full_address RLIKE '(?i)\\b(TAJIKISTAN|TJK)\\b' THEN 'TJ'
                WHEN full_address RLIKE '(?i)\\b(TUNISIA|TUN)\\b' THEN 'TN'
                WHEN full_address RLIKE '(?i)\\b(UGANDA|UGA)\\b' THEN 'UG'
                WHEN full_address RLIKE '(?i)\\b(UKRAINE|UKR)\\b' THEN 'UA'
                WHEN full_address RLIKE '(?i)\\b(VENEZUELA|VEN)\\b' THEN 'VE'
                WHEN full_address RLIKE '(?i)\\b(YEMEN|YEM)\\b' THEN 'YE'
                WHEN full_address RLIKE '(?i)\\b(ZAMBIA|ZMB)\\b' THEN 'ZM'
                WHEN full_address RLIKE '(?i)\\b(ZIMBABWE|ZWE)\\b' THEN 'ZW'
            END AS hr_ctry,

            base.amt,
            base.dr_cr_ind
        FROM (
            SELECT
                beneacc,
                exec_date,

                CONCAT_WS(
                    ' ',
                    COALESCE(odrcusadd1,''),
                    COALESCE(odrcusadd2,''),
                    COALESCE(odrcusadd3,'')
                ) AS full_address,

                pymtamt1myr AS amt,
                'C' AS dr_cr_ind  -- iwtt is credit (money going in)
            FROM getObjectName("L","si115004_remt_iwttext","BDC_Hive.my_eprd_tb_si","D","HIVE")
            WHERE 
                CAST(exec_date AS DATE) 
                    BETWEEN CAST('{FCC_DM.VAR_TRAN_START_DT}' AS DATE) AND CAST('{FCC_DM.VAR_TRAN_END_DT}' AS DATE)
                AND year IN (
                  '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}',
                  '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                )

        ) base
    ) filtered
    WHERE filtered.hr_ctry IS NOT NULL
      AND filtered.full_address NOT RLIKE '(?i)\\b(INDIA|HONG KONG)\\b'

    UNION ALL

    SELECT
        CAST(debit_account_no AS STRING) AS hr_account_no,
        wi_trans_date AS txn_dt,
        dest_country AS hr_ctry,
        ringgit_amount AS amt,
        'D' AS dr_cr_ind  -- ftt is debit (money going out)
    FROM getObjectName("L","si115002_remt_fttext","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE dest_country IN (
        'AF','AL','AG','BF','BB','BW','CN','CO','EG','ET','HT','ID',
        'IR','IQ','IL','JO','KH','LB','LY','LK','MA','MG','MM','MN',
        'MR','MU','NG','NI','PW','KP','PS','QA','RU','SA','SD','SN',
        'SO','SC','SY','TJ','TN','UG','UA','VE','WS','YE','ZM','ZW'
    )
        AND CAST(wi_trans_date AS DATE) 
            BETWEEN CAST('{FCC_DM.VAR_TRAN_START_DT}' AS DATE) AND CAST('{FCC_DM.VAR_TRAN_END_DT}' AS DATE)
        AND year IN (
          '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}',
          '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
        )
) t
    ON ca.acct_num = t.hr_account_no
;
```

## PKG_YR_REV_ACCT_MTRC

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC`

### PKG_YR_REV_ACCT_MTRC.json

- **File name:** `PKG_YR_REV_ACCT_MTRC.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark/PKG_YR_REV_ACCT_MTRC.json`
- **File type:** `JSON`
- **Size:** `163` bytes

```json
{
    "Begin_Mapping_Command": "PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql",
    "Load_YR_REV_ACCT_MTRC": "PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql"
}
```

### PKG_YR_REV_ACCT_MTRC.py

- **File name:** `PKG_YR_REV_ACCT_MTRC.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/pyspark/PKG_YR_REV_ACCT_MTRC.py`
- **File type:** `PY`
- **Size:** `3237` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_YR_REV_ACCT_MTRC' 
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql

- **File name:** `PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query/PKG_YR_REV_ACCT_MTRC_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `228` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`YR_REV_ACCT_MTRC` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql

- **File name:** `PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_ACCT_MTRC/query/PKG_YR_REV_ACCT_MTRC_Load_YR_REV_ACCT_MTRC.sql`
- **File type:** `SQL`
- **Size:** `17640` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd ,
    CAST(acct_num AS STRING) acct_num,
    CAST(anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(stdnt_ind AS TINYINT) stdnt_ind, 
    CAST(housemaker_ind AS TINYINT) housemaker_ind, 
    CAST(unemployed_ind AS TINYINT) unemployed_ind, 
    CAST(stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind, 
    CAST(busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(MAX(acct_sens_gmbl_ind) OVER (PARTITION BY gcif) AS TINYINT) sens_gmbl_ind,
    CAST(bank_init_man_ind AS TINYINT) bank_init_man_ind,
    CAST(jnt_acct_ind AS TINYINT) jnt_acct_ind,
    CAST(COALESCE(tot_yrly_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_cr_amt,
    CAST(tot_yrly_dr_amt AS DECIMAL(20,2)) tot_yrly_dr_amt,
    CAST(tot_yrly_cr_cnt AS BIGINT) tot_yrly_cr_cnt,
    CAST(tot_yrly_dr_cnt AS BIGINT) tot_yrly_dr_cnt,
    CAST(COALESCE(tot_yrly_clean_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_clean_cr_amt,
    CAST(max_mo_cr_amt AS DECIMAL(20,2)) max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(20,2)) max_mo_dr_amt,
    CAST(max_mo_cr_non_bank_amt AS DECIMAL(20,2)) max_mo_cr_non_bank_amt,
    CAST(max_mo_dr_non_bank_amt AS DECIMAL(20,2)) max_mo_dr_non_bank_amt,
    CAST(avg_yrly_dr_amt AS DECIMAL(20,2)) avg_yrly_dr_amt,
    CAST(clean_yrly_dep_cnt AS BIGINT) clean_yrly_dep_cnt,
    CAST(COALESCE(tot_yrly_cash_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_cash_cr_amt,
    CAST(tot_yrly_cash_cr_cnt AS BIGINT) tot_yrly_cash_cr_cnt,
    CAST(tot_yrly_cash_dr_amt AS DECIMAL(20,2)) tot_yrly_cash_dr_amt,
    CAST(tot_yrly_cash_dr_cnt AS BIGINT) tot_yrly_cash_dr_cnt,
    CAST(COALESCE(tot_cash_rltd_wdrw_amt, 0.00) AS DECIMAL(20,2)) tot_cash_rltd_wdrw_amt, 
    CAST(COALESCE(tot_yrly_cash_dep_in_rng_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_cash_dep_in_rng_amt,
    CAST(COALESCE(tot_yrly_cash_dep_in_rng_cnt, 0.00) AS BIGINT) tot_yrly_cash_dep_in_rng_cnt,
    CAST(COALESCE(tot_chq_dep_amt, 0.00) AS DECIMAL(20,2)) tot_chq_dep_amt,
    CAST(tot_chq_dep_cnt AS BIGINT) tot_chq_dep_cnt,
    CAST(COALESCE(tot_chq_wdrw_amt, 0.00) AS DECIMAL(20,2)) tot_chq_wdrw_amt,
    CAST(tot_chq_wdrw_cnt AS BIGINT) tot_chq_wdrw_cnt,
    CAST(COALESCE(tot_yrly_ewlt_cr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_ewlt_cr_amt,
    CAST(tot_yrly_ewlt_cr_cnt AS BIGINT) tot_yrly_ewlt_cr_cnt,
    CAST(COALESCE(tot_yrly_ewlt_dr_amt, 0.00) AS DECIMAL(20,2)) tot_yrly_ewlt_dr_amt,
    CAST(tot_yrly_ewlt_dr_cnt AS BIGINT) tot_yrly_ewlt_dr_cnt,
    CAST(tot_yrly_active_cr_cnt AS BIGINT) tot_yrly_active_cr_cnt,
    CAST(tot_yrly_active_dr_cnt AS BIGINT) tot_yrly_active_dr_cnt,
    CAST(yrly_allowed_cr_ind AS TINYINT) yrly_allowed_cr_ind,
    CAST(yrly_allowed_dr_ind AS TINYINT) yrly_allowed_dr_ind,
    CAST(COALESCE(fl_1_clean_cr_ratio, 0.00) AS DECIMAL(20,2)) fl_1_clean_cr_ratio,
    CAST(fl_2_spike_cr_amt_list AS STRING) fl_2_spike_cr_amt_list,
    CAST(fl_2_spike_cr_ratio AS DECIMAL(20,2)) fl_2_spike_cr_ratio,
    CAST(fl_2_spike_cr_mo_list AS STRING) fl_2_spike_cr_mo_list,
    CAST(fl_2_spike_cr AS TINYINT) fl_2_spike_cr,
    CAST(fl_5_me_jump_cnt AS BIGINT) fl_5_me_jump_cnt,
    CAST(
		CASE
			WHEN fl_5_me_jump_cnt > 3
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_5_me_50_pct_yr,
    CAST(fl_5_me_jump_mo_list AS STRING) fl_5_me_jump_mo_list,
    CAST(fl_6_high_me_bal_vs_incm AS TINYINT) fl_6_high_me_bal_vs_incm,
    CAST(
		CASE
			WHEN (tot_yrly_cash_cr_amt > 3 * anl_sal
			OR cash_dep_per_day_gt_30000_fl = 1
			OR tot_yrly_cash_cr_cnt > 20) 
			AND tot_yrly_cash_cr_amt >= 15000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_7_abnml_cash,
	CAST(
		COALESCE(
			CASE
				WHEN anl_sal > 0
				THEN tot_yrly_cash_cr_amt / anl_sal
				ELSE NULL
			END,
			0.00
			) 
		AS DECIMAL(20,2)
	) fl_7_cash_vs_sal_ratio,
    CAST(
		CASE
			WHEN tot_cash_rltd_wdrw_amt > 0.5 * tot_yrly_cr_amt
			AND tot_cash_rltd_wdrw_amt >= 15000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_8_cash_wdrw_50_pct,
	CAST(
		COALESCE(
			CASE
				WHEN tot_yrly_cr_amt > 0
				THEN tot_cash_rltd_wdrw_amt / tot_yrly_cr_amt
				ELSE NULL
			END,
			0.00
			) 
		AS DECIMAL(20,2)
	) fl_8_cash_wdrw_vs_dep_ratio,
    CAST(
		CASE
			WHEN tot_chq_dep_amt > 3 * anl_sal
			AND tot_chq_dep_amt >= 30000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_9_chq_dep_per_yr_30000,
	CAST(
		COALESCE(
			CASE
				WHEN anl_sal > 0
				THEN tot_chq_dep_amt / anl_sal
				ELSE NULL
			END,
			0.00) 
		AS DECIMAL(20,2)
	) fl_9_chq_vs_sal_ratio,
    CAST(
		CASE
			WHEN tot_chq_wdrw_amt > 0.5 * tot_yrly_cr_amt
			AND tot_chq_wdrw_amt >= 30000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_10_chq_wdrw_50_pct,
	CAST(
		COALESCE(
			CASE
				WHEN tot_yrly_cr_amt > 0
				THEN tot_chq_wdrw_amt / tot_yrly_cr_amt
				ELSE NULL
			END ,
			0.00) 
		AS DECIMAL(20,2)
	) fl_10_chq_wdrw_vs_dep_ratio,
    CAST(fl_12_cash_dep_cnt_list AS STRING) fl_12_cash_dep_cnt_list,
    CAST(fl_12_cash_dep_mo_list AS STRING) fl_12_cash_dep_mo_list,
    CAST(fl_12_yrly_cash_dep_in_rng AS TINYINT) fl_12_yrly_cash_dep_in_rng,
    CAST(fl_13_yrly_immdt_wdrw AS TINYINT) fl_13_yrly_immdt_wdrw,
    CAST(fl_13_immdt_wdrw_amt_list AS STRING) fl_13_immdt_wdrw_amt_list,
    CAST(fl_13_immdt_wdrw_mo_list AS STRING) fl_13_immdt_wdrw_mo_list,
    CAST(fl_14_wdrw_affct_me_drop_40_pct AS TINYINT) fl_14_wdrw_affct_me_drop_40_pct,
    CAST(fl_14_wdrw_affct_me_drop_40_pct_mo_list AS STRING) fl_14_wdrw_affct_me_drop_40_pct_mo_list,
    CAST(fl_15_frgn_tt_cr_spike AS TINYINT) fl_15_frgn_tt_cr_spike,
    CAST(fl_15_frgn_tt_cr_mo_list AS STRING) fl_15_frgn_tt_cr_mo_list,
    CAST(fl_15_frgn_tt_cr_kywd_list AS STRING) fl_15_frgn_tt_cr_kywd_list,
    CAST(fl_16_frgn_tt_dr_spike AS TINYINT) fl_16_frgn_tt_dr_spike,
    CAST(fl_16_frgn_tt_dr_mo_list AS STRING) fl_16_frgn_tt_dr_mo_list,
    CAST(fl_16_frgn_tt_dr_kywd_list AS STRING) fl_16_frgn_tt_dr_kywd_list,
    CAST(fl_18_high_days_small_dep_cnt AS BIGINT) fl_18_high_days_small_dep_cnt,
    CAST(fl_18_high_days_small_dep_list AS STRING) fl_18_high_days_small_dep_list,
    CAST(
		CASE
			WHEN fl_18_high_days_small_dep_cnt >= 10
			AND MAX(acct_sens_gmbl_ind) OVER (PARTITION BY gcif) = 1
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_18_gmbl,
    CAST(fl_19_outdt_cust_info AS TINYINT) fl_19_outdt_cust_info,
    CAST(
		CASE
			WHEN chief_exec_ind = 1
				AND (tot_yrly_cr_amt * (prft_mrgn / 100)) > 34000
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_20_high_yrly_prft,
    CAST(fl_21_abnml_ewlt_inflw AS TINYINT) fl_21_abnml_ewlt_inflw,
    CAST(fl_21_abnml_ewlt_inflw_mo_list AS STRING) fl_21_abnml_ewlt_inflw_mo_list,
    CAST(fl_22_abnml_ewlt_outflw AS TINYINT) fl_22_abnml_ewlt_outflw,
    CAST(fl_22_abnml_ewlt_outflw_mo_list AS STRING) fl_22_abnml_ewlt_outflw_mo_list,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_ACCT_MTRC'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM(
    SELECT
        am.cal_dt,
        am.gcif,
        am.ucif,
        am.wrkf_id,
        am.cust_id,
        am.rview_prd,
        am.acct_num,
        am.anl_sal,
        MAX(am.stdnt_ind) AS stdnt_ind, 
        MAX(am.housemaker_ind) AS housemaker_ind, 
        MAX(am.unemployed_ind) AS unemployed_ind, 
        MAX(am.stdnt_ovr_26_age_ind) AS stdnt_ovr_26_age_ind, 
        MAX(am.busn_occp_ind) AS busn_occp_ind,
        MAX(am.whitelst_salr_ind) AS whitelst_salr_ind,
        MAX(am.chief_exec_ind) AS chief_exec_ind,
        --MAX(am.bank_init_man_ind) AS bank_init_man_ind,
        --DISCREPANCY EDIT
        MIN(am.bank_init_man_ind) AS bank_init_man_ind, --kelly testing, if not work pls revert back to the above one
        MAX(am.jnt_acct_ind) AS jnt_acct_ind,
        MAX(am.mo_sal_blw_20k_ind) AS mo_sal_blw_20k_ind,
        MAX(am.prft_mrgn) AS prft_mrgn,
        --MAX(am.is_drmt_acct) AS is_drmt_acct,
        SUM(am.tot_mo_cr_amt) AS tot_yrly_cr_amt,
        SUM(am.tot_mo_dr_amt) AS tot_yrly_dr_amt,
        SUM(am.tot_mo_cr_cnt) AS tot_yrly_cr_cnt,
        SUM(am.tot_mo_dr_cnt) AS tot_yrly_dr_cnt,
        SUM(am.mo_clean_cr_amt) AS tot_yrly_clean_cr_amt,
        MAX(am.tot_mo_cr_amt) AS max_mo_cr_amt,
        MAX(am.tot_mo_dr_amt) AS max_mo_dr_amt,
        MAX(am.mo_cr_non_bank_amt) AS max_mo_cr_non_bank_amt,
        MAX(am.mo_dr_non_bank_amt) AS max_mo_dr_non_bank_amt,
        SUM(am.tot_mo_active_cr_cnt) AS tot_yrly_active_cr_cnt,
        SUM(am.tot_mo_active_dr_cnt) AS tot_yrly_active_dr_cnt,
        MIN(am.mo_allowed_cr_ind) AS yrly_allowed_cr_ind,
        MIN(am.mo_allowed_dr_ind) AS yrly_allowed_dr_ind,

        CASE
            WHEN MAX(am.anl_sal) > 0
            THEN SUM(mo_clean_cr_amt) / MAX(am.anl_sal)
            ELSE NULL
        END AS fl_1_clean_cr_ratio,

        CONCAT_WS(
            ', RM',
            COLLECT_LIST(
                CASE
                    WHEN dep_sudden_spike_fl = 1
                    --THEN CAST(mo_non_statutory_cr_amt AS STRING) --check need 2 decimal or not -- 28/10/26
                    THEN CAST(FORMAT_NUMBER(CAST(COALESCE(mo_non_statutory_cr_amt, 0.00) AS DOUBLE), 2) AS STRING)
                END
            )
        ) AS fl_2_spike_cr_amt_list, --collect_list instead of collect_set in case there are multiple similar ratio

        CONCAT_WS(
            ', ',
            COLLECT_LIST(
                CASE
                    WHEN dep_sudden_spike_fl = 1
                    --THEN CAST(dep_spike_ratio AS STRING) -- 28/10/26
                    THEN CAST(FORMAT_NUMBER(CAST(COALESCE(dep_spike_ratio, 0.00) AS DOUBLE), 2) AS STRING)
                END
            )
        ) AS fl_2_spike_cr_ratio, --collect_list instead of collect_set in case there are multiple similar ratio

        CONCAT_WS(
            ', ',
            COLLECT_SET(
                CASE
                    WHEN dep_sudden_spike_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_2_spike_cr_mo_list,

        MAX(dep_sudden_spike_fl) AS fl_2_spike_cr,
        AVG(tot_mo_dr_amt) AS avg_yrly_dr_amt,
        SUM(clean_mo_dep_cnt) AS clean_yrly_dep_cnt,

        SUM(
            CASE
                WHEN me_bal_fluct_fl = 1
                THEN 1
                ELSE 0
            END
        ) AS fl_5_me_jump_cnt,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN me_bal_fluct_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_5_me_jump_mo_list,

        MAX(high_me_bal_vs_incm_ind) AS fl_6_high_me_bal_vs_incm,
        MAX(cash_dep_per_day_gt_30000_fl) AS cash_dep_per_day_gt_30000_fl,
        SUM(cash_cr_txn_tot_amt) AS tot_yrly_cash_cr_amt,
        SUM(cash_cr_txn_cnt) AS tot_yrly_cash_cr_cnt,
        SUM(cash_dr_txn_tot_amt) AS tot_yrly_cash_dr_amt,
        SUM(cash_dr_txn_cnt) AS tot_yrly_cash_dr_cnt,
        SUM(cash_rltd_wdrw_amt) AS tot_cash_rltd_wdrw_amt,
        SUM(cash_dep_in_rng_amt) AS tot_yrly_cash_dep_in_rng_amt,
        SUM(cash_dep_in_rng_cnt) AS tot_yrly_cash_dep_in_rng_cnt,
        SUM(chq_cr_amt) AS tot_chq_dep_amt,
        SUM(chq_cr_cnt) AS tot_chq_dep_cnt, 
        SUM(chq_dr_amt) AS tot_chq_wdrw_amt,
        SUM(chq_dr_cnt) AS tot_chq_wdrw_cnt,
        --BR11 11/3/2026
        SUM(COALESCE(am.unrec_cntpty_cr_amt, 0)) AS tot_yrly_unrec_cp_cr_amt,

        --BR11
        CASE
            WHEN SUM(COALESCE(am.tot_mo_cr_amt, 0)) > 0
            THEN
                CAST(SUM(COALESCE(am.unrec_cntpty_cr_amt, 0)) AS DOUBLE)
                /
                CAST(SUM(COALESCE(am.tot_mo_cr_amt, 0)) AS DOUBLE)
            ELSE NULL
        END AS tot_yrly_unrec_ratio,

        CONCAT_WS(
            ',',
            COLLECT_LIST(
                CASE
                    WHEN cash_dep_in_rng_fl = 1
                    THEN CAST(cash_dep_in_rng_cnt AS STRING)
                END
            )
        ) AS fl_12_cash_dep_cnt_list, --collect_list instead of collect_set in case there are multiple similar count

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN cash_dep_in_rng_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_12_cash_dep_mo_list,

        MAX(cash_dep_in_rng_fl) AS fl_12_yrly_cash_dep_in_rng,
        MAX(immdt_wdrw_fl) AS fl_13_yrly_immdt_wdrw,

        CONCAT_WS(
            ', ',
            COLLECT_LIST(
                CASE
                    WHEN immdt_wdrw_fl = 1
                    THEN immdt_wdrw_amt_list
                END
            )
        ) AS fl_13_immdt_wdrw_amt_list, --collect_list instead of collect_set in case there are multiple similar amount

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN immdt_wdrw_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_13_immdt_wdrw_mo_list,

        MAX(wdrw_affct_me_drop_40_pct_fl) AS fl_14_wdrw_affct_me_drop_40_pct,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN wdrw_affct_me_drop_40_pct_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_14_wdrw_affct_me_drop_40_pct_mo_list,

        MAX(frgn_tt_cr_spike_fl) AS fl_15_frgn_tt_cr_spike,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_cr_spike_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_15_frgn_tt_cr_mo_list,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_cr_spike_fl = 1
                    THEN frgn_tt_cr_kywd_list
                END
            )
        ) AS fl_15_frgn_tt_cr_kywd_list,
        --list deduplication but not keyword, compare to cost of explode this is acceptable

        MAX(frgn_tt_dr_spike_fl) AS fl_16_frgn_tt_dr_spike,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_dr_spike_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_16_frgn_tt_dr_mo_list,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN frgn_tt_dr_spike_fl = 1
                    THEN frgn_tt_dr_kywd_list
                END
            )
        ) AS fl_16_frgn_tt_dr_kywd_list, 
        --list deduplication but not keyword, compare to cost of explode this is acceptable

        --DISCREPANCY EDIT
        MAX(
            CASE
                WHEN sens_gmbl_man_ind = 1
                THEN 1
                ELSE 0
            END
        ) AS acct_sens_gmbl_ind,

        SUM(high_days_small_dep_cnt) AS fl_18_high_days_small_dep_cnt,

        CONCAT_WS(
            ',',
            COLLECT_SET(days_small_dep_thrsh_excdd_list)
        ) AS fl_18_high_days_small_dep_list,

        MAX(outdt_cust_info_fl) AS fl_19_outdt_cust_info,

        SUM(ewlt_cr_amt) AS tot_yrly_ewlt_cr_amt,
        SUM(ewlt_cr_cnt) AS tot_yrly_ewlt_cr_cnt,
        MAX(abnml_ewlt_inflw_fl) AS fl_21_abnml_ewlt_inflw,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN abnml_ewlt_inflw_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_21_abnml_ewlt_inflw_mo_list,

        SUM(ewlt_dr_amt) AS tot_yrly_ewlt_dr_amt,
        SUM(ewlt_dr_cnt) AS tot_yrly_ewlt_dr_cnt,
        MAX(abnml_ewlt_outflw_fl) AS fl_22_abnml_ewlt_outflw,

        CONCAT_WS(
            ',',
            COLLECT_SET(
                CASE
                    WHEN abnml_ewlt_outflw_fl = 1
                    THEN rview_mo
                END
            )
        ) AS fl_22_abnml_ewlt_outflw_mo_list

    FROM getObjectName("L","mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") am
    WHERE am.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
    AND am.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
    AND am.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}' 
	
    GROUP BY
        am.cal_dt,
        am.gcif,
        am.ucif,
        am.wrkf_id,
        am.cust_id,
        am.rview_prd,
        am.acct_num,
        am.anl_sal
) base
```

## PKG_YR_REV_CNTPTY_CR_RNK

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK`

### PKG_YR_REV_CNTPTY_CR_RNK.json

- **File name:** `PKG_YR_REV_CNTPTY_CR_RNK.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark/PKG_YR_REV_CNTPTY_CR_RNK.json`
- **File type:** `JSON`
- **Size:** `179` bytes

```json
{
    "Begin_Mapping_Command": "PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql",
    "Load_YR_REV_CNTPTY_CR_RNK": "PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql"
}
```

### PKG_YR_REV_CNTPTY_CR_RNK.py

- **File name:** `PKG_YR_REV_CNTPTY_CR_RNK.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/pyspark/PKG_YR_REV_CNTPTY_CR_RNK.py`
- **File type:** `PY`
- **Size:** `3290` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_YR_REV_CNTPTY_CR_RNK' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql

- **File name:** `PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query/PKG_YR_REV_CNTPTY_CR_RNK_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `232` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`YR_REV_CNTPTY_CR_RNK` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql

- **File name:** `PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_CR_RNK/query/PKG_YR_REV_CNTPTY_CR_RNK_Load_YR_REV_CNTPTY_CR_RNK.sql`
- **File type:** `SQL`
- **Size:** `7158` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","yr_rev_cntpty_cr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(amt.gcif AS STRING) gcif,
    CAST(amt.ucif AS BIGINT) ucif,
    CAST(amt.wrkf_id AS STRING) wrkf_id,
    CAST(amt.cust_id AS STRING) cust_id,
    CAST(amt.RVIEW_PRD AS STRING) RVIEW_PRD,
    CAST(amt.acct_num AS STRING) acct_num,
    CAST(amt.cntpty_cr_amt_rank_list AS STRING) cntpty_cr_amt_rank_list,
    CAST(cnt.cntpty_cr_cnt_rank_list AS STRING) cntpty_cr_cnt_rank_list,
    CAST(ucp.uniq_cntpty_cr_cnt AS BIGINT) uniq_cntpty_cr_cnt,
    CAST(ucp.max_yrly_cntpty_cr_cnt AS BIGINT) max_yrly_cntpty_cr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_CNTPTY_CR_RNK'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        CONCAT_WS(
            '|',
            COLLECT_LIST(
                CONCAT(
                    '[',
                    cntpty,
                    ']'
                )
            )
        ) AS cntpty_cr_amt_rank_list
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            yrly_cntpty_cr_amt,
            ROW_NUMBER() OVER (
                PARTITION BY
                    cal_dt,
                    gcif,
                    ucif,
                    wrkf_id,
                    cust_id,
                    RVIEW_PRD,
                    acct_num
                ORDER BY yrly_cntpty_cr_amt DESC
            ) AS amt_rank
        FROM (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty,
                SUM(yrly_cntpty_cr_amt) AS yrly_cntpty_cr_amt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty
        ) annual_amt
        WHERE COALESCE(yrly_cntpty_cr_amt, 0) > 0
    ) x
    WHERE amt_rank <= 5
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) amt

LEFT JOIN (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        CONCAT_WS(
            '|',
            COLLECT_LIST(
                CONCAT(
                    '[',
                    cntpty,
                    ', ',
                    CAST(yrly_cntpty_cr_cnt AS STRING),
                    ']'
                )
            )
        ) AS cntpty_cr_cnt_rank_list
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            yrly_cntpty_cr_cnt,
            ROW_NUMBER() OVER (
                PARTITION BY
                    cal_dt,
                    gcif,
                    ucif,
                    wrkf_id,
                    cust_id,
                    RVIEW_PRD,
                    acct_num
                ORDER BY yrly_cntpty_cr_cnt DESC
            ) AS cnt_rank
        FROM (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty,
                SUM(yrly_cntpty_cr_cnt) AS yrly_cntpty_cr_cnt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty
        ) annual_cnt
        WHERE COALESCE(yrly_cntpty_cr_cnt, 0) > 0
    ) y
    WHERE cnt_rank <= 5
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) cnt
ON  amt.cal_dt = cnt.cal_dt
AND amt.gcif = cnt.gcif
AND amt.ucif = cnt.ucif
AND amt.wrkf_id = cnt.wrkf_id
AND amt.cust_id = cnt.cust_id
AND amt.RVIEW_PRD = cnt.RVIEW_PRD
AND amt.acct_num = cnt.acct_num

LEFT JOIN (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        COUNT(DISTINCT cntpty) AS uniq_cntpty_cr_cnt,
        MAX(yrly_cntpty_cr_cnt) AS max_yrly_cntpty_cr_cnt
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            SUM(yrly_cntpty_cr_cnt) AS yrly_cntpty_cr_cnt
        FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        AND cntpty IS NOT NULL
        GROUP BY
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty
    ) annual_cr
    WHERE COALESCE(yrly_cntpty_cr_cnt, 0) > 0
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) ucp
ON  amt.cal_dt = ucp.cal_dt
AND amt.gcif = ucp.gcif
AND amt.ucif = ucp.ucif
AND amt.wrkf_id = ucp.wrkf_id
AND amt.cust_id = ucp.cust_id
AND amt.RVIEW_PRD = ucp.RVIEW_PRD
AND amt.acct_num = ucp.acct_num
;
```

## PKG_YR_REV_CNTPTY_DR_RNK

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK`

### PKG_YR_REV_CNTPTY_DR_RNK.json

- **File name:** `PKG_YR_REV_CNTPTY_DR_RNK.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark/PKG_YR_REV_CNTPTY_DR_RNK.json`
- **File type:** `JSON`
- **Size:** `179` bytes

```json
{
    "Begin_Mapping_Command": "PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql",
    "Load_YR_REV_CNTPTY_DR_RNK": "PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql"
}
```

### PKG_YR_REV_CNTPTY_DR_RNK.py

- **File name:** `PKG_YR_REV_CNTPTY_DR_RNK.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/pyspark/PKG_YR_REV_CNTPTY_DR_RNK.py`
- **File type:** `PY`
- **Size:** `3290` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_YR_REV_CNTPTY_DR_RNK' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql

- **File name:** `PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query/PKG_YR_REV_CNTPTY_DR_RNK_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `232` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`YR_REV_CNTPTY_DR_RNK` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql

- **File name:** `PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_DR_RNK/query/PKG_YR_REV_CNTPTY_DR_RNK_Load_YR_REV_CNTPTY_DR_RNK.sql`
- **File type:** `SQL`
- **Size:** `7502` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","yr_rev_cntpty_dr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(amt.gcif AS STRING) gcif,
    CAST(amt.ucif AS BIGINT) ucif,
    CAST(amt.wrkf_id AS STRING) wrkf_id,
    CAST(amt.cust_id AS STRING) cust_id,
    CAST(amt.RVIEW_PRD AS STRING) RVIEW_PRD,
    CAST(amt.acct_num AS STRING) acct_num,
    CAST(amt.cntpty_dr_amt_rank_list AS STRING) cntpty_dr_amt_rank_list,
    CAST(cnt.cntpty_dr_cnt_rank_list AS STRING) cntpty_dr_cnt_rank_list,
    CAST(udp.uniq_cntpty_dr_cnt AS BIGINT) uniq_cntpty_dr_cnt,
    CAST(udp.max_yrly_cntpty_dr_cnt AS BIGINT) max_yrly_cntpty_dr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_CNTPTY_DR_RNK'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
	
FROM (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        CONCAT_WS(
            '|',
            COLLECT_LIST(
                CONCAT(
                    '[',
                    cntpty,
                    ']'
                )
            )
        ) AS cntpty_dr_amt_rank_list
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            yrly_cntpty_dr_amt,
            ROW_NUMBER() OVER (
                PARTITION BY
                    cal_dt,
                    gcif,
                    ucif,
                    wrkf_id,
                    cust_id,
                    RVIEW_PRD,
                    acct_num
                ORDER BY yrly_cntpty_dr_amt DESC
            ) AS amt_rank
        FROM (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty,
                SUM(yrly_cntpty_dr_amt) AS yrly_cntpty_dr_amt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            -- 02/11/26
            AND cntpty IS NOT NULL
            -- 02/11/26
            AND TRIM(cntpty) <> ''
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty
        ) annual_amt
        WHERE COALESCE(yrly_cntpty_dr_amt, 0) > 0
    ) x
    WHERE amt_rank <= 5
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) amt

LEFT JOIN (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        CONCAT_WS(
            '|',
            COLLECT_LIST(
                CONCAT(
                    '[',
                    cntpty,
                    ', ',
                    CAST(yrly_cntpty_dr_cnt AS STRING),
                    ']'
                )
            )
        ) AS cntpty_dr_cnt_rank_list
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            yrly_cntpty_dr_cnt,
            ROW_NUMBER() OVER (
                PARTITION BY
                    cal_dt,
                    gcif,
                    ucif,
                    wrkf_id,
                    cust_id,
                    RVIEW_PRD,
                    acct_num
                ORDER BY yrly_cntpty_dr_cnt DESC
            ) AS cnt_rank
        FROM (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty,
                SUM(yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            -- 02/11/26
            AND cntpty IS NOT NULL
            -- 02/11/26
            AND TRIM(cntpty) <> ''
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty
        ) annual_cnt
        WHERE COALESCE(yrly_cntpty_dr_cnt, 0) > 96 --added threshold for BR4 comment
    ) y
    WHERE cnt_rank <= 5
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) cnt
ON  amt.cal_dt = cnt.cal_dt
AND amt.gcif = cnt.gcif
AND amt.ucif = cnt.ucif
AND amt.wrkf_id = cnt.wrkf_id
AND amt.cust_id = cnt.cust_id
AND amt.RVIEW_PRD = cnt.RVIEW_PRD
AND amt.acct_num = cnt.acct_num
   
LEFT JOIN (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        COUNT(DISTINCT cntpty) AS uniq_cntpty_dr_cnt,
        MAX(yrly_cntpty_dr_cnt) AS max_yrly_cntpty_dr_cnt
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            SUM(yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt
        FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND cntpty IS NOT NULL
          -- 02/11/26
          AND TRIM(cntpty) <> ''
        GROUP BY
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty
    ) annual_dr
    WHERE COALESCE(yrly_cntpty_dr_cnt, 0) > 0
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) udp
ON  amt.cal_dt = udp.cal_dt
AND amt.gcif = udp.gcif
AND amt.ucif = udp.ucif
AND amt.wrkf_id = udp.wrkf_id
AND amt.cust_id = udp.cust_id
AND amt.RVIEW_PRD = udp.RVIEW_PRD
AND amt.acct_num = udp.acct_num
;
```

## PKG_YR_REV_CNTPTY_TXN_SUM

- **Package folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM`

### PKG_YR_REV_CNTPTY_TXN_SUM.json

- **File name:** `PKG_YR_REV_CNTPTY_TXN_SUM.json`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark/PKG_YR_REV_CNTPTY_TXN_SUM.json`
- **File type:** `JSON`
- **Size:** `183` bytes

```json
{
    "Begin_Mapping_Command": "PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql",
    "Load_YR_REV_CNTPTY_TXN_SUM": "PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql"
}
```

### PKG_YR_REV_CNTPTY_TXN_SUM.py

- **File name:** `PKG_YR_REV_CNTPTY_TXN_SUM.py`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/pyspark/PKG_YR_REV_CNTPTY_TXN_SUM.py`
- **File type:** `PY`
- **Size:** `3291` bytes

```python
import json
import os
import sys
import calendar
from datetime import datetime
from dateutil.relativedelta import relativedelta
from types import SimpleNamespace
from pyspark.sql import SparkSession
from pyspark import SparkFiles
# Import from our zipped common_python_libs
# The zip's contents are at the root of the import path
from utils import process_variables,resolve_dynamic_objects_in_query,  fetch_connection_string
from call_procedure import execute_procedure

def read_json(path):
    with open (SparkFiles.get(path), 'r') as json_file:
        return json.load(json_file)

def read_sql(file_path):
    with open(SparkFiles.get(file_path), 'r') as file:
        return file.read()

def main(cli_args):
    # Initialize Spark session
    print("Initializing Spark session...")
    spark = SparkSession.builder.appName("{workflow_name}").getOrCreate()
    print(f"Spark session initialized. Application ID: {spark.sparkContext.applicationId}")
    version = cli_args["release"]
    config_path = cli_args["app_config"]
    session_no = os.getenv("HOSTNAME").split('-')[1]
    print("version", version)
    print("config_path", config_path)
    config = read_json(config_path)
    variables_path = config["variable_path"]
    print(f"Variables for the worflow {variables}")
    variables_data = read_json(variables_path)

    # call another function to get variable values
    data_dictionary = process_variables(variables, variables_data, workflow_name, spark)
    print(data_dictionary)
    data_file_path = f"{workflow_name}.json"
    print("data_file_path", data_file_path)
    sql_data =  read_json(data_file_path)
    print(f"Steps for the worflow {sql_data.keys()}")
    
    try:
        for key, value in sql_data.items():
            if key.startswith("procedure"):
                # Execute procedure dynamically
                print(f"Executing procedure: {value}")
                execute_procedure(value, spark, data_dictionary)
            else:
                insert_sql = read_sql(value).format(**vars(data_dictionary),SESS_NO=session_no)
                insert_sql = resolve_dynamic_objects_in_query(insert_sql)
                print(f"Insert Query {insert_sql}")
                spark.sql(insert_sql)
    except Exception as Error:
        print(f"Exception while running the pyspark job {Error}")
        sys.exit(1)
    finally:
        # Stop the Spark session
        spark.stop()
if __name__ == "__main__":
    variables = ['REDW_3B.VAR_MY_VR_UTL_STD', 'FCC_DM.VAR_MY_TB_FCC_CDD', 'REDW_3B.VAR_HDFS_Business_Date_STD', 
    'FCC_DM.VAR_TRAN_START_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_START_DT_MM_STD', 'FCC_DM.VAR_TRAN_START_DT_DD_STD', 
    'FCC_DM.VAR_TRAN_END_DT_YYYY_STD', 'FCC_DM.VAR_TRAN_END_DT_MM_STD', 'FCC_DM.VAR_TRAN_END_DT_DD_STD',
    'REDW_3B.VAR_End_Date', 'REDW_3B.VAR_End_ts', 'REDW_3B.VAR_Start_ts',
    'REDW_3B.VAR_DAILY_PARTITION_YYYY_STD', 'REDW_3B.VAR_DAILY_PARTITION_MM_STD', 'REDW_3B.VAR_DAILY_PARTITION_DD_STD']
    workflow_name = 'PKG_YR_REV_CNTPTY_TXN_SUM' #only can change this, variables try not touch it
    cli_args = eval(sys.argv[1])
    print(f"{workflow_name} started with arguments: {cli_args}")
    main(cli_args)
    print(f"{workflow_name} finished.")
```

### PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql

- **File name:** `PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query/PKG_YR_REV_CNTPTY_TXN_SUM_Begin_Mapping_Command.sql`
- **File type:** `SQL`
- **Size:** `233` bytes

```sql
ALTER TABLE {FCC_DM.VAR_MY_TB_FCC_CDD}.`YR_REV_CNTPTY_TXN_SUM` DROP IF EXISTS PARTITION (year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}', month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}', day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'); 
```

### PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql

- **File name:** `PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql`
- **Folder path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query`
- **Full path:** `/aar_project/aar_individual/aar_individual_pyspark/PKG_YR_REV_CNTPTY_TXN_SUM/query/PKG_YR_REV_CNTPTY_TXN_SUM_Load_YR_REV_CNTPTY_TXN_SUM.sql`
- **File type:** `SQL`
- **Size:** `2100` bytes

```sql

INSERT OVERWRITE TABLE getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE) cal_dt,
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    CAST(cntpty AS STRING) cntpty,
    CAST(fx_incm_cat AS STRING) fx_incm_cat,
    CAST(SUM(cntpty_dr_amt) AS DECIMAL(18,6)) yrly_cntpty_dr_amt,
    CAST(SUM(cntpty_dr_cnt) AS BIGINT) yrly_cntpty_dr_cnt,
    CAST(SUM(cntpty_cr_amt) AS DECIMAL(18,6)) yrly_cntpty_cr_amt,
    CAST(SUM(cntpty_cr_cnt) AS BIGINT) yrly_cntpty_cr_cnt,
    CAST(SUM(cntpty_incm_cr_amt) AS DECIMAL(18,6)) yrly_cntpty_incm_cr_amt,
    CAST(SUM(cntpty_incm_cr_cnt) AS BIGINT) yrly_cntpty_incm_cr_cnt,
    CAST(SUM(cntpty_rcur_cr_amt) AS DECIMAL(18,6)) yrly_cntpty_rcur_cr_amt,
    CAST(SUM(cntpty_rcur_cr_cnt) AS BIGINT) yrly_cntpty_rcur_cr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_CNTPTY_TXN_SUM'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE	
    
FROM getObjectName("L","mo_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
GROUP BY
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    cust_id,
    rview_prd,
    acct_num,
    cntpty,
    fx_incm_cat
;
```
