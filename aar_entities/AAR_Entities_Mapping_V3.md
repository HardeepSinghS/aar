# AAR Entities — Source-to-Target Mapping (V3)

**Source workbook:** AAR_ENTITIES_MAPPING V3.xlsx — sheets **Table list** and **Mapping**  
**Target schema:** `my_eprd_tb_fcc_cdd`  
**Compiled:** 27 Dec 2026

## Contents

1. [Table List](#1-table-list)
2. [Mapping by Target Table](#2-mapping-by-target-table)
   - [ENT_CUST_PRFL_DLY_SNAP](#21-ent_cust_prfl_dly_snap)
   - [ENT_CUST_ACCT_REL_DLY_SNAP](#22-ent_cust_acct_rel_dly_snap)
   - [ENT_ACCT_REV_REF](#23-ent_acct_rev_ref)
   - [ENT_DV_TXN_DTL](#24-ent_dv_txn_dtl)
   - [ENT_DLY_ACCT_TXN_SUM](#25-ent_dly_acct_txn_sum)
   - [ENT_DLY_CUST_TXN_SUM](#26-ent_dly_cust_txn_sum)
   - [ENT_MO_REV_ACCT_MTRC](#27-ent_mo_rev_acct_mtrc)
   - [ENT_YR_REV_ACCT_MTRC](#28-ent_yr_rev_acct_mtrc)
   - [ENT_YR_REV_CUST_MTRC](#29-ent_yr_rev_cust_mtrc)
   - [ENT_YR_REV_ACCT_CNTPTY_TXN_SUM](#210-ent_yr_rev_acct_cntpty_txn_sum)
   - [ENT_YR_REV_CUST_CNTPTY_TXN_SUM](#211-ent_yr_rev_cust_cntpty_txn_sum)
   - [ENT_YR_REV_ACCT_CNTPTY_CR_RNK](#212-ent_yr_rev_acct_cntpty_cr_rnk)
   - [ENT_YR_REV_CUST_CNTPTY_CR_RNK](#213-ent_yr_rev_cust_cntpty_cr_rnk)
   - [ENT_MO_SUSPC_CC_ASES](#214-ent_mo_suspc_cc_ases)
   - [ENT_MO_SUSPC_LN_HP_ASES](#215-ent_mo_suspc_ln_hp_ases)
   - [ENT_ACCT_RISK_PRFL](#216-ent_acct_risk_prfl)
   - [ENT_CUST_RISK_PRFL](#217-ent_cust_risk_prfl)
   - [AAR_ENT_CUST_PRFL](#218-aar_ent_cust_prfl)
   - [AAR_CUST_REVIEW_SUMMARY](#219-aar_cust_review_summary)
   - [AAR_ACCT_ACTV_MO_SNAP](#220-aar_acct_actv_mo_snap)

## 1. Table List

| No | Schema | Table | Description | New/Existing | Action item | Retention | File size | Runtime | Runtime (hours) |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | `ENT_CUST_PRFL_DLY_SNAP` | List of customers under review and their cust level information. | NEW | Add unique key (ucif + workflow id) as joining key | latest snapshot | 894.18 KB | 6m 49s | 0.1136 |
| 2 | my_eprd_tb_fcc_cdd | `ENT_CUST_ACCT_REL_DLY_SNAP` | List of customers under review, their product holding information and account level information. | NEW |  | latest snapshot | 252.06 KB | 9m 58s | 0.1661 |
| 3 | my_eprd_tb_fcc_cdd | `ENT_ACCT_REV_REF` | Reference table containing the list of accounts under review and the corresponding month-end dates covering the complete 12-month review period | NEW |  | latest snapshot | 16.97KB | 1m 57s | 0.0325 |
| 4 | my_eprd_tb_fcc_cdd | `ENT_DV_TXN_DTL` | 12 months CASA transaction information for CASA accounts under review. | NEW | Modified from 12 months to 24 months data | latest snapshot | 19.45MB | 2h 58s | 2.0161 |
| 5 | my_eprd_tb_fcc_cdd | `ENT_DLY_ACCT_TXN_SUM` | 12 months CASA transaction  aggregated at daily account level. | NEW | June: check on join to cust table is needed due to treshold calculation | latest snapshot | 1.54MB | 2m 28s | 0.0411 |
| 6 | my_eprd_tb_fcc_cdd | `ENT_DLY_CUST_TXN_SUM` | 12 months CASA transaction aggregared at daily customer level. | NEW |  | latest snapshot | 612.74 KB | 2m 5s | 0.0347 |
| 7 | my_eprd_tb_fcc_cdd | `ENT_MO_REV_ACCT_MTRC` | CASA transaction information aggregated at account & monthly level. | NEW |  | latest snapshot | 231.76 KB | 1m 53s | 0.0314 |
| 8 | my_eprd_tb_fcc_cdd | `ENT_YR_REV_ACCT_MTRC` | CASA transaction information aggregated at monthly account level. | NEW |  | latest snapshot | 46.12 KB | 13s | 0.0036 |
| 9 | my_eprd_tb_fcc_cdd | `ENT_YR_REV_CUST_MTRC` | CASA transaction information aggregated at monthly customer level. | NEW |  | latest snapshot | 17.46 KB | 1m 7s | 0.0186 |
| 10 | my_eprd_tb_fcc_cdd | `ENT_YR_REV_ACCT_CNTPTY_TXN_SUM` | 12 months CASA transaction aggregared at account, transaction counterparty level. | NEW |  | latest snapshot | 4.85 MB | 12m 1s | 0.2003 |
| 11 | my_eprd_tb_fcc_cdd | `ENT_YR_REV_CUST_CNTPTY_TXN_SUM` | 12 months CASA transaction aggregated at customer, transaction counterparty level. | NEW |  | latest snapshot | 2.92 MB | 2m 44s | 0.0456 |
| 12 | my_eprd_tb_fcc_cdd | `ENT_YR_REV_ACCT_CNTPTY_CR_RNK` | Top 10 flagged counterparty information ranked by total credit transactions aggregated at account, counterparty level. | NEW |  | latest snapshot | 6.11 KB | 54s | 0.015 |
| 13 | my_eprd_tb_fcc_cdd | `ENT_YR_REV_CUST_CNTPTY_CR_RNK` | Top 10 flagged counterparty information ranked by total credit transactions aggregated at customer, counterparty level. | NEW |  | latest snapshot | 5.46 KB | 12s | 0.0033 |
| 14 | my_eprd_tb_fcc_cdd | `ENT_MO_SUSPC_CC_ASES` | Credit / charge card transactions aggregated at monthly account level for credit/charge cards account under review. | NEW |  | latest snapshot | 11.9 KB | 27m 5s | 0.4514 |
| 15 | my_eprd_tb_fcc_cdd | `ENT_MO_SUSPC_LN_HP_ASES` | Information for Loan accounts under review. | NEW | * mo_acct_lmt table | latest snapshot | 50.16 KB | 5m 20s | 0.0889 |
| 16 | my_eprd_tb_fcc_cdd | `ENT_ACCT_RISK_PRFL` | Account level risk profile with all applicable account level flags. | NEW |  | latest snapshot | 216.4 KB | 2m 39s | 0.0442 |
| 17 | my_eprd_tb_fcc_cdd | `ENT_CUST_RISK_PRFL` | Customer level risk profile with all applicable customer level flags. | NEW |  | latest snapshot | 50.05 KB | 2m 27s | 0.0408 |
| 18 | my_eprd_tb_fcc_cdd | `AAR_ENT_CUST_PRFL` | Output file with customer level profile information to be consumed by PowerBi Dashboard. | NEW |  | Historical | 35.65 KB | 54s | 0.015 |
| 19 | my_eprd_tb_fcc_cdd | `AAR_CUST_REVIEW_SUMMARY` | Output file with customer level comment to to be consumed by Trinity. | EXISTING |  | Historical | 144.83 KB | 1m 27s | 0.0242 |
| 20 | my_eprd_tb_fcc_cdd | `AAR_ACCT_ACTV_MO_SNAP` | Output file with account level transaction summary to be consumed by PowerBi Dashboard. | EXISTING |  | Historical | 7.61 MB | 3m 16s | 0.0544 |
| 21 | my_eprd_tb_fcc_cdd | `WRTUP_REF` | AAR comment writeup and parameter file to generate comments. | EXISTING |  | Latest snapshot |  |  |  |
|  |  |  |  |  |  | Total | 38.90 MB | 3h 26m 27s | 3.4408 |

## 2. Mapping by Target Table

Each table lists its source tables and joins first, then the column mapping. Business logic longer than a simple expression is shown in code blocks under the column table.

### 2.1 ENT_CUST_PRFL_DLY_SNAP

- **Description:** List of customers under review and their cust level information.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Updated by:** See mun
- **Update date:** 2026-12-21

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_si | si943002_cddc_aar_case_gcif | MANUAL_GCIF | Base Source |  |  |  |  |  |
| 2 | sg_eprd_tb_si | si553014_trt_party_global | PARTY_GLOBAL | LEFT JOIN |  |  |  |  |  |
| 3 | sg_eprd_tb_si | si553016_trt_party_local | PARTY_LOCAL | LEFT JOIN |  |  |  |  |  |
| 4 | my_eprd_td_hdp_transit | cust_mo_snap | CUST | LEFT JOIN |  |  |  |  |  |
| 5 | sg_eprd_tb_si | si553013_trt_party_financials | TRT_FINANCIALS | LEFT JOIN |  |  |  |  |  |
| 6 | sg_eprd_tb_si | si553048_trt_industry | TRT_INDUSTRY | LEFT JOIN |  |  |  |  |  |
| 7 | my_eprd_tb_si | si943013_REF_CDDC_INDUSTRY_TYPE | INDUSTRY_TYPE | LEFT JOIN |  |  |  |  |  |
| 8 | sg_eprd_tb_si | si553004_trt_party_corp_profile | CORP_PROFILE | LEFT JOIN |  |  |  |  |  |
| 9 | my_eprd_tb_si | Si943006_cddc_info_company | SSM_COMPANY_INFO | LEFT JOIN |  |  |  |  |  |
| 10 | my_eprd_tb_si | si943010_cddc_info_business | SSM_BUSINESS_INFO | LEFT JOIN |  |  |  |  |  |
| 11 | my_eprd_tb_si | si943007_cddc_officer_company | SSM_DIRECTOR_INFO | LEFT JOIN |  |  |  |  |  |
| 12 | my_eprd_tb_si | Si943008_cddc_shareholder_company | SSM_SHAREHOLDER_INFO | LEFT JOIN |  |  |  |  |  |
| 13 | my_eprd_tb_si | si943009_cddc_financial_company | SSM_FINANCIAL_INFO | LEFT JOIN |  |  |  |  |  |
| 15 | sg_eprd_tb_si | si553017_trt_party_party_relationship | PARTY_RELATIONSHIP | LEFT JOIN |  |  |  |  |  |
| 16 | my_eprd_tb_si | si557001_crr_risk_rating_approval | RISK_RATING_INFO | LEFT JOIN |  |  |  |  |  |
| 17 | my_eprd_tb_si | si557005_workflow_instance_mgr | UCIF_WRKFL_ID_MAPPING | LEFT JOIN |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_hdp_tb_utl | BUSINESS_DATE_CONTROL | BUSINESS_DATE |  | CUSTOMER | Developed |  |
| 2 | `TXN_STRT_DT` | Start date of the transaction review period. | date | N | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | TRAN_START_DT |  | CUSTOMER | Developed |  |
| 3 | `TXN_END_DT` | End date of the transaction review period. | date | N | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | TRAN_END_DT |  | CUSTOMER | Developed |  |
| 4 | `RVIEW_PRD` | 12-month review period covered by the dataset. | string | N | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | TRAN_START_DT,TRAN_END_DT |  | CUSTOMER | Developed |  |
| 7 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | V_CUST_CIF_ID |  | CUSTOMER | Developed |  |
| 8 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | sg_eprd_tb_si | si553016_trt_party_local | V_UCIF_ID |  | CUSTOMER | Developed |  |
| 9 | `CUST_ID` | Customer-related attribute used for customer identification, profiling, or assessment. | string | N | my_eprd_td_hdp_transit | cust_mo_snap | CUST_ID |  | CUSTOMER | Developed |  |
| 10 | `NM` | Customer full name. | string | N | sg_eprd_tb_si | si553014_trt_party_global | V_REGD_CUST_NAME |  | CUSTOMER | Developed |  |
| 11 | `PRTY_CLAS` | Customer type indicator (I = Individual, O = Organization). | string | N | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | V_PARTY_CLASS |  | CUSTOMER | Developed |  |
| 12 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | WORKFLOW_ID |  | CUSTOMER | Developed |  |
| 13 | `WRKF_TYPE` | Workflow type associated with the customer review process. | string | N | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | V_WORKFLOW_TYPE |  | CUSTOMER | Developed |  |
| 14 | `WRKF_CRT_DT` | Date the workflow was created. | date | N | my_eprd_tb_si | SI943002_CDDC_AAR_CASE_GCIF | WORKFLOW_CREATE_DT |  | CUSTOMER | Developed |  |
| 15 | `IDSTRY_CD` | Code representing the industry type. | string | N | sg_eprd_tb_si | si553016_trt_party_local | V_INDUSTRY_CODE |  |  |  |  |
| 16 | `IDSTRY_DESC` | Industry description associated with customer's industry code. | string | N | sg_eprd_tb_si | si553048_trt_industry | V_INDUSTRY_DESC |  |  |  |  |
| 17 | `IDSTRY_TYPE` | Industry category based on customer's industry code. | string | N | sg_eprd_tb_si | si943013_REF_CDDC_INDUSTRY_TYPE | INDUSTRY_TYPE |  |  |  |  |
| 18 | `FINAL_AL` | Subcategory of customer risk rating with regards to money laudering exposure. | string | N | sg_eprd_tb_si | si553016_trt_party_local | V_FINAL_AL |  |  |  |  |
| 19 | `LEGAL_STRC` | Organization's legal structure. | string | N | sg_eprd_tb_si | si553014_trt_party_global | V_LEGAL_STRUCTURE |  |  |  |  |
| 20 | `ORG_SIZE` | Organization size category. | string | N | sg_eprd_tb_si | si553004_trt_party_corp_profile | V_ORG_SIZE |  |  |  |  |
| 21 | `INC_DT` | Organization's incorporated date. | date | N | my_eprd_vr_fcc_cdd <br>/ sg_eprd_tb_si | si553014_trt_party_global/si943010_cddc_info_business/ | INCORP_DT / d_incorporation_date |  |  |  |  |
| 22 | `EXP_DT` | Organization's id expiry date. | date | N | my_eprd_vr_fcc_cdd | si943010_cddc_info_business | EXPIRY_DT |  |  |  |  |
| 23 | `EXP_DT_UPDT_DT` | Experian data update date. | date | N | my_eprd_vr_fcc_cdd | si943010_cddc_info_business | UPDATE_DT |  |  |  |  |
| 24 | `STS` | Organization status | string | N | my_eprd_vr_fcc_cdd | si943010_cddc_info_business/Si943006_cddc_info_company | STATUS |  |  |  |  |
| 25 | `NOB` | Organization's nature of business. | string | N | my_eprd_vr_fcc_cdd | si943010_cddc_info_business/Si943006_cddc_info_company | NATURE_OF_BUSINESS |  |  |  |  |
| 26 | `FIN_YE` | Organization's financial info year end date (applicable for experian data only) | date | N | my_eprd_vr_fcc_cdd | si943009_cddc_financial_company | FINANCIAL_YEAR_END |  |  |  |  |
| 27 | `AST` | Organization's annual revenue. | decimal(18,6) | N | my_eprd_vr_fcc_cdd / sg_eprd_tb_si | si943009_cddc_financial_company / si553013_trt_party_financials | revenue / n_annual_sales_turnover |  |  |  |  |
| 28 | `PAIDUP_CAP` | Organization's paid up capital. | decimal(18,6) | N | my_eprd_vr_fcc_cdd / sg_eprd_tb_si | si943009_cddc_financial_company / si553013_trt_party_financials | paidup_capital / n_paidup_capital |  |  |  |  |
| 29 | `N_DRCTRS` | Organization's number of directors. | int | N | my_eprd_vr_fcc_cdd / sg_eprd_tb_si | si943007_cddc_officer_company / si553017_trt_party_party_relationship | n_directors / v_prim_pty_ucif_id, v_sec_pty_ucif_id, v_relation_type |  |  |  |  |
| 30 | `SNGL_CP_IND` | Indicator showing if organization has a single controller. (ie. sole director who is also the sole shareholder) | tinyint | N | my_eprd_vr_fcc_cdd / sg_eprd_tb_si |  |  |  |  |  |  |

**Business logic**

`RVIEW_PRD`

```sql
CONCAT_WS(
        ' - ',
        CAST(TRAN_START_DT AS STRING),
        CAST(TRAN_END_DT AS STRING)
    ) AS RVIEW_PRD
```

`INC_DT`

```sql
COALESCE(INCORP_DT, D_INCORPORATION_DATE)
```

`AST`

```sql
COALESCE(revenue, N_ANNUAL_SALES_TURNOVER)
```

`PAIDUP_CAP`

```sql
COALESCE(PAIDUP_CAPITAL, N_PAIDUP_CAPITAL)
```

`N_DRCTRS`

```sql
SELECT COALESCE(EXPERIAN_INFO.n_directiors, REDW.n_directors)
FROM EXPERIAN_INFO LEFT JOIN 
(
SELECT  v_prim_pty_ucif_id as ucif , COUNT(disintct v_sec_pty_ucif_id) as n_directors
FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a 
WHERE v_relation_type_cd = 'EXDR'
GROUP BY v_prim_pty_ucif_id
) REDW
ON EXPERIAN_INFO.ucif = REDW.ucif
```

### 2.2 ENT_CUST_ACCT_REL_DLY_SNAP

- **Description:** List of customers under review, their product holding information and account level information.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Updated by:** See mun
- **Update date:** 2026-12-21

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | CUST_INFO | Base Source | N/A | Customer workflow population | N/A | cust_info.year = business_date_key AND cust_info.month = business_date_key AND cust_info.day = business_date_key | Driving source; build partition variables preserved exactly as supplied |
| 2 | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT | LEFT JOIN | CUST_INFO | ACCT_ID | cust_info.cust_id = acct.prmry_cust_id | me_dt | Monthly account snapshot subquery |
| 3 | my_eprd_td_hdp_transit | PROD_MO_SNAP | PROD | LEFT JOIN | CUST_INFO | PROD_ID | acct.prod_id = prod.prod_id | me_dt | Nested inside rl subquery; customer-name preparation uses TRIM, COALESCE, UPPER, REGEXP_REPLACE and SUBSTR; |
| 4 | my_eprd_vr_fcc_cdd | CDD_MO_ACCT_BAL | Balance | LEFT JOIN | CUST_INFO | ACCT_ID | cust_info.cust_id = balance.acct_id |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | CAL_DT |  | CUSTOMER_ACCOUNT | Developed |  |
| 2 | `ME_DT` | Date associated with the specified business event or activity. | date | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ME_DT |  | CUSTOMER_ACCOUNT | Developed |  |
| 3 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | GCIF |  | CUSTOMER_ACCOUNT | Developed |  |
| 4 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | UCIF |  | CUSTOMER_ACCOUNT | Developed |  |
| 5 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | WRKF_ID |  | CUSTOMER_ACCOUNT | Developed |  |
| 6 | `ACCT_ID` | Unique account identifier. | bigint | Y | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_ID |  | CUSTOMER_ACCOUNT | Developed |  |
| 7 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_NUM |  | CUSTOMER_ACCOUNT | Developed |  |
| 8 | `ACCT_TYPE` | Account type. | string | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_TYPE |  | CUSTOMER_ACCOUNT | Developed |  |
| 9 | `ACCT_SUB_TYPE` | Account sub-type classification. | string | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_SUB_TYPE |  | CUSTOMER_ACCOUNT | Developed |  |
| 10 | `ACCT_STS` | Account status. | string | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_STS |  | CUSTOMER_ACCOUNT | Developed |  |
| 11 | `ACCT_CLSD_IND` | Indicator showing whether account is closed or not. | tinyint | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_CLSD_IND |  | CUSTOMER_ACCOUNT | Developed |  |
| 12 | `ACCT_CLSD_DT` | Date where the account is closed. | date | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_CLSD_DT |  | CUSTOMER_ACCOUNT | Developed |  |
| 13 | `ACCT_OPND_DT` | Account opened date. | date | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | ACCT_OPND_DT |  | CUSTOMER_ACCOUNT | Developed |  |
| 14 | `ACCT_AGE_DAYS` | Number of days since account opening (as of txn_end_dt). | int | N | my_eprd_td_hdp_transit / my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | ACCT_OPND_DT / ACCT_CLSD_DT / TRAN_END_DT |  | CUSTOMER_ACCOUNT | Developed |  |
| 15 | `PROD_ID` | Product ID. | string | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP | PROD_ID |  | CUSTOMER_ACCOUNT | Developed |  |
| 16 | `PROD_LVL4_DESC` | Product level 4 description | string | N | my_eprd_td_hdp_transit | PROD_MO_SNAP | PROD_LEVEL4_DESC |  |  |  |  |
| 17 | `PROD_LVL5_DESC` | Product level 5 description. | string | N | my_eprd_td_hdp_transit | PROD_MO_SNAP | PROD_LEVEL5_DESC |  |  |  |  |
| 18 | `CURR_BAL_AMT` | Account balance amount. | decimal(18,6) | N | my_eprd_td_hdp_transit | MO_ACCT_BAL | BAL_OUTST_GLOBL_AMT |  |  |  |  |
| 19 | `ANL_ADB` | Account annual average daily balance amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | MO_ACCT_BAL | AVG_BAL_OUT_GLOBL_AMT |  |  |  |  |
| 20 | `PROD_HLDNG_TYPE` | Account category (CASA, Non CASA, No product holding) | string | N | my_eprd_td_hdp_transit | ACCT_MO_SNAP/MO_ACCT_BAL | PROD_LEVEL4_DESC / PROD_LEVEL5_DESC / BAL_OUTST_GLOBL_AMT |  |  |  |  |
| 21 | `ACCT_INCL_IND` | Indicator to show if account should be included for AAR evaluation, exclude if account's closed date is before the start date of transaction review period. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | PROD_LEVEL4_DESC / PROD_LEVEL5_DESC / ACCT_CLSD_DT/ CURR_BAL_AMT / TXN_STRT_DT |  |  |  |  |

**Business logic**

`ACCT_AGE_DAYS`

```sql
CASE
        WHEN COALESCE(
            DATEDIFF(
                acct.acct_clsd_dt,
                acct.acct_opnd_dt
            ),
            DATEDIFF(
                cust_info.tran_end_dt,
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
                cust_info.tran_end_dt,
                acct.acct_opnd_dt
            )
        )
    END
```

`ANL_ADB`

```sql
AVG(AVG_BAL_OUT_GLOBL_AMT)
```

`PROD_HLDNG_TYPE`

```sql
CASE  WHEN (b.prod_level4_desc in ('Savings', 'Current Account', 'OD') AND b.acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT') THEN 'CASA'
WHEN b.prod_level4_desc = 'Term Deposits' AND (bal_outst_globl_amt = 0 OR bal_outst_globl_amt is null)
THEN 'Term Deposits without balance' 
WHEN TRIM(b.prod_level5_desc) in ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards') OR (b.prod_level4_desc = 'Term Deposits' AND bal_outst_globl_amt > 0) THEN 'Non CASA'
WHEN acct_num is null THEN 'No product holding'
ELSE 'Other products'"
```

`ACCT_INCL_IND`

```sql
CASE  WHEN (prod.prod_level4_desc != 'Term Deposits' AND (acct_clsd_dt is null OR acct_clsd_dt > TXN_STRT_DT) ) OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal_outst_globl_amt, 0) > 0)
 THEN 1 ELSE 0
```

### 2.3 ENT_ACCT_REV_REF

- **Description:** Reference table containing the list of accounts under review and the corresponding month-end dates covering the complete 12-month review period
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Monthly
- **Updated by:** See mun
- **Update date:** 2026-12-21

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CUST_ACCT | Base Source | N/A | CUSTOMER account workflow population | N/A | year,month,day |  |
| 2 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | CUST_PRFL | LEFT JOIN | CUST_ACCT | UCIF | CUST_ACCT.ucif = CUST_PEFL.ucif | year,month,day |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CAL_DT | Direct Mapping |  | Developed |  |
| 2 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | WRKF_ID | Direct Mapping |  | Developed |  |
| 3 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | GCIF | Direct Mapping |  | Developed |  |
| 4 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | UCIF | Direct Mapping |  | Developed |  |
| 6 | `RVIEW_PRD` | 12-month review period covered by the dataset. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | RVIEW_PRD | Direct Mapping |  | Developed |  |
| 7 | `ACCT_ID` | Unique account identifier | bigint | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | ACCT_ID | Direct Mapping |  | Developed |  |
| 8 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | ACCT_NUM | Direct Mapping |  | Developed |  |
| 11 | `RVIEW_MO` | Review_month | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | TXN_STRT_DT, TXN_END_DT | Date Generation / Derivation |  | Developed |  |
| 12 | `TXN_YR` | Transaction review year derived from the generated monthly review date (me_dt). | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | TXN_STRT_DT, TXN_END_DT | Date Generation / Derivation |  | Developed |  |
| 13 | `TXN_MO` | Transaction review month derived from the generated monthly review date (me_dt). | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | TXN_STRT_DT, TXN_END_DT | Date Generation / Derivation |  | Developed |  |

**Business logic**

`CAL_DT`

```sql
Select cal_dt directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP.
```

`WRKF_ID`

```sql
Select wrkf_id directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP.
```

`GCIF`

```sql
Select gcif directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP.
```

`UCIF`

```sql
Select ucif directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP.
```

`RVIEW_PRD`

```sql
Select RVIEW_PRD directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP.
```

`ACCT_ID`

```sql
Select acct_id directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP. Used downstream to join mo_acct_bal and mo_acct_lmt.
```

`ACCT_NUM`

```sql
Select acct_num directly from dataiku_db.CUST_ACCT_REL_DLY_SNAP.
```

`RVIEW_MO`

```sql
Generate one monthly date for every month in the account review period:
EXPLODE(
    SEQUENCE(
        TRUNC(CAST(tran_start_dt AS DATE), 'MM'),
        TRUNC(CAST(tran_end_dt AS DATE), 'MM'),
        INTERVAL 1 MONTH
    )
) AS me_dt
Then derive DATE_FORMAT(me_dt, 'yyyy-MM') AS RVIEW_MO
```

`TXN_YR`

```sql
Generate me_dt using EXPLODE(SEQUENCE(TRUNC(CAST(tran_start_dt AS DATE), 'MM'), TRUNC(CAST(tran_end_dt AS DATE), 'MM'), INTERVAL 1 MONTH)), then derive DATE_FORMAT(me_dt, 'yyyy') AS tran_year. Used for joining with mo_acct_bal and mo_acct_lmt.
```

`TXN_MO`

```sql
Generate me_dt using EXPLODE(SEQUENCE(TRUNC(CAST(tran_start_dt AS DATE), 'MM'), TRUNC(CAST(tran_end_dt AS DATE), 'MM'), INTERVAL 1 MONTH)), then derive DATE_FORMAT(me_dt, 'MM') AS tran_month. Used for joining with mo_acct_bal and mo_acct_lmt.
```

### 2.4 ENT_DV_TXN_DTL

- **Description:** 12 months CASA transaction information for CASA accounts under review.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Updated by:** See mun
- **Update date:** 2026-12-21

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CUST_ACCT | Base Source | N/A | ACCT_NUM | N/A |  |  |
| 2 | my_eprd_tb_si | si100001_cbs_medtl | MEDTL | INNER JOIN | CUST_ACCT | ACCT_NUM | cust_acct.acct_num = medtl.jacct |  |  |
| 3 | my_eprd_tb_utl | tran_ref_core | TRAN_REF | LEFT JOIN | MEDTL | src_chnl_cd, tran_cd, prod_type | ON medtl.trans_source_code = tran_ref.src_chnl_cd<br>AND medtl.external_trans_code = tran_ref.tran_cd<br>AND medtl.product = tran_ref.prod_type |  |  |
| 4 | my_eprd_tb_si | si106006_svg_safjrn | SVG | LEFT JOIN | CUST_ACCT | N/A | N/A |  |  |
| 5 | my_eprd_tb_si | si943004_ref_fcc_sensitive_kw | SENSITIVE KEYWORD | CROSS JOIN |  | YEAR + MONTH + DAY | a.year = latest.year AND a.month = latest.month AND a.day = latest.day |  |  |
| 6 | my_eprd_tb_si | si943001_ref_fcc_bank_origin_txn_code | BANK_ORIGIN_CODE | LEFT JOIN | MEDTL, SVG | TRAN_CD, JCODE | MEDTL.external_trans_code = bank_origin_code.tran_cd<br>SVG.jcode = bank_origin_code.tran_cd |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CAL_DT | Direct Mapping | TRANSACTION | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | GCIF | Direct Mapping | TRANSACTION | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | UCIF | Direct Mapping | TRANSACTION | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | WRKF_ID | Direct Mapping | TRANSACTION | Developed |  |
| 5 | `RVIEW_MO` | Review_month | string | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TXN_DT | Derivation | TRANSACTION | Developed |  |
| 6 | `TXN_ID` | Transaction_id | bigint | Y | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | TRAN_SRC_CD_ID | Standardisation | TRANSACTION | Developed |  |
| 7 | `TXN_DT` | Date associated with the specified business event or activity. | date | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JDATE / PROCESS_DATE | Standardisation | TRANSACTION | Developed |  |
| 8 | `TXN_DTTM` | Date time associated with the specified business event or activity. | timestamp | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JDATE+JTIME / PROCESS_DATE+PROCESS_TIME | Standardisation | TRANSACTION | Developed |  |
| 9 | `CHNL` | Channel (CURRENT or SAVING). | string | N | my_eprd_tb_fcc_cdd | si106006_svg_safjrn / si100001_cbs_medtl |  | Constant / Classification | TRANSACTION | Developed |  |
| 10 | `ACCT_NUM` | Account number associated with the customer. | string | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JACCT / ACCT_NUMBER | Standardisation | TRANSACTION | Developed |  |
| 11 | `CNTPTY` | Counterparty involved in the transaction | string | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JSDRNAME / COUNTERPARTY_NAME | Standardisation | TRANSACTION | Developed |  |
| 12 | `DR_CR_IND` | Transaction direction indicator (C/D). | string | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JCID / TRANS_TYPE_CODE | Standardisation | TRANSACTION | Developed |  |
| 13 | `TXN_CAT` | Transaction category | string | N | my_eprd_tb_si / my_eprd_tb_utl | si106006_svg_safjrn / tran_ref_core | JTCDESC / TRAN_DESC | Lookup / Standardisation | TRANSACTION | Developed |  |
| 14 | `TXN_DESC` | Transaction description text | string | N | my_eprd_tb_si / my_eprd_tb_utl | si106006_svg_safjrn / si100001_cbs_medtl / tran_ref_core | JSDRNAME/OTH_PYMT_DTLS+ RECIPIENT_REF+SERIAL_NUMBER | Derivation | TRANSACTION | Developed |  |
| 15 | `AMT` | Transaction amount | decimal(18,6) | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JTAMT / AMOUNT | Standardisation | TRANSACTION | Developed |  |
| 16 | `STATUTORY_PAY_IND` | Indicator that transaction description contains statutory payment keywords | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC, CNTPTY | Flagging | TRANSACTION | Developed |  |
| 17 | `QR_CASH_IND` | Indicator that transaction is related to QR cash rewards | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC | Flagging | TRANSACTION | Developed |  |
| 18 | `AMANAH_SAHAM_IND` | Indicator that transaction is related to Amanah Saham | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC, CNTPTY | Flagging | TRANSACTION | Developed |  |
| 19 | `FRGN_TXN_IND` | Indicator that transaction is identified as a foreign transfer transaction | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC, CNTPTY, TXN_CAT | Flagging | TRANSACTION | Developed |  |
| 20 | `SENS_GMBL_MAN_IND` | Indicator that transaction contains illegal gambling keywords. | tinyint | N | my_eprd_tb_si | si943004_ref_fcc_sensitive_kw | CATEGORY / SENSITIVE_KEYWORDS | Flagging | TRANSACTION | Developed |  |
| 21 | `SENS_GMBL_MAN_KYWD` | Illegal gambling keyword detected from TXN_DESC. | string | N | my_eprd_tb_si | DV_TXN_DTL | TXN_DESC |  |  |  |  |
| 22 | `SENS_LEGAL_GMBL_CNTPTY_MAN_IND` | Indicator that transaction is with a legal gambling counterparty. | tinyint | N | my_eprd_tb_si | si943004_ref_fcc_sensitive_kw | CATEGORY / SENSITIVE_KEYWORDS |  |  |  |  |
| 23 | `SMALL_TXN_IND` | Indicator that credit transaction amount is below RM100 | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | AMT | Flagging | TRANSACTION | Developed |  |
| 24 | `BANK_INIT_MAN_IND` | Indicator that transaction matches bank initiated transaction code. | tinyint | N | my_eprd_tb_si | si943001_ref_fcc_bank_origin_txn_code | TRAN_CD | Flagging | TRANSACTION | Developed |  |
| 25 | `BANK_INIT_MAN_DESC` | Bank initiated transaction category. | string | N | my_eprd_tb_si | si943001_ref_fcc_bank_origin_txn_code | TRAN_DESC |  |  |  |  |
| 26 | `REVERSAL_CD` | Reversal code from CBS table. | tinyint | Y | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | 'NULL'/ REVERSAL_CODE |  |  |  |  |
| 27 | `REVERSAL_IND` | Indicator that transaction has been reversed. | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | REVERSAL_CD |  |  |  |  |
| 28 | `MONETARY_TXN_IND` | Indicator that transaction is not ordinary monetary transactions | tinyint | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | TXN_TYPE_CD |  |  |  |  |
| 29 | `INTRNL_TFR_DESC_IND` | Indicator that transaction contains keywords that indicate its a transaction between accounts from the same owner. | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC |  |  |  |  |
| 30 | `PASSTHROUGH_TXN_CAT_INCL_IND` | Indicator that transaction category to be included for passthrough account business rule analysis. | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 31 | `NEW_ACCT_CR_TXN_CAT_INCL_IND` | Indicator that transaction should be included for new account transaction business rule analysis. | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 32 | `UTIL_DR_IND` | Indicator that transaction is a utilities-related debit | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC |  |  |  |  |
| 33 | `BR10_DR_TXN_CAT_INCL_IND` | Indicator that transaction should be included for business rule 10 pass through account analysis. | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 34 | `CASH_WDRW_IND` | Indicator that transaction contains cash withdrawal keywords | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 35 | `CASH_DEP_IND` | Indicator that transaction contains cash deposit keywords | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 36 | `ABNML_CR_TXN_CAT_INCL_IND` | Indicator that transaction should be included for excessive credit annual sales turnover ratio business rules analysis. | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 37 | `INV_DESC_IND` | Indicator that transaction contains investment keywords | tinyint | N | my_eprd_tb_fcc_cdd | DV_TXN_DTL | TXN_DESC |  |  |  |  |
| 38 | `REMT_JOIN_KEY` | Join key with remittance tables. | string | N | my_eprd_tb_si | si106006_svg_safjrn / si100001_cbs_medtl | JDESC/SERIAL_NUMBER |  |  |  |  |

**Business logic**

`GCIF`

```sql
SQL:
cust_acct.gcif AS gcif

Explanation:
Directly carries gcif from the build-date customer-account snapshot into every matched transaction row.
```

`UCIF`

```sql
SQL:
cust_acct.ucif AS ucif

Explanation:
Directly carries ucif from the build-date customer-account snapshot into every matched transaction row.
```

`WRKF_ID`

```sql
SQL:
cust_acct.workflow_id AS workflow_id

Explanation:
Directly carries workflow_id from the build-date customer-account snapshot into every matched transaction row.
```

`RVIEW_MO`

```sql
SQL:
DATE_FORMAT(tran_dt, 'yyyy-MM') AS review_month

Explanation:
Derives the calendar year-month from the standardised transaction date after both source branches have been aligned.
```

`TXN_ID`

```sql
SQL:
-- SVG: svg.tran_src_cd_id AS transaction_id
-- CBS: medtl.tran_src_cd_id AS transaction_id

Explanation:
Maps the source transaction identifier from the applicable source branch into one common output column.
```

`TXN_DT`

```sql
SQL:
-- SVG
CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE) AS tran_dt
-- CBS
process_date AS tran_dt

Explanation:
Converts SVG JDATE from DDMMYY text to a date; CBS PROCESS_DATE is already used as the transaction date.
```

`TXN_DTTM`

```sql
SQL:
-- SVG
CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT(jdate,' ',jtime),'ddMMyy HHmmss')) AS TIMESTAMP) AS transaction_datetime
-- CBS
CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(CONCAT_WS(' ',CAST(process_date AS STRING),LPAD(CAST(process_time AS STRING),6,'0')),'yyyy-MM-dd HHmmss'),'yyyy-MM-dd HH:mm:ss') AS TIMESTAMP) AS transaction_datetime

Explanation:
Builds one timestamp for transaction ordering. SVG combines JDATE and JTIME; CBS combines PROCESS_DATE with a zero-padded six-digit PROCESS_TIME.
```

`CHNL`

```sql
SQL:
-- SVG: 'SAVING' AS channel
-- CBS: 'CURRENT' AS channel

Explanation:
Labels each UNION ALL branch so downstream users can identify the originating transaction source.
```

`ACCT_NUM`

```sql
SQL:
-- SVG: base.jacct AS acct_num
-- CBS: CAST(base.acct_number AS STRING) AS acct_num

Explanation:
Standardises the source account number into ACCT_NUM. SVG uses JACCT; CBS casts ACCT_NUMBER to string. This is the account key used to attach transactions to the customer-account snapshot.
```

`CNTPTY`

```sql
SQL:
-- SVG: svg.jsdrname AS counterparty
-- CBS: medtl.counterparty_name AS counterparty

Explanation:
Standardises source counterparty names into one output field.
```

`DR_CR_IND`

```sql
SQL:
-- SVG: svg.jcid AS dr_cr_ind
-- CBS: CASE WHEN trans_type_code IN (1,2) THEN 'D' WHEN trans_type_code IN (3,4) THEN 'C' ELSE NULL END AS dr_cr_ind

Explanation:
Uses SVG JCID directly. For CBS, translates transaction type codes 1-2 to debit and 3-4 to credit.
```

`TXN_CAT`

```sql
SQL:
-- SVG: svg.jtcdesc AS transaction_category
-- CBS: tran_ref.tran_desc AS transaction_category

Explanation:
Uses the SVG transaction description directly. For CBS, obtains the category by left joining TRAN_REF_CORE on source channel code, external transaction code, and product type.
```

`TXN_DESC`

```sql
SQL:
-- SVG
UPPER(CONCAT_WS(' ', jdesc, jpymtdtl, jcustref)) AS txn_desc
-- CBS
UPPER(CONCAT_WS(' ', oth_pymt_dtls, recipient_ref, serial_number ) AS txn_desc

Explanation:
Constructs a searchable uppercase narrative. SVG combines transaction description, amount, counterparty, payment details and customer reference. CBS combines the reference description, amount and source description.
```

`AMT`

```sql
SQL:
-- SVG: svg.jtamt AS amt
-- CBS: medtl.amount AS amt

Explanation:
Standardises the source transaction amount into AMT.
```

`STATUTORY_PAY_IND`

```sql
CASE WHEN txn_desc RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'  OR cntpty RLIKE '\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME)\\b'   THEN 1  ELSE 0
```

`QR_CASH_IND`

```sql
CASE WHEN txn_desc RLIKE 'QR CASH REWARDS' THEN 1  ELSE 0
```

`AMANAH_SAHAM_IND`

```sql
CASE WHEN txn_desc RLIKE 'AMANAH SAHAM'  OR cntpty RLIKE 'AMANAH SAHAM' THEN 1  ELSE 0
```

`FRGN_TXN_IND`

```sql
CASE WHEN txn_desc RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b' OR txn_cat RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b' OR cntpty RLIKE '\\b(TT IN|TT CREDIT|INWARD TT|FOREIGN TT|SWIFT TRANSFER|WESTERN UNION|MONEYGRAM|MERCHANTRADE|REMIT|WISE)\\b' THEN 1  ELSE 0
```

`SENS_GMBL_MAN_IND`

```sql
SQL:
CASE WHEN sk_p.gambling_pattern IS NOT NULL AND tran_desc RLIKE sk_p.gambling_pattern THEN 1 ELSE 0 END

Explanation:
Uses the latest sensitive-keyword partition and only keywords where CATEGORY = Illegal Gambling. Nonblank values are uppercased, collected into a pipe-delimited regex, and applied to each transaction narrative.
```

`SMALL_TXN_IND`

```sql
SQL:
-- SVG: CASE WHEN amt<100 THEN 1 ELSE 0 END
-- CBS: CASE WHEN amt<100 THEN 1 ELSE 0 END

Explanation:
Flags transactions below 100. The CBS branch restricts the flag to positive credit transactions; the SVG branch applies only the amount threshold.
```

`BANK_INIT_MAN_IND`

```sql
CASE WHEN bank_origin_code.tran_cd IS NOT NULL THEN 1 ELSE 0
```

`REVERSAL_IND`

```sql
CASE WHEN REVERSAL_CD != 0 OR REVERSAL_CD IS NOT NULL THEN 1 ELSE 0
```

`MONETARY_TXN_IND`

```sql
CBS: CASE WHEN trans_type_code in ('1', '3') THEN 1 ELSE 0 END
```

`INTRNL_TFR_DESC_IND`

```sql
CASE  WHEN TXN_DESC RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'  THEN 1 ELSE 0
```

`PASSTHROUGH_TXN_CAT_INCL_IND`

```sql
CASE  WHEN TXN_CAT IN  (     'WITHDRAWAL/FASTCASH' , 'ATM WITHDRAWAL' , 'CARDLESS WITHDRAWAL' , 'CASH WITHDRAWAL'  , 'MISC CASH WITHDRAWAL' , 'TRANSFER FR A/C' , 'INWARD CLEARING CHQ DEBIT', 'CDM CASH DEPOSIT'  , 'TRANSFER TO A/C' , 'INTER-BANK PAYMENT INTO A/C' , 'CLEARING CHQ DEP' , 'HOUSE CHEQUE DEPOSIT' , 'CMS - CR PYMT MARS' , 'CASH WITHDRAWAL'  , 'TRANSFER FROM A/C' , 'IBK FUND TFR FR A/C' , 'FUND TRANSFER TO A/C' , 'TRANSFER TO A/C' , 'IBK FUND TFR TO A/C' , 'CLEARING CHQ DEP' ,  'HOUSE CHQ DEPOSIT'  )  THEN 1 ELSE 0
```

`NEW_ACCT_CR_TXN_CAT_INCL_IND`

```sql
CASE WHEN txn_cat IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS') THEN 1 ELSE 0
```

`UTIL_DR_IND`

```sql
CASE WHEN dr_cr_ind = 'D' --review AND (TRIM(UPPER(txn_desc)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b'  OR TRIM(UPPER(TXN_CAT)) RLIKE '\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\b' )  THEN 1 ELSE 0
```

`BR10_DR_TXN_CAT_INCL_IND`

```sql
CASE WHEN TRIM(UPPER(TXN_CAT)) RLIKE '\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\b' THEN 1 ELSE 0
```

`CASH_WDRW_IND`

```sql
CASE WHEN TRIM(UPPER( txn_cat) ) IN ('CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL', 'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL') THEN 1 LESE 0
```

`CASH_DEP_IND`

```sql
CASE  WHEN TXN_CAT = 'CDM CASH DEPOSIT' THEN 1  ELSE 0
```

`ABNML_CR_TXN_CAT_INCL_IND`

```sql
CASE  WHEN TXN_CAT IN ('CASH DEPOSIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS - CR PYMT MARS') THEN 1  ELSE 0
```

`INV_DESC_IND`

```sql
CASE  WHEN TXN_DESC RLIKE '\\b(RENTAL|SWEEP CREDIT|FD PROFIT|FD EARNED|TAX REFUND|REPO|OWN FUND TRANSFER|BOOK TRANSFER TO OWN|DIVIDEND PAID|DISBURSEMENT|CREDIT ADVICE|MISC NON CASH CREDIT|INTEREST PAID|PROFIT PAID|COLLECTION A/C|INVESTMENT)\\b'   THEN 1  ELSE 0
```

### 2.5 ENT_DLY_ACCT_TXN_SUM

- **Description:** 12 months CASA transaction  aggregated at daily account level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **Updated by:** BRIDGET
- **Update date:** 2026-10-01

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | txn | BASE SOURCE | N/A |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | cust | LEFT JOIN | UCIF | txn.ucif = cust.ucif |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | CAL_DT | Base / Grouping | DAILY TRANSACTION | Developed |  |
| 2 | `TXN_DT` | Date associated with the specified business event or activity. | date | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TXN_DT | Base / Grouping | DAILY TRANSACTION | Developed |  |
| 3 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | GCIF | Base / Grouping | DAILY TRANSACTION | Developed |  |
| 4 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | UCIF | Base / Grouping | DAILY TRANSACTION | Developed |  |
| 5 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | WRKF_ID | Base / Grouping | DAILY TRANSACTION | Developed |  |
| 6 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | ACCT_NUM | Base / Grouping | DAILY TRANSACTION | Developed |  |
| 7 | `IDSTRY_TYPE` | Industry category based on customer's industry code. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | IDSTRY_TYPE |  |  |  |  |
| 8 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | LEGAL_STRC |  |  |  |  |
| 9 | `ORG_SIZE` | Organization size category. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | ORG_SIZE |  |  |  |  |
| 10 | `DLY_CR_AMT` | Total credit transaction amount for the account on the transaction date | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | AMT, DR_CR_IND | Aggregation | DAILY TRANSACTION | Developed | Base |
| 11 | `DLY_CR_CNT` | Total number of credit transactions for the account on the transaction date | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | DR_CR_IND | Aggregation | DAILY TRANSACTION | Developed | Base |
| 12 | `DLY_DR_AMT` | Total debit transaction amount for the account on the transaction date | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | AMT, DR_CR_IND | Aggregation | DAILY TRANSACTION | Developed | Base |
| 13 | `DLY_DR_CNT` | Total number of debit transactions for the account on the transaction date | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | DR_CR_IND | Aggregation | DAILY TRANSACTION | Developed | Base |
| 14 | `DLY_SMALL_GMBL_CR_CNT` | Total number of small credit transactions that has gambling keywords | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | DR_CR_IND, SMALL_TXN_IND | Aggregation | DAILY TRANSACTION | Developed | Rule 18 |
| 15 | `DLY_G10_GMBL_CR_IND` | Indicator that account has more than 10 small credit transactions with gambling keyword on txn_dt. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | DLY_SMALL_GMBL_CR_CNT | Threshold / Flagging | DAILY TRANSACTION | Developed | Rule 18 |
| 16 | `SENS_GMBL_KYWD_LIST` | List of gambling keywords that got hit. | string | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | sens_gmbl_kywd |  |  |  |  |
| 17 | `BR6_DLY_CLEAN_CR_THRSH` | Threshold credit amount applicable for Business Rule 6- Pass through account with low ADB. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | INDUSTRY_TYPE, V_LEGAL_STRUCTURE |  |  |  |  |
| 18 | `BR6_DLY_CLEAN_CR_AMT` | Total filtered credit amount applicable for Business Rule 6- Passthrough account with low ADB. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR6_TXN_DESC_EXL_IND, BR6_TXN_CAT_INCL_IND | Aggregation |  |  |  |
| 19 | `BR6_DLY_CLEAN_DR_AMT` | Total filtered debit amount applicable for Business Rule 6- Passthrough account with low ADB. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR6_TXN_DESC_EXL_IND, BR6_TXN_CAT_INCL_IND | Aggregation |  |  |  |
| 20 | `BR6_DLY_CLEAN_DR_CR_RATIO` | Ratio of total filtered debit amount and total filtered credit amount applicable for Business Rule 6 - Passthrough account with low ADB | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR6_DLY_CLEAN_CR_AMT, BR6_DLY_CLEAN_DR_AMT |  |  |  |  |
| 21 | `BR6_DLY_PASSTHROUGH_IND` | Indicator showing if account is flagged under business rule 6- passthrough account with low ABD. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR6_DLY_CLEAN_CR_THRESHOLD, BR6_DLY_CLEAN_CR_AMT, BR6_DLY_CLEAN_DR_CR_RATIO |  |  |  |  |
| 22 | `BR8_DLY_CLEAN_CR_AMT` | Total filtered credit amount applicable for Business Rule 8 - Excessive credit amount for newly incorporated organizations. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR8_CR_INCL_IND |  |  |  |  |
| 23 | `BR10_DLY_CLEAN_CR_THRSH` | Threshold credit amount applicable for Business Rule 10- Pass through account or excessive cash withdrawal | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | V_ORG_SIZE, V_LEGAL_STRUCTURE, INDUSTRY_DESC |  |  |  |  |
| 24 | `BR10_DLY_CLEAN_CR_AMT` | Total filtered credit amount applicable for Business Rule 10- Passthrough account or excessive cash withdrawal. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | STATUTORY_PAY_DESC_IND, STATUTORY_PAY_CNTPTY_IND |  |  |  |  |
| 25 | `BR10_DLY_CLEAN_DR_AMT` | Total filtered debit amount applicable for Business Rule 10- Passthrough account or excessive cash withdrawal | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR10_DR_TXN_DESC_EXCL_IND, BR10_DR_TXN_CAT_INCL_IND, STATUTORY_PAY_DESC_IND, STATUTORY_PAY_CNTPTY_IND |  |  |  |  |
| 26 | `BR10_DLY_CLEAN_DR_CR_RATIO` | Ratio of total filtered debit amount and total filtered credit amount applicable for Business Rule 10 - Passthrough account with excessive cash withdrawal. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR10_DLY_CLEAN_CR_AMT, BR10_DLY_CLEAN_DR_AMT |  |  |  |  |
| 27 | `BR10_PASSTHROUGH_IND` | Indicator showing if account is flagged under business rule 10- passthrough account or excessive cash withdrawal. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | BR10_DLY_CLEAN_CR_THRESHOLD, BR10_DLY_CLEAN_CR_AMT, BR10_DLY_CLEAN_DR_CR_RATIO |  |  |  |  |

**Business logic**

`CAL_DT`

```sql
Direct Mapping
```

`TXN_DT`

```sql
Direct Mapping
```

`GCIF`

```sql
Direct Mapping
```

`UCIF`

```sql
Direct Mapping
```

`WRKF_ID`

```sql
Direct Mapping
```

`ACCT_NUM`

```sql
Direct Mapping
```

`IDSTRY_TYPE`

```sql
Direct Mapping
```

`LEGAL_STRC`

```sql
Direct Mapping
```

`ORG_SIZE`

```sql
Direct Mapping
```

`DLY_CR_AMT`

```sql
SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END)
```

`DLY_CR_CNT`

```sql
SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)
```

`DLY_DR_AMT`

```sql
SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END)
```

`DLY_DR_CNT`

```sql
SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)
```

`DLY_SMALL_GMBL_CR_CNT`

```sql
CASE WHEN dr_cr_ind = 'C'   AND SMALL_TXN_IND = 1 AND SENS_GMBL_MAN_IND = 1  AND SENS_LEGAL_GMBL_MAN_CNTPTY_IND = 0 AND txn_cat in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT') THEN 1  ELSE 0
```

`DLY_G10_GMBL_CR_IND`

```sql
CASE WHEN DLY_G10_GMBL_CR_IND > 10 THEN 1 ELSE 0 END
```

`SENS_GMBL_KYWD_LIST`

```sql
COLLECT_SET(sens_gmbl_kywd)
```

`BR6_DLY_CLEAN_CR_THRSH`

```sql
CASE WHEN INDUSTRY_TYPE = 'Services & Other Sectors N.E.C'  AND v_legal_structure in ('PROF', 'SOLE', 'PTNR') THEN 8000 WHEN INDUSTRY_TYPE = 'Manufacturing.' AND  v_legal_structure in ('PROF', 'SOLE', 'PTNR') THEN 41000 ELSE NULL END
```

`BR6_DLY_CLEAN_CR_AMT`

```sql
SUM(CASE WHEN IS_DR_CR = 'C' AND BR6_TXN_DESC_EXL_IND = 0 AND BR6_TXN_CAT_INCL_IND = 1 AND IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 THEN AMT ELSE 0 )
```

`BR6_DLY_CLEAN_DR_AMT`

```sql
SUM(CASE WHEN IS_DR_CR = 'D' AND BR6_TXN_DESC_EXL_IND = 0 AND BR6_TXN_CAT_INCL_IND = 1 AND IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 THEN AMT ELSE 0 )
```

`BR6_DLY_CLEAN_DR_CR_RATIO`

```sql
ROUND(BR6_DLY_CLEAN_DR_AMT / BR6_DLY_CLEAN_CR_AMT, 2)
```

`BR6_DLY_PASSTHROUGH_IND`

```sql
CASE WHEN BR6_DLY_CLEAN_CR_THRESHOLD > 0 AND BR6_DLY_CLEAN_CR_AMT > BR6_DLY_CLEAN_CR_THRESHOLD AND BR6_DLY_CLEAN_DR_CR_RATIO > 0.95 THEN 1 ELSE 0 END
```

`BR8_DLY_CLEAN_CR_AMT`

```sql
SUM(CASE WHEN BR8_CR_INCL_IND = 1 AND  IS_DR_CR = 'C' AND IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 THEN AMT ELSE 0 END)
```

`BR10_DLY_CLEAN_CR_THRSH`

```sql
CASE WHEN v_org_size = 'MC' THEN 25000
WHEN v_org_size = 'MI' THEN 50000 ELSE NULL 
FROM CUST_PRFL_DLY_SNAP
WHERE  v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP') AND TRIM(UPPER(v_industry_desc)) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)' 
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
```

`BR10_DLY_CLEAN_CR_AMT`

```sql
SUM(CASE WHEN IS_DR_CR = 'C' IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 AND STATUTORY_PAY_CNTPTY_IND  = 0 AND STATUTORY_PAY_DESC_IND  = 0 THEN SUM ELSE 0 )
```

`BR10_DLY_CLEAN_DR_AMT`

```sql
SUM(CASE WHEN IS_DR_CR = 'C' IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 AND BR10_DR_TXN_DESC_EXCL_IND  = 0 AND BR10_DR_TXN_CAT_INCL_IND = 1 AND  STATUTORY_PAY_CNTPTY_IND  = 0 AND STATUTORY_PAY_DESC_IND  = 0 THEN SUM ELSE 0 )
```

`BR10_DLY_CLEAN_DR_CR_RATIO`

```sql
ROUND(BR10_DLY_CLEAN_DR_AMT / BR10_DLY_CLEAN_CR_AMT, 2)
```

`BR10_PASSTHROUGH_IND`

```sql
CASE WHEN BR10_DLY_CLEAN_CR_THRESHOLD > 0 AND BR10_DLY_CLEAN_CR_AMT> BR10_DLY_CLEAN_CR_THRESHOLD AND BR10_DLY_CLEAN_DR_CR_RATIO >= 0.9  THEN 1 ELSE 0 END
```

### 2.6 ENT_DLY_CUST_TXN_SUM

- **Description:** 12 months CASA transaction aggregared at daily customer level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | txn | BASE SOURCE | N/A |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | cust | LEFT JOIN | UCIF | txn.ucif = cust.ucif |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 2 | `TXN_DT` | Date associated with the specified business event or activity. | date | Y | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 3 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 4 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 5 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 6 | `DLY_CR_AMT` | Total credit transaction amount for the account on the transaction date | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 7 | `DLY_CR_CNT` | Total number of credit transactions for the account on the transaction date | bigint | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 8 | `DLY_DR_AMT` | Total debit transaction amount for the account on the transaction date | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 9 | `DLY_DR_CNT` | Total number of debit transactions for the account on the transaction date | bigint | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 10 | `DLY_SMALL_GMBL_CR_CNT` | Total number of small credit transactions that has gambling keywords | int | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 11 | `SENS_GMBL_KYWD_LIST` | List of gambling keywords that got hit. | string | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |
| 12 | `DLY_G10_GMBL_CR_IND` | Indicator that account has more than 10 small credit transactions with gambling keyword on txn_dt. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM |  |  |  |  |  |

### 2.7 ENT_MO_REV_ACCT_MTRC

- **Description:** CASA transaction information aggregated at account & monthly level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Monthly
- **Updated by:** BRIDGET
- **Update date:** 2026-10-04

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | Base source | N/A |  |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | LEFT JOIN | UCIF |  |  |  |  |  |
| 3 | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | LEFT JOIN | ACCT_NUM, RVIEW_MO |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | CAL_DT | Direct Mapping | ACCOUNT_MONTH | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | GCIF | Direct Mapping | ACCOUNT_MONTH | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | UCIF | Direct Mapping | ACCOUNT_MONTH | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | N | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | WRKF_ID | Direct Mapping | ACCOUNT_MONTH | Developed |  |
| 5 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | ACCT_NUM | Direct Mapping / Filter | ACCOUNT_MONTH | Developed |  |
| 6 | `RVIEW_MO` | Review_month | string | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF |  |  |  |  |  |
| 7 | `IDSTRY_TYPE` | Industry category based on customer's industry code. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP |  |  |  |  |  |
| 8 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP |  |  |  |  |  |
| 9 | `ORG_SIZE` | Organization size category. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP |  |  |  |  |  |
| 10 | `MO_BANK_INIT_AMT` | Total monthly bank initiated transaction amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 11 | `MO_NON_BANK_INIT_AMT` | Total monthly non bank initiated transaction amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 12 | `TOT_MO_CR_AMT` | Total monthly credit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 13 | `TOT_MO_DR_AMT` | Total monthly debit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 14 | `TOT_AMT` | Total monthly transaction amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 15 | `TOT_MO_CR_CNT` | Total monthly credit transaction count. | int | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 16 | `TOT_MO_DR_CNT` | Total monthly debit transaction count. | int | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 17 | `TOT_TXN_CNT` | Total monthly transaction count. | int | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 18 | `FL_1_MO_CLEAN_CR_AMT` | Total credit amount filtered for Business Rule 1: Excessive deposit AST ratio | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 19 | `FL_5_MO_FRGN_CR_AMT` | Total foreign credit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 20 | `FL_6_MO_PASSTHROUGH_CR_AMT` | Total credit amount filtered for Business Rule 6: Passthrough account with low adb. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 21 | `FL_6_MO_PASSTHROUGH_DR_AMT` | Total debit amount filtered for Business Rule 6: Passthrough account with low adb. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 22 | `FL_7_MO_SNGL_CP_CR_AMT` | Total credit amount for Business Rule 7: Excessive transaction for Single CP low paidup capital orgs. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 23 | `FL_9_MO_CASH_DEP_THRSH` | Total cash deposit threshold for Business Rule 9: Excessive cash deposit transactions. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | V_LEGAL_STRUCTURE, INDUSTRY_TYPE, V_ORG_SIZE |  |  |  |  |
| 24 | `MO_CASH_DEP_AMT` | Total monthly Cash deposit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |
| 25 | `MO_CASH_WDRW_CNT` | Total monthly cash withdrawal count. | int | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL |  |  |  |  |  |

**Business logic**

`CAL_DT`

```sql
mth.mis_date from monthly reference filtered to acct_num IS NOT NULL and acct_type = 'DEPOSIT ACCOUNT'.
```

`GCIF`

```sql
mth.gcif from monthly reference filtered to acct_num IS NOT NULL and acct_type = 'DEPOSIT ACCOUNT'.
```

`UCIF`

```sql
mth.ucif from monthly reference filtered to acct_num IS NOT NULL and acct_type = 'DEPOSIT ACCOUNT'.
```

`WRKF_ID`

```sql
mth.workflow_id from monthly reference filtered to acct_num IS NOT NULL and acct_type = 'DEPOSIT ACCOUNT'.
```

`ACCT_NUM`

```sql
mth.acct_num from monthly reference filtered to acct_num IS NOT NULL and acct_type = 'DEPOSIT ACCOUNT'.
```

`FL_9_MO_CASH_DEP_THRSH`

```sql
CASE WHEN INDUSTRY_TYPE = 'Services & Other Sectors N.E.C' 
AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR') 
AND v_org_size in ('MC', 'MI') 
THEN 240000 
WHEN INDUSTRY_TYPE ='Manufacturing.' 
AND v_legal_structure in ('PVLT', 'SOLE', 'PTNR', 'LLPR') 
AND v_org_size in ('MC', 'MI') 
THEN 1230000  ELSE NULL -- NOT APPLICABLE END
```

### 2.8 ENT_YR_REV_ACCT_MTRC

- **Description:** CASA transaction information aggregated at monthly account level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **SLA/OLA:** T+1
- **Updated by:** BRIDGET
- **Update date:** 2026-10-04

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | mo_txn | Base Source | N/A |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | CAL_DT | Direct / Grouping | ACCOUNT | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | GCIF | Direct / Grouping | ACCOUNT | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | UCIF | Direct / Grouping | ACCOUNT | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | WRKF_ID | Direct / Grouping | ACCOUNT | Developed |  |
| 5 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | ACCT_NUM | Direct / Grouping | ACCOUNT | Developed |  |
| 6 | `IDSTRY_TYPE` | Industry category based on customer's industry code. | string | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | INDUSTRY_TYPE |  |  |  |  |
| 7 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | V_LEGAL_STRUCTURE |  |  |  |  |
| 8 | `ORG_SIZE` | Organization size category. | string | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | V_ORG_SIZE |  |  |  |  |
| 9 | `TOT_YRLY_CR_AMT` | Total yearly credit amount recorded for the account during the review period. | string | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | TOTAL_MO_CR_AMT | Aggregation | ACCOUNT | Developed | BR8, BR10, BR20 |
| 10 | `TOT_YRLY_DR_AMT` | Total yearly debit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | TOT_MO_DR_AMT | Aggregation | ACCOUNT | Developed |  |
| 11 | `TOT_YRLY_CR_CNT` | Total number of credit transactions recorded for the account during the review period. | int | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | TOT_MO_CR_CNT |  |  |  |  |
| 12 | `TOT_YRLY_DR_CNT` | Total number of debit transactions recorded for the account during the review period. | int | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | TOT_MO_DR_CNT |  |  |  |  |
| 13 | `MAX_MO_CR_AMT` | Highest monthly credit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | TOT_MO_CR_AMT |  |  |  |  |
| 14 | `MAX_MO_DR_AMT` | Highest monthly debit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | TOT_MO_DR_AMT |  |  |  |  |
| 15 | `YRLY_BANK_INIT_AMT` | Total bank initiated transaction amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_BANK_INIT_AMT |  |  |  |  |
| 16 | `YRLY_NON_BANK_INIT_AMT` | Total non bank initiated transaction amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_NON_BANK_INIT_AMT |  |  |  |  |
| 17 | `FL_1_YRLY_CLEAN_CR_AMT` | Total credit amount filtered for Business Rule 1: Excessive deposit AST ratio | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_EXCESSIVE_DEP_CLEAN_CR_AMT |  |  |  |  |
| 18 | `FL_5_YRLY_FRGN_CR_AMT` | Total foreign credit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_FRGN_CR_AMT |  |  |  |  |
| 19 | `FL_6_YRLY_CR_THRSH` | Yearly credit amount threshold for Business Rule 6: Passthrough account low adb. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | INDUSTRY_TYPE, V_LEGAL_STRUCTURE |  |  |  |  |
| 20 | `FL_6_YRLY_CLEAN_CR_AMT` | Total credit amount filtered for Business Rule 6: Passthrough account with low adb. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_PASSTHROUGH_CR_AMT |  |  |  |  |
| 21 | `FL_6_YRLY_CLEAN_DR_AMT` | Total debit amount filtered for Business Rule 6: Passthrough account with low adb. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_PASSTHROUGH_DR_AMT |  |  |  |  |
| 22 | `FL_6_YRLY_CLEAN_CR_DR_RATIO` | Yearly debit credit ratio for Business Rule 6. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | FL_6_YRLY_CR_AMT, FL_6_YRLY_DR_AMT |  |  |  |  |
| 23 | `FL_7_YRLY_CLEAN_CR_AMT` | Total credit amount for Business Rule 7: Excessive transaction for Single CP low paidup capital orgs. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_SINGLE_CP_CR_AMT |  |  |  |  |
| 24 | `FL_10_YRLY_CASH_WDRW_CNT` | Total yearly cash withdrawal count. | int | N | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_CASH_WDRW_CNT |  |  |  |  |

**Business logic**

`CAL_DT`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. am.mis_date; grouped by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`GCIF`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. am.gcif; grouped by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`UCIF`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. am.ucif; grouped by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`WRKF_ID`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. am.workflow_id; grouped by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`ACCT_NUM`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. am.acct_num; grouped by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`TOT_YRLY_CR_AMT`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. SUM(am.total_monthly_cr_amt) by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`TOT_YRLY_DR_AMT`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. SUM(am.total_monthly_dr_amt) by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`MAX_MO_CR_AMT`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. SUM(am.monthly_clean_cr_amt) by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`MAX_MO_DR_AMT`

```sql
Filter source partition using year = ${fcc_build_year}, month = ${fcc_build_month}, and day = ${fcc_build_day}. MAX(am.total_monthly_cr_amt) by gcif, ucif, workflow_id, cust_id, review_period, mis_date, acct_num, annual_salary.
```

`FL_1_YRLY_CLEAN_CR_AMT`

```sql
SUM(COALESCE( BR1_MO_CLEAN_CR_AMT, 0) )
```

`FL_5_YRLY_FRGN_CR_AMT`

```sql
SUM(COALESCE( BR9_MO_FRGN_CR_AMT, 0 ) )
```

`FL_6_YRLY_CR_THRSH`

```sql
CASE WHEN INDUSTR_TYPE = 'Services & Other Sectors N.E.C' AND v_legal_structure in ('PROF', 'SOLE', 'PTNR') THEN 2880000 WHEN INDUSTRY_TYPE = 'Manufacturing.' AND v_legal_structure in ('PROF', 'SOLE', 'PTNR') THEN 14760000 ELSE NULL END
```

**Remarks**

- `TOT_YRLY_CR_AMT`: Keeping as string as required for output comment

### 2.9 ENT_YR_REV_CUST_MTRC

- **Description:** CASA transaction information aggregated at monthly customer level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | yr_txn | Base Source | N/A |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | Cust | LEFT JOIN | yr_txn.ucif = cust.ucif |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | CAL_DT |  |  |  |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | GCIF |  |  |  |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | UCIF |  |  |  |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | WRKF_ID |  |  |  |  |
| 5 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | LEGAL_STRC |  |  |  |  |
| 6 | `PAIDUP_CAP` | Organization's paid up capital. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | PAIDUP_CAP |  |  |  |  |
| 7 | `TXN_END_DT_INC_DT_DIFF` | Number of days between review end date and org's incorp date. | int | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | TXN_END_DT, INCORP_DT |  |  |  |  |
| 8 | `SNGL_CP_IND` | Indicator showing if organization has a single controller. (ie. sole director who is also the sole shareholder) | tinyint | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | SINGLE_CP_IND |  |  |  |  |
| 9 | `TOT_YRLY_CR_AMT` | Total yearly credit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | TOT_YRLY_CR_AMT |  |  |  |  |
| 10 | `TOT_YRLY_DR_AMT` | Total yearly debit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | TOT_YRLY_DR_AMT |  |  |  |  |
| 11 | `TOT_YRLY_CR_CNT` | Total number of credit transactions recorded for the account during the review period. | int | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | TOT_YRLY_CR_CNT |  |  |  |  |
| 12 | `TOT_YRLY_DR_CNT` | Total number of debit transactions recorded for the account during the review period. | int | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | TOT_YRLY_DR_CNT |  |  |  |  |
| 15 | `FL_7_YRLY_CLEAN_CR_AMT` | Total credit amount filtered for Business Rule 7: Sigle connected party excessive transaction amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | FL_7_YRLY_CR_AMT |  |  |  |  |

### 2.10 ENT_YR_REV_ACCT_CNTPTY_TXN_SUM

- **Description:** 12 months CASA transaction aggregared at account, transaction counterparty level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Yearly
- **Updated by:** BRIDGET
- **Update date:** 2026-10-02

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TXN | Base source | ca | ACCT_NUM | ca.acct_num = txn.acct_num | No source filter specified | Aggregated with GROUP BY gcif, acct_num, review_month, counterparty, fixed_income_category; derives transaction counts and debit/credit amounts and counts. |
| 2 | my_eprd_td_hdp_transit | CUST_MO_SNAP | CNTPTY NAME MATCH | LEFT JOIN ON TXN.cntpty = CUST.cust_nm |  |  |  |  |  |
| 3 | sg_eprd_vr_si | si553016_trt_party_local | V_FINAL_AL | LEFT JOIN |  |  |  |  |  |
| 4 | sg_eprd_vr_si | si553022_trt_party_watchlist_match | V_INFO_SOURCE | LEFT JOIN |  |  |  |  |  |
| 5 | sg_eprd_vr_si | si553048_trt_industry | INDUSTRY_DESC | LEFT JOIN |  |  |  |  |  |
| 6 | sg_eprd_vr_si | si553001_trt_cross_reference |  |  |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | CAL_DT |  |  | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | GCIF |  |  | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | UCIF |  |  | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | WRKF_ID |  |  | Developed |  |
| 5 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | ACCT_NUM |  |  | Developed |  |
| 6 | `CNTPTY` | Counterparty involved in the transaction | string | Y | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | CNTPTY |  |  | Developed |  |
| 7 | `YRLY_CNTPTY_DR_AMT` | Total debit transaction amount attributed to the counterparty. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | IS_DR_CR, AMT, IS_REVERSAL_IND, IS_MONETARY_TXN_IND | Conditional Aggregation | ACCOUNT-COUNTERPARTY-MONTH | Developed |  |
| 8 | `YRLY_CNTPTY_DR_CNT` | Total number of debit transactions attributed to the counterparty. | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | IS_DR_CR,  IS_REVERSAL_IND, IS_MONETARY_TXN_IND | Conditional Aggregation | ACCOUNT-COUNTERPARTY-MONTH | Developed |  |
| 9 | `YRLY_CNTPTY_CR_AMT` | Total credit transaction amount attributed to the counterparty. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | IS_DR_CR, AMT,  IS_REVERSAL_IND, IS_MONETARY_TXN_IND | Conditional Aggregation | ACCOUNT-COUNTERPARTY-MONTH | Developed |  |
| 10 | `YRLY_CNTPTY_CR_CNT` | Total number of credit transactions attributed to the counterparty. | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | IS_DR_CR, IS_REVERSAL_IND, IS_MONETARY_TXN_IND | Conditional Aggregation | ACCOUNT-COUNTERPARTY-MONTH | Developed |  |
| 11 | `N_CNTPTY_NM_MATCH` | Number of transaction counterparty name matches to CUST_MO_SNAP CUST_NM | int | N | my_eprd_td_hdp_transit | CUST_MO_SNAP | CUST_NM |  |  |  |  |
| 12 | `CNTPTY_NM_MATCH_IND` | Indicator that counterparty name is able to match with internal customer name list (1:1) | tinyint | N | my_eprd_td_hdp_transit | CUST_MO_SNAP | CUST_NM, GCIF | Conditional Aggregation |  |  |  |
| 13 | `CNTPTY_UCIF` | Matched counterparty ucif. | string | N | my_eprd_td_hdp_transit | CUST_MO_SNAP | GCIF |  |  |  |  |
| 14 | `CNTPTY_GCIF` | Matched counterparty gcif. | string | N | my_eprd_td_hdp_transit | CUST_MO_SNAP | UCIF |  |  |  |  |
| 15 | `CNTPTY_IDSTRY_DESC` | Matched counterparty industry description. | string | N | sg_eprd_tb_si | si553048_trt_industry | V_INDUSTRY_DESC |  |  |  |  |
| 16 | `CNTPTY_FINAL_AL` | Matched counterparty name v_final_al tagging | string | N | sg_eprd_tb_si | si553016_trt_party_local | V_FINAL_AL |  |  |  |  |
| 17 | `CNTPTY_MULE_MLEX_INFO_SOURCE` | Matched coutnerparty v_info_source tagging (filtered for MULE & MLEX only). | string | N | sg_eprd_tb_si | si553022_trt_party_watchlist_match | V_INFO_SOURCE |  |  |  |  |
| 18 | `CNTPTY_MULE_MLEX_RESOLUTION` | Matched counterparty v_resolution tagging | string | N | sg_eprd_tb_si | si553022_trt_party_watchlist_match | V_RESOLUTION |  |  |  |  |
| 19 | `FL_2_SUSPC_CNTPTY` | Indicator that counterparty relationship is suspicious | tinyint | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_TXN_SUM | YRLY_CNTPTY_CR_AMT, YRLY_CNTPTY_CR_CNT, YRLY_CNTPTY_DR_CNT, V_FINAL_AL, V_INFO_SOURCE, V_RESOLUTION, CNTPTY_CUST_NM_MATCH_IND |  |  |  |  |

**Business logic**

`CAL_DT`

```sql
mis_date; included in GROUP BY.
```

`GCIF`

```sql
gcif; included in GROUP BY.
```

`UCIF`

```sql
ucif; included in GROUP BY.
```

`WRKF_ID`

```sql
workflow_id; included in GROUP BY.
```

`ACCT_NUM`

```sql
acct_num; included in GROUP BY.
```

`CNTPTY`

```sql
counterparty; included in GROUP BY.
```

`YRLY_CNTPTY_DR_AMT`

```sql
SUM(CASE WHEN dr_cr_ind = 'D' AND IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 THEN COALESCE(amt, 0) ELSE 0 END) AS cpty_dr_amt
```

`YRLY_CNTPTY_DR_CNT`

```sql
COUNT(CASE WHEN dr_cr_ind = 'D'  IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1  THEN 1 END) AS cpty_dr_cnt
```

`YRLY_CNTPTY_CR_AMT`

```sql
SUM(CASE WHEN dr_cr_ind = 'C'  IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 THEN COALESCE(amt, 0) ELSE 0 END) AS cpty_cr_amt
```

`YRLY_CNTPTY_CR_CNT`

```sql
COUNT(CASE WHEN dr_cr_ind = 'C'  IS_REVERSAL_IND = 0 AND IS_MONETARY_TXN_IND = 1 THEN 1 END) AS cpty_cr_cnt
```

`CNTPTY_NM_MATCH_IND`

```sql
SELECT CASE WHEN SIZE(COLLECT_SET(CUST_MO_SNAP.GCIF)) = 1 THEN 1 ELSE 0 
LEFT JOIN (SELECT CUST_NM, GCIF  FROM CUST_MO_SNAP) ON UPPER(TRIM(CNTPTY_TXN_SUM.CNTPTY) ) = UPPER(TRIM(CUST_MO_SNAP.CUST_NM))
```

`CNTPTY_FINAL_AL`

```sql
LEFT JOIN si553016_trt_party_local ON CNTPTY_TXN_SUM.ucif = v_ucif_id
```

`CNTPTY_MULE_MLEX_INFO_SOURCE`

```sql
LEFT JOIN si553022_trt_party_watchlist_match ON CNTPTY_TXN_SUM.ucif = v_ucif_id
```

`CNTPTY_MULE_MLEX_RESOLUTION`

```sql
LEFT JOIN si553022_trt_party_watchlist_match ON CNTPTY_TXN_SUM.ucif = v_ucif_id
```

`FL_2_SUSPC_CNTPTY`

```sql
CASE (WHEN YRLY_CNTPTY_DR_CNT > 150 OR YRLY_CNTPTY_CR_CNT > 150 AND CNTPTY_V_FINAL_AL IS NOT NULL) THEN 1 
(WHEN YRLY_CNTPTY_CR_AMT > 25000 AND CNTPTY_V_INFO_SOURCE IN ('MULE', 'MLEX') AND CNTPTY_V_RESOLUTION = 'TH') THEN 1 ELSE 0 END
```

### 2.11 ENT_YR_REV_CUST_CNTPTY_TXN_SUM

- **Description:** 12 months CASA transaction aggregated at customer, transaction counterparty level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | BASE SOURCE | GROUP BY customer level |  |  |  | No source filter specified | Aggregated with GROUP BY gcif, acct_num, review_month, counterparty, fixed_income_category; derives transaction counts and debit/credit amounts and counts. |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CAL_DT |  |  |  |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | GCIF |  |  |  |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | UCIF |  |  |  |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | WRKF_ID |  |  |  |  |
| 5 | `CNTPTY` | Counterparty involved in the transaction | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY |  |  |  |  |
| 6 | `YRLY_CNTPTY_DR_AMT` | Total debit transaction amount attributed to the counterparty. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_DR_AMT |  |  |  |  |
| 7 | `YRLY_CNTPTY_DR_CNT` | Total number of debit transactions attributed to the counterparty. | bigint | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_DR_CNT |  |  |  |  |
| 8 | `YRLY_CNTPTY_CR_AMT` | Total credit transaction amount attributed to the counterparty. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_CR_AMT |  |  |  |  |
| 9 | `YRLY_CNTPTY_CR_CNT` | Total number of credit transactions attributed to the counterparty. | bigint | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_CR_CNT |  |  |  |  |
| 10 | `N_CNTPTY_NM_MATCH` | Number of transaction counterparty name matches to CUST_MO_SNAP CUST_NM | int | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | N_CNTPTY_NM_MATCH |  |  |  |  |
| 11 | `CNTPTY_NM_MATCH_IND` | Indicator that counterparty name is able to match with internal customer name list (1:1) | tinyint | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_CUST_NM_MATCH_IND |  |  |  |  |
| 12 | `CNTPTY_UCIF` | Matched counterparty ucif. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_UCIF |  |  |  |  |
| 13 | `CNTPTY_GCIF` | Matched counterparty gcif. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_GCIF |  |  |  |  |
| 14 | `CNTPTY_IDSTRY_DESC` | Matched counterparty industry description. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_V_INDUSTRY_DESC |  |  |  |  |
| 15 | `CNTPTY_FINAL_AL` | Matched counterparty name v_final_al tagging | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_V_FINAL_AL |  |  |  |  |
| 16 | `CNTPTY_MULE_MLEX_INFO_SOURCE` | Matched coutnerparty v_info_source tagging | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_MULE_MLEX_INFO_SOURCE |  |  |  |  |
| 17 | `CNTPTY_MULE_MLEX_RESOLUTION` | Matched counterparty v_resolution tagging | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_MULE_MLEX_RESOLUTION |  |  |  |  |
| 18 | `FL_2_SUSPC_CNTPTY` | Indicator that counterparty relationship is suspicious | tinyint | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | FL_2_SUSPC_CNTPTY_CUSTLEVEL |  |  |  |  |

### 2.12 ENT_YR_REV_ACCT_CNTPTY_CR_RNK

- **Description:** Top 10 flagged counterparty information ranked by total credit transactions aggregated at account, counterparty level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **Updated by:** BRIDGET
- **Update date:** 46297

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | BASE SOURCE | Base Source | N/A | GCIF + UCIF + WORKFLOW_ID + CUST_ID + REVIEW_PERIOD + MIS_DATE + ACCT_NUM | N/A | year = '${fcc_build_year}' AND month = '${fcc_build_month}' AND day = '${fcc_build_day}'; COALESCE(yearly_cpty_cr_amt, 0) > 0; amt_rank <= 5 | SUM(yearly_cpty_cr_amt) by counterparty; ROW_NUMBER ordered by yearly_cpty_cr_amt DESC; top 5 counterparties concatenated as [counterparty] using COLLECT_LIST and CONCAT_WS. |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CAL_DT |  |  | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | GCIF |  |  | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | UCIF |  |  | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | WRKF_ID |  |  | Developed |  |
| 5 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | ACCT_NUM |  |  | Developed |  |
| 6 | `CNTPTY_LIST` | Top 10 suspicious counterparty name that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY |  |  |  |  |
| 7 | `CNTPTY_DR_AMT_LIST` | Top 10 suspicious counterparty debit amount that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_DR_AMT |  |  |  |  |
| 8 | `CNTPTY_DR_CNT_LIST` | Top 10 suspicious counterparty debit count that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_DR_CNT |  |  |  |  |
| 9 | `CNTPTY_CR_AMT_LIST` | Top 10 suspicious counterparty credit amount that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_CR_AMT |  |  | Developed |  |
| 10 | `CNTPTY_CR_CNT_LIST` | Top 10 suspicious counterparty credit count that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | YRLY_CNTPTY_CR_CNT |  |  | Developed |  |
| 11 | `CNTPTY_FINAL_AL_LIST` | Top 10 suspicious counterparty v_final_al. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_V_FINAL_AL |  |  | Developed |  |
| 12 | `CNTPTY_MULE_MLEX_INFO_SOURCE_LIST` | Top 10 suspicious counterparty info source (filtered for MULE MLEX) | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_MULE_MLEX_INFO_SOURCE |  |  | Developed |  |
| 13 | `CNTPTY_MULE_MLEX_RESOLUTION_LIST` | Top 10 suspicious counterparty resolution list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | CNTPTY_MULE_MLEX_RESOLUTION |  |  |  |  |

### 2.13 ENT_YR_REV_CUST_CNTPTY_CR_RNK

- **Description:** Top 10 flagged counterparty information ranked by total credit transactions aggregated at customer, counterparty level.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **Updated by:** BRIDGET
- **Update date:** 2026-10-02

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
|  | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM |  | Base Source | N/A | GCIF + UCIF + WORKFLOW_ID + CUST_ID + REVIEW_PERIOD + MIS_DATE + ACCT_NUM | N/A | year = '${fcc_build_year}'<br>AND month = '${fcc_build_month}'<br>AND day = '${fcc_build_day}'<br>AND COALESCE(yearly_cpty_dr_amt, 0) > 0<br>AND amt_rank <= 5 | SUM(yearly_cpty_dr_amt) by counterparty; ROW_NUMBER() partitioned by account-level keys and ordered by yearly_cpty_dr_amt DESC; retain top 5; format each counterparty as [counterparty]; aggregate using COLLECT_LIST and CONCAT_WS with \| delimiter. |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CAL_DT |  |  | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | GCIF |  |  | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | UCIF |  |  | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | WRKF_ID |  |  | Developed |  |
| 5 | `CUST_ID` | Customer-related attribute used for customer identification, profiling, or assessment. | string | Y | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CUST_ID |  |  | Developed |  |
| 6 | `RVIEW_PRD` | 12-month review period covered by the dataset. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | RVIEW_PRD |  |  | Developed |  |
| 7 | `CNTPTY_LIST` | Top 10 suspicious counterparty name that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | ACCT_NUM |  |  | Developed |  |
| 8 | `CNTPTY_DR_AMT_LIST` | Top 10 suspicious counterparty debit amount that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CNTPTY, YRLY_CPTY_DR_AMT |  |  | Developed |  |
| 9 | `CNTPTY_DR_CNT_LIST` | Top 10 suspicious counterparty debit count that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CNTPTY, YRLY_CPTY_DR_CNT |  |  | Developed |  |
| 10 | `CNTPTY_CR_AMT_LIST` | Top 10 suspicious counterparty credit amount that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CNTPTY, YRLY_CPTY_DR_CNT |  |  | Developed |  |
| 11 | `CNTPTY_CR_CNT_LIST` | Top 10 suspicious counterparty credit count that hit Busniess Rule 2 and ranked based on total credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | YRLY_CPTY_DR_CNT |  |  | Developed |  |
| 12 | `CNTPTY_FINAL_AL_LIST` | Top 10 suspicious counterparty v_final_al. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CNTPTY_V_FINAL_AL |  |  |  |  |
| 13 | `CNTPTY_MULE_MLEX_INFO_SOURCE_LIST` | Top 10 suspicious counterparty info source (filtered for MULE MLEX) | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CNTPTY_MULE_MLEX_INFO_SOURCE |  |  |  |  |
| 14 | `CNTPTY_MULE_MLEX_RESOLUTION_LIST` | Top 10 suspicious counterparty resolution list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | CNTPTY_MULE_MLEX_RESOLUTION |  |  |  |  |

### 2.14 ENT_MO_SUSPC_CC_ASES

- **Description:** Credit / charge card transactions aggregated at monthly account level for credit/charge cards account under review.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **Updated by:** QAYYIM
- **Update date:** 2026-10-05

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CUST_ACCT | BASE SOURCE | N/A |  |  |  |  |
| 2 | my_eprd_tb_si | si640012_d_cpdstmt | CARD_STMT | INNER JOIN |  |  |  |  |  |
| 3 | my_eprd_tb_si | si640006_d_cpdcrd | CARD | INNER JOIN |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CAL_DT |  |  |  |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | GCIF |  | ACCOUNT | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | UCIF |  |  |  |  |
| 4 | `WRKFL_ID` | Identifier of the workflow under which the customer assessment is performed. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | WRKFL_ID |  |  |  |  |
| 5 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | ACCT_NUM |  | ACCOUNT | Developed |  |
| 6 | `RVIEW_MO` | Review_month | decimal(18,6) | Y | my_eprd_tb_si | si640012_d_cpdstmt | COL_TRAN_JDATE |  | ACCOUNT | Developed |  |
| 7 | `AMT` | Transaction amount | decimal(18,6) | N | my_eprd_tb_si | si640006_d_cpdcrd | COL_TRN_AMOUNT |  |  |  |  |
| 8 | `CR_LMT_AMT` | Account credit limit | int | N | my_eprd_tb_si | si640006_d_cpdcrd | I_CRLIMIT |  | ACCOUNT | Developed |  |
| 9 | `CC_IND` | Indicator identifying credit cards | tinyint | N | my_eprd_tb_si | si640006_d_cpdcrd | I_TYPE |  |  |  |  |
| 10 | `CHARGE_IND` | Indicator identifying charge cards | tinyint | N | my_eprd_tb_si | si640006_d_cpdcrd | I_TYPE |  |  |  |  |
| 11 | `FL_OOS_SUSPC_CC_MO_IND` | Indicator showing that account met credit card ref flag criteria for the month. | tinyint | N | my_eprd_tb_si | si640012_d_cpdstmt, si640006_d_cpdcrd | I_TYPE, COL_TRN_AMOUNT |  |  |  |  |

### 2.15 ENT_MO_SUSPC_LN_HP_ASES

- **Description:** Information for Loan accounts under review.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **Updated by:** BRIDGET
- **Update date:** 2026-10-05

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CUST_ACCT | BASE SOURCE ( Filtered: TRIM(PROD_LEVEL5_DESC) in ('Floor Stocking', 'Hire Purchase', 'Mortgage') |  |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | CDD_MO_ACCT_BAL | BAL | LEFT JOIN | CUST_ACCT | ACCT_ID | ca.acct_id = ma.acct_id | rn = 1 | Within ma: ROW_NUMBER() OVER (PARTITION BY ACCT_ID ORDER BY ME_DT DESC) AS rn; retain rn = 1. ma is then LEFT JOINed to ca. |
| 3 | my_eprd_tb_fcc_cdd | CDD_MO_ACCT_LMT | LMT | LEFT JOIN | bal | ACCT_ID | bal.ACCT_ID = lmt.ACCT_ID | rn = 1 | ROW_NUMBER() OVER (PARTITION BY ACCT_ID ORDER BY CAL_DT DESC) AS rn; retain rn = 1. |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CAL_DT | Direct Mapping | ACCOUNT | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | GCIF | Direct Mapping | ACCOUNT | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | UCIF | Direct Mapping | ACCOUNT | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | WRKF_ID | Direct Mapping | ACCOUNT | Developed |  |
| 5 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | ACCT_NUM | Direct Mapping | ACCOUNT | Developed |  |
| 6 | `ACCT_AGE_DAYS` | Number of days since account opening. | int | N | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | ACCT_AGE_DAYS | Direct Mapping | ACCOUNT | Developed |  |
| 7 | `CR_LMT_AMT` | Account credit limit | decimal(18,6) | N | my_eprd_tb_fcc_cdd; my_eprd_tb_si | MO_ACCT_LMT | MA.CR_LMT_UTILISED_GLOBL_AMT; ILA.ORIGINAL_ADVANCE; LNS.ORIGINAL_ADVANCE | Lookup / Derivation | ACCOUNT | Developed |  |
| 8 | `CURR_BAL_AMT` | Account balance amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd; my_eprd_tb_si | MO_ACCT_BAL | MA.BAL_OUTST_GLOBL_AMT; ABS(ILA.CURRENT_BALANCE); ABS(LNS.CURRENT_BALANCE) | Lookup / Derivation | ACCOUNT | Developed |  |
| 9 | `VAR_AMT` | Difference between the credit limit and current balance. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | MO_ACCT_LMT, MO_ACCT_BAL | CR_LMT_AMT, CURR_BAL_AMT | Derivation | ACCOUNT | Developed |  |
| 10 | `BAL_CR_LMT_REDUC_PCT` | Balance to credit limit ratio percentage. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | MO_ACCT_LMT, MO_ACCT_BAL | CR_LMT_AMT, CURR_BAL_AMT | Derivation | ACCOUNT | Developed |  |
| 11 | `FL_OOS_SUSPC_LN_HP` | Indicator identifying suspicious loan or hire purchase accounts where the account is less than two years old, has a valid credit limit and balance, and the current balance is below 50% of the approved credit limit. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_MO_SUSPC_LN_HP_ASES | LN_ACCT_IND, HP_ACCT_IND, ACCT_NUM, ACCT_AGE_DAYS, CR_LMT_AMT, CURR_BAL_AMT | Flagging | ACCOUNT | Developed |  |

**Business logic**

`CAL_DT`

```sql
Select ca.mis_date from dataiku_db.aar_individual_customer_account. Filter customer account rows where acct_num IS NOT NULL and year = ${fcc_build_year}, month = ${fcc_build_month}, day = ${fcc_build_day}.
```

`GCIF`

```sql
Select ca.gcif from dataiku_db.aar_individual_customer_account. Filter customer account rows where acct_num IS NOT NULL and year = ${fcc_build_year}, month = ${fcc_build_month}, day = ${fcc_build_day}.
```

`UCIF`

```sql
Select ca.ucif from dataiku_db.aar_individual_customer_account. Filter customer account rows where acct_num IS NOT NULL and year = ${fcc_build_year}, month = ${fcc_build_month}, day = ${fcc_build_day}.
```

`WRKF_ID`

```sql
Select ca.workflow_id from dataiku_db.aar_individual_customer_account. Filter customer account rows where acct_num IS NOT NULL and year = ${fcc_build_year}, month = ${fcc_build_month}, day = ${fcc_build_day}.
```

`ACCT_NUM`

```sql
Select ca.acct_num from dataiku_db.aar_individual_customer_account. Filter customer account rows where acct_num IS NOT NULL and year = ${fcc_build_year}, month = ${fcc_build_month}, day = ${fcc_build_day}.
```

`ACCT_AGE_DAYS`

```sql
Select ca.acct_age_days from dataiku_db.aar_individual_customer_account. Filter customer account rows where acct_num IS NOT NULL and year = ${fcc_build_year}, month = ${fcc_build_month}, day = ${fcc_build_day}.
```

`CR_LMT_AMT`

```sql
COALESCE(ma.CR_LMT_UTILISED_GLOBL_AMT, ila.original_advance, lns.original_advance) AS cr_lmt_amt.
ma is built by selecting the latest balance record per ACCT_ID from aar_individual_mo_acct_bal_1y_hive using ROW_NUMBER ordered by ME_DT DESC, then LEFT JOINING the latest limit record per ACCT_ID from aar_individual_mo_acct_lmt_1y_hive using ROW_NUMBER ordered by CAL_DT DESC. ma is joined to ca on ca.acct_id = ma.acct_id.
ila and lns each select the latest source record not later than x.tran_end_dt, after joining LPAD(source.account_number,12,'0') to x.acct_num. Priority is ma, then ILA, then LNS. ila.original_advance, lns.original_advance) AS cr_lmt_amt.
```

`CURR_BAL_AMT`

```sql
COALESCE(ma.BAL_OUTST_GLOBL_AMT, ila.current_balance, lns.current_balance) AS curr_bal_amt.
```

`VAR_AMT`

```sql
(cr_lmt_amt - curr_bal_amt) AS var_amt.
```

`BAL_CR_LMT_REDUC_PCT`

```sql
CASE WHEN cr_lmt_amt IS NOT NULL AND cr_lmt_amt <> 0 THEN (cr_lmt_amt - curr_bal_amt) / cr_lmt_amt ELSE NULL END AS var_pct.
```

`FL_OOS_SUSPC_LN_HP`

```sql
CASE WHEN (loan_acct_ind = 1 OR hp_acct_ind = 1)
```

**Remarks**

- `CR_LMT_AMT`: The SQL uses CR_LMT_UTILISED_GLOBL_AMT as the first credit-limit source.
- `CURR_BAL_AMT`: ABS is applied only to ILA and LNS current_balance in the supplied SQL, not to BAL_OUTST_GLOBL_AMT.
- `FL_OOS_SUSPC_LN_HP`: The SQL comment states that the ABS-related issue is expected to change in a future change request. Mapping reflects the SQL exactly as provided.

### 2.16 ENT_ACCT_RISK_PRFL

- **Description:** Account level risk profile with all applicable account level flags.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot
- **Frequency:** Daily
- **Updated by:** BRIDGET, KELLY
- **Update date:** 2026-05-10, 2026-11-04

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_ACCT_REL_DLY_SNAP | CUST_ACCT | BASE SOURCE |  |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | YR_TXN | LEFT JOIN |  |  |  |  |  |
| 3 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | CUST_PRFL | LEFT JOIN |  |  |  |  |  |
| 4 | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_CNTPTY_CR_RNK | SUSC_CNTPTY | LEFT JOIN |  |  |  |  |  |
| 5 | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM | DLY_TXN | LEFT JOIN |  |  |  |  |  |
| 6 | my_eprd_tb_fcc_cdd | ENT_MO_REV_ACCT_MTRC | MO_TXN | LEFT JOIN |  |  |  |  |  |
| 11 | my_eprd_tb_fcc_cdd | ENT_MO_SUSPC_LN_HP_ASES | Loan account info | LEFT JOIN |  |  |  |  |  |
| 12 | my_eprd_tb_fcc_cdd | ENT_MO_SUSPC_CC_ASES | card_txm |  |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Calendar date of the latest data mart run. | date | Y | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | CAL_DT | Direct Mapping |  | Developed |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | GCIF | Direct Mapping |  | Developed |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | UCIF | Direct Mapping |  | Developed |  |
| 4 | `WRKF_ID` | Unique workflow identifier assigned to the customer review process. | string | Y | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | WRKF_ID | Direct Mapping |  | Developed |  |
| 5 | `CUST_ID` | Customer-related attribute used for customer identification, profiling, or assessment. | string | Y | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | CUST_ID | Direct Mapping |  | Developed |  |
| 6 | `NM` | Customer's name |  |  |  |  |  |  |  |  |  |
| 7 | `RVIEW_PRD` | 12-month review period covered by the dataset. | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | RVIEW_PRD | Direct Mapping |  | Developed |  |
| 8 | `ACCT_NUM` | Account number associated with the customer. | string | Y | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | ACCT_NUM | Direct Mapping |  | Developed |  |
| 9 | `PROD_LVL5_DESC` | Product level4 description | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | prod_level4_desc |  |  |  |  |
| 10 | `PROD_LVL5_DESC` | Product level5 description | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | prod_level5_desc |  |  |  |  |
| 11 | `PROD_HLDNG_TYPE` | Product holding type associated with the account.<br>CASA, Non CASA, Other products | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | PROD_HLDNG_TYPE | Direct Mapping |  | Developed |  |
| 12 | `TXN_STRT_DT` | Review period start date | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | txn_strt_dt |  |  |  |  |
| 13 | `TXN_END_DT` | Review period end date | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | txn_end_dt |  |  |  |  |
| 16 | `CURR_BAL_AMT` | Account balance amount | decimal(18,6) | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | CURR_BAL_AMT |  |  |  |  |
| 17 | `TOT_YRLY_CR_AMT` | Total yearly credit transaction amount recorded for the account during the review period. | string | N | my_eprd_tb_fcc_cdd | YR_REV_ACCT_MTRC | TOTAL_YRLY_CR_AMT | Direct Mapping |  | Developed |  |
| 18 | `MAX_MO_CR_AMT` | Highest monthly credit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | YR_REV_ACCT_MTRC | MAX_MO_CR_AMT | Direct Mapping |  | Developed |  |
| 19 | `MAX_MO_DR_AMT` | Highest monthly debit amount recorded for the account during the review period. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | YR_REV_ACCT_MTRC | MAX_MO_DR_AMT | Direct Mapping |  | Developed |  |
| 20 | `TOT_TXN_CNT` | Total number of credit and debit transactions recorded for the account during the review period. | bigint | N | my_eprd_tb_fcc_cdd | YR_REV_ACCT_MTRC | TOTAL_YRLY_CR_CNT, TOTAL_YRLY_DR_CNT | Derivation |  | Developed |  |
| 21 | `AST` | Organization's annual revenue (as of financial_year_end). | decimal(18,6) | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | experian_ast, redw_ast |  |  |  |  |
| 22 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | v_legal_structure |  |  |  |  |
| 23 | `ORG_SIZE` | Organization size category. | string | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | V_ORG_SIZE |  |  |  |  |
| 24 | `PAIDUP_CAP` | Organization's paid up capital. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | PAIDUP_CAPITAL |  |  |  |  |
| 25 | `INC_DT` | Entity's incorporated date. | date | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | INCORP_DT |  |  |  |  |
| 26 | `ACCT_OPND_DT` | Account open date. | string | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | ACCT_OPND_DT |  |  |  |  |
| 27 | `ACCT_AGE_DAYS` |  | int | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP |  |  |  |  |  |
| 28 | `FL_1_CLEAN_CR_AMT` | Total credit amount filtered for relavant transactions for BR1. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | fl_1_yrly_clean_cr_amt |  |  |  |  |
| 29 | `FL_1_CLEAN_CR_AST_RATIO` | Total credit amount filtered for relavant transactions for BR1, annaul sales turnover ratio. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL, ENT_YR_REV_ACCT_MTRC | ANNUAL_SALES_TURNOVER, fl_1_yrly_clean_cr_amt |  |  |  |  |
| 30 | `FL_2_SUSPC_CNTPTY_LIST` | Top 10 Susupicious counterparty list based on credit amount. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | CNTPTY_LIST |  |  |  |  |
| 31 | `FL_2_SUSPC_CNTPTY_DR_CNT_LIST` | Top 10 Susupicious counterparty debit count list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_dr_cnt_list |  |  |  |  |
| 32 | `FL_2_SUSPC_CNTPTY_DR_AMT_LIST` | Top 10 suspicious counterparty debit amout list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_dr_amt_list |  |  |  |  |
| 33 | `FL_2_SUSPC_CNTPTY_CR_CNT_LIST` | Top 10 Susupicious counterparty credit count list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_cr_cnt_list |  |  |  |  |
| 34 | `FL_2_SUSPC_CNTPTY_CR_AMT_LIST` | Top 10 suspicious counterparty credit amout list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_cr_amt_list |  |  |  |  |
| 35 | `FL_2_SUSPC_CNTPTY_FINAL_AL_LIST` | Top 10 suspicious counterparty v_final_al tagging list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_v_final_al_list |  |  |  |  |
| 36 | `FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST` | Top 10 suspicious counterparty info source list. (filtered for MULE MLEX) | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_mule_mlex_info_source_list |  |  |  |  |
| 37 | `FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST` | Top 10 suspicious counterparty resolution list. | string | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_CNTPTY_CR_RNK | cntpty_mule_mlex_resolution_list |  |  |  |  |
| 38 | `FL_3_SML_GMBL_CR_CNT` | Total eligible illegal gambling credit count. | int | N | my_eprd_tb_fcc_cdd | ENT_DLY_ACCT_TXN_SUM | dly_small_gmbl_cr_cnt |  |  |  |  |
| 39 | `FL_3_GMBL_KW_LIST` | Gambling keywords hit list. | string | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | SENS_GMBL_KYWD |  |  |  |  |
| 40 | `FL_5_FGN_CR_AMT` | Total foreign credit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | fl_5_yrly_frgn_cr_amt |  |  |  |  |
| 41 | `FL_5_FRGN_CR_THRSH` | Foreign credit amount threshold based on v_legal_structure and AST. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | v_legal_structure |  |  |  |  |
| 42 | `FL_6_DLY_CLEAN_CR_THRSH` | Business rule 6 daily filtered credit threshold. | int | N | my_eprd_tb_fcc_cdd | DLY_ACCT_TXN_SUM | br6_dly_clean_cr_threshold |  |  |  |  |
| 43 | `FL_6_YRLY_CLEAN_CR_THRSH` | Business rule 6 yearly filtered credit threshold. | int | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | FL_6_YRLY_CR_THRESHOLD |  |  |  |  |
| 44 | `FL_6_YRLY_CLEAN_CR_AMT` | Total credit amount filtered for relevant transactions for BR6. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | fl_6_yrly_cr_amt |  |  |  |  |
| 45 | `FL_6_YRLY_CLEAN_DR_AMT` | Total debit amount filtered for relevant transactions for BR6. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | fl_6_yrly_dr_amt |  |  |  |  |
| 46 | `FL_6_YRLY_CLEAN_DR_CR_RATIO` | Total debit credit ratio filtere for relavant transactions for BR6. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | fl_6_yrly_cr_dr_ratio |  |  |  |  |
| 47 | `FL_6_YRLY_PASSTHROUGH_IND` | Indicator showing that account  hit Bursiness Rule 6 red flag. | tinyint | N | my_eprd_tb_fcc_cdd | my_eprd_tb_fcc_cdd | ENT_ACCT_RISK_PRFL |  |  |  |  |
| 48 | `FL_6_ANL_ADB` | Account's annual average daily balance. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | CUST_ACCT_REL_DLY_SNAP | anl_adb |  |  |  |  |
| 49 | `FL_6_N_DAYS_HIT` | Number of days account hits daily passthrouigh account rule for BR6. | int | N | my_eprd_tb_fcc_cdd | DLY_ACCT_TXN_SUM | FL_6_N_DAYS_HIT |  |  |  |  |
| 50 | `FL_6_T10_HIT_DAYS_LIST` | List of top 10 days account hits daily passthrough account rule for BR6. | string | N | my_eprd_tb_fcc_cdd | DLY_ACCT_TXN_SUM | txn_dt |  |  |  |  |
| 51 | `FL_6_T10_HIT_CLEAN_CR_LIST` | Top 10 filtered credit amount that hits daily passthrough account rule BR6. | string | N | my_eprd_tb_fcc_cdd | DLY_ACCT_TXN_SUM | br6_dly_clean_cr_amt |  |  |  |  |
| 52 | `FL_6_T10_HIT_CLEAN_DR_LIST` | Top 10 filtered debit amount that hits daily passthrough account rule BR6. | string | N | my_eprd_tb_fcc_cdd | DLY_ACCT_TXN_SUM | br6_dly_clean_dr_amt |  |  |  |  |
| 53 | `FL_6_T10_HIT_CLEAN_DR_CR_RATIO_LIST` | Top 10 filtered debit credit amount ratio that hits daily passthrough account rule BR10. | string | N | my_eprd_tb_fcc_cdd | DLY_ACCT_TXN_SUM | br6_dly_clean_dr_cr_ratio |  |  |  |  |
| 54 | `FL_7_YRLY_CLEAN_CR_AMT` | Total credit amount filtered for relavant transactions for BR7. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | fl_7_yrly_cr_amt |  |  |  |  |
| 55 | `FL_7_YRLY_DR_AMT` | Total debit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_YR_REV_ACCT_MTRC | tot_yrly_dr_cnt |  |  |  |  |
| 56 | `FL_7_DAYS_INCORPORATED` | Days since organization is incorporated as of review period end date. | int | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 57 | `FL_7_SNGL_CP_IND` | Indicator showing whether organization has a single control party. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 58 | `FL_8_NEW_INC_IND` | Indicator showing if organization is incorporated after review period start date. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 59 | `FL_8_NEW_ACCT_IND` | Indicator showing if account opened date is after review period start date. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 60 | `FL_8_NEW_ACCT_30D_END_DT` | Date 30 days after account opened date for Business Rule 8 if applicable. (FL_8_NEW_INCORP_IND = 1, FL_8_NEW_ACCT_IND=1) | date | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 61 | `FL_8_30D_CLEAN_CR_AMT` | Total credit amount filtered for relevant transactions for BR8 if applicable.  (FL_8_NEW_INCORP_IND = 1, FL_8_NEW_ACCT_IND=1) | decimal(18,6) | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 62 | `FL_9_HIT_CASH_DEP_AMT_LIST` | List of monthly cash deposit amount that hits Business Rule 9. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 63 | `FL_9_HIT_MONTHS_LIST` | List of transaction months that hits Business Rule 9. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 64 | `FL_9_MTH_CASH_DEP_THRSH` | Business rule 9 monthly cash deposit threshold amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 65 | `FL_10_N_DAYS_HIT` | Number of days account hits daily passthrouigh account rule for BR10. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 66 | `FL_10_T10_HIT_DAYS_LIST` | List of top 10 days account hits daily passthrough account rule for BR10. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 67 | `FL_10_T10_HIT_CLEAN_CR_LIST` | Top 10 filtered credit amount that hits daily passthrough account rule BR10. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 68 | `FL_10_T10_HIT_CLEAN_DR_LIST` | Top 10 filtered debit amount that hits daily passthrough account rule BR10. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 69 | `FL_10_T10_HIT_CLEAN_DR_CR_RATIO_LIST` | Top 10 filtered debit credit amount ratio that hits daily passthrough account rule BR10. | string | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 70 | `FL_10_CASH_WDRW_CNT` | Total cash withdrawal count. | int | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 71 | `FL_OOS_LN_BAL_CR_LMT_REDUC_PCT` | Loan account balance over credit limit percentage. | decimal(18,6) | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 72 | `FL_OOS_LN_CR_LMT` | Loan account credit limit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 73 | `FL_BUSN_RULE_ACCT_1_YES` | Indicator showing whether the account satisfied Business Rule 1. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 74 | `FL_BUSN_RULE_ACCT_1_NO` | Indicator showing whether the account did not satisfy Business Rule 1. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 75 | `FL_BUSN_RULE_ACCT_2_YES` | Indicator showing whether the account satisfied Business Rule 2. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 76 | `FL_BUSN_RULE_ACCT_2_NO` | Indicator showing whether the account did not satisfy Business Rule 2. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 77 | `FL_BUSN_RULE_ACCT_3_YES` | Indicator showing whether the account satisfied Business Rule 3. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 78 | `FL_BUSN_RULE_ACCT_3_NO` | Indicator showing whether the account did not satisfy Business Rule 3. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 79 | `FL_BUSN_RULE_ACCT_5_PROFIT_YES` | Indicator showing whether the account satisfied Business Rule 5, categorized under profit organization type. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 80 | `FL_BUSN_RULE_ACCT_5_NONPROFIT_YES` | Indicator showing whether the account satisfied Business Rule 5, categorized under non profit organization type. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 81 | `FL_BUSN_RULE_ACCT_5_NO` | Indicator showing whether the account did not satisfy Business Rule 5. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 82 | `FL_BUSN_RULE_ACCT_6_YES` | Indicator showing whether the account satisfied Business Rule 6. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 83 | `FL_BUSN_RULE_ACCT_6_NO` | Indicator showing whether the account did not satisfy Business Rule 6. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 84 | `FL_BUSN_RULE_ACCT_7_YES` | Indicator showing whether the account satisfied Business Rule 7. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 85 | `FL_BUSN_RULE_ACCT_7_NO` | Indicator showing whether the account did not satisfy Business Rule 7. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 86 | `FL_BUSN_RULE_ACCT_8_YES` | Indicator showing whether the account satisfied Business Rule 8. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 87 | `FL_BUSN_RULE_ACCT_8_NO` | Indicator showing whether the account did not satisfy Business Rule 8. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 88 | `FL_BUSN_RULE_ACCT_9_YES` | Indicator showing whether the account satisfied Business Rule 9. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 89 | `FL_BUSN_RULE_ACCT_9_NO` | Indicator showing whether the account did not satisfy Business Rule 9. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 90 | `FL_BUSN_RULE_ACCT_10_YES` | Indicator showing whether the account satisfied Business Rule 10. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 91 | `FL_BUSN_RULE_ACCT_10_NO` | Indicator showing whether the account did not satisfy Business Rule 10. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 92 | `FL_WHITELST_1_NO_TXN_ACCT` | Indicator showing if account qualifies for no transaction whitelist. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 93 | `FL_WHITELST_2_MIN_TXN_ACCT` | Indicator showing if account qualifies for minimal transaction whitelist. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 94 | `FL_WHITELST_3_BANK_INIT_TXN_ACCT` | Indicator showing if account qualifies for bank initiated transactions only whitelist. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 96 | `FL_OOS_SUSPC_FD_YES` | Indicator showing if account qualifies for FD criteria. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 97 | `FL_OOS_SUSPC_LN_HP_YES` | Indicator showing if a loan account meets the suspicious-behaviour out-of-scope criteria; non-loan accounts return null. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 98 | `FL_OOS_SUSPC_LN_HP_NO` | Indicator showing if a loan account does not meet the suspicious-behaviour out-of-scope criteria; non-loan accounts return null. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 99 | `FL_OOS_SUSPC_CC_YES` | Indicator showing if a credit/charge card account meet the suspicious-behaviour out-of-scope criteria; non credit/charge card accounts return null. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 100 | `FL_OOS_SUSPC_CC_NO` | Indicator showing if a credit/charge card account does not meet the suspicious-behaviour out-of-scope criteria; non credit/charge card accounts return null. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 101 | `FL_FINAL_WHITELIST_ACCT` | Indicator showing if account's final status can be whitelisted: whitelisted & do not hit any CASA Business rules or OOS red flags. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |

**Business logic**

`CAL_DT`

```sql
Select mis_dt from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`GCIF`

```sql
Select gcif from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`UCIF`

```sql
Select ucif from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`WRKF_ID`

```sql
Select wrkf_id from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`CUST_ID`

```sql
Select cust_id from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`RVIEW_PRD`

```sql
Select rview_prd from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`ACCT_NUM`

```sql
Select acct_num from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`PROD_HLDNG_TYPE`

```sql
Select prod_hldng_type from dataiku_db.aar_individual_mth_ref_precious after the source build-partition filter.
```

`TOT_YRLY_CR_AMT`

```sql
Select total_yrly_cr_amt from dataiku_db.aar_individual_annual_account_metrics_precious after the source build-partition filter.
```

`MAX_MO_CR_AMT`

```sql
Select max_mo_cr_amt from dataiku_db.aar_individual_annual_account_metrics_precious after the source build-partition filter.
```

`MAX_MO_DR_AMT`

```sql
Select max_mo_dr_amt from dataiku_db.aar_individual_annual_account_metrics_precious after the source build-partition filter.
```

`TOT_TXN_CNT`

```sql
COALESCE(total_yrly_cr_cnt, 0) + COALESCE(total_yrly_dr_cnt, 0) AS acct_txn_cnt
```

`AST`

```sql
COALESCE(experian_ast, redw_ast)
```

`PAIDUP_CAP`

```sql
COALESCE(experian_paidup_capital, redw_paidup_capital)
```

**Remarks**

- `TOT_YRLY_CR_AMT`: Keeping as string as required for output comment

### 2.17 ENT_CUST_RISK_PRFL

- **Description:** Customer level risk profile with all applicable customer level flags.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** latest snapshot

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | CUST | Base Source | N/A | GCIF+UCIF+WORKFLOW_ID+CUST_ID+REVIEW_PERIOD+MIS_DATE | N/A | No WHERE filter. GROUP BY gcif,ucif,workflow_id,cust_id,review_period,mis_date | Customer level aggregation using MAX/MIN over account-level flags. Product holding derived from MAX(CASE...) across CASA/Other product_holding_type. |
| 2 | my_eprd_tb_fcc_cdd | ENT_ACCT_RISK_PRFL | LEFT JOIN |  |  |  |  |  |  |
| 3 | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_CNTPTY_CR_RNK | LEFT JOIN |  |  |  |  |  |  |
| 4 | my_eprd_tb_fcc_cdd | ENT_DLY_CUST_TXN_SUM | LEFT JOIN |  |  |  |  |  |  |
| 5 | my_eprd_tb_fcc_cdd | ENT_YR_REV_CUST_MTRC | LEFT JOIN |  |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Date associated with the specified business event or activity. | date | Y | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | MIS_DATE | Direct Mapping |  |  |  |
| 2 | `GCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | GCIF | Direct Mapping |  |  |  |
| 3 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | bigint | Y | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | UCIF | Direct Mapping |  |  |  |
| 4 | `WRKF_ID` | Workflow-related identifier or attribute used for case management. | string | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | WORKFLOW_ID | Direct Mapping |  |  |  |
| 5 | `CUST_ID` | Customer-related attribute used for customer identification, profiling, or assessment. | string | Y | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | CUST_ID | Direct Mapping |  |  |  |
| 6 | `RVIEW_PRD` | 12-month review period covered by the dataset. | string | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | REVIEW_PERIOD | Direct Mapping |  |  |  |
| 7 | `TXN_STRT_DT` | Start date of the transaction review period. | date | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 8 | `TXN_END_DT` | End date of the transaction review period. | date | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 9 | `INC_DT` | Organization's incorporated date. | date | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 10 | `AST` | Organization's annual revenue. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 11 | `PROD_HLDNG` | Customer's rpoduct holding. | string | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL | PRODUCT_HOLDING_TYPE | Classification |  |  |  |
| 12 | `NM` | Customer full name. | string | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP | NM |  |  |  |  |
| 13 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 14 | `IDSTRY_DESC` | Organizzation's industry description. | string | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 15 | `N_ACCTS` | Number of accounts hold by customer. | int | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 16 | `N_CASA_ACCTS` | Number of CASA accounts hold by customer. | int | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 17 | `N_NON_CASA_ACCTS` | Number of non CASA accounts hold by customer. | int | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 18 | `N_OTHER_ACCTS` | Number of other accounts hold by customer. (Not CASA or not Non CASA) | int | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 19 | `N_CASA_WHITELIST_ACCTS` | Number of CASA accounts whitelisted. | int | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 20 | `TOT_YRLY_CR_AMT` | Customer's total yearly credit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 21 | `FL_1_ABNML_DEP` | Indicator identifying customers whose deposit activity is inconsistent with their Annual Sales Turnover. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 22 | `FL_2_SUSPC_CNTPTY` | Indicator identifying customers transacting with suspicious counterparties. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 23 | `FL_2_SUSPC_CNTPTY_CUSTLVL` | Indicator identifying customers transacting with suspicious counterparties evaluated at customer level. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 24 | `FL_2_SUSPC_CNTPTY_LIST` | Top 10 Susupicious counterparty list based on credit amount. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 25 | `FL_2_SUSPC_CNTPTY_DR_CNT_LIST` | Top 10 Susupicious counterparty debit count list. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 26 | `FL_2_SUSPC_CNTPTY_DR_AMT_LIST` | Top 10 suspicious counterparty debit amout list. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 27 | `FL_2_SUSPC_CNTPTY_CR_CNT_LIST` | Top 10 Susupicious counterparty credit count list. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 28 | `FL_2_SUSPC_CNTPTY_CR_AMT_LIST` | Top 10 suspicious counterparty credit amout list. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 29 | `FL_2_SUSPC_CNTPTY_FINAL_AL_LIST` | Top 10 suspicious counterparty v_final_al tagging list. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 30 | `FL_2_SUSPC_CNTPTY_MULE_MLEX_INFO_SOURCE_LIST` | Top 10 suspicious counterparty info source list. (filtered for MULE MLEX) | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 31 | `FL_2_SUSPC_CNTPTY_MULE_MLEX_RESOLUTION_LIST` | Top 10 suspicious counterparty resolution list. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 32 | `FL_3_ILGL_GMBL` | Indicator identifying customers with illegal gambling transactions. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 33 | `FL_3_ILGL_GMBL_CUSTLVL` | Indicator identifying customers with illegal gambling transactions evaluated at customer level. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 34 | `fl_3_sml_gmbl_cr_cnt` | Number of small gambling credit count. | int | N |  |  |  |  |  |  |  |
| 35 | `fl_3_gmbl_kw_list` |  | string | N |  |  |  |  |  |  |  |
| 36 | `FL_4_OUTDATED_INFO` | Indicator identifying customers with outdated information. | tinyint | N | my_eprd_tb_fcc_cdd | CUST_PRFL_DLY_SNAP |  |  |  |  |  |
| 37 | `fl_4_sts` | Customer's status. | string | N |  |  |  |  |  |  |  |
| 38 | `fl_4_exp_dt` | Customer's business ID expiry date. | date | N |  |  |  |  |  |  |  |
| 39 | `FL_5_ABNML_FRGN_DEP` | Indicator identifying customers with abnormal foreign deposit transactions. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 40 | `FL_6_PASSTHROUGH_LOW_ADB` | Indicator identifying customers with passthrough pattern transactions with low annual average daily balance. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 41 | `FL_7_SNGL_CP_ABNML_DEP_WDRW` | Indicator identifying customers with a single connected party and excessive inflow or outflow amount. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 42 | `FL_7_SNGL_CP_ABNML_DEP_WDRW_CUSTLVL` | Indicator identifying customers with a single connected party and excessive inflow or outflow amount evaluated at customer level. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 43 | `FL_8_NEW_INC_ABNML_DEP` | Indicator identifying customers with new incorporated date and excessive deposit amount. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 44 | `FL_9_ABNML_CASH_DEP` | Indicator identifying customers with excessive cash deposit amount. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 45 | `FL_10_PASSTHROUGH_CASH_WDRW` | Indicator identifying customers with passthrough transaction pattern or excessive cash withdrawal count. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 46 | `FL_WHITELST_1_NO_TXN` | Indicator showing if account qualifies for no transaction whitelist. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 47 | `FL_WHITELST_2_MIN_TXN` | Indicator showing if account qualifies for minimal transaction whitelist. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 48 | `FL_WHITELST_3_BANK_INIT_TXN_ONLY` | Indicator showing if account qualifies for bank initiated transactions only whitelist. | tinyint | N | my_eprd_tb_fcc_cdd |  |  |  |  |  |  |
| 50 | `FL_OOS_FD` | Indicator identifying customers with fixed deposit accounts. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 51 | `FL_OOS_SUSPC_LN_HP` | Indicator identifying customers with potentially suspicious hire purchase account behaviour. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |
| 52 | `FL_OOS_SUSPC_CC` | Indicator identifying customers with potentially suspicious credit or charge card behaviour. | tinyint | N | my_eprd_tb_fcc_cdd | ENT_MO_SUSPC_CARD_ASES |  |  |  |  |  |
| 53 | `N_CASA_RF` | Number of CASA accounts with flagged CASA rules. | int | N | my_eprd_tb_fcc_cdd | ENT_CUST_RISK_PRFL |  |  |  |  |  |
| 54 | `N_NON_CASA_RF` | Number of non CASA accounts with flagged non cASA rules. | int | N | my_eprd_tb_fcc_cdd | ENT_CUST_RISK_PRFL |  |  |  |  |  |
| 55 | `FL_FINAL_CASA_WHITELIST` | Indicator identifying customer with all CASA accounts whitelisted. | tinyint | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL |  |  |  |  |  |

**Business logic**

`CAL_DT`

```sql
Group by mis_date.
```

`GCIF`

```sql
Group by gcif.
```

`UCIF`

```sql
Group by ucif.
```

`WRKF_ID`

```sql
Group by workflow_id.
```

`CUST_ID`

```sql
Group by cust_id.
```

`RVIEW_PRD`

```sql
Group by review_period.
```

`PROD_HLDNG`

```sql
CASE
 WHEN MAX(CASE WHEN product_holding_type='CASA' THEN 1 ELSE 0 END)=1 AND MAX(CASE WHEN product_holding_type='Other' THEN 1 ELSE 0 END)=0 THEN 'CASA only'
 WHEN MAX(CASE WHEN product_holding_type='CASA' THEN 1 ELSE 0 END)=0 AND MAX(CASE WHEN product_holding_type='Other' THEN 1 ELSE 0 END)=1 THEN 'No CASA but have other product holding'
 WHEN MAX(CASE WHEN product_holding_type='CASA' THEN 1 ELSE 0 END)=1 AND MAX(CASE WHEN product_holding_type='Other' THEN 1 ELSE 0 END)=1 THEN 'CASA and other product holding'
 ELSE 'No product holding' END.
```

### 2.18 AAR_ENT_CUST_PRFL

- **Description:** Output file with customer level profile information to be consumed by PowerBi Dashboard.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** NEW · **Retention:** Historical

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | BASE Source |  |  |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | LEFT JOIN |  |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `WRKF_ID` | Workflow-related identifier or attribute used for case management. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | WRKF_ID | Direct Mapping |  |  |  |
| 2 | `UCIF` | Global Customer Identifier used to uniquely identify a customer across banking systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | UCIF | Direct Mapping |  |  |  |
| 3 | `GCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | string | Y | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | GCIF | Direct Mapping |  |  |  |
| 4 | `NM` | Organization's full name. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | NM | Direct Mapping |  |  |  |
| 5 | `INC_DT` | Organization's incorporated date. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | INCORP_DT | Direct Mapping |  |  |  |
| 6 | `LEGAL_STRC` | Organization's legal structure. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | V_LEGAL_STRUCTURE | Direct Mapping |  |  |  |
| 7 | `IDSTRY_DESC` | Organization's industry description. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | V_INDUSTRY_DESC | Direct Mapping |  |  |  |
| 8 | `AST` | Organization's annual sales turnover. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | ANNUAL_SALES_TURNOVER | Direct Mapping |  |  |  |
| 9 | `PAIDUP_CAP` | Organization's paidup capital. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | PAIDUP_CAPITAL | Direct Mapping |  |  |  |
| 10 | `NOB` | Organization's nature's of business. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | NATURE_OF_BUSINESS |  |  |  |  |
| 11 | `RVIEW_PRD` | Organization's 12 months review period. | string | N | my_eprd_tb_fcc_cdd | ENT_CUST_PRFL_DLY_SNAP | RVIEW_PRD |  |  |  |  |
| 12 | `TOT_YRLY_CR_AMT` | Organization's total yearly credit amount. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | tot_yrly_cr_amt |  |  |  |  |

**Business logic**

`WRKF_ID`

```sql
Select WRKF_ID directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`UCIF`

```sql
Select UCIF directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`GCIF`

```sql
Select GCIF directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`NM`

```sql
Select NM directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`INC_DT`

```sql
Select DOB directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`LEGAL_STRC`

```sql
Select INCM_RNG_DESC as INCM_RNG directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`IDSTRY_DESC`

```sql
Select OCCP directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`AST`

```sql
Select OCCP_SECTR directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

`PAIDUP_CAP`

```sql
Select EMPLR directly from dataiku_db.CUST_RISK_PRFLWHERE year = '${fcc_build_year}'
AND month = '${fcc_build_month}'
AND day = '${fcc_build_day}'
```

### 2.19 AAR_CUST_REVIEW_SUMMARY

- **Description:** Output file with customer level comment to to be consumed by Trinity.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** EXISTING · **Retention:** Historical

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_CUST_RISK_PRFL |  |  |  |  |  |  |  |
| 2 | my_eprd_tb_fcc_cdd | ENT_ACCT_RISK_PRFL |  |  |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `WRKF_ID` | Workflow-related identifier or attribute used for case management. | STRING | N | my_eprd_tb_fcc_cdd | ENT_CUST_RISK_PRFL | WRKF_ID |  |  |  |  |
| 2 | `UCIF` | Universal Customer Identifier assigned to a customer and used across customer platforms. | STRING | Y | my_eprd_tb_fcc_cdd | ENT_CUST_RISK_PRFL | UCIF |  |  |  |  |
| 3 | `CUST_INFO` | Customer info narrative based on the demographic information | STRING | N | my_eprd_tb_fcc_cdd | ENT_CUST_RISK_PRFL | AGE/ OCCP/ INCM_RNG_DESC/ RVIEW_PRD/ EMPLR/ MM2H/ SAL_SRC/ SAL_MTCH_BY/ LTST_TRAN_DT/ TOT_SAL_TRAN_CNT/ SAL_ERN_IND |  |  |  |  |
| 4 | `TA_COMT_CMBN` | Transaction analysis comments based on the flags of all accounts | STRING | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL / CUST_RISK_PRFL / WRTUP_REF | IS_DORMANT_ACCT/ ACCT_NUM/ PARAM_NO/ PARAM_NM/ FLAG/ SUB_FLAG/ TRIGR_COL/ TRIGR_VAL/ STS/ SCRP/ DEC_PLACES/ ALL FLAGS COL |  |  |  |  |
| 5 | `GOS_RSN_CMBN` | Ground of suspicions combined for all the accounts | STRING | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL / WRTUP_REF | GOS/ ACCT_NUM/ PARAM_NO/ PARAM_NM/ FLAG/ SUB_FLAG/ TRIGR_COL/ TRIGR_VAL/ ALL FLAGS COL |  |  |  |  |
| 6 | `CNCLD` | Final status of the customer based on the rules flagged, product holding and whitelist status | STRING | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL / CUST_RISK_PRFL / WRTUP_REF | PROD_HLDNG/ IS_CUST_WHITELISTED/ ALL FLAGS COL |  |  |  |  |
| 7 | `FL_WRITEUP` | Total flags triggered for the customer | STRING | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL / CUST_RISK_PRFL / WRTUP_REF | FLAG_WRITEUP/ PARAM_NO/ PARAM_NM/ FLAG/ SUB_FLAG/ TRIGR_COL/ TRIGR_VAL/ ALL FLAGS COL |  |  |  |  |
| 8 | `FNL_STS` | Final status of the customer based on the conclusion, product holding and whitelist status | STRING | N | my_eprd_tb_fcc_cdd | ACCT_RISK_PRFL / CUST_RISK_PRFL /WRTUP_REF | IS_CUST_WHITELISTED/ ALL FLAG COL |  |  |  |  |
| 9 | `V_INST_CD` | Institution code of the customer | STRING | N | my_eprd_tb_fcc_cdd | CUST_RISK_PRFL |  |  |  |  |  |

### 2.20 AAR_ACCT_ACTV_MO_SNAP

- **Description:** Output file with account level transaction summary to be consumed by PowerBi Dashboard.
- **Schema:** `my_eprd_tb_fcc_cdd` · **New/Existing:** EXISTING · **Retention:** Historical
- **Updated by:** Ruzaldeen
- **Update date:** 2026-10-01

**Source tables & joins**

| # | Schema | Table | Alias | Join type | Joined to | Join key | Join condition | Filter / partition | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 1 | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | Account with all review months reference | Base Source (full review period month for all accounts for months/ accts with no txn) | N/A | WORKFLOW_ID + GCIF + UCIF + ACCT_NUM + MTH | N/A | year | Column aliases are applied in the SELECT list. NULL constants are assigned to cntpty, desc, tot_cnt and tot_amt. Static constant 'acct_summ' is assigned to cat. |
| 2 | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | Txn data | txn data |  |  |  |  |  |

**Column mapping**

| No | Column | Description | Type | PK | Source schema | Source table | Source column | Mapping type | Granularity | Status | Rule |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `CAL_DT` | Run date of the table, aligned to the Business Date Key used for the monthly processing cycle. | date | N | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | CAL_DT |  |  |  |  |
| 2 | `WRKF_ID` | Identifier of the workflow under which the account activity review is performed. | string | N | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | WRKF_ID |  |  |  |  |
| 3 | `GCIF` | Global Customer Identification Number used to identify the customer across systems. | string | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | GCIF |  |  |  |  |
| 4 | `UCIF` | Universal Customer Identification Number used to identify the customer across systems. | bigint | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | UCIF |  |  |  |  |
| 5 | `ACCT_NUM` | Account number associated with the monthly account activity summary. | string | Y | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | ACCT_NUM |  |  |  |  |
| 6 | `RVIEW_MO` | Review month for which the account activity is summarised. | string | N | my_eprd_tb_fcc_cdd | ENT_ACCT_REV_REF | RVIEW_MO |  |  |  |  |
| 7 | `CNTPTY` | Counterparty associated with the summarised account activity. | string | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | CNTPTY |  |  |  |  |
| 8 | `DESC` | Description of the summarised account activity. | string | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TXN_DESC |  |  |  |  |
| 9 | `CAT` | Category assigned to the summarised account activity. | string | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TXN_CAT |  |  |  |  |
| 10 | `DEP_AMT` | Total credit amount recorded for the account during the review month. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | DEP_AMT |  |  |  |  |
| 11 | `DEP_CNT` | Total number of credit transactions recorded for the account during the review month. | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | DEP_CNT |  |  |  |  |
| 12 | `WDRW_AMT` | Total debit amount recorded for the account during the review month. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | WDRW_AMT |  |  |  |  |
| 13 | `WDRW_CNT` | Total number of debit transactions recorded for the account during the review month. | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | WDRW_CNT |  |  |  |  |
| 14 | `TOT_AMT` | Total transaction amount recorded for the account, counterparty, and activity category during the review month. | decimal(18,6) | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TOT_AMT |  |  |  |  |
| 15 | `TOT_CNT` | Total number of transactions recorded for the account, counterparty, and activity category during the review month. | bigint | N | my_eprd_tb_fcc_cdd | ENT_DV_TXN_DTL | TOT_CNT |  |  |  |  |
