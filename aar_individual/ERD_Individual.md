# AAR Individual ERD

Source workbook: `ERD_Individual.xlsx`. The two Mermaid blocks preserve the workbook code, including its entity definitions, cardinality markers, and styles. Copy either block into a Mermaid-compatible editor to work with the diagram.

## Data model

Source: `DM(MERMAID)!A1`.

```mermaid
erDiagram
    CUST_PRFL_DLY_SNAP ||--o{ CUST_ACCT_REL_DLY_SNAP : "customer to accounts"
    CUST_ACCT_REL_DLY_SNAP ||--o{ DV_TXN_DTL : "account transactions"

    DV_TXN_DTL ||--o{ DLY_ACCT_TXN_SUM : aggregates
    CUST_ACCT_REL_DLY_SNAP ||--o{ REMT_TXN_DTL : "remittance transactions"
    CUST_ACCT_REL_DLY_SNAP ||--o{ ACCT_REV_REF : "expands by review month"

    DV_TXN_DTL ||--o{ MO_REV_CNTPTY_TXN_SUM : "counterparty aggregation"
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_REV_CNTPTY_TXN_SUM : "account context"

    MO_REV_CNTPTY_TXN_SUM ||--o{ YR_REV_CNTPTY_TXN_SUM : "yearly counterparty aggregation"
    YR_REV_CNTPTY_TXN_SUM ||--o{ YR_REV_CNTPTY_CR_RNK : "credit counterparty ranking"
    YR_REV_CNTPTY_TXN_SUM ||--o{ YR_REV_CNTPTY_DR_RNK : "debit counterparty ranking"

    MO_REV_CNTPTY_TXN_SUM ||--o{ CNTPTY_CNSTY_ASES : "counterparty months"

    ACCT_REV_REF ||--o{ MO_REV_ACCT_MTRC : "monthly review spine"
    DV_TXN_DTL ||--o{ MO_REV_ACCT_MTRC : "monthly transactions"
    DLY_ACCT_TXN_SUM ||--o{ MO_REV_ACCT_MTRC : "daily indicators"
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_REV_ACCT_MTRC : "account attributes"

    MO_REV_ACCT_MTRC ||--o{ YR_REV_ACCT_MTRC : "yearly aggregation"
    MO_REV_ACCT_MTRC ||--o{ CNTPTY_CNSTY_ASES : "account months"

    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_SUSPC_CC_ASES : "credit card assessment"
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_SUSPC_LN_HP_ASES : "loan hp assessment"

    MO_REV_ACCT_MTRC ||--o{ MO_ACCT_ACTV_SUM : "monthly activity summary"
    DV_TXN_DTL ||--o{ MO_CNTPTY_ACTV_SUM : "activity summary"
    DV_TXN_DTL ||--o{ AAR_ACCT_ACTV_MO_SNAP : "account activity snapshot"

    ACCT_REV_REF ||--o{ ACCT_RISK_PRFL : "risk profile spine"
    MO_REV_ACCT_MTRC ||--o{ ACCT_RISK_PRFL : "monthly account metrics"
    YR_REV_ACCT_MTRC ||--o{ ACCT_RISK_PRFL : "yearly account metrics"
    YR_REV_CNTPTY_TXN_SUM ||--o{ ACCT_RISK_PRFL : "counterparty metrics"
    YR_REV_CNTPTY_CR_RNK ||--o{ ACCT_RISK_PRFL : "credit ranking"
    YR_REV_CNTPTY_DR_RNK ||--o{ ACCT_RISK_PRFL : "debit ranking"
    CNTPTY_CNSTY_ASES ||--o{ ACCT_RISK_PRFL : "counterparty consistency"
    REMT_TXN_DTL ||--o{ ACCT_RISK_PRFL : "high risk country"
    MO_SUSPC_CC_ASES ||--o{ ACCT_RISK_PRFL : "credit card assessment"
    MO_SUSPC_LN_HP_ASES ||--o{ ACCT_RISK_PRFL : "loan hp assessment"

    ACCT_RISK_PRFL ||--o{ CUST_RISK_PRFL : "customer risk aggregation"
    CUST_PRFL_DLY_SNAP ||--o{ CUST_RISK_PRFL : "customer information"
    DV_TXN_DTL ||--o{ CUST_RISK_PRFL : "salary earner assessment"

    CUST_RISK_PRFL ||--o{ AAR_INDIV_CUST_PROFILE : "customer profile output"

    ACCT_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "account review"
    CUST_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "customer review"
    WRTUP_REF ||--o{ AAR_CUST_REVIEW_SUMMARY : "writeup reference"


    CUST_PRFL_DLY_SNAP {
        string gcif PK
        int ucif PK
        string cust_id PK
        string wrkf_id PK
    }

    CUST_ACCT_REL_DLY_SNAP {
        string gcif PK
        int ucif PK
        string cust_id PK
        string acct_id PK
    }

    DV_TXN_DTL {
        string acct_num
    }

    DLY_ACCT_TXN_SUM {
        date txn_dt
        string acct_num
    }

    REMT_TXN_DTL {
        string gcif
        string acct_num
    }

    ACCT_REV_REF {
        string gcif
        string acct_num
        string rview_mo
    }

    MO_REV_CNTPTY_TXN_SUM {
        string gcif
        string acct_num
        string rview_mo
        string cntpty
    }

    YR_REV_CNTPTY_TXN_SUM {
        string gcif
        string acct_num
        string cntpty
    }

    YR_REV_CNTPTY_CR_RNK {
        string gcif
        string acct_num
    }

    YR_REV_CNTPTY_DR_RNK {
        string gcif
        string acct_num
    }

    CNTPTY_CNSTY_ASES {
        string gcif
        string acct_num
        string cntpty
    }

    MO_REV_ACCT_MTRC {
        string gcif
        string acct_num
        string rview_mo
    }

    YR_REV_ACCT_MTRC {
        string gcif
        string acct_num
    }

    MO_SUSPC_CC_ASES {
        string gcif
        string acct_num
    }

    MO_SUSPC_LN_HP_ASES {
        string gcif
        string acct_num
    }

    MO_ACCT_ACTV_SUM {
        string gcif
        string acct_num
        string rview_mo
    }

    MO_CNTPTY_ACTV_SUM {
        string gcif
        string acct_num
        string cat
    }

    AAR_ACCT_ACTV_MO_SNAP {
        string test_level
        string acct_num
    }

    CUST_RISK_PRFL {
        string gcif
        int ucif
        string wrkf_id
        string cust_id
        string rview_prd
    }

    ACCT_RISK_PRFL {
        string gcif
        string acct_num
        string rview_mo
    }

    AAR_INDIV_CUST_PROFILE {
        string wrkf_id
        string gcif
        int ucif
    }

    AAR_CUST_REVIEW_SUMMARY {
        string wrkf_id
        string ucif
        string fnl_sts
    }

    WRTUP_REF {
        string trigr_col
        string trigr_val
        string param_nm
        string cat
        string sts
        string gos
    }


    style CUST_PRFL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style CUST_ACCT_REL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style DV_TXN_DTL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style DLY_ACCT_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style REMT_TXN_DTL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ACCT_REV_REF fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_REV_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_CNTPTY_CR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_CNTPTY_DR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style CNTPTY_CNSTY_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_SUSPC_CC_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_SUSPC_LN_HP_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_ACCT_ACTV_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_CNTPTY_ACTV_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_ACCT_ACTV_MO_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style CUST_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ACCT_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_INDIV_CUST_PROFILE fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_CUST_REVIEW_SUMMARY fill:#F4CCCC,stroke:#CC0000,stroke-width:3px

    style WRTUP_REF fill:#D9EAD3,stroke:#38761D,stroke-width:3px
```

## Source-to-target lineage

Source: `AAR INDIVIDUAL SOURCES (MERMAID!A1` (worksheet name as stored in Excel).

```mermaid
erDiagram
    %% CUSTOMER SOURCES
    MY_EPRD_TB_SI_SI943002_CDDC_AAR_CASE_GCIF ||--o{ CUST_PRFL_DLY_SNAP : base
    SG_EPRD_TB_SI_SI553014_TRT_PARTY_GLOBAL ||--o{ CUST_PRFL_DLY_SNAP : enriches
    SG_EPRD_TB_SI_SI553016_TRT_PARTY_LOCAL ||--o{ CUST_PRFL_DLY_SNAP : enriches
    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP ||--o{ CUST_PRFL_DLY_SNAP : enriches
    SG_EPRD_TB_SI_SI553047_TRT_INCOME_RANGE ||--o{ CUST_PRFL_DLY_SNAP : lookup
    SG_EPRD_TB_SI_SI553059_TRT_OCCUPATION ||--o{ CUST_PRFL_DLY_SNAP : lookup
    MY_EPRD_TB_SI_SI943003_REF_FCC_OCC_PROFIT_MARGIN ||--o{ CUST_PRFL_DLY_SNAP : reference
    SG_EPRD_TB_SI_SI553060_TRT_OCCUPATION_SECTOR ||--o{ CUST_PRFL_DLY_SNAP : lookup
    SG_EPRD_TB_SI_SI553034_TRT_EMPLOYMENT_TYPE ||--o{ CUST_PRFL_DLY_SNAP : lookup
    SG_EPRD_TB_SI_SI553082_TRT_RESIDENT_STATUS ||--o{ CUST_PRFL_DLY_SNAP : lookup

    CUST_PRFL_DLY_SNAP ||--o{ CUST_ACCT_REL_DLY_SNAP : "customer to accounts"

    %% ACCOUNT SOURCES
    MY_EPRD_TD_HDP_TRANSIT_ACCT_MO_SNAP ||--o{ CUST_ACCT_REL_DLY_SNAP : "account source"
    MY_EPRD_TD_HDP_TRANSIT_ACCT_TO_CUST_RL_DLY_SNAP ||--o{ CUST_ACCT_REL_DLY_SNAP : "customer account relationship"
    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP ||--o{ CUST_ACCT_REL_DLY_SNAP : "joint holder"

    %% TRANSACTIONS
    CUST_ACCT_REL_DLY_SNAP ||--o{ DV_TXN_DTL : "account transactions"

    MY_EPRD_TB_SI_SI106006_SVG_SAFJRN ||--o{ DV_TXN_DTL : "saving transactions"
    MY_EPRD_TB_SI_SI100001_CBS_MEDTL ||--o{ DV_TXN_DTL : "current transactions"
    MY_EPRD_TB_UTL_TRAN_REF_CORE ||--o{ DV_TXN_DTL : "transaction lookup"
    MY_EPRD_TB_SI_SI943004_REF_FCC_SENSITIVE_KW ||--o{ DV_TXN_DTL : "sensitive keywords"
    MY_EPRD_TB_SI_SI943001_REF_FCC_BANK_ORIGIN_TXN_CODE ||--o{ DV_TXN_DTL : "bank transaction reference"

    DV_TXN_DTL ||--o{ DLY_ACCT_TXN_SUM : aggregates
    DV_TXN_DTL ||--o{ MO_CNTPTY_ACTV_SUM : "activity summary"
    DV_TXN_DTL ||--o{ AAR_ACCT_ACTV_MO_SNAP : "account activity snapshot"

    %% COUNTERPARTY
    DV_TXN_DTL ||--o{ MO_REV_CNTPTY_TXN_SUM : "counterparty aggregation"
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_REV_CNTPTY_TXN_SUM : "account context"

    MO_REV_CNTPTY_TXN_SUM ||--o{ YR_REV_CNTPTY_TXN_SUM : "yearly counterparty aggregation"
    YR_REV_CNTPTY_TXN_SUM ||--o{ YR_REV_CNTPTY_CR_RNK : "credit counterparty ranking"
    YR_REV_CNTPTY_TXN_SUM ||--o{ YR_REV_CNTPTY_DR_RNK : "debit counterparty ranking"

    %% ACCOUNT REVIEW
    CUST_ACCT_REL_DLY_SNAP ||--o{ ACCT_REV_REF : "review months"

    ACCT_REV_REF ||--o{ MO_REV_ACCT_MTRC : "monthly review spine"
    DV_TXN_DTL ||--o{ MO_REV_ACCT_MTRC : "monthly transactions"
    DLY_ACCT_TXN_SUM ||--o{ MO_REV_ACCT_MTRC : "daily indicators"
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_REV_ACCT_MTRC : "account attributes"

    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_BAL ||--o{ MO_REV_ACCT_MTRC : "monthly balance"
    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_LMT ||--o{ MO_REV_ACCT_MTRC : "monthly limit"

    MO_REV_ACCT_MTRC ||--o{ YR_REV_ACCT_MTRC : "yearly aggregation"
    MO_REV_ACCT_MTRC ||--o{ MO_ACCT_ACTV_SUM : "monthly activity summary"

    %% CONSISTENCY
    MO_REV_CNTPTY_TXN_SUM ||--o{ CNTPTY_CNSTY_ASES : "counterparty months"
    MO_REV_ACCT_MTRC ||--o{ CNTPTY_CNSTY_ASES : "account months"

    %% REMITTANCE
    CUST_ACCT_REL_DLY_SNAP ||--o{ REMT_TXN_DTL : "remittance transactions"
    MY_EPRD_TB_SI_SI115004_REMT_IWTTEXT ||--o{ REMT_TXN_DTL : "inward remittance"
    MY_EPRD_TB_SI_SI115002_REMT_FTTEXT ||--o{ REMT_TXN_DTL : "outward remittance"

    %% CREDIT CARD
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_SUSPC_CC_ASES : "credit card assessment"
    MY_EPRD_TB_SI_SI640006_D_CPDCRD ||--o{ MO_SUSPC_CC_ASES : "card customer limit"
    MY_EPRD_TB_SI_SI640012_D_CPDSTMT ||--o{ MO_SUSPC_CC_ASES : "card transactions"

    %% LOAN / HP
    CUST_ACCT_REL_DLY_SNAP ||--o{ MO_SUSPC_LN_HP_ASES : "loan hp assessment"
    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_BAL ||--o{ MO_SUSPC_LN_HP_ASES : "latest balance"
    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_LMT ||--o{ MO_SUSPC_LN_HP_ASES : "latest limit"
    MY_EPRD_TB_SI_SI109010_LOAN_ILAEXT ||--o{ MO_SUSPC_LN_HP_ASES : "loan hp source"
    MY_EPRD_TB_SI_SI109012_LOAN_LNSEXT ||--o{ MO_SUSPC_LN_HP_ASES : "loan source"

    %% ACCOUNT RISK
    ACCT_REV_REF ||--o{ ACCT_RISK_PRFL : "risk profile spine"
    MO_REV_ACCT_MTRC ||--o{ ACCT_RISK_PRFL : "monthly account metrics"
    YR_REV_ACCT_MTRC ||--o{ ACCT_RISK_PRFL : "yearly account metrics"
    YR_REV_CNTPTY_TXN_SUM ||--o{ ACCT_RISK_PRFL : "counterparty metrics"
    YR_REV_CNTPTY_CR_RNK ||--o{ ACCT_RISK_PRFL : "credit ranking"
    YR_REV_CNTPTY_DR_RNK ||--o{ ACCT_RISK_PRFL : "debit ranking"
    CNTPTY_CNSTY_ASES ||--o{ ACCT_RISK_PRFL : "counterparty consistency"
    REMT_TXN_DTL ||--o{ ACCT_RISK_PRFL : "high risk country"
    MO_SUSPC_CC_ASES ||--o{ ACCT_RISK_PRFL : "credit card assessment"
    MO_SUSPC_LN_HP_ASES ||--o{ ACCT_RISK_PRFL : "loan hp assessment"

    %% CUSTOMER RISK
    ACCT_RISK_PRFL ||--o{ CUST_RISK_PRFL : "customer risk aggregation"
    CUST_PRFL_DLY_SNAP ||--o{ CUST_RISK_PRFL : "customer information"
    DV_TXN_DTL ||--o{ CUST_RISK_PRFL : "salary earner assessment"

    %% OUTPUTS
    CUST_RISK_PRFL ||--o{ AAR_INDIV_CUST_PROFILE : "customer profile output"

    ACCT_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "account review"
    CUST_RISK_PRFL ||--o{ AAR_CUST_REVIEW_SUMMARY : "customer review"
    WRTUP_REF ||--o{ AAR_CUST_REVIEW_SUMMARY : "writeup reference"


    %% PHYSICAL SOURCES

    MY_EPRD_TB_SI_SI943002_CDDC_AAR_CASE_GCIF {
        string gcif
        string ucif
        string workflow_id
    }

    SG_EPRD_TB_SI_SI553014_TRT_PARTY_GLOBAL {
        string v_ucif_id
    }

    SG_EPRD_TB_SI_SI553016_TRT_PARTY_LOCAL {
        string v_ucif_id
    }

    MY_EPRD_TD_HDP_TRANSIT_CUST_MO_SNAP {
        string gcif
        string cust_id
    }

    SG_EPRD_TB_SI_SI553047_TRT_INCOME_RANGE {
        string v_income_range_code
    }

    SG_EPRD_TB_SI_SI553059_TRT_OCCUPATION {
        string v_occ_code
    }

    MY_EPRD_TB_SI_SI943003_REF_FCC_OCC_PROFIT_MARGIN {
        string v_occ_sec_code
    }

    SG_EPRD_TB_SI_SI553060_TRT_OCCUPATION_SECTOR {
        string v_occ_sector_code
    }

    SG_EPRD_TB_SI_SI553034_TRT_EMPLOYMENT_TYPE {
        string v_employment_type_code
    }

    SG_EPRD_TB_SI_SI553082_TRT_RESIDENT_STATUS {
        string v_resident_status_code
    }

    MY_EPRD_TD_HDP_TRANSIT_ACCT_MO_SNAP {
        string prmry_cust_id
        string acct_id
    }

    MY_EPRD_TD_HDP_TRANSIT_ACCT_TO_CUST_RL_DLY_SNAP {
        string prmry_cust_id
        string src_cust_id
        string acct_id
    }

    MY_EPRD_TB_SI_SI106006_SVG_SAFJRN {
        string jacct
    }

    MY_EPRD_TB_SI_SI100001_CBS_MEDTL {
        string acct_number
    }

    MY_EPRD_TB_UTL_TRAN_REF_CORE {
        string src_chnl_cd
        string tran_cd
        string prod_type
    }

    MY_EPRD_TB_SI_SI943004_REF_FCC_SENSITIVE_KW {
        string sensitive_keywords
    }

    MY_EPRD_TB_SI_SI943001_REF_FCC_BANK_ORIGIN_TXN_CODE {
        string tran_desc
    }

    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_BAL {
        string acct_id
        string year
        string month
    }

    MY_EPRD_TB_FCC_CDD_CDD_MO_ACCT_LMT {
        string acct_id
        string year
        string month
    }

    MY_EPRD_TB_SI_SI115004_REMT_IWTTEXT {
        string beneacc
    }

    MY_EPRD_TB_SI_SI115002_REMT_FTTEXT {
        string debit_account_no
    }

    MY_EPRD_TB_SI_SI640006_D_CPDCRD {
        string i_gcif
        string i_cardholder
    }

    MY_EPRD_TB_SI_SI640012_D_CPDSTMT {
        string col_cardno
    }

    MY_EPRD_TB_SI_SI109010_LOAN_ILAEXT {
        string account_number
    }

    MY_EPRD_TB_SI_SI109012_LOAN_LNSEXT {
        string account_number
    }


    %% 23 PROJECT TABLES

    CUST_PRFL_DLY_SNAP {
        string gcif PK
    }

    CUST_ACCT_REL_DLY_SNAP {
        string gcif PK
        string acct_id PK
    }

    DV_TXN_DTL {
        string acct_num
    }

    DLY_ACCT_TXN_SUM {
        string acct_num
    }

    REMT_TXN_DTL {
        string gcif
        string acct_num
    }

    ACCT_REV_REF {
        string gcif
        string acct_num
        string rview_mo
    }

    MO_REV_CNTPTY_TXN_SUM {
        string gcif
        string acct_num
        string cntpty
    }

    YR_REV_CNTPTY_TXN_SUM {
        string gcif
        string acct_num
        string cntpty
    }

    YR_REV_CNTPTY_CR_RNK {
        string gcif
        string acct_num
    }

    YR_REV_CNTPTY_DR_RNK {
        string gcif
        string acct_num
    }

    CNTPTY_CNSTY_ASES {
        string gcif
        string acct_num
        string cntpty
    }

    MO_REV_ACCT_MTRC {
        string gcif
        string acct_num
        string rview_mo
    }

    YR_REV_ACCT_MTRC {
        string gcif
        string acct_num
    }

    MO_SUSPC_CC_ASES {
        string gcif
        string acct_num
    }

    MO_SUSPC_LN_HP_ASES {
        string gcif
        string acct_num
    }

    MO_ACCT_ACTV_SUM {
        string gcif
        string acct_num
    }

    MO_CNTPTY_ACTV_SUM {
        string gcif
        string acct_num
    }

    AAR_ACCT_ACTV_MO_SNAP {
        string acct_num
        string test_level
    }

    CUST_RISK_PRFL {
        string gcif
        string wrkf_id
    }

    ACCT_RISK_PRFL {
        string gcif
        string acct_num
    }

    AAR_INDIV_CUST_PROFILE {
        string gcif
        string wrkf_id
    }

    AAR_CUST_REVIEW_SUMMARY {
        string wrkf_id
        string fnl_sts
    }

    WRTUP_REF {
        string trigr_col
        string trigr_val
        string param_nm
        string cat
        string sts
        string gos
    }


    %% GENERATED TABLES = RED

    style CUST_PRFL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style CUST_ACCT_REL_DLY_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style DV_TXN_DTL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style DLY_ACCT_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style REMT_TXN_DTL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ACCT_REV_REF fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_REV_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_CNTPTY_TXN_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_CNTPTY_CR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_CNTPTY_DR_RNK fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style CNTPTY_CNSTY_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style YR_REV_ACCT_MTRC fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_SUSPC_CC_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_SUSPC_LN_HP_ASES fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_ACCT_ACTV_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style MO_CNTPTY_ACTV_SUM fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_ACCT_ACTV_MO_SNAP fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style CUST_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style ACCT_RISK_PRFL fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_INDIV_CUST_PROFILE fill:#F4CCCC,stroke:#CC0000,stroke-width:3px
    style AAR_CUST_REVIEW_SUMMARY fill:#F4CCCC,stroke:#CC0000,stroke-width:3px

    %% MANUAL REFERENCE = GREEN

    style WRTUP_REF fill:#D9EAD3,stroke:#38761D,stroke-width:3px
```

## Join reference

Source: `Joins` worksheet. The grain and key notes below are as documented in the workbook; inferred grains are not verified physical primary keys.

**Lineage discrepancy:** Both Mermaid blocks show `DV_TXN_DTL` feeding `AAR_ACCT_ACTV_MO_SNAP` directly. The `Joins` worksheet instead documents `MO_ACCT_ACTV_SUM` and `MO_CNTPTY_ACTV_SUM` as the two direct `UNION ALL` inputs. The Mermaid code is left unchanged.

| # | Generated table | Source/base table | Source role | Source PK | Source join key | Generated-side join key | Exact SQL join condition |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | CUST_PRFL_DLY_SNAP | my_eprd_tb_si.si943002_cddc_aar_case_gcif | Base customer/workflow population; normalizes GCIF and UCIF | Physical PK not stated; SQL DISTINCT grain: normalized GCIF + normalized UCIF + WORKFLOW_ID | Base | Base | Base dataset, no join |
| 2 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553014_trt_party_global | Customer global-party enrichment | Physical PK not stated; inferred lookup grain: v_ucif_id + partition | v_ucif_id, normalized | UCIF from base | manual_gcif.UCIF = party_global.v_ucif_id |
| 3 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553016_trt_party_local | Customer local-party enrichment | Physical PK not stated; inferred lookup grain: v_ucif_id + partition | v_ucif_id | UCIF from base | manual_gcif.UCIF = party_local.v_ucif_id |
| 4 | CUST_PRFL_DLY_SNAP | my_eprd_td_hdp_transit.cust_mo_snap | Customer ID enrichment | Physical PK not stated; inferred snapshot grain: CUST_ID/GCIF + ME_DT | GCIF normalized with LPAD(gcif,9,'0') | GCIF from base | manual_gcif.gcif = cust.gcif |
| 5 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553047_trt_income_range | Income-range lookup | Physical PK not stated; inferred lookup key: v_income_range_code + partition | v_income_range_code | party_local.v_monthly_income_range | party_local.v_monthly_income_range = income_range.v_income_range_code |
| 6 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553059_trt_occupation | Occupation lookup | Physical PK not stated; inferred lookup key: v_occ_code + partition | v_occ_code | party_local.v_occ_code | party_local.v_occ_code = occupation.v_occ_code |
| 7 | CUST_PRFL_DLY_SNAP | my_eprd_tb_si.si943003_ref_fcc_occ_profit_margin | Profit-margin reference | Physical PK not stated; inferred lookup key: V_OCC_SEC_CODE | V_OCC_SEC_CODE | party_local.v_occ_sector_code | party_local.v_occ_sector_code = profit_margin.V_OCC_SEC_CODE |
| 8 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553060_trt_occupation_sector | Occupation-sector lookup | Physical PK not stated; inferred lookup key: v_occ_sector_code + partition | v_occ_sector_code | party_local.v_occ_sector_code | party_local.v_occ_sector_code = occupation_sector.v_occ_sector_code |
| 9 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553034_trt_employment_type | Employment-type lookup | Physical PK not stated; inferred lookup key: v_employment_type_code + partition | v_employment_type_code | party_local.v_employment_type_code | party_local.v_employment_type_code = employment_type.v_employment_type_code |
| 10 | CUST_PRFL_DLY_SNAP | sg_eprd_tb_si.si553082_trt_resident_status | Resident-status/MM2H lookup | Physical PK not stated; inferred lookup key: v_resident_status_code + partition | v_resident_status_code | party_local.v_resident_status | party_local.v_resident_status = resident_status.v_resident_status_code |
| 11 | CUST_ACCT_REL_DLY_SNAP | CUST_PRFL_DLY_SNAP | Base customer/workflow population | Approved lineage key: GCIF + UCIF + CUST_ID + WRKF_ID | Base | Base | Base dataset, no join |
| 12 | CUST_ACCT_REL_DLY_SNAP | my_eprd_td_hdp_transit.acct_mo_snap | Account snapshot enrichment | Physical PK not stated; inferred snapshot grain: ACCT_ID + ME_DT | prmry_cust_id | cust_info.CUST_ID | cust_info.cust_id = acct.prmry_cust_id |
| 13 | CUST_ACCT_REL_DLY_SNAP | my_eprd_td_hdp_transit.acct_to_cust_rl_dly_snap | Customer-account relationship; derives joint-holder indicators | Physical PK not stated; SQL relationship grain: ACCT_ID + PRMRY_CUST_ID + REL_TYPE + CAL_DT | acct_id | acct.ACCT_ID | acct.acct_id = rl.acct_id |
| 14 | CUST_ACCT_REL_DLY_SNAP | my_eprd_td_hdp_transit.cust_mo_snap | Joint-holder customer-name lookup | Physical PK not stated; inferred snapshot grain: CUST_ID + ME_DT | cust_id | rl.PRMRY_CUST_ID | rl.prmry_cust_id = cust.cust_id |
| 15 | DV_TXN_DTL | CUST_ACCT_REL_DLY_SNAP | Base account population for transaction branches | Approved lineage key: GCIF + UCIF + CUST_ID + ACCT_ID | Base | Base | Base dataset in each transaction branch |
| 16 | DV_TXN_DTL | my_eprd_tb_si.si106006_svg_safjrn | Savings transactions | Physical PK not stated; inferred transaction grain: JACCT + JDATE + JTIME + transaction attributes | jacct | ACCT_NUM | cust_acct.acct_num = svg.jacct |
| 17 | DV_TXN_DTL | my_eprd_tb_si.si100001_cbs_medtl | Current-account transactions | Physical PK not stated; inferred transaction grain: ACCT_NUMBER + PROCESS_DATE + PROCESS_TIME + EXTERNAL_TRANS_CODE | acct_number | ACCT_NUM | cust_acct.acct_num = medtl.acct_number |
| 18 | DV_TXN_DTL | my_eprd_tb_utl.tran_ref_core | Transaction category/description lookup | Physical PK not stated; inferred dedup key: SRC_CHNL_CD + TRAN_CD + PROD_TYPE | src_chnl_cd + tran_cd + prod_type | source code + external code + product | medtl.trans_source_code = tran_ref.src_chnl_cd AND medtl.external_trans_code = tran_ref.tran_cd AND medtl.product = tran_ref.prod_type |
| 19 | DV_TXN_DTL | my_eprd_tb_si.si943004_ref_fcc_sensitive_kw | Sensitive-keyword regex reference | Physical PK not stated; inferred dedup grain: SENSITIVE_KEYWORDS + partition | Latest partition | Transaction rowset | CROSS JOIN keyword aggregate; latest partition matched on year/month/day |
| 20 | DV_TXN_DTL | my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code | Bank-origin transaction reference | Physical PK not stated; inferred dedup grain: TRAN_DESC + partition | Latest partition | Transaction rowset | CROSS JOIN bank-origin aggregate; latest partition matched on year/month/day |
| 21 | DLY_ACCT_TXN_SUM | DV_TXN_DTL | Daily account/channel aggregation | Mapping key: GCIF + UCIF + CUST_ID + ACCT_ID + ACCT_NUM; SQL grain additionally includes date/channel | Base transaction grain | Daily aggregation grain | Direct aggregation, no join |
| 22 | REMT_TXN_DTL | CUST_ACCT_REL_DLY_SNAP | Base customer-account population | Approved lineage key: GCIF + UCIF + CUST_ID + ACCT_ID | Base | Base | Base dataset, no join |
| 23 | REMT_TXN_DTL | my_eprd_tb_si.si115004_remt_iwttext | Inward-remittance UNION branch | Physical PK not stated; inferred grain: BENEACC + EXEC_DATE + source attributes | BENEACC → HR_ACCOUNT_NO | t.HR_ACCOUNT_NO | IWTT enters t via UNION ALL; then ca.acct_num = t.hr_account_no |
| 24 | REMT_TXN_DTL | my_eprd_tb_si.si115002_remt_fttext | Outward-remittance UNION branch | Physical PK not stated; inferred grain: DEBIT_ACCOUNT_NO + WI_TRANS_DATE + source attributes | CAST(debit_account_no AS STRING) | t.HR_ACCOUNT_NO | FTT enters t via UNION ALL; then ca.acct_num = t.hr_account_no |
| 25 | ACCT_REV_REF | CUST_ACCT_REL_DLY_SNAP | Expands accounts to review months | Approved lineage key: GCIF + UCIF + CUST_ID + ACCT_ID + ACCT_NUM | TRAN_STRT_DT + TRAN_END_DT | Generated month sequence | Base dataset; EXPLODE(SEQUENCE(...)), no join |
| 26 | MO_REV_CNTPTY_TXN_SUM | CUST_ACCT_REL_DLY_SNAP | Base account/customer context | Approved lineage key: GCIF + UCIF + CUST_ID + ACCT_ID | Base | Base | Base dataset, no join |
| 27 | MO_REV_CNTPTY_TXN_SUM | DV_TXN_DTL | Monthly counterparty transaction aggregation | Transaction-level SQL grain; formal PK not established | txn.ACCT_NUM | ca.ACCT_NUM | ca.acct_num = txn.acct_num |
| 28 | YR_REV_CNTPTY_TXN_SUM | MO_REV_CNTPTY_TXN_SUM | Yearly counterparty aggregation | SQL aggregation grain: CAL_DT + GCIF + UCIF + WRKF_ID + CUST_ID + RVIEW_PRD + ACCT_NUM + CNTPTY + FX_INCM_CAT | Base monthly counterparty grain | Yearly aggregation grain | Direct aggregation, no join |
| 29 | YR_REV_CNTPTY_CR_RNK | YR_REV_CNTPTY_TXN_SUM | Credit-counterparty ranking | SQL account/counterparty ranking grain; formal PK not established | Account identifiers + counterparty | Ranking subqueries | Direct ranking/aggregation from yearly counterparty input |
| 30 | YR_REV_CNTPTY_DR_RNK | YR_REV_CNTPTY_TXN_SUM | Debit-counterparty ranking | SQL account/counterparty ranking grain; formal PK not established | Account identifiers + counterparty | Ranking subqueries | Direct ranking/aggregation from yearly counterparty input |
| 31 | CNTPTY_CNSTY_ASES | MO_REV_CNTPTY_TXN_SUM | Counterparty-month activity | SQL aggregation grain includes GCIF + ACCT_NUM + CNTPTY + FX_INCM_CAT | Base / GCIF + ACCT_NUM | Counterparty assessment grain | Base dataset; COUNT(DISTINCT cp.rview_mo) |
| 32 | CNTPTY_CNSTY_ASES | MO_REV_ACCT_MTRC | Total account-month count | SQL account-month grain; formal PK not established | am.GCIF + am.ACCT_NUM | cp.GCIF + cp.ACCT_NUM | cp.gcif = am.gcif AND cp.acct_num = am.acct_num |
| 33 | MO_REV_ACCT_MTRC | ACCT_REV_REF | Monthly review spine | Account-review grain: GCIF + ACCT_NUM + RVIEW_MO | Base | Base | Base dataset, no join |
| 34 | MO_REV_ACCT_MTRC | DV_TXN_DTL | Monthly transaction metrics | Transaction-level grain; formal PK not established | ACCT_NUM + RVIEW_MO | mth.ACCT_NUM + RVIEW_MO | mth.acct_num = base.acct_num AND mth.mth = base.mth |
| 35 | MO_REV_ACCT_MTRC | DLY_ACCT_TXN_SUM | Daily indicator enrichment | Daily account/date grain | ACCT_NUM + TRAN_DT + partition | Same | Account/date/partition fields joined |
| 36 | MO_REV_ACCT_MTRC | CUST_ACCT_REL_DLY_SNAP | Account/product/joint-holder attributes | Approved account lineage key | ACCT_NUM | mth.ACCT_NUM | mth.acct_num = cust_acct_rel.acct_num |
| 37 | MO_REV_ACCT_MTRC | my_eprd_tb_fcc_cdd.CDD_MO_ACCT_BAL | Monthly balance | Physical PK not stated; inferred monthly snapshot grain: ACCT_ID + year + month | ACCT_ID + year/month | mth ACCT_ID + review year/month | mth.acct_id = bal.acct_id plus review year/month alignment |
| 38 | MO_REV_ACCT_MTRC | my_eprd_tb_fcc_cdd.CDD_MO_ACCT_LMT | Monthly credit limit | Physical PK not stated; inferred monthly snapshot grain: ACCT_ID + year + month | ACCT_ID + year/month | mth ACCT_ID + review year/month | mth.acct_id = lmt.acct_id plus review year/month alignment |
| 39 | YR_REV_ACCT_MTRC | MO_REV_ACCT_MTRC | Yearly account aggregation | SQL aggregation grain: GCIF + UCIF + WRKF_ID + CUST_ID + RVIEW_PRD + CAL_DT + ACCT_NUM + ANL_SAL | Base monthly grain | Annual grain | Direct aggregation, no join |
| 40 | MO_SUSPC_CC_ASES | CUST_ACCT_REL_DLY_SNAP | Credit-card account population | Approved account key | Base / GCIF, ACCT_NUM | Base | Base dataset; restricted to credit-card accounts |
| 41 | MO_SUSPC_CC_ASES | my_eprd_tb_si.si640006_d_cpdcrd | Latest cardholder/credit-limit source | Physical PK not stated; SQL latest-row key: I_GCIF + I_CARDHOLDER | I_CARDHOLDER / I_GCIF | account/card transaction identifiers | CAST(card.I_CARDHOLDER AS BIGINT) = trnx.COL_CARDNO; final assessment also linked by GCIF |
| 42 | MO_SUSPC_CC_ASES | my_eprd_tb_si.si640012_d_cpdstmt | Credit-card transaction source | Physical PK not stated; dedup grain: I_GCIF + COL_TRAN_JDATE + COL_TRN_AMOUNT + I_CARDHOLDER | COL_CARDNO | card.I_CARDHOLDER | CAST(card.I_CARDHOLDER AS BIGINT) = trnx.COL_CARDNO |
| 43 | MO_SUSPC_LN_HP_ASES | CUST_ACCT_REL_DLY_SNAP | Base Loan/HP account population | Approved account key | ACCT_ID / ACCT_NUM | Base | Base dataset, no join |
| 44 | MO_SUSPC_LN_HP_ASES | my_eprd_tb_fcc_cdd.CDD_MO_ACCT_BAL | Latest balance | Physical PK not stated; SQL dedup key: ACCT_ID + latest ME_DT | ma.ACCT_ID | ca.ACCT_ID | ca.acct_id = ma.acct_id |
| 45 | MO_SUSPC_LN_HP_ASES | my_eprd_tb_fcc_cdd.CDD_MO_ACCT_LMT | Latest limit | Physical PK not stated; SQL dedup key: ACCT_ID + latest CAL_DT | lmt.ACCT_ID | bal.ACCT_ID | bal.ACCT_ID = lmt.ACCT_ID |
| 46 | MO_SUSPC_LN_HP_ASES | my_eprd_tb_si.si109010_loan_ilaext | Latest ILA Loan/HP record | Physical PK not stated; dedup grain: ACCOUNT_NUMBER + latest effective date | normalized ACCOUNT_NUMBER | generated ACCT_NUM | LPAD(CAST(ila.account_number AS STRING),12,'0') = x.acct_num |
| 47 | MO_SUSPC_LN_HP_ASES | my_eprd_tb_si.si109012_loan_lnsext | Latest LNS Loan record | Physical PK not stated; dedup grain: ACCOUNT_NUMBER + latest effective date | normalized ACCOUNT_NUMBER | generated ACCT_NUM | LPAD(CAST(lns.account_number AS STRING),12,'0') = x.acct_num |
| 48 | MO_ACCT_ACTV_SUM | MO_REV_ACCT_MTRC | Monthly account-activity projection | SQL row context: WRKF_ID + GCIF + UCIF + ACCT_NUM + RVIEW_MO; formal PK not established | Base monthly row | Base | Direct projection, no join |
| 49 | MO_CNTPTY_ACTV_SUM | DV_TXN_DTL | Debit/credit counterparty and transaction-category activity aggregation | Multiple UNION branch grains; formal PK not established | Base transaction data | Activity output grain | Four grouped SELECTs combined by UNION ALL; no join |
| 50 | AAR_ACCT_ACTV_MO_SNAP | MO_ACCT_ACTV_SUM | Account-summary half of activity snapshot | Formal PK not established; source row context: WRKF_ID + GCIF + UCIF + ACCT_NUM + RVIEW_MO | Aligned projection columns | AAR activity snapshot columns | Direct projection from MO_ACCT_ACTV_SUM, no join; first UNION ALL branch |
| 51 | AAR_ACCT_ACTV_MO_SNAP | MO_CNTPTY_ACTV_SUM | Counterparty / transaction-category half of activity snapshot | Formal PK not established; multiple activity grains according to CAT | Aligned projection columns | AAR activity snapshot columns | MO_ACCT_ACTV_SUM SELECT UNION ALL MO_CNTPTY_ACTV_SUM SELECT; no join |
| 52 | CUST_RISK_PRFL | ACCT_RISK_PRFL | Base customer-level aggregation of account flags | Account-risk grain rolled to customer grain | Base account-risk grain | Customer-risk grain | Direct aggregation; grouped by customer/workflow/review identifiers |
| 53 | CUST_RISK_PRFL | CUST_PRFL_DLY_SNAP | Customer demographic/profile enrichment | Approved customer lineage key: GCIF + UCIF + CUST_ID + WRKF_ID | GCIF | acct_fs.GCIF | acct_fs.gcif = cust_if.gcif |
| 54 | CUST_RISK_PRFL | DV_TXN_DTL | Salary-earner assessment | Transaction-level grain; salary CTE produces one selected salary row per GCIF | GCIF | acct_fs.GCIF | acct_fs.gcif = sal.gcif |
| 55 | ACCT_RISK_PRFL | ACCT_REV_REF | Driving account-review spine | Account-review grain | Base | Base | Base dataset, no join |
| 56 | ACCT_RISK_PRFL | MO_REV_ACCT_MTRC | Monthly account metrics | Account-month grain | GCIF + ACCT_NUM + RVIEW_MO | same on review spine | mth.gcif = am.gcif AND mth.acct_num = am.acct_num AND mth.rview_mo = am.rview_mo |
| 57 | ACCT_RISK_PRFL | YR_REV_ACCT_MTRC | Yearly account metrics | Annual account grain | GCIF + ACCT_NUM | mth.GCIF + ACCT_NUM | mth.gcif = aam.gcif AND mth.acct_num = aam.acct_num |
| 58 | ACCT_RISK_PRFL | YR_REV_CNTPTY_TXN_SUM | Annual counterparty metrics | Account/counterparty annual grain | Internal account/counterparty identifiers | cpty account grain | Nested source; outer relationship ultimately GCIF + ACCT_NUM |
| 59 | ACCT_RISK_PRFL | YR_REV_CNTPTY_CR_RNK | Credit-counterparty ranking | Account-level ranking grain | GCIF + ACCT_NUM | mth.GCIF + ACCT_NUM | mth.gcif = ccr.gcif AND mth.acct_num = ccr.acct_num |
| 60 | ACCT_RISK_PRFL | YR_REV_CNTPTY_DR_RNK | Debit-counterparty ranking | Account-level ranking grain | GCIF + ACCT_NUM | mth.GCIF + ACCT_NUM | mth.gcif = cdr.gcif AND mth.acct_num = cdr.acct_num |
| 61 | ACCT_RISK_PRFL | CNTPTY_CNSTY_ASES | Counterparty consistency | Account/counterparty grain | GCIF + ACCT_NUM + CNTPTY + FX_INCM_CAT | same in annual counterparty data | acp.gcif = ct.gcif AND acp.acct_num = ct.acct_num AND acp.cntpty = ct.cntpty AND COALESCE(acp.fx_incm_cat,'N/A') = COALESCE(ct.fx_incm_cat,'N/A') |
| 62 | ACCT_RISK_PRFL | REMT_TXN_DTL | High-risk-country remittance enrichment | Account/remittance grain | GCIF + ACCT_NUM | mth.GCIF + ACCT_NUM | mth.gcif = rmt.gcif AND mth.acct_num = rmt.acct_num |
| 63 | ACCT_RISK_PRFL | MO_SUSPC_CC_ASES | Credit-card OOS assessment | GCIF + ACCT_NUM assessment grain | GCIF + ACCT_NUM | mth.GCIF + ACCT_NUM | mth.gcif = cc.gcif AND mth.acct_num = cc.acct_num |
| 64 | ACCT_RISK_PRFL | MO_SUSPC_LN_HP_ASES | Loan/HP OOS assessment | GCIF + ACCT_NUM assessment grain | GCIF + ACCT_NUM | mth.GCIF + ACCT_NUM | mth.gcif = ln.gcif AND mth.acct_num = ln.acct_num |
| 65 | AAR_INDIV_CUST_PROFILE | CUST_RISK_PRFL | Individual customer-profile output | Customer-risk grain; formal target PK not established | Base row | Base output row | Direct projection from CUST_RISK_PRFL, no join |
| 66 | AAR_CUST_REVIEW_SUMMARY | ACCT_RISK_PRFL | Account-level review information, rule triggers and comment parameters | Account-risk grain | GCIF | CUST_RISK_PRFL.GCIF | a.gcif = c.gcif; internal account/customer integration within the single production SQL |
| 67 | AAR_CUST_REVIEW_SUMMARY | CUST_RISK_PRFL | Customer information, salary and customer whitelist inputs | Customer-risk grain | GCIF | ACCT_RISK_PRFL.GCIF | a.gcif = c.gcif |
| 68 | AAR_CUST_REVIEW_SUMMARY | WRTUP_REF | Manual rule/write-up reference supplying scripts, triggers, parameters, GOS and conclusions | No declared PK; inferred lookup grain: TRIGR_COL + TRIGR_VAL + PARAM_NM with category/status context | TRIGR_COL + TRIGR_VAL + PARAM_NM | generated trigger + parameter fields inside summary SQL | w.trigr_col = t.trigger_col_name AND CAST(w.trigr_val AS STRING) = t.trigger_col_value; parameter matching additionally uses w.param_nm = p.param_name |
| 69 | WRTUP_REF | S943015_AAR_REF_WRITEUP | Manual write-up reference loaded into project WRTUP_REF | Physical PK not declared; inferred reference grain: TRIGR_COL + TRIGR_VAL + PARAM_NM + CAT + STS + GOS | Base | Base | Manual reference dataset, no join |

The workbook’s embedded diagram images are not included; this export prioritizes editable Mermaid code.
