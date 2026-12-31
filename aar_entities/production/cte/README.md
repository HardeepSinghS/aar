# AAR Entities — Production CTE Codebase (`production/cte/`)

CTE-based SQL rewrite of `production/dataiku/` aligned to **`AAR_ENTITIES_MAPPING_V4.md`** (20 active MVP target tables in `my_eprd_tb_fcc_cdd` + shared `my_eprd_tb_fcc_cdd.wrtup_ref`).

## Execution Order (DAG)

| # | CTE File | Target Table (`my_eprd_tb_fcc_cdd.*`) | Cols | Replaces Dataiku Recipe(s) |
| :-: | :--- | :--- | :-: | :--- |
| 01 | `01_ent_cust_prfl_dly_snap.sql` | `ent_cust_prfl_dly_snap` | 28 | `03_EXPERIAN_INFO_PROD/01_compute_EXPERIAN_INFO_PROD_TEST.sql` (inlined), `08_CUST_PRFL_DLY_SNAP/01_compute_CUST_PRFL_DLY_SNAP.sql` |
| 02 | `02_ent_cust_acct_rel_dly_snap.sql` | `ent_cust_acct_rel_dly_snap` | 24 | `09_CUST_ACCT_REL_DLY_SNAP/01_compute_CUST_ACCT_REL_DLY_SNAP.sql` |
| 03 | `03_ent_acct_rev_ref.sql` | `ent_acct_rev_ref` | 10 | `10_ENT_ACCT_REV_REF/01_compute_ENT_ACCT_REV_REF.sql` |
| 04 | `04_ent_dv_txn_dtl.sql` | `ent_dv_txn_dtl` | 38 | `11_ENT_DV_TXN_DTL/01_compute_ENT_DV_TXN_DTL_NEW.sql` |
| 05 | `05_ent_dly_acct_txn_sum.sql` | `ent_dly_acct_txn_sum` | 27 | `14_TXN_Zone/01_compute_ENT_DLY_ACCT_TXN_SUM.sql` |
| 06 | `06_ent_dly_cust_txn_sum.sql` | `ent_dly_cust_txn_sum` | 12 | `14_TXN_Zone/03_compute_ENT_DLY_CUST_TXN_SUM.sql` |
| 07 | `07_ent_mo_rev_acct_mtrc.sql` | `ent_mo_rev_acct_mtrc` | 25 | `14_TXN_Zone/02_compute_ENT_MO_REV_ACCT_MTRC.sql` |
| 08 | `08_ent_yr_rev_acct_mtrc.sql` | `ent_yr_rev_acct_mtrc` | 24 | `14_TXN_Zone/04_compute_ENT_YR_REV_ACCT_MTRC.sql` |
| 09 | `09_ent_yr_rev_cust_mtrc.sql` | `ent_yr_rev_cust_mtrc` | 13 | `14_TXN_Zone/05_compute_ENT_YR_REV_CUST_MTRC.sql` |
| 10 | `10_ent_yr_rev_acct_cntpty_txn_sum.sql` | `ent_yr_rev_acct_cntpty_txn_sum` | 19 | `15_CNTPTY_TXN/01_compute_ENT_YR_REV_CNTPTY_TXN_SUM.sql` |
| 11 | `11_ent_yr_rev_cust_cntpty_txn_sum.sql` | `ent_yr_rev_cust_cntpty_txn_sum` | 18 | `15_CNTPTY_TXN/03_compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.sql` |
| 12 | `12_ent_yr_rev_acct_cntpty_cr_rnk.sql` | `ent_yr_rev_acct_cntpty_cr_rnk` | 13 | `15_CNTPTY_TXN/02_compute_ENT_YR_REV_CNTPTY_CR_RNK.sql` |
| 13 | `13_ent_yr_rev_cust_cntpty_cr_rnk.sql` | `ent_yr_rev_cust_cntpty_cr_rnk` | 12 | `15_CNTPTY_TXN/04_compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.sql` |
| 14 | `14_ent_mo_suspc_cc_ases.sql` | `ent_mo_suspc_cc_ases` | 12 | `12_ENT_MO_SUSPC_CARD_ASES/01_compute_ENT_MO_SUSPC_CARD_ASES.sql` |
| 15 | `15_ent_mo_suspc_ln_hp_ases.sql` | `ent_mo_suspc_ln_hp_ases` | 11 | `13_MO_SUSPC_LN_HP_ASES/01_compute_ENT_MO_SUSPC_LN_HP_ASES.sql` |
| 16 | `16_ent_acct_risk_prfl.sql` | `ent_acct_risk_prfl` | 98 | `16_ENT_ACCT_RISK_PRFL/01_compute_ENT_ACCT_RISK_PRFL.sql` |
| 17 | `17_ent_cust_risk_prfl.sql` | `ent_cust_risk_prfl` | 56 | `17_END_CUST_RISK_PRFL/01_compute_ENT_CUST_RISK_PRFL.sql` |
| 18 | `18_aar_ent_cust_prfl.sql` | `aar_ent_cust_prfl` | 12 | `18_FINAL_OUTPUT/03_compute_AAR_ENT_CUST_PROFILE.sql` |
| 19 | `19_aar_cust_review_summary.sql` | `aar_cust_review_summary` | 9 | `18_FINAL_OUTPUT/02`, `04`, `05`, `06`, `07` (4 comment intermediates inlined) |
| 20 | `20_aar_acct_actv_mo_snap.sql` | `aar_acct_actv_mo_snap` | 15 | `18_FINAL_OUTPUT/01_compute_ENT_MO_ACCT_ACTV_SUM.sql` |

## Runtime Parameters
Defined in `aar_entities_prod_params.json` (`pipeline_run_*`, `trt_party_table_day_key`, `fcc_txn_start_*`, `fcc_txn_end_*`, `cdd_mo_bal_latest_partition`).

## Confirmed Decisions Applied
- **Production schemas only:** `sg_eprd_tb_si` standardized everywhere (zero `sg_eprd_vr_si`), `my_eprd_tb_fcc_cdd.wrtup_ref`, `my_eprd_tb_fcc_cdd.cdd_mo_acct_bal`, `my_eprd_tb_fcc_cdd.cdd_mo_acct_lmt`, `my_eprd_tb_si.si943002_cddc_aar_case_gcif`, and dynamically deduplicated `my_eprd_td_hdp_transit.*_mo_snap`.
- **Experian inlined:** `EXPERIAN_INFO_PROD_TEST` is not a standalone V4 table and is referenced strictly once in Dataiku; inlined into `01_ent_cust_prfl_dly_snap.sql` preserving B1 original `ROW_NUMBER()` / `financial_year_end` / `shareholder_nric` logic.
- **Preserved Dataiku intentional design:** B4 (`ENT_DV_TXN_DTL` SA `DATE_FORMAT(jdate, 'yyyy-MM')`, `(DEBIT)` regex, SA branch casing, partition-only 12m filtering), B6 (`ENT_CUST_RISK_PRFL` `n_casa_rf` & `final_casa_whitelist_ind`), and B7 (`[NON CASA - Normal]` & `OTHER PRODUCTS` → `'Suspicious'`). `AAR_ACCT_ACTV_MO_SNAP` includes `CAL_DT` as column #1 (15 columns) matching `AAR_ENTITIES_MAPPING_V4.md`.
- **Applied V4 fixes & safeguards:** `UCIF` as `BIGINT`, `NULLIF(..., 0)` on all division denominators, `POSEXPLODE(SPLIT(SPACE(...), ''))` (no `SEQUENCE`), pure `WITH ... SELECT ...` CTE layout, V4 column names (`wrkf_id` standardized, `final_casa_whitelist_ind` only), and approved V4 data types (`rview_mo` `STRING`, `cr_lmt_amt` / `tot_yrly_cr_amt` `DECIMAL(18,6)`, `acct_opnd_dt` `DATE`).
