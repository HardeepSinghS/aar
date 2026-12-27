# AAR Entities ERD

Source: Unified AAR Entities PySpark pipeline (`aar_entities/aar_entities_pyspark/`, 20 V3 packages) aligned to `AAR_Entities_Mapping_V3.md` (20 target tables + shared `WRTUP_REF`; WL4 Consistency 6 tables KIV; `EXPERIAN_INFO` inlined as CTE) and the AAR Individual 2.0 metric-mart + `WRTUP_REF` standard. The two Mermaid blocks match the structure, entity definitions, cardinality markers, and styles of `ERD_Individual.md`. Copy either block into a Mermaid-compatible editor to work with the diagram.

## Data model

Logical entity-relationship model covering all **21 AAR Entities V3 tables** (**20 generated tables** in `my_eprd_tb_fcc_cdd` shown in red — including `EXPERIAN_INFO` inlined as a CTE inside `ENT_CUST_PRFL_DLY_SNAP` and shared `AAR_CUST_REVIEW_SUMMARY` / `AAR_ACCT_ACTV_MO_SNAP` — plus **1 shared manual write-up reference table** `WRTUP_REF` [`my_eprd_tb_stg.s943015_aar_ref_writeup`, shared with AAR Individual] shown in green). *(Note: The 6 WL4 Consistency tables are deferred as KIV in `AAR_Entities_Mapping_V3.md`.)*

```mermaid
erDiagram
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_CUST_ACCT_REL_DLY_SNAP : "customer to accounts"
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_ACCT_REV_REF : "expands by review month"
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_DV_TXN_DTL : "account transactions"

    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_DLY_ACCT_TXN_SUM : "account context"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_DLY_ACCT_TXN_SUM : "industry & org thresholds"
    ENT_DV_TXN_DTL ||--o{ ENT_DLY_ACCT_TXN_SUM : "daily account aggregation"

    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_DLY_CUST_TXN_SUM : "customer context"
    ENT_DV_TXN_DTL ||--o{ ENT_DLY_CUST_TXN_SUM : "daily customer aggregation"

    ENT_ACCT_REV_REF ||--o{ ENT_MO_REV_ACCT_MTRC : "monthly review spine"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_MO_REV_ACCT_MTRC : "industry & org thresholds"
    ENT_DV_TXN_DTL ||--o{ ENT_MO_REV_ACCT_MTRC : "monthly transactions"

    ENT_MO_REV_ACCT_MTRC ||--o{ ENT_YR_REV_ACCT_MTRC : "yearly account aggregation"
    ENT_YR_REV_ACCT_MTRC ||--o{ ENT_YR_REV_CUST_MTRC : "yearly customer aggregation"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_YR_REV_CUST_MTRC : "paidup & single cp attributes"




    ENT_DV_TXN_DTL ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "yearly counterparty aggregation"
    ENT_YR_REV_ACCT_CNTPTY_TXN_SUM ||--o{ ENT_YR_REV_CUST_CNTPTY_TXN_SUM : "customer counterparty rollup"
    ENT_YR_REV_ACCT_CNTPTY_TXN_SUM ||--o{ ENT_YR_REV_ACCT_CNTPTY_CR_RNK : "top 10 account counterparties"
    ENT_YR_REV_CUST_CNTPTY_TXN_SUM ||--o{ ENT_YR_REV_CUST_CNTPTY_CR_RNK : "top 10 customer counterparties"

    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_MO_SUSPC_CC_ASES : "entity customer scope"
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_MO_SUSPC_CC_ASES : "card account metadata"
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_MO_SUSPC_LN_HP_ASES : "loan hp assessment"

    ENT_ACCT_REV_REF ||--o{ AAR_ACCT_ACTV_MO_SNAP : "monthly activity spine"
    ENT_DV_TXN_DTL ||--o{ AAR_ACCT_ACTV_MO_SNAP : "monthly activity breakdown"

    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_ACCT_RISK_PRFL : "risk profile spine"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_ACCT_RISK_PRFL : "customer attributes"
    ENT_DV_TXN_DTL ||--o{ ENT_ACCT_RISK_PRFL : "non-bank-init txn count"
    ENT_DLY_ACCT_TXN_SUM ||--o{ ENT_ACCT_RISK_PRFL : "daily rules (BR3/BR6/BR8/BR10)"
    ENT_MO_REV_ACCT_MTRC ||--o{ ENT_ACCT_RISK_PRFL : "monthly cash deposit (BR9)"
    ENT_YR_REV_ACCT_MTRC ||--o{ ENT_ACCT_RISK_PRFL : "yearly account metrics"
    ENT_YR_REV_ACCT_CNTPTY_CR_RNK ||--o{ ENT_ACCT_RISK_PRFL : "suspicious counterparty (BR2)"
    ENT_MO_SUSPC_CC_ASES ||--o{ ENT_ACCT_RISK_PRFL : "OOS credit & charge cards"
    ENT_MO_SUSPC_LN_HP_ASES ||--o{ ENT_ACCT_RISK_PRFL : "OOS loan hp assessment"

    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_CUST_RISK_PRFL : "customer base & BR4"
    ENT_ACCT_RISK_PRFL ||--o{ ENT_CUST_RISK_PRFL : "account risk rollup"
    ENT_DLY_CUST_TXN_SUM ||--o{ ENT_CUST_RISK_PRFL : "BR3 customer gambling"
    ENT_YR_REV_CUST_CNTPTY_CR_RNK ||--o{ ENT_CUST_RISK_PRFL : "BR2 customer counterparty"
    ENT_YR_REV_CUST_MTRC ||--o{ ENT_CUST_RISK_PRFL : "BR7 customer single cp"

    ENT_CUST_RISK_PRFL ||--o{ AAR_ENT_CUST_PRFL : "entity profile output"

    ENT_ACCT_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "account review"
    ENT_CUST_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "customer review"
    WRTUP_REF ||--o{ AAR_CUST_REVIEW_SUMMARY : "writeup reference"



    ENT_CUST_PRFL_DLY_SNAP {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
        string cust_id PK
    }

    ENT_CUST_ACCT_REL_DLY_SNAP {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
        string cust_id PK
        bigint acct_id PK
        string acct_num PK
    }

    ENT_ACCT_REV_REF {
        date cal_dt PK
        string gcif PK
        string acct_num PK
        string rview_mo PK
    }

    ENT_DV_TXN_DTL {
        date cal_dt PK
        timestamp txn_dttm PK
        string chnl PK
        string gcif PK
        bigint ucif PK
        string acct_num PK
    }

    ENT_DLY_ACCT_TXN_SUM {
        date cal_dt PK
        date txn_dt PK
        string chnl PK
        string gcif PK
        string acct_num PK
    }

    ENT_DLY_CUST_TXN_SUM {
        date cal_dt PK
        date txn_dt PK
        string gcif PK
        bigint ucif PK
    }

    ENT_MO_REV_ACCT_MTRC {
        date cal_dt PK
        string gcif PK
        string acct_num PK
        string rview_mo PK
    }

    ENT_YR_REV_ACCT_MTRC {
        date cal_dt PK
        string gcif PK
        string acct_num PK
    }

    ENT_YR_REV_CUST_MTRC {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
    }







    ENT_YR_REV_ACCT_CNTPTY_TXN_SUM {
        date cal_dt PK
        string gcif PK
        string acct_num PK
        string cntpty PK
    }

    ENT_YR_REV_CUST_CNTPTY_TXN_SUM {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
        string cntpty PK
    }

    ENT_YR_REV_ACCT_CNTPTY_CR_RNK {
        date cal_dt PK
        string gcif PK
        string acct_num PK
    }

    ENT_YR_REV_CUST_CNTPTY_CR_RNK {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
    }

    ENT_MO_SUSPC_CC_ASES {
        date cal_dt PK
        string gcif PK
        string acct_num PK
        string rview_mo PK
    }

    ENT_MO_SUSPC_LN_HP_ASES {
        date cal_dt PK
        string gcif PK
        string acct_num PK
    }

    AAR_ACCT_ACTV_MO_SNAP {
        date cal_dt PK
        string gcif PK
        string acct_num PK
        string rview_mo PK
        string cat PK
    }

    ENT_ACCT_RISK_PRFL {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
        string acct_num PK
    }

    ENT_CUST_RISK_PRFL {
        date cal_dt PK
        string gcif PK
        bigint ucif PK
        string wrkf_id
    }

    AAR_ENT_CUST_PRFL {
        string wrkf_id
        string ucif PK
        string gcif PK
    }

    AAR_CUST_REVIEW_SUMMARY {
        string wrkf_id
        string ucif PK
        string fnl_sts
    }

    WRTUP_REF {
        string id PK
        string cat
        string grnlt
        string trigr_col
        string trigr_val
        string param_nm
        string sts
    }


    style ENT_CUST_PRFL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_CUST_ACCT_REL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_ACCT_REV_REF fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_DV_TXN_DTL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_DLY_ACCT_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_DLY_CUST_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_MO_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_CUST_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_ACCT_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_CUST_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_ACCT_CNTPTY_CR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_CUST_CNTPTY_CR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_MO_SUSPC_CC_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_MO_SUSPC_LN_HP_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_ACCT_ACTV_MO_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_ACCT_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_CUST_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_ENT_CUST_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_CUST_REVIEW_SUMMARY fill:#F4CCCC,stroke:#CC0000,stroke-width:3px

    style WRTUP_REF fill:#D9EAD3,stroke:#38761D,stroke-width:3px
```

## Source-to-target lineage


```mermaid
erDiagram
    %% EXPERIAN SOURCES
    MY_EPRD_TB_SI_SI943006_CDDC_INFO_COMPANY ||--o{ ENT_CUST_PRFL_DLY_SNAP : "company base"
    MY_EPRD_TB_SI_SI943010_CDDC_INFO_BUSINESS ||--o{ ENT_CUST_PRFL_DLY_SNAP : "business base"
    MY_EPRD_TB_SI_SI943007_CDDC_OFFICER_COMPANY ||--o{ ENT_CUST_PRFL_DLY_SNAP : "directors"
    MY_EPRD_TB_SI_SI943008_CDDC_SHAREHOLDER_COMPANY ||--o{ ENT_CUST_PRFL_DLY_SNAP : "shareholders"
    MY_EPRD_TB_SI_SI943009_CDDC_FINANCIAL_COMPANY ||--o{ ENT_CUST_PRFL_DLY_SNAP : "latest financials"

    %% CUSTOMER SOURCES
    MY_EPRD_TB_SI_SI943002_CDDC_AAR_CASE_GCIF ||--o{ ENT_CUST_PRFL_DLY_SNAP : "base (class O)"
    SG_EPRD_TB_SI_SI553014_TRT_PARTY_GLOBAL ||--o{ ENT_CUST_PRFL_DLY_SNAP : enriches
    SG_EPRD_TB_SI_SI553016_TRT_PARTY_LOCAL ||--o{ ENT_CUST_PRFL_DLY_SNAP : enriches
    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP ||--o{ ENT_CUST_PRFL_DLY_SNAP : "cust_id lookup"
    SG_EPRD_TB_SI_SI553048_TRT_INDUSTRY ||--o{ ENT_CUST_PRFL_DLY_SNAP : lookup
    MY_EPRD_TB_SI_SI943013_REF_CDDC_INDUSTRY_TYPE ||--o{ ENT_CUST_PRFL_DLY_SNAP : reference
    SG_EPRD_TB_SI_SI553004_TRT_PARTY_CORP_PROFILE ||--o{ ENT_CUST_PRFL_DLY_SNAP : "org size"
    SG_EPRD_TB_SI_SI553013_TRT_PARTY_FINANCIALS ||--o{ ENT_CUST_PRFL_DLY_SNAP : "redw financials"
    SG_EPRD_TB_SI_SI553017_TRT_PARTY_PARTY_RELATIONSHIP ||--o{ ENT_CUST_PRFL_DLY_SNAP : "redw single cp"

    %% ACCOUNT SOURCES
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_CUST_ACCT_REL_DLY_SNAP : "customer to accounts"
    MY_EPRD_TD_HDP_TRANSIT_ACCT_MO_SNAP ||--o{ ENT_CUST_ACCT_REL_DLY_SNAP : "account source"
    MY_EPRD_TD_HDP_TRANSIT_PROD_MO_SNAP ||--o{ ENT_CUST_ACCT_REL_DLY_SNAP : "product lookup"
    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_BAL ||--o{ ENT_CUST_ACCT_REL_DLY_SNAP : "balance & annual adb"

    %% REVIEW SPINE & TRANSACTIONS
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_ACCT_REV_REF : "review months"
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_DV_TXN_DTL : "account transactions"
    MY_EPRD_TB_SI_SI106006_SVG_SAFJRN ||--o{ ENT_DV_TXN_DTL : "saving transactions"
    MY_EPRD_TB_SI_SI100001_CBS_MEDTL ||--o{ ENT_DV_TXN_DTL : "current transactions"
    MY_EPRD_TB_UTL_TRAN_REF_CORE ||--o{ ENT_DV_TXN_DTL : "transaction lookup"
    MY_EPRD_TB_SI_SI943004_REF_FCC_SENSITIVE_KW ||--o{ ENT_DV_TXN_DTL : "sensitive keywords"
    MY_EPRD_TB_SI_SI943001_REF_FCC_BANK_ORIGIN_TXN_CODE ||--o{ ENT_DV_TXN_DTL : "bank origin codes"

    %% DAILY / MONTHLY / YEARLY METRICS
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_DLY_ACCT_TXN_SUM : "account context"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_DLY_ACCT_TXN_SUM : "rule thresholds"
    ENT_DV_TXN_DTL ||--o{ ENT_DLY_ACCT_TXN_SUM : "daily account aggregation"

    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_DLY_CUST_TXN_SUM : "customer context"
    ENT_DV_TXN_DTL ||--o{ ENT_DLY_CUST_TXN_SUM : "daily customer aggregation"

    ENT_ACCT_REV_REF ||--o{ ENT_MO_REV_ACCT_MTRC : "monthly review spine"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_MO_REV_ACCT_MTRC : "rule thresholds"
    ENT_DV_TXN_DTL ||--o{ ENT_MO_REV_ACCT_MTRC : "monthly transactions"

    ENT_MO_REV_ACCT_MTRC ||--o{ ENT_YR_REV_ACCT_MTRC : "yearly aggregation"
    ENT_YR_REV_ACCT_MTRC ||--o{ ENT_YR_REV_CUST_MTRC : "yearly customer rollup"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_YR_REV_CUST_MTRC : "paidup & single cp"

    ENT_ACCT_REV_REF ||--o{ AAR_ACCT_ACTV_MO_SNAP : "activity spine"
    ENT_DV_TXN_DTL ||--o{ AAR_ACCT_ACTV_MO_SNAP : "monthly activity"





    %% COUNTERPARTY (BR2)
    ENT_DV_TXN_DTL ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "counterparty aggregation"
    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "cleaned name match"
    SG_EPRD_TB_SI_SI553001_TRT_CROSS_REFERENCE ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "gcif to ucif"
    SG_EPRD_TB_SI_SI553016_TRT_PARTY_LOCAL ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "cntpty risk rating"
    SG_EPRD_TB_SI_SI553048_TRT_INDUSTRY ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "cntpty industry"
    SG_EPRD_TB_SI_SI553022_TRT_PARTY_WATCHLIST_MATCH ||--o{ ENT_YR_REV_ACCT_CNTPTY_TXN_SUM : "MULE/MLEX watchlist"

    ENT_YR_REV_ACCT_CNTPTY_TXN_SUM ||--o{ ENT_YR_REV_CUST_CNTPTY_TXN_SUM : "customer rollup"
    ENT_YR_REV_ACCT_CNTPTY_TXN_SUM ||--o{ ENT_YR_REV_ACCT_CNTPTY_CR_RNK : "top 10 acct"
    ENT_YR_REV_CUST_CNTPTY_TXN_SUM ||--o{ ENT_YR_REV_CUST_CNTPTY_CR_RNK : "top 10 cust"

    %% NON-CASA OOS: CARDS & LOANS
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_MO_SUSPC_CC_ASES : "entity scope"
    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP ||--o{ ENT_MO_SUSPC_CC_ASES : "non-individual segment"
    MY_EPRD_TB_SI_SI640006_D_CPDCRD ||--o{ ENT_MO_SUSPC_CC_ASES : "credit & charge card master"
    MY_EPRD_TB_SI_SI640012_D_CPDSTMT ||--o{ ENT_MO_SUSPC_CC_ASES : "card monthly spend"
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_MO_SUSPC_CC_ASES : "card acct metadata"

    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_MO_SUSPC_LN_HP_ASES : "loan hp accounts"
    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_BAL ||--o{ ENT_MO_SUSPC_LN_HP_ASES : "latest balance"
    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_LMT ||--o{ ENT_MO_SUSPC_LN_HP_ASES : "latest limit"

    %% ACCOUNT RISK PROFILE
    ENT_CUST_ACCT_REL_DLY_SNAP ||--o{ ENT_ACCT_RISK_PRFL : "risk profile spine"
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_ACCT_RISK_PRFL : "customer attributes"
    ENT_DV_TXN_DTL ||--o{ ENT_ACCT_RISK_PRFL : "non-bank-init count"
    ENT_DLY_ACCT_TXN_SUM ||--o{ ENT_ACCT_RISK_PRFL : "daily rules"
    ENT_MO_REV_ACCT_MTRC ||--o{ ENT_ACCT_RISK_PRFL : "BR9 cash deposit"
    ENT_YR_REV_ACCT_MTRC ||--o{ ENT_ACCT_RISK_PRFL : "yearly metrics"
    ENT_YR_REV_ACCT_CNTPTY_CR_RNK ||--o{ ENT_ACCT_RISK_PRFL : "BR2 acct ranking"
    ENT_MO_SUSPC_CC_ASES ||--o{ ENT_ACCT_RISK_PRFL : "OOS cards >= 4m"
    ENT_MO_SUSPC_LN_HP_ASES ||--o{ ENT_ACCT_RISK_PRFL : "OOS loan hp"

    %% CUSTOMER RISK PROFILE
    ENT_CUST_PRFL_DLY_SNAP ||--o{ ENT_CUST_RISK_PRFL : "customer base & BR4"
    ENT_ACCT_RISK_PRFL ||--o{ ENT_CUST_RISK_PRFL : "account risk rollup"
    ENT_DLY_CUST_TXN_SUM ||--o{ ENT_CUST_RISK_PRFL : "BR3 cust gambling"
    ENT_YR_REV_CUST_CNTPTY_CR_RNK ||--o{ ENT_CUST_RISK_PRFL : "BR2 cust ranking"
    ENT_YR_REV_CUST_MTRC ||--o{ ENT_CUST_RISK_PRFL : "BR7 cust single cp"

    %% PRESENTATION OUTPUTS
    ENT_CUST_RISK_PRFL ||--o{ AAR_ENT_CUST_PRFL : "entity profile output"
    ENT_ACCT_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "account review"
    ENT_CUST_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "customer review"
    MY_EPRD_TB_STG_S943015_AAR_REF_WRITEUP ||--o{ WRTUP_REF : "shared manual ref"
    WRTUP_REF ||--o{ AAR_CUST_REVIEW_SUMMARY : "writeup reference"


    %% PHYSICAL SOURCES

    MY_EPRD_TB_SI_SI943006_CDDC_INFO_COMPANY {
        string v_ucif_id
        date date_incorporated
    }

    MY_EPRD_TB_SI_SI943010_CDDC_INFO_BUSINESS {
        string v_ucif_id
        date registration_date
    }

    MY_EPRD_TB_SI_SI943007_CDDC_OFFICER_COMPANY {
        string v_ucif_id
        string officer_position
    }

    MY_EPRD_TB_SI_SI943008_CDDC_SHAREHOLDER_COMPANY {
        string v_ucif_id
        decimal perc_of_shares
    }

    MY_EPRD_TB_SI_SI943009_CDDC_FINANCIAL_COMPANY {
        string v_ucif_id
        date financial_year_end
    }

    MY_EPRD_TB_SI_SI943002_CDDC_AAR_CASE_GCIF {
        string v_cust_cif_id
        string v_ucif_id
        string workflow_id
        string v_party_class
    }

    SG_EPRD_TB_SI_SI553014_TRT_PARTY_GLOBAL {
        string v_ucif_id
    }

    SG_EPRD_TB_SI_SI553016_TRT_PARTY_LOCAL {
        string v_ucif_id
    }

    SG_EPRD_TB_SI_SI553004_TRT_PARTY_CORP_PROFILE {
        string v_ucif_id
    }

    SG_EPRD_TB_SI_SI553013_TRT_PARTY_FINANCIALS {
        string v_ucif_id
    }

    SG_EPRD_TB_SI_SI553017_TRT_PARTY_PARTY_RELATIONSHIP {
        string v_prim_pty_ucif_id
        string v_sec_pty_ucif_id
    }

    SG_EPRD_TB_SI_SI553001_TRT_CROSS_REFERENCE {
        string v_ucif_id
        string v_cust_cif_id
    }

    SG_EPRD_TB_SI_SI553022_TRT_PARTY_WATCHLIST_MATCH {
        string v_ucif_id
        string v_info_source
        string v_resolution
    }

    SG_EPRD_TB_SI_SI553048_TRT_INDUSTRY {
        string v_industry_code
    }

    MY_EPRD_TB_SI_SI943013_REF_CDDC_INDUSTRY_TYPE {
        string v_industry_code
    }

    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP {
        string gcif
        string cust_id
        date me_dt
    }

    MY_EPRD_TD_HDP_TRANSIT_ACCT_MO_SNAP {
        string prmry_cust_id
        bigint acct_id
        string acct_num
    }

    MY_EPRD_TD_HDP_TRANSIT_PROD_MO_SNAP {
        string prod_id
        date me_dt
    }

    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_BAL {
        bigint acct_id
        date me_dt
    }

    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_LMT {
        bigint acct_id
        date cal_dt
    }

    MY_EPRD_TB_SI_SI106006_SVG_SAFJRN {
        string jacct
    }

    MY_EPRD_TB_SI_SI100001_CBS_MEDTL {
        bigint acct_number
    }

    MY_EPRD_TB_UTL_TRAN_REF_CORE {
        string src_chnl_cd
        string tran_cd
        string prod_type
    }

    MY_EPRD_TB_SI_SI943004_REF_FCC_SENSITIVE_KW {
        string category
        string sensitive_keywords
    }

    MY_EPRD_TB_SI_SI943001_REF_FCC_BANK_ORIGIN_TXN_CODE {
        string prod_chnl
        string tran_cd
    }






    MY_EPRD_TB_SI_SI640006_D_CPDCRD {
        string i_gcif
        string i_cardholder
    }

    MY_EPRD_TB_SI_SI640012_D_CPDSTMT {
        bigint col_cardno
    }

    MY_EPRD_TB_STG_S943015_AAR_REF_WRITEUP {
        string id
        string trigr_col
        string trigr_val
    }


    %% 28 PROJECT TABLES


    ENT_CUST_PRFL_DLY_SNAP {
        string gcif PK
        bigint ucif PK
    }

    ENT_CUST_ACCT_REL_DLY_SNAP {
        string gcif PK
        bigint acct_id PK
        string acct_num PK
    }

    ENT_ACCT_REV_REF {
        string gcif PK
        string acct_num PK
        string rview_mo PK
    }

    ENT_DV_TXN_DTL {
        string acct_num
    }

    ENT_DLY_ACCT_TXN_SUM {
        string acct_num PK
        date txn_dt PK
    }

    ENT_DLY_CUST_TXN_SUM {
        string gcif PK
        bigint ucif PK
        date txn_dt PK
    }

    ENT_MO_REV_ACCT_MTRC {
        string gcif PK
        string acct_num PK
        string rview_mo PK
    }

    ENT_YR_REV_ACCT_MTRC {
        string gcif PK
        string acct_num PK
    }

    ENT_YR_REV_CUST_MTRC {
        string gcif PK
        bigint ucif PK
    }







    ENT_YR_REV_ACCT_CNTPTY_TXN_SUM {
        string gcif PK
        string acct_num PK
        string cntpty PK
    }

    ENT_YR_REV_CUST_CNTPTY_TXN_SUM {
        string gcif PK
        bigint ucif PK
        string cntpty PK
    }

    ENT_YR_REV_ACCT_CNTPTY_CR_RNK {
        string gcif PK
        string acct_num PK
    }

    ENT_YR_REV_CUST_CNTPTY_CR_RNK {
        string gcif PK
        bigint ucif PK
    }

    ENT_MO_SUSPC_CC_ASES {
        string gcif PK
        string acct_num PK
        string rview_mo PK
    }

    ENT_MO_SUSPC_LN_HP_ASES {
        string gcif PK
        string acct_num PK
    }

    AAR_ACCT_ACTV_MO_SNAP {
        string gcif PK
        string acct_num PK
        string rview_mo PK
        string cat PK
    }

    ENT_ACCT_RISK_PRFL {
        string gcif PK
        string acct_num PK
    }

    ENT_CUST_RISK_PRFL {
        string gcif PK
        string wrkf_id
    }

    AAR_ENT_CUST_PRFL {
        string gcif PK
        string wrkf_id
    }

    AAR_CUST_REVIEW_SUMMARY {
        string wrkf_id
        string fnl_sts
    }

    WRTUP_REF {
        string id PK
        string trigr_col
        string trigr_val
        string param_nm
        string cat
        string sts
    }


    %% GENERATED TABLES = RED

    style ENT_CUST_PRFL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_CUST_ACCT_REL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_ACCT_REV_REF fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_DV_TXN_DTL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_DLY_ACCT_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_DLY_CUST_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_MO_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_CUST_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_ACCT_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_CUST_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_ACCT_CNTPTY_CR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_YR_REV_CUST_CNTPTY_CR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_MO_SUSPC_CC_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_MO_SUSPC_LN_HP_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_ACCT_ACTV_MO_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_ACCT_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ENT_CUST_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_ENT_CUST_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_CUST_REVIEW_SUMMARY fill:#F4CCCC,stroke:#CC0000,stroke-width:3px

    %% MANUAL REFERENCE = GREEN

    style WRTUP_REF fill:#D9EAD3,stroke:#38761D,stroke-width:3px
```

## Join reference

Exact table-to-table lineage and SQL join conditions extracted directly from the unified 27-package PySpark codebase in `aar_entities/aar_entities_pyspark/`. Every generated table is partitioned by `(year, month, day)` in `my_eprd_tb_fcc_cdd` and reads upstream project tables on the matching run-date partition (`VAR_DAILY_PARTITION_YYYY/MM/DD_STD`).

| # | Generated table | Source/base table | Source role | Source PK / grain | Source join key | Generated-side join key | Exact SQL join condition |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | ENT_CUST_PRFL_DLY_SNAP (experian_info CTE) | my_eprd_tb_si.si943006_cddc_info_company | Base company Experian profile (`UNION ALL` branch 1) | `v_ucif_id` | Base (`LPAD(v_ucif_id, 16, '0')`) | Base | Base dataset (`UNION ALL` with `si943010_cddc_info_business`) |
| 2 | ENT_CUST_PRFL_DLY_SNAP (experian_info CTE) | my_eprd_tb_si.si943010_cddc_info_business | Base business Experian profile (`UNION ALL` branch 2) | `v_ucif_id` | Base (`LPAD(v_ucif_id, 16, '0')`) | Base | Base dataset (`UNION ALL` with `si943006_cddc_info_company`) |
| 3 | ENT_CUST_PRFL_DLY_SNAP (experian_info CTE) | my_eprd_tb_si.si943007_cddc_officer_company | Director count & sole director ID (`UPPER(TRIM(officer_position)) = 'DIRECTOR'`) | Grouped by `LPAD(v_ucif_id, 16, '0')` | `ucif_str` | `base_table.ucif_str` | `base_table.ucif_str = b.ucif_str` |
| 4 | ENT_CUST_PRFL_DLY_SNAP (experian_info CTE) | my_eprd_tb_si.si943008_cddc_shareholder_company | Sole director shareholding % lookup | `v_ucif_id` + `COALESCE(shareholder_nric, shareholder_old_ic)` | `ucif_str` + `shareholder_id` | `b.ucif_str` + `b.sole_director_id` | `b.ucif_str = c.ucif_str AND b.sole_director_id = c.shareholder_id` |
| 5 | ENT_CUST_PRFL_DLY_SNAP (experian_info CTE) | my_eprd_tb_si.si943009_cddc_financial_company | Latest financial year revenue & paid-up capital (`ROW_NUMBER()` desc by `financial_year_end`) | Dedup grain: `LPAD(v_ucif_id, 16, '0')` | `ucif_str` | `base_table.ucif_str` | `base_table.ucif_str = d.ucif_str` |
| 6 | ENT_CUST_PRFL_DLY_SNAP | my_eprd_tb_si.si943002_cddc_aar_case_gcif | Base entity case/workflow population (`UPPER(TRIM(v_party_class)) = 'O'`) | `SELECT DISTINCT` normalized `UCIF` + `GCIF` + `WORKFLOW_ID` | Base | Base | Base dataset, no join |
| 7 | ENT_CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553014_trt_party_global | Registered name, legal structure, REDW incorporation date | `v_ucif_id` + daily partition | `LPAD(v_ucif_id, 16, '0')` | `manual_gcif.ucif` | `manual_gcif.ucif = party_global.v_ucif_id` |
| 8 | ENT_CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553016_trt_party_local | Industry code, AML risk rating (`v_final_al`), raw `v_ucif_id` | `v_ucif_id` + daily partition | `LPAD(v_ucif_id, 16, '0')` | `manual_gcif.ucif` | `manual_gcif.ucif = party_local.v_ucif_id_padded` |
| 9 | ENT_CUST_PRFL_DLY_SNAP | my_eprd_td_hdp_transit.cust_mo_snap | Latest `cust_id` enrichment (`me_dt <= business_date`, `rn = 1`) | Dedup grain: `LPAD(gcif, 9, '0')` | `LPAD(gcif, 9, '0')` | `manual_gcif.gcif` | `manual_gcif.gcif = cust.gcif` |
| 10 | ENT_CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553048_trt_industry | Industry description lookup | `v_industry_code` + daily partition | `v_industry_code` | `party_local.v_industry_code` | `party_local.v_industry_code = industry.v_industry_code` |
| 11 | ENT_CUST_PRFL_DLY_SNAP | my_eprd_tb_si.si943013_ref_cddc_industry_type | Industry type classification (`Services & Other Sectors N.E.C` / `Manufacturing.`) | `SELECT DISTINCT v_industry_code, industry_type` | `v_industry_code` | `party_local.v_industry_code` | `industry_type.v_industry_code = party_local.v_industry_code` |
| 12 | ENT_CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553004_trt_party_corp_profile | Organization size (`v_org_size`: `MC`, `MI`, etc.) | `v_ucif_id` + daily partition | `LPAD(v_ucif_id, 16, '0')` | `manual_gcif.ucif` | `manual_gcif.ucif = corp_profile.v_ucif_id` |
| 13 | ENT_CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553013_trt_party_financials | REDW fallback `n_annual_sales_turnover` & `n_paid_up_capital` | `v_ucif_id` + daily partition | `LPAD(v_ucif_id, 16, '0')` | `manual_gcif.ucif` | `manual_gcif.ucif = financials.v_ucif_id` |
| 14 | ENT_CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553017_trt_party_party_relationship | REDW fallback `n_directors` (`COUNT(DISTINCT)`) & `redw_single_cp_ind` (`SORT_ARRAY(COLLECT_SET) = ('AUSG','EXDR','UBOS')`) | Grouped by `v_prim_pty_ucif_id` + daily partition | `LPAD(v_prim_pty_ucif_id, 16, '0')` | `manual_gcif.ucif` | `manual_gcif.ucif = party_relationship.v_ucif_id` |
| 15 | ENT_CUST_ACCT_REL_DLY_SNAP | ENT_CUST_PRFL_DLY_SNAP | Base entity customer population | `cal_dt` + `gcif` + `ucif` + `cust_id` | Base | Base | Base dataset, no join |
| 16 | ENT_CUST_ACCT_REL_DLY_SNAP | my_eprd_td_hdp_transit.acct_mo_snap | Deduplicated account master (`ROW_NUMBER()` per `prmry_cust_id, acct_id`) | Dedup grain: `prmry_cust_id` + `acct_id` | `prmry_cust_id` | `cust_info.cust_id` | `cust_info.cust_id = acct.prmry_cust_id` |
| 17 | ENT_CUST_ACCT_REL_DLY_SNAP | my_eprd_td_hdp_transit.prod_mo_snap | Latest product level 4 & 5 descriptions (`ROW_NUMBER()` desc by `me_dt`) | Dedup grain: `prod_id` | `prod_id` | `acct.prod_id` | `acct.prod_id = prod.prod_id` |
| 18 | ENT_CUST_ACCT_REL_DLY_SNAP | my_eprd_tb_fcc_cdd.cdd_mo_acct_bal | Latest `bal_outst_globl_amt` (`record_deleted_flag = '0'`) & per-customer 12m `AVG(avg_bal_out_globl_amt)` (`anl_adb`) | `acct_id` + `me_dt` | `acct_id` (+ `cust_id` for `adb`) | `acct.acct_id` (+ `cust_info.cust_id`) | `acct.acct_id = bal.acct_id`; `cust_info.cust_id = adb.cust_id AND acct.acct_id = adb.acct_id` |
| 19 | ENT_ACCT_REV_REF | ENT_CUST_ACCT_REL_DLY_SNAP | Expands active CASA accounts (`prod_hldng_type = 'CASA' AND acct_incl_ind = 1`) across 12 review months | `cal_dt` + `gcif` + `acct_id` + `acct_num` | `txn_strt_dt` + `txn_end_dt` | Generated `rview_mo` spine | Base dataset; `EXPLODE(SEQUENCE(TRUNC(txn_strt_dt,'MM'), TRUNC(txn_end_dt,'MM'), INTERVAL 1 MONTH))`, no join |
| 20 | ENT_DV_TXN_DTL | ENT_CUST_ACCT_REL_DLY_SNAP | Active CASA account scope for Current (`dv_ca`) and Savings (`dv_sa`) branches | `cal_dt` + `gcif` + `acct_id` + `acct_num` | Base | Base | Base dataset in both `dv_ca` and `dv_sa` CTEs |
| 21 | ENT_DV_TXN_DTL | my_eprd_tb_si.si100001_cbs_medtl | Current-account transactions (`trans_type_code <> 5`, per-customer 12m date window) | `acct_number` + `process_date` + `process_time` + `tran_src_cd_id` | `acct_number` + `process_date` | `cust_acct.acct_num_bigint` + review dates | `cust_acct.acct_num_bigint = medtl.acct_number AND CAST(medtl.process_date AS DATE) BETWEEN cust_acct.txn_strt_dt AND cust_acct.txn_end_dt` |
| 22 | ENT_DV_TXN_DTL | my_eprd_tb_utl.tran_ref_core | Current-account transaction category lookup (`SELECT DISTINCT`) | `src_chnl_cd` + `tran_cd` + `prod_type` | `src_chnl_cd` + `tran_cd` + `prod_type` | `medtl.trans_source_code` + `external_trans_code` + `product` | `medtl.trans_source_code = tran_ref.src_chnl_cd AND medtl.external_trans_code = tran_ref.tran_cd AND medtl.product = tran_ref.prod_type` |
| 23 | ENT_DV_TXN_DTL | my_eprd_tb_si.si106006_svg_safjrn | Savings-account transactions (`jcid <> 'I'`, per-customer 12m date window) | `jacct` + `jdate` + `jtime` + `tran_src_cd_id` | `jacct` + `txn_dt` | `cust_acct.acct_num` + review dates | `cust_acct.acct_num = svg.acct_num AND svg.txn_dt BETWEEN cust_acct.txn_strt_dt AND cust_acct.txn_end_dt` |
| 24 | ENT_DV_TXN_DTL | my_eprd_tb_si.si943004_ref_fcc_sensitive_kw | Latest-partition (`v_party_class = 'O'`) illegal & legal gambling keyword regexes | Latest `year/month/day` partition | Single aggregated row | Transaction rowset | `CROSS JOIN sens_kw` (latest partition via `ORDER BY year DESC, month DESC, day DESC LIMIT 1`) |
| 25 | ENT_DV_TXN_DTL | my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code | Latest-partition bank-initiated txn codes by channel (`prod_chnl = 'CA'` / `'SA'`) | Grouped by `tran_cd` on latest partition | `tran_cd` | `medtl.external_trans_code` / `svg.txn_cd` | CA: `medtl.external_trans_code = bank_origin_cd.tran_cd`; SA: `svg.txn_cd = bank_origin_cd.tran_cd` |
| 26 | ENT_DLY_ACCT_TXN_SUM | ENT_CUST_ACCT_REL_DLY_SNAP | Active CASA account context | `cal_dt` + `gcif` + `acct_num` | Base | Base | Base dataset (`prod_hldng_type = 'CASA' AND acct_incl_ind = 1`) |
| 27 | ENT_DLY_ACCT_TXN_SUM | ENT_CUST_PRFL_DLY_SNAP | Industry type, legal structure & org size for daily BR6/BR10 thresholds | `cal_dt` + `ucif` | `ucif` | `cust_acct.ucif` | `cust_acct.ucif = cust.ucif` |
| 28 | ENT_DLY_ACCT_TXN_SUM | ENT_DV_TXN_DTL | Daily valid transaction aggregation (`reversal_ind = 0 AND monetary_txn_ind = 1`) | Grouped by `txn_dt, chnl, acct_num, rview_mo` | `acct_num` | `cust_acct.acct_num` | `cust_acct.acct_num = dv_txn.acct_num` |
| 29 | ENT_DLY_CUST_TXN_SUM | ENT_CUST_PRFL_DLY_SNAP | Entity customer context (`cal_dt, gcif, ucif, cust_id, wrkf_id, rview_prd`) | `cal_dt` + `gcif` + `ucif` | Base | Base | Base dataset (`cust`) |
| 30 | ENT_DLY_CUST_TXN_SUM | ENT_DV_TXN_DTL | Cross-channel daily customer aggregation (`dly_small_gmbl_cr_cnt_custlvl >= 10` & filtered `sens_gmbl_kywd_list`, no `chnl` split) | Grouped by `txn_dt, rview_mo, ucif` | `ucif` | `cust.ucif` | `cust.ucif = dv_txn.ucif` |
| 31 | ENT_MO_REV_ACCT_MTRC | ENT_ACCT_REV_REF | 12-month CASA review spine | `cal_dt` + `acct_num` + `rview_mo` | Base | Base | Base dataset (`prod_hldng_type = 'CASA'`) |
| 32 | ENT_MO_REV_ACCT_MTRC | ENT_CUST_PRFL_DLY_SNAP | Industry type, legal structure & org size for monthly BR9 threshold | `cal_dt` + `ucif` | `ucif` | `acct.ucif` | `acct.ucif = cust.ucif` |
| 33 | ENT_MO_REV_ACCT_MTRC | ENT_DV_TXN_DTL | Monthly valid transaction metric rollup | Grouped by `ucif, acct_num, rview_mo` | `acct_num` + `rview_mo` | `acct.acct_num` + `acct.rview_mo` | `acct.acct_num = txn.acct_num AND acct.rview_mo = txn.rview_mo` |
| 34 | ENT_YR_REV_ACCT_MTRC | ENT_MO_REV_ACCT_MTRC | Yearly account-level metric rollup & BR6 yearly threshold | `cal_dt` + `acct_num` + `rview_mo` | Base monthly grain | Yearly account grain | Direct `GROUP BY` aggregation, no join |
| 35 | ENT_YR_REV_CUST_MTRC | ENT_YR_REV_ACCT_MTRC | Customer-level yearly rollup across CASA accounts (for BR7 & profile) | `cal_dt` + `gcif` + `ucif` + `acct_num` | Base yearly account grain | Yearly customer grain | Direct `GROUP BY` aggregation |
| 36 | ENT_YR_REV_CUST_MTRC | ENT_CUST_PRFL_DLY_SNAP | Paid-up capital, incorporation date, `single_cp_ind`, `txn_end_dt` | `cal_dt` + `ucif` | `ucif` | `yr_txn.ucif` | `yr_txn.ucif = cust.ucif` |
| 37 | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | ENT_DV_TXN_DTL | Yearly counterparty CR/DR amounts & counts (alphanumeric cleaned, `LENGTH > 1`) | Grouped by `acct_num` + cleaned `cntpty` | Base | Base | Base aggregation CTE (`txn`) |
| 38 | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | my_eprd_td_hdp_transit.cust_mo_snap | Latest customer name lookup (alphanumeric cleaned; unique match via `SIZE(COLLECT_SET(gcif)) = 1`) | Dedup grain: `LPAD(gcif, 9, '0')`, `me_dt <= business_date` | Cleaned `cust_nm` (`TRIM(UPPER(REGEXP_REPLACE(...)))`) | `txn.cntpty` | `txn.cntpty = cust.cust_nm` |
| 39 | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | sg_eprd_tb_si.si553001_trt_cross_reference | Resolves uniquely matched `cntpty_gcif` to `v_ucif_id` | `v_ucif_id` + `v_cust_cif_id` + daily partition | `LPAD(v_cust_cif_id, 9, '0')` | `LPAD(cntpty_gcif, 9, '0')` | `LPAD(CAST(txn_cntpty_level2.cntpty_gcif AS STRING), 9, '0') = cross_ref.gcif AND txn_cntpty_level2.n_cntpty_nm_match = 1` |
| 40 | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | sg_eprd_tb_si.si553016_trt_party_local | Counterparty AML risk rating (`v_final_al`) & industry code | `v_ucif_id` + daily partition | `LPAD(v_ucif_id, 16, '0')` | `cross_ref.v_ucif_id_pad` | `cross_ref.v_ucif_id_pad = party_local.v_ucif_id_pad` |
| 41 | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | sg_eprd_tb_si.si553048_trt_industry | Counterparty industry description | `v_industry_code` + daily partition | `v_industry_code` | `party_local.v_industry_code` | `party_local.v_industry_code = industry.v_industry_code` |
| 42 | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | sg_eprd_tb_si.si553022_trt_party_watchlist_match | Collapsed 1-row-per-UCIF MULE/MLEX (`v_resolution = 'TH'`) watchlist match | Grouped by `LPAD(v_ucif_id, 16, '0')` + daily partition | `v_ucif_id_pad` | `cross_ref.v_ucif_id_pad` | `cross_ref.v_ucif_id_pad = watchlist.v_ucif_id_pad` |
| 43 | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | Customer-level counterparty aggregation & BR2 customer trigger | `cal_dt` + `gcif` + `ucif` + `acct_num` + `cntpty` | Account counterparty grain | Customer counterparty grain | Direct `GROUP BY` aggregation, no join |
| 44 | ENT_YR_REV_ACCT_CNTPTY_CR_RNK | ENT_YR_REV_ACCT_CNTPTY_TXN_SUM | Top 10 flagged suspicious counterparties per `(ucif, acct_num)` (`SORT_ARRAY(NAMED_STRUCT)`) | `fl_2_suspc_cntpty_acctlevel = 1` | Account counterparty grain | Account top-10 arrays | Direct `ROW_NUMBER() OVER (PARTITION BY ucif, acct_num ORDER BY yrly_cntpty_cr_amt DESC, cntpty ASC)` |
| 45 | ENT_YR_REV_CUST_CNTPTY_CR_RNK | ENT_YR_REV_CUST_CNTPTY_TXN_SUM | Top 10 flagged suspicious counterparties per `ucif` (`SORT_ARRAY(NAMED_STRUCT)`) | `fl_2_suspc_cntpty_custlevel = 1` | Customer counterparty grain | Customer top-10 arrays | Direct `ROW_NUMBER() OVER (PARTITION BY ucif ORDER BY yrly_cntpty_cr_amt DESC, cntpty ASC)` |
| 46 | ENT_MO_SUSPC_CC_ASES | ENT_CUST_PRFL_DLY_SNAP | Entity customer scope (`LPAD(gcif, 9, '0')`) | `cal_dt` + `gcif` + `ucif` | Base | Base | Base customer population |
| 47 | ENT_MO_SUSPC_CC_ASES | my_eprd_td_hdp_transit.cust_mo_snap | Excludes individual segment (`COALESCE(TRIM(sub_mkt_segmt), '') <> 'CFS - INDIVIDUAL'`) | Dedup grain: `LPAD(gcif, 9, '0')`, `me_dt <= business_date` | `gcif` | `cust.gcif` | `cust.gcif = ent_seg.gcif` |
| 48 | ENT_MO_SUSPC_CC_ASES | my_eprd_tb_si.si640012_d_cpdstmt | Monthly Credit (10 `col_trn_code`) & Charge (6 `col_trn_code`) card statement spend | Grouped by `col_cardno`, `DATE_FORMAT(col_tran_jdate, 'yyyyMM')` | `col_cardno` | `CAST(b.i_cardholder AS BIGINT)` | `a.col_cardno = CAST(b.i_cardholder AS BIGINT)` |
| 49 | ENT_MO_SUSPC_CC_ASES | my_eprd_tb_si.si640006_d_cpdcrd | Credit (53 `i_type`) & Charge (24 `i_type`) cardholder master & credit limit at `tran_end_dt` | `i_cardholder` + `i_gcif` on `VAR_TRAN_END_DT` | `LPAD(i_gcif, 9, '0')` | `cust.gcif` | `cust.gcif = cards.i_gcif_pad` |
| 50 | ENT_MO_SUSPC_CC_ASES | ENT_CUST_ACCT_REL_DLY_SNAP | Optional `acct_sub_type` lookup when cardholder matches `acct_num` | Grouped by `acct_num` | `acct_num` | `CAST(cards.i_cardholder AS STRING)` | `CAST(cards.i_cardholder AS STRING) = card_acct.acct_num` |
| 51 | ENT_MO_SUSPC_LN_HP_ASES | ENT_CUST_ACCT_REL_DLY_SNAP | Active Loan / HP / Mortgage / Floor Stocking accounts (`acct_incl_ind = 1`) | `cal_dt` + `acct_id` + `acct_num` | Base | Base | Base dataset (`TRIM(prod_level5_desc) IN ('Floor Stocking', 'Hire Purchase', 'Mortgage')`) |
| 52 | ENT_MO_SUSPC_LN_HP_ASES | my_eprd_tb_fcc_cdd.cdd_mo_acct_bal | Latest outstanding balance & `bal_cal_dt` (`record_deleted_flag = '0'`, `me_dt <= tran_end_dt`) | Dedup grain: `acct_id` | `acct_id` | `a.acct_id` | `a.acct_id = b.acct_id` |
| 53 | ENT_MO_SUSPC_LN_HP_ASES | my_eprd_tb_fcc_cdd.cdd_mo_acct_lmt | Latest utilized credit limit (`record_deleted_flag = '0'`, `cal_dt <= tran_end_dt`) | Dedup grain: `acct_id` | `acct_id` | `a.acct_id` | `a.acct_id = c.acct_id` |
| 54 | AAR_ACCT_ACTV_MO_SNAP | ENT_ACCT_REV_REF | 12-month CASA activity spine (`cat = 'acct_summ'`, PK includes `rview_mo` & `cat`) | `cal_dt` + `acct_num` + `rview_mo` | Base | Base | Base dataset |
| 55 | AAR_ACCT_ACTV_MO_SNAP | ENT_DV_TXN_DTL | Monthly activity breakdown by counterparty, description, and category (`monetary_txn_ind = 1 AND reversal_ind = 0`) | Grouped by `acct_num, rview_mo, cntpty, txn_desc, txn_cat` | `acct_num` + `rview_mo` | `acct_ref.acct_num` + `acct_ref.rview_mo` | `acct_ref.acct_num = txn.acct_num AND acct_ref.rview_mo = txn.rview_mo` |
| 56 | ENT_ACCT_RISK_PRFL | ENT_CUST_ACCT_REL_DLY_SNAP | Driving account spine (`acct_incl_ind = 1`) across CASA, Non-CASA, and Other products | `cal_dt` + `gcif` + `acct_num` | Base | Base | Base dataset (`acct`) + BR8 new-account CTE |
| 57 | ENT_ACCT_RISK_PRFL | ENT_YR_REV_ACCT_MTRC | Yearly account totals, max monthly CR/DR, BR1/BR5/BR6/BR7/BR10 yearly metrics | `cal_dt` + `acct_num` | `acct_num` | `acct.acct_num` | `acct.acct_num = yr_txn.acct_num` |
| 58 | ENT_ACCT_RISK_PRFL | ENT_CUST_PRFL_DLY_SNAP | AST, paid-up capital, legal structure, org size, industry, nature of business, `incorp_dt`, `single_cp_ind` | `cal_dt` + `ucif` | `ucif` | `acct.ucif` | `acct.ucif = cust.ucif` |
| 59 | ENT_ACCT_RISK_PRFL | ENT_YR_REV_ACCT_CNTPTY_CR_RNK | Top 10 suspicious counterparties for BR2 account flag & write-up arrays | `cal_dt` + `acct_num` | `acct_num` | `acct.acct_num` | `acct.acct_num = cntpty_rnk.acct_num` |
| 60 | ENT_ACCT_RISK_PRFL | ENT_DV_TXN_DTL | Exact non-bank-initiated transaction count for WL3 (`yrly_non_bank_init_cnt = 0`) | Grouped by `acct_num` | `acct_num` | `acct.acct_num` | `acct.acct_num = bnk_cnt.acct_num` |
| 61 | ENT_ACCT_RISK_PRFL | ENT_DLY_ACCT_TXN_SUM | Daily BR3 gambling days/keywords, BR6/BR10 hit counts & top-10 arrays, BR8 30-day deposit window (`txn_dt BETWEEN acct_opnd_dt AND acct_opnd_dt + 30`) | `cal_dt` + `acct_num` + `txn_dt` | `acct_num` (+ `txn_dt` for BR8) | `acct.acct_num` | `acct.acct_num = dly_txn/br3/br6_rnk/br10_rnk/br8_sum.acct_num` |
| 62 | ENT_ACCT_RISK_PRFL | ENT_MO_REV_ACCT_MTRC | BR9 hit months & monthly CDM cash deposit arrays (`SORT_ARRAY(NAMED_STRUCT)`) | `cal_dt` + `acct_num` + `rview_mo` | `acct_num` | `acct.acct_num` | `acct.acct_num = br9_list.acct_num` |
| 63 | ENT_ACCT_RISK_PRFL | ENT_MO_SUSPC_LN_HP_ASES | OOS Loan / HP / Mortgage / Floor Stocking flag & balance-to-limit ratio | `cal_dt` + `acct_num` | `acct_num` | `acct.acct_num` | `acct.acct_num = loan.acct_num` |
| 64 | ENT_ACCT_RISK_PRFL | ENT_MO_SUSPC_CC_ASES | OOS Credit & Charge Card `>= 4` distinct-month customer flags mapped to card accounts | `SELECT DISTINCT gcif` (`COUNT(DISTINCT rview_mo) >= 4`) | `gcif` | `acct.gcif` + `prod_level5_desc` | `acct.gcif = cards.gcif AND TRIM(acct.prod_level5_desc) IN ('Credit Cards', 'Charge Cards')` |
| 65 | ENT_CUST_RISK_PRFL | ENT_CUST_PRFL_DLY_SNAP | Driving entity customer spine + BR4 outdated info flag (`status` / `expiry_dt`) | `cal_dt` + `gcif` + `ucif` | Base | Base | Base CTE (`cust_base`) |
| 66 | ENT_CUST_RISK_PRFL | ENT_ACCT_RISK_PRFL | Customer-level rollup of account counts, product holdings, BR1â€“BR10, WL1â€“WL4, OOS flags | Grouped by `gcif, ucif` | `gcif` | `cust_base.gcif` | `cust_base.gcif = acct_risk.gcif` |
| 67 | ENT_CUST_RISK_PRFL | ENT_YR_REV_CUST_CNTPTY_CR_RNK | BR2 customer-level top-10 suspicious counterparties | `cal_dt` + `gcif` + `ucif` | `gcif` | `cust_base.gcif` | `cust_base.gcif = sus_cntpty_custlvl.gcif` |
| 68 | ENT_CUST_RISK_PRFL | ENT_DLY_CUST_TXN_SUM | BR3 customer-level cross-channel daily gambling summary (`>= 10/day`, filtered to `PVLT/SOLE/PTNR`) | `cal_dt` + `gcif` + `ucif` + `txn_dt` | `ucif` â†’ `gcif` | `cust_base.ucif` / `gcif` | `cb.ucif = dly.ucif` (with `TRIM(cb.v_legal_structure) IN ('PVLT','SOLE','PTNR')`) then `cust_base.gcif = br3_custlvl.gcif` |
| 69 | ENT_CUST_RISK_PRFL | ENT_YR_REV_CUST_MTRC | Total yearly credit amount + BR7 customer-level single-CP flag (`PVLT`, `paidup <= 100`, `single_cp = 1`, `<= 365d`) | `cal_dt` + `gcif` + `ucif` | `gcif` | `cust_base.gcif` | `cust_base.gcif = br7_custlevel.gcif` and `cust_base.gcif = yrly_txn.gcif` |
| 70 | AAR_ENT_CUST_PRFL | ENT_CUST_RISK_PRFL | 12-column entity customer profile presentation table | `cal_dt` + `gcif` + `ucif` | Base | Base | Direct projection from `ent_cust_risk_prfl`, no join |
| 71 | AAR_CUST_REVIEW_SUMMARY | ENT_CUST_RISK_PRFL | Customer narrative (`cust_info`), customer-level `STACK()` triggers/params, `cncld`, `fnl_sts` | `cal_dt` + `gcif` + `ucif` | Base / `gcif` | `cust.gcif` | `cr.gcif = ctc.gcif`; `cp.gcif = cr.gcif`; `cust.gcif = cust_comment.gcif` |
| 72 | AAR_CUST_REVIEW_SUMMARY | ENT_ACCT_RISK_PRFL | Account-level `STACK(31, ...)` triggers & `STACK(39, ...)` params for `ta_comt_cmbn` & `fl_writeup` | `cal_dt` + `gcif` + `acct_num` | `gcif` + `acct_num` | `cust.gcif` | `ar.gcif = atc.gcif AND ar.acct_num = atc.acct_num`; aggregated to customer via `cust.gcif = ac.gcif` |
| 73 | AAR_CUST_REVIEW_SUMMARY | WRTUP_REF (`my_eprd_tb_stg.s943015_aar_ref_writeup`) | Shared manual metadata-driven write-up templates (same staging table as AAR Individual, daily partition, `grnlt IN ('ACCT','CUST')`, `cat IN ('DM','BR','WL','OOS')`, symbolic + numeric `dec_place` formatting, safe `REPLACE`) | `id` + `grnlt` + `trigr_col` + `trigr_val` + `param_nm` + partition | `UPPER(TRIM(trigr_col))`, `trigr_val`, `UPPER(TRIM(param_nm))` | Stacked `trigger_col_name`, `trigger_col_value`, `param_name` | `UPPER(TRIM(wrtup_ref.trigr_col)) = UPPER(TRIM(trigger_col_name)) AND CAST(wrtup_ref.trigr_val AS STRING) = trigger_col_value`; params on `UPPER(TRIM(wrtup_ref.param_nm)) = UPPER(TRIM(param_name))` |
| 74 | WRTUP_REF | my_eprd_tb_stg.s943015_aar_ref_writeup | Manual write-up reference shared between AAR Individual and AAR Entities | `id` + `trigr_col` + `trigr_val` + `param_nm` + `year/month/day` | Base | Base | Shared manual reference dataset, no join |
