# AAR Entities Dataiku: curated codebase

**Source folder:** `/aar_project/aar_entities/production/`  
**Source snapshot:** `AAR_Entities_Dataiku_Codebase.md` (10 December 2026). This is a static reference to that export, not a check of the live Dataiku Flow or production deployment.

## How to use this reference

- All 135 source files are traceable by filename and folder path: 51 executable files, 64 recipe JSON files and 20 Flow zone JSON files.
- SQL, Hive and Python are reproduced without logic changes. Recipe JSON is condensed to declared inputs, outputs, partition dependencies, write mode and execution settings. Common settings appear once per recipe type. Zone JSON is condensed to names and membership. Export hashes, file sizes, editor metadata and visual layout settings are omitted.
- The dependency chain is based on declared Dataiku input/output references, not SQL parsing or job logs. 46 recipes, including the final producer, are linked to `AAR_CUST_REVIEW_SUMMARY`. The other 18 are not linked to that output by these declarations; that does not make them dead code.
- UAT/sample/test recipes have their own section. Some are declared dependencies of the review summary and are explicitly marked as such.

## Review summary at a glance

- **Final recipe:** [`compute_AAR_CUST_REVIEW_SUMMARY`](#recipe-compute_aar_cust_review_summary).
- **Declared direct inputs:** `CUST_TAGLEVEL_COMMENT`, `ENT_ACCT_COMMENT`, `ENT_CUST_RISK_PRFL`.
- **What the SQL does:** combines customer risk/profile information with account and customer commentary, then maps the conclusion to `FNL_STS`.

## Recipe index

### Review summary dependency chain

| Recipe | Declared output | Dataiku zone |
|---|---|---|
| [`compute_CDDC_FINANCIAL_COMPANY`](#recipe-compute_cddc_financial_company) | `CDDC_FINANCIAL_COMPANY` | EXPERIAN_INFO |
| [`compute_CDDC_INFO_COMPANY`](#recipe-compute_cddc_info_company) | `CDDC_INFO_COMPANY` | EXPERIAN_INFO |
| [`compute_CDDC_OFFICER_COMPANY`](#recipe-compute_cddc_officer_company) | `CDDC_OFFICER_COMPANY` | EXPERIAN_INFO |
| [`compute_CDDC_SHAREHOLDER_COMPANY`](#recipe-compute_cddc_shareholder_company) | `CDDC_SHAREHOLDER_COMPANY` | EXPERIAN_INFO |
| [`compute_CDDC_BRANCH_BUSINESS`](#recipe-compute_cddc_branch_business) | `CDDC_BRANCH_BUSINESS` | EXPERIAN_INFO |
| [`compute_CDDC_INFO_BUSINESS`](#recipe-compute_cddc_info_business) | `CDDC_INFO_BUSINESS` | EXPERIAN_INFO |
| [`compute_CDDC_OWNER_BUSINESS`](#recipe-compute_cddc_owner_business) | `CDDC_OWNER_BUSINESS` | EXPERIAN_INFO |
| [`compute_experian_info`](#recipe-compute_experian_info) | `experian_info` | EXPERIAN_INFO |
| [`compute_gcif_listing`](#recipe-compute_gcif_listing) | `gcif_listing` | Source Table - Manual |
| [`compute_CUST_PRFL_DLY_SNAP`](#recipe-compute_cust_prfl_dly_snap) | `CUST_PRFL_DLY_SNAP` | CUST_PRFL_DLY_SNAP |
| [`compute_mo_acct_bal_hive`](#recipe-compute_mo_acct_bal_hive) | `mo_acct_bal_hive` | Source Table - REDW |
| [`compute_CUST_ACCT_REL_DLY_SNAP`](#recipe-compute_cust_acct_rel_dly_snap) | `CUST_ACCT_REL_DLY_SNAP` | CUST_ACCT_REL_DLY_SNAP |
| [`compute_ENT_ACCT_REV_REF`](#recipe-compute_ent_acct_rev_ref) | `ENT_ACCT_REV_REF` | ENT_ACCT_REV_REF |
| [`compute_Sensitive_Keywords_hive`](#recipe-compute_sensitive_keywords_hive) | `Sensitive_Keywords_hive` | Source Table - Manual |
| [`compute_ENT_DV_TXN_DTL_CA`](#recipe-compute_ent_dv_txn_dtl_ca) | `ENT_DV_TXN_DTL_CA` | ENT_DV_TXN_DTL |
| [`compute_ENT_DV_TXN_DTL_SA`](#recipe-compute_ent_dv_txn_dtl_sa) | `ENT_DV_TXN_DTL_SA` | ENT_DV_TXN_DTL |
| [`compute_ENT_DV_TXN_DTL`](#recipe-compute_ent_dv_txn_dtl) | `ENT_DV_TXN_DTL` | ENT_DV_TXN_DTL |
| [`compute_ENT_MO_REV_ACCT_MTRC`](#recipe-compute_ent_mo_rev_acct_mtrc) | `ENT_MO_REV_ACCT_MTRC` | TXN Zone |
| [`compute_ENT_YR_REV_ACCT_MTRC`](#recipe-compute_ent_yr_rev_acct_mtrc) | `ENT_YR_REV_ACCT_MTRC` | TXN Zone |
| [`compute_ENT_YR_REV_CNTPTY_TXN_SUM`](#recipe-compute_ent_yr_rev_cntpty_txn_sum) | `ENT_YR_REV_CNTPTY_TXN_SUM` | CNTPTY TXN |
| [`compute_ENT_YR_REV_CNTPTY_CR_RNK`](#recipe-compute_ent_yr_rev_cntpty_cr_rnk) | `ENT_YR_REV_CNTPTY_CR_RNK` | CNTPTY TXN |
| [`compute_ENT_DLY_ACCT_TXN_SUM`](#recipe-compute_ent_dly_acct_txn_sum) | `ENT_DLY_ACCT_TXN_SUM` | TXN Zone |
| [`compute_mo_acct_lmt_hive`](#recipe-compute_mo_acct_lmt_hive) | `mo_acct_lmt_hive` | Source Table - REDW |
| [`compute_ENT_MO_SUSPC_LN_HP_ASES`](#recipe-compute_ent_mo_suspc_ln_hp_ases) | `ENT_MO_SUSPC_LN_HP_ASES` | MO_SUSPC_LN_HP_ASES |
| [`compute_ENT_MO_SUSPC_CARD_ASES`](#recipe-compute_ent_mo_suspc_card_ases) | `ENT_MO_SUSPC_CARD_ASES` | ENT_MO_SUSPC_CARD_ASES |
| [`compute_ENT_ACCT_RISK_PRFL`](#recipe-compute_ent_acct_risk_prfl) | `ENT_ACCT_RISK_PRFL` | ENT_ACCT_RISK_PRFL |
| [`compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`](#recipe-compute_entyr_rev_cntpty_txn_sum_custlevel) | `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL` | CNTPTY TXN |
| [`compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`](#recipe-compute_ent_yr_rev_cntpty_cr_rnk_custlevel) | `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL` | CNTPTY TXN |
| [`compute_ENT_DLY_CUST_TXN_SUM`](#recipe-compute_ent_dly_cust_txn_sum) | `ENT_DLY_CUST_TXN_SUM` | TXN Zone |
| [`compute_ENT_YR_REV_CUST_MTRC`](#recipe-compute_ent_yr_rev_cust_mtrc) | `ENT_YR_REV_CUST_MTRC` | TXN Zone |
| [`compute_ENT_CUST_RISK_PRFL`](#recipe-compute_ent_cust_risk_prfl) | `ENT_CUST_RISK_PRFL` | END_CUST_RISK_PRFL |
| [`compute_WRTUP_REF_COPY`](#recipe-compute_wrtup_ref_copy) | `WRTUP_REF_COPY` | FINAL_OUTPUT |
| [`compute_CUST_TAGLEVEL_COMMENT`](#recipe-compute_cust_taglevel_comment) | `CUST_TAGLEVEL_COMMENT` | FINAL_OUTPUT |
| [`compute_ENT_GENERATED_RULE`](#recipe-compute_ent_generated_rule) | `ENT_GENERATED_RULE` | FINAL_OUTPUT |
| [`compute_ENT_RULE_PIECE`](#recipe-compute_ent_rule_piece) | `ENT_RULE_PIECE` | FINAL_OUTPUT |
| [`compute_ENT_ACCT_COMMENT`](#recipe-compute_ent_acct_comment) | `ENT_ACCT_COMMENT` | FINAL_OUTPUT |
| [`compute_AAR_CUST_REVIEW_SUMMARY`](#recipe-compute_aar_cust_review_summary) | `AAR_CUST_REVIEW_SUMMARY` | FINAL_OUTPUT |

### Other exported branches

| Recipe | Declared output | Dataiku zone |
|---|---|---|
| [`compute_acct_mo_snap_hive`](#recipe-compute_acct_mo_snap_hive) | `acct_mo_snap_hive` | Not listed |
| [`compute_country_list_hive`](#recipe-compute_country_list_hive) | `country_list_hive` | Source Table - Manual |
| [`compute_cust_prfl_dly_snap_mod`](#recipe-compute_cust_prfl_dly_snap_mod) | `cust_prfl_dly_snap_mod` | Not listed |
| [`compute_domestic_monthly_consistent_ind_acctlevel`](#recipe-compute_domestic_monthly_consistent_ind_acctlevel) | `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL` | Delete Later |
| [`compute_ENT_MO_ACCT_ACTV_SUM`](#recipe-compute_ent_mo_acct_actv_sum) | `ENT_MO_ACCT_ACTV_SUM` | ENT_MO_ACCT_ACTV_SUM |
| [`compute_ENT_MO_DOMESTIC_CA_TXN_SUM`](#recipe-compute_ent_mo_domestic_ca_txn_sum) | `ENT_MO_DOMESTIC_CA_TXN_SUM` | Consistency Zone |
| [`compute_ENT_MO_DOMESTIC_CASA_TXN_SUM`](#recipe-compute_ent_mo_domestic_casa_txn_sum) | `ENT_MO_DOMESTIC_CASA_TXN_SUM` | Delete Later |
| [`compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`](#recipe-compute_ent_mo_domestic_casa_txn_threshold_acctlevel) | `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL` | Delete Later |
| [`compute_ENT_MO_DOMESTIC_CNSTY`](#recipe-compute_ent_mo_domestic_cnsty) | `ENT_MO_DOMESTIC_CNSTY` | Consistency Zone |
| [`compute_ENT_MO_DOMESTIC_SA_TXN_SUM`](#recipe-compute_ent_mo_domestic_sa_txn_sum) | `ENT_MO_DOMESTIC_SA_TXN_SUM` | Consistency Zone |
| [`compute_ENT_MO_DOMESTIC_TXN_SUM`](#recipe-compute_ent_mo_domestic_txn_sum) | `ENT_MO_DOMESTIC_TXN_SUM` | Consistency Zone |
| [`compute_ENT_REMT_CTRY_CNSTY`](#recipe-compute_ent_remt_ctry_cnsty) | `ENT_REMT_CTRY_CNSTY` | Consistency Zone |
| [`compute_ENT_REMT_CTRY_DIST_CNSTY`](#recipe-compute_ent_remt_ctry_dist_cnsty) | `ENT_REMT_CTRY_DIST_CNSTY` | Consistency Zone |
| [`compute_ENT_REMT_TXN_DTL`](#recipe-compute_ent_remt_txn_dtl) | `ENT_REMT_TXN_DTL` | Consistency Zone |
| [`compute_ENT_YR_DOMESTIC_CASA_TXN_SUM`](#recipe-compute_ent_yr_domestic_casa_txn_sum) | `ENT_YR_DOMESTIC_CASA_TXN_SUM` | Delete Later |
| [`compute_ENT_YR_DOMESTIC_CNSTY`](#recipe-compute_ent_yr_domestic_cnsty) | `ENT_YR_DOMESTIC_CNSTY` | Consistency Zone |
| [`compute_eSTR_tagging_copy`](#recipe-compute_estr_tagging_copy) | `eSTR_tagging_copy` | Consistency Zone |
| [`compute_historical_estr_custlvl`](#recipe-compute_historical_estr_custlvl) | `historical_estr_custlvl` | Consistency Zone |

### UAT, sample and test recipes

| Recipe | Declared output | Dataiku zone |
|---|---|---|
| [`compute_BUSINESS_DATE_CONTROL_HIVE2`](#recipe-compute_business_date_control_hive2) | `BUSINESS_DATE_CONTROL_HIVE` | TEST |
| [`compute_cust_mo_snap_hive_uat`](#recipe-compute_cust_mo_snap_hive_uat) | `cust_mo_snap_hive_uat` | SOURCE TABLES TMP - UAT |
| [`compute_cust_prfl_sample`](#recipe-compute_cust_prfl_sample) | `cust_prfl_sample` | Delete Later |
| [`compute_prod_mo_snap_hive_uat`](#recipe-compute_prod_mo_snap_hive_uat) | `prod_mo_snap_hive_uat` | SOURCE TABLES TMP - UAT |
| [`compute_acct_mo_snap_hive_uat`](#recipe-compute_acct_mo_snap_hive_uat) | `acct_mo_snap_hive_uat` | SOURCE TABLES TMP - UAT |
| [`compute_review_acct_uat`](#recipe-compute_review_acct_uat) | `review_acct_uat` | SOURCE TABLES TMP - UAT |
| [`compute_review_acct_uat_teradata`](#recipe-compute_review_acct_uat_teradata) | `review_acct_uat_teradata` | SOURCE TABLES TMP - UAT |
| [`compute_annual_adb_uat`](#recipe-compute_annual_adb_uat) | `annual_adb_uat` | SOURCE TABLES TMP - UAT |
| [`compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE`](#recipe-compute_cust_acct_rel_dly_snap_sample) | `CUST_ACCT_REL_DLY_SNAP_SAMPLE` | Delete Later |

## Shared recipe settings

These are values shared within each recipe type in this export, not assumed Dataiku defaults. Apply per-recipe overrides below.

### `hive`

```json
{
  "neverRecomputeExistingPartitions": false,
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "params": {
    "inheritConf": "default",
    "hiveconf": [],
    "executionEngine": "HIVESERVER2",
    "addDkuUdf": false,
    "skipPrerunValidate": false
  }
}
```

### `python`

```json
{
  "neverRecomputeExistingPartitions": false,
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "params": {
    "envSelection": {
      "envMode": "INHERIT"
    },
    "containerSelection": {
      "containerMode": "INHERIT"
    },
    "skipPrerunValidate": false
  }
}
```

### `sql_query`

```json
{
  "neverRecomputeExistingPartitions": false,
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
  "params": {
    "allowMultipleConnections": false,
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
  }
}
```

### `sync`

```json
{
  "neverRecomputeExistingPartitions": false,
  "redispatchPartitioning": false,
  "maxRunningActivities": 0,
  "hashPropagationBehavior": "INHERIT",
  "variables": {},
  "dkuProperties": [],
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
  }
}
```

## Review summary dependency chain: source and configuration

<a id="recipe-compute_cddc_financial_company"></a>
### `compute_CDDC_FINANCIAL_COMPANY`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_FINANCIAL_COMPANY_20261028`
- **Declared outputs:** `CDDC_FINANCIAL_COMPANY`

#### `compute_CDDC_FINANCIAL_COMPANY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_FINANCIAL_COMPANY_20261028`
- **Outputs / main:** `CDDC_FINANCIAL_COMPANY`; `{"appendMode":false}`

<a id="recipe-compute_cddc_info_company"></a>
### `compute_CDDC_INFO_COMPANY`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_INFO_COMPANY_20261028`
- **Declared outputs:** `CDDC_INFO_COMPANY`

#### `compute_CDDC_INFO_COMPANY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_INFO_COMPANY_20261028`
- **Outputs / main:** `CDDC_INFO_COMPANY`; `{"appendMode":false}`

<a id="recipe-compute_cddc_officer_company"></a>
### `compute_CDDC_OFFICER_COMPANY`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_OFFICER_COMPANY_20261028`
- **Declared outputs:** `CDDC_OFFICER_COMPANY`

#### `compute_CDDC_OFFICER_COMPANY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_OFFICER_COMPANY_20261028`
- **Outputs / main:** `CDDC_OFFICER_COMPANY`; `{"appendMode":false}`

<a id="recipe-compute_cddc_shareholder_company"></a>
### `compute_CDDC_SHAREHOLDER_COMPANY`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_SHAREHOLDER_COMPANY_20261028`
- **Declared outputs:** `CDDC_SHAREHOLDER_COMPANY`

#### `compute_CDDC_SHAREHOLDER_COMPANY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_SHAREHOLDER_COMPANY_20261028`
- **Outputs / main:** `CDDC_SHAREHOLDER_COMPANY`; `{"appendMode":false}`

<a id="recipe-compute_cddc_branch_business"></a>
### `compute_CDDC_BRANCH_BUSINESS`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_BRANCH_BUSINESS_20261028`
- **Declared outputs:** `CDDC_BRANCH_BUSINESS`

#### `compute_CDDC_BRANCH_BUSINESS.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_BRANCH_BUSINESS_20261028`
- **Outputs / main:** `CDDC_BRANCH_BUSINESS`; `{"appendMode":false}`

<a id="recipe-compute_cddc_info_business"></a>
### `compute_CDDC_INFO_BUSINESS`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_INFO_BUSINESS_20261028`
- **Declared outputs:** `CDDC_INFO_BUSINESS`

#### `compute_CDDC_INFO_BUSINESS.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_INFO_BUSINESS_20261028`
- **Outputs / main:** `CDDC_INFO_BUSINESS`; `{"appendMode":false}`

<a id="recipe-compute_cddc_owner_business"></a>
### `compute_CDDC_OWNER_BUSINESS`

- **Recipe type:** `sync`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_OWNER_BUSINESS_20261028`
- **Declared outputs:** `CDDC_OWNER_BUSINESS`

#### `compute_CDDC_OWNER_BUSINESS.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_OWNER_BUSINESS_20261028`
- **Outputs / main:** `CDDC_OWNER_BUSINESS`; `{"appendMode":false}`

<a id="recipe-compute_experian_info"></a>
### `compute_experian_info`

- **Recipe type:** `hive`
- **Dataiku zone:** EXPERIAN_INFO
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_FINANCIAL_COMPANY`, `CDDC_INFO_COMPANY`, `CDDC_OFFICER_COMPANY`, `CDDC_SHAREHOLDER_COMPANY`, `CDDC_BRANCH_BUSINESS`, `CDDC_INFO_BUSINESS`, `CDDC_OWNER_BUSINESS`
- **Declared outputs:** `experian_info`

#### `compute_experian_info.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_experian_info.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_FINANCIAL_COMPANY`
- **Inputs / main:** `CDDC_INFO_COMPANY`
- **Inputs / main:** `CDDC_OFFICER_COMPANY`
- **Inputs / main:** `CDDC_SHAREHOLDER_COMPANY`
- **Inputs / main:** `CDDC_BRANCH_BUSINESS`
- **Inputs / main:** `CDDC_INFO_BUSINESS`
- **Inputs / main:** `CDDC_OWNER_BUSINESS`
- **Outputs / main:** `experian_info`; `{"appendMode":false}`

<a id="recipe-compute_gcif_listing"></a>
### `compute_gcif_listing`

- **Recipe type:** `sync`
- **Dataiku zone:** Source Table - Manual
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`
- **Declared outputs:** `gcif_listing`

#### `compute_gcif_listing.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`
- **Outputs / main:** `gcif_listing`; `{"appendMode":false}`

<a id="recipe-compute_cust_prfl_dly_snap"></a>
### `compute_CUST_PRFL_DLY_SNAP`

- **Recipe type:** `hive`
- **Dataiku zone:** CUST_PRFL_DLY_SNAP
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `si943002_cddc_aar_case_gcif`, `si553014_trt_party_global`, `si553016_trt_party_local`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL_HIVE`, `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `experian_info`, `CDDC_AAR_ENTITIES.industry_type_mapping_cleaned`, `gcif_listing`, `cust_mo_snap_hive_uat`
- **Declared outputs:** `CUST_PRFL_DLY_SNAP`

#### `compute_CUST_PRFL_DLY_SNAP.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
       
```

#### `compute_CUST_PRFL_DLY_SNAP.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `si943002_cddc_aar_case_gcif`
- **Inputs / main:** `si553014_trt_party_global`
- **Inputs / main:** `si553016_trt_party_local`
- **Inputs / main:** `cust_mo_snap`
- **Inputs / main:** `BUSINESS_DATE_CONTROL_HIVE`
- **Inputs / main:** `si553048_trt_industry`
- **Inputs / main:** `si553004_trt_party_corp_profile`
- **Inputs / main:** `si553013_trt_party_financials`
- **Inputs / main:** `si553017_trt_party_party_relationship`
- **Inputs / main:** `experian_info`; partition dependencies: `{"out":"CUST_PRFL_DLY_SNAP","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_PRFL_DLY_SNAP","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_PRFL_DLY_SNAP","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `CDDC_AAR_ENTITIES.industry_type_mapping_cleaned`
- **Inputs / main:** `gcif_listing`; partition dependencies: `{"out":"CUST_PRFL_DLY_SNAP","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_PRFL_DLY_SNAP","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_PRFL_DLY_SNAP","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_mo_snap_hive_uat`
- **Outputs / main:** `CUST_PRFL_DLY_SNAP`; `{"appendMode":false}`

<a id="recipe-compute_mo_acct_bal_hive"></a>
### `compute_mo_acct_bal_hive`

- **Recipe type:** `sql_query`
- **Dataiku zone:** Source Table - REDW
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `MO_ACCT_BAL`
- **Declared outputs:** `mo_acct_bal_hive`

#### `compute_mo_acct_bal_hive.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_mo_acct_bal_hive.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `MO_ACCT_BAL`
- **Outputs / main:** `mo_acct_bal_hive`; `{"appendMode":false}`

<a id="recipe-compute_cust_acct_rel_dly_snap"></a>
### `compute_CUST_ACCT_REL_DLY_SNAP`

- **Recipe type:** `hive`
- **Dataiku zone:** CUST_ACCT_REL_DLY_SNAP
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_PRFL_DLY_SNAP`, `prod_mo_snap`, `cdd_mo_acct_bal`, `acct_mo_snap`, `prod_mo_snap_hive_uat`, `acct_mo_snap_hive_uat`, `mo_acct_bal_hive`, `annual_adb_uat`
- **Declared outputs:** `CUST_ACCT_REL_DLY_SNAP`

#### `compute_CUST_ACCT_REL_DLY_SNAP.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_CUST_ACCT_REL_DLY_SNAP.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_PRFL_DLY_SNAP`; partition dependencies: `{"out":"CUST_ACCT_REL_DLY_SNAP","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_ACCT_REL_DLY_SNAP","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_ACCT_REL_DLY_SNAP","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `prod_mo_snap`
- **Inputs / main:** `cdd_mo_acct_bal`
- **Inputs / main:** `acct_mo_snap`
- **Inputs / main:** `prod_mo_snap_hive_uat`
- **Inputs / main:** `acct_mo_snap_hive_uat`
- **Inputs / main:** `mo_acct_bal_hive`
- **Inputs / main:** `annual_adb_uat`
- **Outputs / main:** `CUST_ACCT_REL_DLY_SNAP`; `{"appendMode":false}`

<a id="recipe-compute_ent_acct_rev_ref"></a>
### `compute_ENT_ACCT_REV_REF`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_ACCT_REV_REF
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`
- **Declared outputs:** `ENT_ACCT_REV_REF`

#### `compute_ENT_ACCT_REV_REF.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_ACCT_REV_REF.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`; partition dependencies: `{"out":"ENT_ACCT_REV_REF","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_REV_REF","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_REV_REF","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_ACCT_REV_REF`; `{"appendMode":false}`

<a id="recipe-compute_sensitive_keywords_hive"></a>
### `compute_Sensitive_Keywords_hive`

- **Recipe type:** `sync`
- **Dataiku zone:** Source Table - Manual
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `Sensitive_Keywords`
- **Declared outputs:** `Sensitive_Keywords_hive`

#### `compute_Sensitive_Keywords_hive.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `Sensitive_Keywords`
- **Outputs / main:** `Sensitive_Keywords_hive`; `{"appendMode":false}`

<a id="recipe-compute_ent_dv_txn_dtl_ca"></a>
### `compute_ENT_DV_TXN_DTL_CA`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_DV_TXN_DTL
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `si100001_cbs_medtl`, `tran_ref_core`, `si943001_ref_fcc_bank_origin_txn_code`, `Sensitive_Keywords_hive`, `CUST_ACCT_REL_DLY_SNAP`, `si943004_ref_fcc_sensitive_kw`
- **Declared outputs:** `ENT_DV_TXN_DTL_CA`

#### `compute_ENT_DV_TXN_DTL_CA.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_DV_TXN_DTL_CA.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `si100001_cbs_medtl`
- **Inputs / main:** `tran_ref_core`
- **Inputs / main:** `si943001_ref_fcc_bank_origin_txn_code`
- **Inputs / main:** `Sensitive_Keywords_hive`; partition dependencies: `{"out":"ENT_DV_TXN_DTL_CA","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_CA","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_CA","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_DV_TXN_DTL_CA","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_CA","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_CA","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `si943004_ref_fcc_sensitive_kw`
- **Outputs / main:** `ENT_DV_TXN_DTL_CA`; `{"appendMode":false}`

<a id="recipe-compute_ent_dv_txn_dtl_sa"></a>
### `compute_ENT_DV_TXN_DTL_SA`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_DV_TXN_DTL
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `si106006_svg_safjrn`, `si943001_ref_fcc_bank_origin_txn_code`, `Sensitive_Keywords_hive`, `CUST_ACCT_REL_DLY_SNAP`
- **Declared outputs:** `ENT_DV_TXN_DTL_SA`

#### `compute_ENT_DV_TXN_DTL_SA.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_DV_TXN_DTL_SA.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `si106006_svg_safjrn`
- **Inputs / main:** `si943001_ref_fcc_bank_origin_txn_code`
- **Inputs / main:** `Sensitive_Keywords_hive`; partition dependencies: `{"out":"ENT_DV_TXN_DTL_SA","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_SA","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_SA","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_DV_TXN_DTL_SA","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_SA","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL_SA","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_DV_TXN_DTL_SA`; `{"appendMode":false}`

<a id="recipe-compute_ent_dv_txn_dtl"></a>
### `compute_ENT_DV_TXN_DTL`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_DV_TXN_DTL
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_DV_TXN_DTL_CA`, `ENT_DV_TXN_DTL_SA`
- **Declared outputs:** `ENT_DV_TXN_DTL`

#### `compute_ENT_DV_TXN_DTL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_DV_TXN_DTL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_DV_TXN_DTL_CA`; partition dependencies: `{"out":"ENT_DV_TXN_DTL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_DV_TXN_DTL_SA`; partition dependencies: `{"out":"ENT_DV_TXN_DTL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DV_TXN_DTL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_DV_TXN_DTL`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_rev_acct_mtrc"></a>
### `compute_ENT_MO_REV_ACCT_MTRC`

- **Recipe type:** `hive`
- **Dataiku zone:** TXN Zone
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_ACCT_REV_REF`, `cust_prfl_sample`, `ENT_DV_TXN_DTL`
- **Declared outputs:** `ENT_MO_REV_ACCT_MTRC`

#### `compute_ENT_MO_REV_ACCT_MTRC.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_MO_REV_ACCT_MTRC.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_ACCT_REV_REF`; partition dependencies: `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_DV_TXN_DTL`; partition dependencies: `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_REV_ACCT_MTRC","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_REV_ACCT_MTRC`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_rev_acct_mtrc"></a>
### `compute_ENT_YR_REV_ACCT_MTRC`

- **Recipe type:** `hive`
- **Dataiku zone:** TXN Zone
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_MO_REV_ACCT_MTRC`
- **Declared outputs:** `ENT_YR_REV_ACCT_MTRC`

#### `compute_ENT_YR_REV_ACCT_MTRC.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_YR_REV_ACCT_MTRC.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_REV_ACCT_MTRC`; partition dependencies: `{"out":"ENT_YR_REV_ACCT_MTRC","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_ACCT_MTRC","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_ACCT_MTRC","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_REV_ACCT_MTRC`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_rev_cntpty_txn_sum"></a>
### `compute_ENT_YR_REV_CNTPTY_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** CNTPTY TXN
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_DV_TXN_DTL`, `cust_mo_snap`, `si553016_trt_party_local`, `si553048_trt_industry`, `si553022_trt_party_watchlist_match`
- **Declared outputs:** `ENT_YR_REV_CNTPTY_TXN_SUM`

#### `compute_ENT_YR_REV_CNTPTY_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_YR_REV_CNTPTY_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_DV_TXN_DTL`; partition dependencies: `{"out":"ENT_YR_REV_CNTPTY_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_mo_snap`
- **Inputs / main:** `si553016_trt_party_local`
- **Inputs / main:** `si553048_trt_industry`
- **Inputs / main:** `si553022_trt_party_watchlist_match`
- **Outputs / main:** `ENT_YR_REV_CNTPTY_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_rev_cntpty_cr_rnk"></a>
### `compute_ENT_YR_REV_CNTPTY_CR_RNK`

- **Recipe type:** `hive`
- **Dataiku zone:** CNTPTY TXN
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_YR_REV_CNTPTY_TXN_SUM`
- **Declared outputs:** `ENT_YR_REV_CNTPTY_CR_RNK`

#### `compute_ENT_YR_REV_CNTPTY_CR_RNK.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_YR_REV_CNTPTY_CR_RNK.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_YR_REV_CNTPTY_TXN_SUM`; partition dependencies: `{"out":"ENT_YR_REV_CNTPTY_CR_RNK","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_CR_RNK","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_CR_RNK","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_REV_CNTPTY_CR_RNK`; `{"appendMode":false}`

<a id="recipe-compute_ent_dly_acct_txn_sum"></a>
### `compute_ENT_DLY_ACCT_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** TXN Zone
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`, `ENT_DV_TXN_DTL`, `cust_prfl_sample`
- **Declared outputs:** `ENT_DLY_ACCT_TXN_SUM`

#### `compute_ENT_DLY_ACCT_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_DLY_ACCT_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`; partition dependencies: `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_DV_TXN_DTL`; partition dependencies: `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_ACCT_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_DLY_ACCT_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_mo_acct_lmt_hive"></a>
### `compute_mo_acct_lmt_hive`

- **Recipe type:** `sql_query`
- **Dataiku zone:** Source Table - REDW
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `MO_ACCT_LMT`
- **Declared outputs:** `mo_acct_lmt_hive`

#### `compute_mo_acct_lmt_hive.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_mo_acct_lmt_hive.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `MO_ACCT_LMT`
- **Outputs / main:** `mo_acct_lmt_hive`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_suspc_ln_hp_ases"></a>
### `compute_ENT_MO_SUSPC_LN_HP_ASES`

- **Recipe type:** `hive`
- **Dataiku zone:** MO_SUSPC_LN_HP_ASES
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `CUST_ACCT_REL_DLY_SNAP`, `mo_acct_bal_hive`, `mo_acct_lmt_hive`
- **Declared outputs:** `ENT_MO_SUSPC_LN_HP_ASES`

#### `compute_ENT_MO_SUSPC_LN_HP_ASES.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_MO_SUSPC_LN_HP_ASES.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `mo_acct_bal_transit`
- **Inputs / main:** `mo_acct_lmt_transit`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_MO_SUSPC_LN_HP_ASES","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_SUSPC_LN_HP_ASES","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_SUSPC_LN_HP_ASES","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `mo_acct_bal_hive`
- **Inputs / main:** `mo_acct_lmt_hive`
- **Outputs / main:** `ENT_MO_SUSPC_LN_HP_ASES`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_suspc_card_ases"></a>
### `compute_ENT_MO_SUSPC_CARD_ASES`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_MO_SUSPC_CARD_ASES
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_ACCT_REL_DLY_SNAP`, `si640012_d_cpdstmt`, `si640006_d_cpdcrd`
- **Declared outputs:** `ENT_MO_SUSPC_CARD_ASES`

#### `compute_ENT_MO_SUSPC_CARD_ASES.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_MO_SUSPC_CARD_ASES.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_MO_SUSPC_CARD_ASES","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_SUSPC_CARD_ASES","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_SUSPC_CARD_ASES","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `si640012_d_cpdstmt`
- **Inputs / main:** `si640006_d_cpdcrd`
- **Outputs / main:** `ENT_MO_SUSPC_CARD_ASES`; `{"appendMode":false}`

<a id="recipe-compute_ent_acct_risk_prfl"></a>
### `compute_ENT_ACCT_RISK_PRFL`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_ACCT_RISK_PRFL
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`, `ENT_YR_REV_ACCT_MTRC`, `cust_prfl_sample`, `ENT_YR_REV_CNTPTY_CR_RNK`, `ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_MO_SUSPC_LN_HP_ASES`, `ENT_DV_TXN_DTL`, `ENT_MO_SUSPC_CARD_ASES`
- **Declared outputs:** `ENT_ACCT_RISK_PRFL`

#### `compute_ENT_ACCT_RISK_PRFL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_ACCT_RISK_PRFL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_YR_REV_ACCT_MTRC`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_YR_REV_CNTPTY_CR_RNK`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_DLY_ACCT_TXN_SUM`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_REV_ACCT_MTRC`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_SUSPC_LN_HP_ASES`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_DV_TXN_DTL`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_SUSPC_CARD_ASES`; partition dependencies: `{"out":"ENT_ACCT_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_ACCT_RISK_PRFL`; `{"appendMode":false}`

<a id="recipe-compute_entyr_rev_cntpty_txn_sum_custlevel"></a>
### `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`

- **Recipe type:** `hive`
- **Dataiku zone:** CNTPTY TXN
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_YR_REV_CNTPTY_TXN_SUM`
- **Declared outputs:** `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`

#### `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_YR_REV_CNTPTY_TXN_SUM`; partition dependencies: `{"out":"ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_rev_cntpty_cr_rnk_custlevel"></a>
### `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`

- **Recipe type:** `hive`
- **Dataiku zone:** CNTPTY TXN
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`
- **Declared outputs:** `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`

#### `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`; partition dependencies: `{"out":"ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`; `{"appendMode":false}`

<a id="recipe-compute_ent_dly_cust_txn_sum"></a>
### `compute_ENT_DLY_CUST_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** TXN Zone
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_DV_TXN_DTL`, `cust_prfl_sample`
- **Declared outputs:** `ENT_DLY_CUST_TXN_SUM`

#### `compute_ENT_DLY_CUST_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_DLY_CUST_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_DV_TXN_DTL`; partition dependencies: `{"out":"ENT_DLY_CUST_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_CUST_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_CUST_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"ENT_DLY_CUST_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_CUST_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DLY_CUST_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_DLY_CUST_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_rev_cust_mtrc"></a>
### `compute_ENT_YR_REV_CUST_MTRC`

- **Recipe type:** `hive`
- **Dataiku zone:** TXN Zone
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_YR_REV_ACCT_MTRC`, `cust_prfl_sample`
- **Declared outputs:** `ENT_YR_REV_CUST_MTRC`

#### `compute_ENT_YR_REV_CUST_MTRC.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_YR_REV_CUST_MTRC.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_YR_REV_ACCT_MTRC`; partition dependencies: `{"out":"ENT_YR_REV_CUST_MTRC","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CUST_MTRC","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CUST_MTRC","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"ENT_YR_REV_CUST_MTRC","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CUST_MTRC","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_REV_CUST_MTRC","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_REV_CUST_MTRC`; `{"appendMode":false}`

<a id="recipe-compute_ent_cust_risk_prfl"></a>
### `compute_ENT_CUST_RISK_PRFL`

- **Recipe type:** `hive`
- **Dataiku zone:** END_CUST_RISK_PRFL
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `cust_prfl_sample`, `ENT_ACCT_RISK_PRFL`, `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`, `ENT_DLY_CUST_TXN_SUM`, `ENT_YR_REV_CUST_MTRC`, `ENT_MO_SUSPC_CARD_ASES`
- **Declared outputs:** `ENT_CUST_RISK_PRFL`

#### `compute_ENT_CUST_RISK_PRFL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_CUST_RISK_PRFL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"ENT_CUST_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_ACCT_RISK_PRFL`; partition dependencies: `{"out":"ENT_CUST_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`; partition dependencies: `{"out":"ENT_CUST_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_DLY_CUST_TXN_SUM`; partition dependencies: `{"out":"ENT_CUST_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_YR_REV_CUST_MTRC`; partition dependencies: `{"out":"ENT_CUST_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_SUSPC_CARD_ASES`; partition dependencies: `{"out":"ENT_CUST_RISK_PRFL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_CUST_RISK_PRFL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_CUST_RISK_PRFL`; `{"appendMode":false}`

<a id="recipe-compute_wrtup_ref_copy"></a>
### `compute_WRTUP_REF_COPY`

- **Recipe type:** `sync`
- **Dataiku zone:** FINAL_OUTPUT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `WRTUP_REF`
- **Declared outputs:** `WRTUP_REF_COPY`

#### `compute_WRTUP_REF_COPY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `WRTUP_REF`
- **Outputs / main:** `WRTUP_REF_COPY`; `{"appendMode":false}`

<a id="recipe-compute_cust_taglevel_comment"></a>
### `compute_CUST_TAGLEVEL_COMMENT`

- **Recipe type:** `hive`
- **Dataiku zone:** FINAL_OUTPUT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_CUST_RISK_PRFL`, `WRTUP_REF_COPY`
- **Declared outputs:** `CUST_TAGLEVEL_COMMENT`

#### `compute_CUST_TAGLEVEL_COMMENT.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_CUST_TAGLEVEL_COMMENT.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_CUST_RISK_PRFL`; partition dependencies: `{"out":"CUST_TAGLEVEL_COMMENT","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_TAGLEVEL_COMMENT","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_TAGLEVEL_COMMENT","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `WRTUP_REF_COPY`
- **Outputs / main:** `CUST_TAGLEVEL_COMMENT`; `{"appendMode":false}`

<a id="recipe-compute_ent_generated_rule"></a>
### `compute_ENT_GENERATED_RULE`

- **Recipe type:** `hive`
- **Dataiku zone:** FINAL_OUTPUT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_ACCT_RISK_PRFL`, `WRTUP_REF_COPY`
- **Declared outputs:** `ENT_GENERATED_RULE`

#### `compute_ENT_GENERATED_RULE.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_GENERATED_RULE.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_ACCT_RISK_PRFL`; partition dependencies: `{"out":"ENT_GENERATED_RULE","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_GENERATED_RULE","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_GENERATED_RULE","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `WRTUP_REF_COPY`
- **Outputs / main:** `ENT_GENERATED_RULE`; `{"appendMode":false}`

<a id="recipe-compute_ent_rule_piece"></a>
### `compute_ENT_RULE_PIECE`

- **Recipe type:** `hive`
- **Dataiku zone:** FINAL_OUTPUT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_GENERATED_RULE`
- **Declared outputs:** `ENT_RULE_PIECE`

#### `compute_ENT_RULE_PIECE.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_RULE_PIECE.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_GENERATED_RULE`; partition dependencies: `{"out":"ENT_RULE_PIECE","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_RULE_PIECE","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_RULE_PIECE","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_RULE_PIECE`; `{"appendMode":false}`

<a id="recipe-compute_ent_acct_comment"></a>
### `compute_ENT_ACCT_COMMENT`

- **Recipe type:** `hive`
- **Dataiku zone:** FINAL_OUTPUT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ENT_RULE_PIECE`
- **Declared outputs:** `ENT_ACCT_COMMENT`

#### `compute_ENT_ACCT_COMMENT.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_ACCT_COMMENT.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_RULE_PIECE`; partition dependencies: `{"out":"ENT_ACCT_COMMENT","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_COMMENT","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_ACCT_COMMENT","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_ACCT_COMMENT`; `{"appendMode":false}`

<a id="recipe-compute_aar_cust_review_summary"></a>
### `compute_AAR_CUST_REVIEW_SUMMARY`

- **Recipe type:** `hive`
- **Dataiku zone:** FINAL_OUTPUT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_TAGLEVEL_COMMENT`, `ENT_ACCT_COMMENT`, `ENT_CUST_RISK_PRFL`
- **Declared outputs:** `AAR_CUST_REVIEW_SUMMARY`

#### `compute_AAR_CUST_REVIEW_SUMMARY.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_AAR_CUST_REVIEW_SUMMARY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_TAGLEVEL_COMMENT`; partition dependencies: `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_ACCT_COMMENT`; partition dependencies: `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_CUST_RISK_PRFL`; partition dependencies: `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"AAR_CUST_REVIEW_SUMMARY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `AAR_CUST_REVIEW_SUMMARY`; `{"appendMode":false}`

## Other exported branches: source and configuration

<a id="recipe-compute_acct_mo_snap_hive"></a>
### `compute_acct_mo_snap_hive`

- **Recipe type:** `sql_query`
- **Dataiku zone:** Not listed
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ACCT_MO_SNAP_MOD`
- **Declared outputs:** `acct_mo_snap_hive`

#### `compute_acct_mo_snap_hive.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_acct_mo_snap_hive.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ACCT_MO_SNAP_MOD`
- **Outputs / main:** `acct_mo_snap_hive`; `{"appendMode":false}`

<a id="recipe-compute_country_list_hive"></a>
### `compute_country_list_hive`

- **Recipe type:** `sync`
- **Dataiku zone:** Source Table - Manual
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `country_list`
- **Declared outputs:** `country_list_hive`

#### `compute_country_list_hive.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `country_list`
- **Outputs / main:** `country_list_hive`; `{"appendMode":false}`

<a id="recipe-compute_cust_prfl_dly_snap_mod"></a>
### `compute_cust_prfl_dly_snap_mod`

- **Recipe type:** `hive`
- **Dataiku zone:** Not listed
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP`
- **Declared outputs:** `cust_prfl_dly_snap_mod`

#### `compute_cust_prfl_dly_snap_mod.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_cust_prfl_dly_snap_mod.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `AAR_INDI_TEST.TEST_CUST_PRFL_DLY_SNAP`; partition dependencies: `{"out":"cust_prfl_dly_snap_mod","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"cust_prfl_dly_snap_mod","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"cust_prfl_dly_snap_mod","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `cust_prfl_dly_snap_mod`; `{"appendMode":false}`

<a id="recipe-compute_domestic_monthly_consistent_ind_acctlevel"></a>
### `compute_domestic_monthly_consistent_ind_acctlevel`

- **Recipe type:** `hive`
- **Dataiku zone:** Delete Later
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Declared outputs:** `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`

#### `compute_domestic_monthly_consistent_ind_acctlevel.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_domestic_monthly_consistent_ind_acctlevel.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`; partition dependencies: `{"out":"ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`; partition dependencies: `{"out":"ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_acct_actv_sum"></a>
### `compute_ENT_MO_ACCT_ACTV_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** ENT_MO_ACCT_ACTV_SUM
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_DV_TXN_DTL`, `ENT_ACCT_REV_REF`
- **Declared outputs:** `ENT_MO_ACCT_ACTV_SUM`

#### `compute_ENT_MO_ACCT_ACTV_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_MO_ACCT_ACTV_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_DV_TXN_DTL`; partition dependencies: `{"out":"ENT_MO_ACCT_ACTV_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_ACCT_ACTV_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_ACCT_ACTV_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_ACCT_REV_REF`; partition dependencies: `{"out":"ENT_MO_ACCT_ACTV_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_ACCT_ACTV_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_ACCT_ACTV_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_ACCT_ACTV_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_domestic_ca_txn_sum"></a>
### `compute_ENT_MO_DOMESTIC_CA_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `si100001_cbs_medtl`, `ENT_REMT_TXN_DTL`, `CUST_ACCT_REL_DLY_SNAP`
- **Declared outputs:** `ENT_MO_DOMESTIC_CA_TXN_SUM`

#### `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_MO_DOMESTIC_CA_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `si100001_cbs_medtl`
- **Inputs / main:** `ENT_REMT_TXN_DTL`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_DOMESTIC_CA_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_domestic_casa_txn_sum"></a>
### `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** Delete Later
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM`
- **Declared outputs:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`

#### `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_ENT_MO_DOMESTIC_CASA_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_CA_TXN_SUM`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CASA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CASA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CASA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_DOMESTIC_SA_TXN_SUM`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CASA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CASA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CASA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_domestic_casa_txn_threshold_acctlevel"></a>
### `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`

- **Recipe type:** `hive`
- **Dataiku zone:** Delete Later
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Declared outputs:** `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`

#### `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_domestic_cnsty"></a>
### `compute_ENT_MO_DOMESTIC_CNSTY`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_ACCT_REV_REF`
- **Declared outputs:** `ENT_MO_DOMESTIC_CNSTY`

#### `compute_ENT_MO_DOMESTIC_CNSTY.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_MO_DOMESTIC_CNSTY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_TXN_SUM`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CNSTY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CNSTY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CNSTY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_ACCT_REV_REF`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_CNSTY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CNSTY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_CNSTY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_DOMESTIC_CNSTY`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_domestic_sa_txn_sum"></a>
### `compute_ENT_MO_DOMESTIC_SA_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_REMT_TXN_DTL`, `si106006_svg_safjrn`, `CUST_ACCT_REL_DLY_SNAP`
- **Declared outputs:** `ENT_MO_DOMESTIC_SA_TXN_SUM`

#### `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_ENT_MO_DOMESTIC_SA_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_REMT_TXN_DTL`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_SA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_SA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_SA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `si106006_svg_safjrn`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_SA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_SA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_SA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_DOMESTIC_SA_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_mo_domestic_txn_sum"></a>
### `compute_ENT_MO_DOMESTIC_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_MO_DOMESTIC_SA_TXN_SUM`
- **Declared outputs:** `ENT_MO_DOMESTIC_TXN_SUM`

#### `compute_ENT_MO_DOMESTIC_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_ENT_MO_DOMESTIC_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_CA_TXN_SUM`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `ENT_MO_DOMESTIC_SA_TXN_SUM`; partition dependencies: `{"out":"ENT_MO_DOMESTIC_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_MO_DOMESTIC_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_MO_DOMESTIC_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_remt_ctry_cnsty"></a>
### `compute_ENT_REMT_CTRY_CNSTY`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_REMT_TXN_DTL`
- **Declared outputs:** `ENT_REMT_CTRY_CNSTY`

#### `compute_ENT_REMT_CTRY_CNSTY.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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
```

#### `compute_ENT_REMT_CTRY_CNSTY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_REMT_TXN_DTL`; partition dependencies: `{"out":"ENT_REMT_CTRY_CNSTY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_CTRY_CNSTY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_CTRY_CNSTY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_REMT_CTRY_CNSTY`; `{"appendMode":false}`

<a id="recipe-compute_ent_remt_ctry_dist_cnsty"></a>
### `compute_ENT_REMT_CTRY_DIST_CNSTY`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_REMT_TXN_DTL`, `historical_estr_custlvl`
- **Declared outputs:** `ENT_REMT_CTRY_DIST_CNSTY`

#### `compute_ENT_REMT_CTRY_DIST_CNSTY.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_REMT_CTRY_DIST_CNSTY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_REMT_TXN_DTL`; partition dependencies: `{"out":"ENT_REMT_CTRY_DIST_CNSTY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_CTRY_DIST_CNSTY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_CTRY_DIST_CNSTY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `historical_estr_custlvl`; partition dependencies: `{"out":"ENT_REMT_CTRY_DIST_CNSTY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_CTRY_DIST_CNSTY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_CTRY_DIST_CNSTY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_REMT_CTRY_DIST_CNSTY`; `{"appendMode":false}`

<a id="recipe-compute_ent_remt_txn_dtl"></a>
### `compute_ENT_REMT_TXN_DTL`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `si115002_remt_fttext`, `si115004_remt_iwttext`, `country_list_hive`, `CUST_ACCT_REL_DLY_SNAP`
- **Declared outputs:** `ENT_REMT_TXN_DTL`

#### `compute_ENT_REMT_TXN_DTL.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_REMT_TXN_DTL.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `si115002_remt_fttext`
- **Inputs / main:** `si115004_remt_iwttext`
- **Inputs / main:** `country_list_hive`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"ENT_REMT_TXN_DTL","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_TXN_DTL","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_REMT_TXN_DTL","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_REMT_TXN_DTL`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_domestic_casa_txn_sum"></a>
### `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM`

- **Recipe type:** `hive`
- **Dataiku zone:** Delete Later
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`
- **Declared outputs:** `ENT_YR_DOMESTIC_CASA_TXN_SUM`

#### `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_ENT_YR_DOMESTIC_CASA_TXN_SUM.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_CASA_TXN_SUM`; partition dependencies: `{"out":"ENT_YR_DOMESTIC_CASA_TXN_SUM","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_DOMESTIC_CASA_TXN_SUM","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_DOMESTIC_CASA_TXN_SUM","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_DOMESTIC_CASA_TXN_SUM`; `{"appendMode":false}`

<a id="recipe-compute_ent_yr_domestic_cnsty"></a>
### `compute_ENT_YR_DOMESTIC_CNSTY`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `ENT_MO_DOMESTIC_TXN_SUM`
- **Declared outputs:** `ENT_YR_DOMESTIC_CNSTY`

#### `compute_ENT_YR_DOMESTIC_CNSTY.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_ENT_YR_DOMESTIC_CNSTY.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ENT_MO_DOMESTIC_TXN_SUM`; partition dependencies: `{"out":"ENT_YR_DOMESTIC_CNSTY","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_DOMESTIC_CNSTY","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"ENT_YR_DOMESTIC_CNSTY","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `ENT_YR_DOMESTIC_CNSTY`; `{"appendMode":false}`

<a id="recipe-compute_estr_tagging_copy"></a>
### `compute_eSTR_tagging_copy`

- **Recipe type:** `sync`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `eSTR_tagging`
- **Declared outputs:** `eSTR_tagging_copy`

#### `compute_eSTR_tagging_copy.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `eSTR_tagging`
- **Outputs / main:** `eSTR_tagging_copy`; `{"appendMode":false}`

<a id="recipe-compute_historical_estr_custlvl"></a>
### `compute_historical_estr_custlvl`

- **Recipe type:** `hive`
- **Dataiku zone:** Consistency Zone
- **Review summary dependency:** Not linked in declared lineage
- **Declared inputs:** `eSTR_tagging_copy`
- **Declared outputs:** `historical_estr_custlvl`

#### `compute_historical_estr_custlvl.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

```sql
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
```

#### `compute_historical_estr_custlvl.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `eSTR_tagging_copy`; partition dependencies: `{"out":"historical_estr_custlvl","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"historical_estr_custlvl","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"historical_estr_custlvl","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `historical_estr_custlvl`; `{"appendMode":false}`

## UAT, sample and test recipes: source and configuration

<a id="recipe-compute_business_date_control_hive2"></a>
### `compute_BUSINESS_DATE_CONTROL_HIVE2`

- **Recipe type:** `sync`
- **Dataiku zone:** TEST
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `BUSINESS_DATE_CONTROL`
- **Declared outputs:** `BUSINESS_DATE_CONTROL_HIVE`

#### `compute_BUSINESS_DATE_CONTROL_HIVE2.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `BUSINESS_DATE_CONTROL`
- **Outputs / main:** `BUSINESS_DATE_CONTROL_HIVE`; `{"appendMode":false}`

<a id="recipe-compute_cust_mo_snap_hive_uat"></a>
### `compute_cust_mo_snap_hive_uat`

- **Recipe type:** `sql_query`
- **Dataiku zone:** SOURCE TABLES TMP - UAT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_MO_SNAP_UAT`
- **Declared outputs:** `cust_mo_snap_hive_uat`

#### `compute_cust_mo_snap_hive_uat.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_cust_mo_snap_hive_uat.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_MO_SNAP_UAT`
- **Outputs / main:** `cust_mo_snap_hive_uat`; `{"appendMode":false}`

<a id="recipe-compute_cust_prfl_sample"></a>
### `compute_cust_prfl_sample`

- **Recipe type:** `hive`
- **Dataiku zone:** Delete Later
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_PRFL_DLY_SNAP`
- **Declared outputs:** `cust_prfl_sample`

#### `compute_cust_prfl_sample.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_cust_prfl_sample.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_PRFL_DLY_SNAP`; partition dependencies: `{"out":"cust_prfl_sample","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"cust_prfl_sample","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"cust_prfl_sample","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `cust_prfl_sample`; `{"appendMode":false}`

<a id="recipe-compute_prod_mo_snap_hive_uat"></a>
### `compute_prod_mo_snap_hive_uat`

- **Recipe type:** `sql_query`
- **Dataiku zone:** SOURCE TABLES TMP - UAT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `PROD_MO_SNAP_UAT`
- **Declared outputs:** `prod_mo_snap_hive_uat`

#### `compute_prod_mo_snap_hive_uat.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_prod_mo_snap_hive_uat.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `PROD_MO_SNAP_UAT`
- **Outputs / main:** `prod_mo_snap_hive_uat`; `{"appendMode":false}`

<a id="recipe-compute_acct_mo_snap_hive_uat"></a>
### `compute_acct_mo_snap_hive_uat`

- **Recipe type:** `sql_query`
- **Dataiku zone:** SOURCE TABLES TMP - UAT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `ACCT_MO_SNAP_UAT`
- **Declared outputs:** `acct_mo_snap_hive_uat`

#### `compute_acct_mo_snap_hive_uat.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_acct_mo_snap_hive_uat.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `ACCT_MO_SNAP_UAT`
- **Outputs / main:** `acct_mo_snap_hive_uat`; `{"appendMode":false}`

<a id="recipe-compute_review_acct_uat"></a>
### `compute_review_acct_uat`

- **Recipe type:** `hive`
- **Dataiku zone:** SOURCE TABLES TMP - UAT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `CUST_PRFL_DLY_SNAP`, `acct_mo_snap_hive_uat`
- **Declared outputs:** `review_acct_uat`

#### `compute_review_acct_uat.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_review_acct_uat.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `CUST_PRFL_DLY_SNAP`; partition dependencies: `{"idim":"year","func":"all_available","params":{},"expandVariables":false}`; `{"idim":"month","func":"all_available","params":{},"expandVariables":false}`; `{"idim":"day","func":"all_available","params":{},"expandVariables":false}`
- **Inputs / main:** `acct_mo_snap_hive_uat`
- **Outputs / main:** `review_acct_uat`; `{"appendMode":false}`

<a id="recipe-compute_review_acct_uat_teradata"></a>
### `compute_review_acct_uat_teradata`

- **Recipe type:** `python`
- **Dataiku zone:** SOURCE TABLES TMP - UAT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `review_acct_uat`
- **Declared outputs:** `review_acct_uat_teradata`

#### `compute_review_acct_uat_teradata.py`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_review_acct_uat_teradata.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `review_acct_uat`
- **Outputs / main:** `review_acct_uat_teradata`; `{"appendMode":false}`

<a id="recipe-compute_annual_adb_uat"></a>
### `compute_annual_adb_uat`

- **Recipe type:** `sql_query`
- **Dataiku zone:** SOURCE TABLES TMP - UAT
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `review_acct_uat_teradata`, `MO_ACCT_BAL`
- **Declared outputs:** `annual_adb_uat`

#### `compute_annual_adb_uat.sql`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_annual_adb_uat.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `review_acct_uat_teradata`
- **Inputs / main:** `MO_ACCT_BAL`
- **Outputs / main:** `annual_adb_uat`; `{"appendMode":false}`

<a id="recipe-compute_cust_acct_rel_dly_snap_sample"></a>
### `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE`

- **Recipe type:** `hive`
- **Dataiku zone:** Delete Later
- **Review summary dependency:** Yes (declared lineage)
- **Declared inputs:** `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP`
- **Declared outputs:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`

#### `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.hive`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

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

#### `compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE.json`

**Folder path:** `/aar_project/aar_entities/production/recipes/`

**Declared bindings and partition rules** (condensed from the recipe JSON):

- **Inputs / main:** `cust_prfl_sample`; partition dependencies: `{"out":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Inputs / main:** `CUST_ACCT_REL_DLY_SNAP`; partition dependencies: `{"out":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","idim":"year","odim":"year","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","idim":"month","odim":"month","func":"equals","params":{},"expandVariables":false}`; `{"out":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","idim":"day","odim":"day","func":"equals","params":{},"expandVariables":false}`
- **Outputs / main:** `CUST_ACCT_REL_DLY_SNAP_SAMPLE`; `{"appendMode":false}`

## Flow zones

Zone membership is listed as exported. It is not evidence that a recipe is scheduled or active.

### CNTPTY TXN

**File name:** `1H1Wrtr.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_YR_REV_CNTPTY_TXN_SUM`, `ENT_YR_REV_CNTPTY_CR_RNK`, `ENT_YR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`, `ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`
- **RECIPE:** [`compute_ENT_YR_REV_CNTPTY_TXN_SUM`](#recipe-compute_ent_yr_rev_cntpty_txn_sum), [`compute_ENTYR_REV_CNTPTY_TXN_SUM_CUSTLEVEL`](#recipe-compute_entyr_rev_cntpty_txn_sum_custlevel), [`compute_ENT_YR_REV_CNTPTY_CR_RNK`](#recipe-compute_ent_yr_rev_cntpty_cr_rnk), [`compute_ENT_YR_REV_CNTPTY_CR_RNK_CUSTLEVEL`](#recipe-compute_ent_yr_rev_cntpty_cr_rnk_custlevel)

### Consistency Zone

**File name:** `a1svzp6.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_MO_DOMESTIC_CA_TXN_SUM`, `ENT_REMT_CTRY_CNSTY`, `ENT_REMT_CTRY_DIST_CNSTY`, `ENT_REMT_TXN_DTL`, `ENT_MO_DOMESTIC_SA_TXN_SUM`, `ENT_MO_DOMESTIC_TXN_SUM`, `ENT_YR_DOMESTIC_CNSTY`, `ENT_MO_DOMESTIC_CNSTY`, `eSTR_tagging`, `eSTR_tagging_copy`, `historical_estr_custlvl`
- **RECIPE:** [`compute_ENT_MO_DOMESTIC_CA_TXN_SUM`](#recipe-compute_ent_mo_domestic_ca_txn_sum), [`compute_ENT_MO_DOMESTIC_SA_TXN_SUM`](#recipe-compute_ent_mo_domestic_sa_txn_sum), [`compute_ENT_REMT_CTRY_DIST_CNSTY`](#recipe-compute_ent_remt_ctry_dist_cnsty), [`compute_ENT_REMT_CTRY_CNSTY`](#recipe-compute_ent_remt_ctry_cnsty), [`compute_ENT_REMT_TXN_DTL`](#recipe-compute_ent_remt_txn_dtl), [`compute_ENT_MO_DOMESTIC_TXN_SUM`](#recipe-compute_ent_mo_domestic_txn_sum), [`compute_ENT_YR_DOMESTIC_CNSTY`](#recipe-compute_ent_yr_domestic_cnsty), [`compute_ENT_MO_DOMESTIC_CNSTY`](#recipe-compute_ent_mo_domestic_cnsty), [`compute_eSTR_tagging_copy`](#recipe-compute_estr_tagging_copy), [`compute_historical_estr_custlvl`](#recipe-compute_historical_estr_custlvl)

### Default

**File name:** `default.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

No objects listed.

### Source Table - Manual

**File name:** `dTDuI1b.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `CDDC_AAR_CASE_GCIF_LIVETEST_ENTITY_TEMPLATE_21092026`, `gcif_listing`, `ACCT`, `Sensitive_Keywords`, `Sensitive_Keywords_hive`, `country_list`, `country_list_hive`
- **RECIPE:** [`compute_gcif_listing`](#recipe-compute_gcif_listing), [`compute_Sensitive_Keywords_hive`](#recipe-compute_sensitive_keywords_hive), [`compute_country_list_hive`](#recipe-compute_country_list_hive)
- **Shared objects:** `[{"objectId":"industry_type_mapping_cleaned","objectType":"DATASET","projectKey":"CDDC_AAR_ENTITIES"}]`

### FINAL_OUTPUT

**File name:** `groRnDr.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_GENERATED_RULE`, `ENT_RULE_PIECE`, `ENT_ACCT_COMMENT`, `WRTUP_REF`, `WRTUP_REF_COPY`, `CUST_TAGLEVEL_COMMENT`, `AAR_CUST_REVIEW_SUMMARY`
- **RECIPE:** [`compute_ENT_GENERATED_RULE`](#recipe-compute_ent_generated_rule), [`compute_ENT_RULE_PIECE`](#recipe-compute_ent_rule_piece), [`compute_ENT_ACCT_COMMENT`](#recipe-compute_ent_acct_comment), [`compute_WRTUP_REF_COPY`](#recipe-compute_wrtup_ref_copy), [`compute_CUST_TAGLEVEL_COMMENT`](#recipe-compute_cust_taglevel_comment), [`compute_AAR_CUST_REVIEW_SUMMARY`](#recipe-compute_aar_cust_review_summary)

### CUST_ACCT_REL_DLY_SNAP

**File name:** `HDWU9D9.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `CUST_ACCT_REL_DLY_SNAP`
- **RECIPE:** [`compute_CUST_ACCT_REL_DLY_SNAP`](#recipe-compute_cust_acct_rel_dly_snap)

### SOURCE TABLES TMP - UAT

**File name:** `HTZannn.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ACCT_MO_SNAP_UAT`, `PROD_MO_SNAP_UAT`, `CUST_MO_SNAP_UAT`, `cust_mo_snap_hive_uat`, `acct_mo_snap_hive_uat`, `prod_mo_snap_hive_uat`, `review_acct_uat`, `review_acct_uat_teradata`, `annual_adb_uat`
- **RECIPE:** [`compute_cust_mo_snap_hive_uat`](#recipe-compute_cust_mo_snap_hive_uat), [`compute_acct_mo_snap_hive_uat`](#recipe-compute_acct_mo_snap_hive_uat), [`compute_prod_mo_snap_hive_uat`](#recipe-compute_prod_mo_snap_hive_uat), [`compute_review_acct_uat`](#recipe-compute_review_acct_uat), [`compute_review_acct_uat_teradata`](#recipe-compute_review_acct_uat_teradata), [`compute_annual_adb_uat`](#recipe-compute_annual_adb_uat)

### MO_SUSPC_LN_HP_ASES

**File name:** `NEv2Bs4.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_MO_SUSPC_LN_HP_ASES`
- **RECIPE:** [`compute_ENT_MO_SUSPC_LN_HP_ASES`](#recipe-compute_ent_mo_suspc_ln_hp_ases)

### Source Table - REDW

**File name:** `omFY1DV.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `si553048_trt_industry`, `si553004_trt_party_corp_profile`, `si553013_trt_party_financials`, `si553017_trt_party_party_relationship`, `cust_mo_snap`, `BUSINESS_DATE_CONTROL`, `si943002_cddc_aar_case_gcif`, `si553016_trt_party_local`, `si553014_trt_party_global`, `acct_mo_snap`, `si640006_d_cpdcrd`, `si640012_d_cpdstmt`, `si109010_loan_ilaext`, `si109012_loan_lnsext`, `prod_mo_snap`, `MO_ACCT_BAL`, `mo_acct_bal_hive`, `si943001_ref_fcc_bank_origin_txn_code_1`, `si943001_ref_fcc_bank_origin_txn_code_2`, `si115004_remt_iwttext`, `si115002_remt_fttext`, `si100001_cbs_medtl`, `MO_ACCT_LMT`, `mo_acct_lmt_hive`, `si553022_trt_party_watchlist_match`, `cdd_mo_acct_bal`, `mo_acct_bal_transit`, `mo_acct_lmt_transit`, `tran_ref_core`, `si106006_svg_safjrn`, `si943004_ref_fcc_sensitive_kw`
- **RECIPE:** [`compute_mo_acct_bal_hive`](#recipe-compute_mo_acct_bal_hive), [`compute_mo_acct_lmt_hive`](#recipe-compute_mo_acct_lmt_hive)
- **Shared objects:** `[{"objectId":"si943001_ref_fcc_bank_origin_txn_code","objectType":"DATASET"}]`

### ENT_ACCT_RISK_PRFL

**File name:** `paEAF0I.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_ACCT_RISK_PRFL`
- **RECIPE:** [`compute_ENT_ACCT_RISK_PRFL`](#recipe-compute_ent_acct_risk_prfl)

### EXPERIAN_INFO

**File name:** `QUfz3DD.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `CDDC_INFO_COMPANY_20261028`, `CDDC_OFFICER_COMPANY_20261028`, `CDDC_SHAREHOLDER_COMPANY_20261028`, `CDDC_INFO_BUSINESS_20261028`, `CDDC_BRANCH_BUSINESS_20261028`, `CDDC_OWNER_BUSINESS_20261028`, `CDDC_FINANCIAL_COMPANY_20261028`, `CDDC_BRANCH_BUSINESS`, `CDDC_OFFICER_COMPANY`, `CDDC_INFO_COMPANY`, `CDDC_INFO_BUSINESS`, `CDDC_FINANCIAL_COMPANY`, `CDDC_OWNER_BUSINESS`, `CDDC_SHAREHOLDER_COMPANY`, `experian_info`
- **RECIPE:** [`compute_CDDC_BRANCH_BUSINESS`](#recipe-compute_cddc_branch_business), [`compute_CDDC_OFFICER_COMPANY`](#recipe-compute_cddc_officer_company), [`compute_CDDC_INFO_COMPANY`](#recipe-compute_cddc_info_company), [`compute_CDDC_INFO_BUSINESS`](#recipe-compute_cddc_info_business), [`compute_CDDC_FINANCIAL_COMPANY`](#recipe-compute_cddc_financial_company), [`compute_CDDC_OWNER_BUSINESS`](#recipe-compute_cddc_owner_business), [`compute_CDDC_SHAREHOLDER_COMPANY`](#recipe-compute_cddc_shareholder_company), [`compute_experian_info`](#recipe-compute_experian_info)

### CUST_PRFL_DLY_SNAP

**File name:** `SKF9jRF.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `CUST_PRFL_DLY_SNAP`
- **RECIPE:** [`compute_CUST_PRFL_DLY_SNAP`](#recipe-compute_cust_prfl_dly_snap)

### Delete Later

**File name:** `SOUYekS.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_YR_DOMESTIC_CASA_TXN_SUM`, `ENT_MO_DOMESTIC_CASA_TXN_SUM`, `ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`, `ENT_DOMESTIC_MO_CNSTY_INC_ACCTLEVEL`, `cust_prfl_sample`, `CUST_ACCT_REL_DLY_SNAP_SAMPLE`
- **RECIPE:** [`compute_ENT_YR_DOMESTIC_CASA_TXN_SUM`](#recipe-compute_ent_yr_domestic_casa_txn_sum), [`compute_ENT_MO_DOMESTIC_CASA_TXN_THRESHOLD_ACCTLEVEL`](#recipe-compute_ent_mo_domestic_casa_txn_threshold_acctlevel), [`compute_domestic_monthly_consistent_ind_acctlevel`](#recipe-compute_domestic_monthly_consistent_ind_acctlevel), [`compute_ENT_MO_DOMESTIC_CASA_TXN_SUM`](#recipe-compute_ent_mo_domestic_casa_txn_sum), [`compute_cust_prfl_sample`](#recipe-compute_cust_prfl_sample), [`compute_CUST_ACCT_REL_DLY_SNAP_SAMPLE`](#recipe-compute_cust_acct_rel_dly_snap_sample)

### END_CUST_RISK_PRFL

**File name:** `Ureh1P9.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_CUST_RISK_PRFL`
- **RECIPE:** [`compute_ENT_CUST_RISK_PRFL`](#recipe-compute_ent_cust_risk_prfl)

### TXN Zone

**File name:** `vmgjAjK.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_DLY_ACCT_TXN_SUM`, `ENT_MO_REV_ACCT_MTRC`, `ENT_YR_REV_ACCT_MTRC`, `ENT_DLY_CUST_TXN_SUM`, `ENT_YR_REV_CUST_MTRC`
- **RECIPE:** [`compute_ENT_DLY_ACCT_TXN_SUM`](#recipe-compute_ent_dly_acct_txn_sum), [`compute_ENT_MO_REV_ACCT_MTRC`](#recipe-compute_ent_mo_rev_acct_mtrc), [`compute_ENT_YR_REV_ACCT_MTRC`](#recipe-compute_ent_yr_rev_acct_mtrc), [`compute_ENT_DLY_CUST_TXN_SUM`](#recipe-compute_ent_dly_cust_txn_sum), [`compute_ENT_YR_REV_CUST_MTRC`](#recipe-compute_ent_yr_rev_cust_mtrc)
- **Shared objects:** `[{"objectId":"si115002_remt_fttext","objectType":"DATASET"},{"objectId":"si115004_remt_iwttext","objectType":"DATASET"},{"objectId":"CUST_ACCT_REL_DLY_SNAP_SAMPLE","objectType":"DATASET"},{"objectId":"country_list_hive","objectType":"DATASET"}]`

### ENT_MO_SUSPC_CARD_ASES

**File name:** `WdzDGsV.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_MO_SUSPC_CARD_ASES`
- **RECIPE:** [`compute_ENT_MO_SUSPC_CARD_ASES`](#recipe-compute_ent_mo_suspc_card_ases)

### ENT_DV_TXN_DTL

**File name:** `xgaIzr5.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_DV_TXN_DTL_SA`, `ENT_DV_TXN_DTL_CA`, `ENT_DV_TXN_DTL`
- **RECIPE:** [`compute_ENT_DV_TXN_DTL_SA`](#recipe-compute_ent_dv_txn_dtl_sa), [`compute_ENT_DV_TXN_DTL_CA`](#recipe-compute_ent_dv_txn_dtl_ca), [`compute_ENT_DV_TXN_DTL`](#recipe-compute_ent_dv_txn_dtl)

### ENT_ACCT_REV_REF

**File name:** `Y04VBpe.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_ACCT_REV_REF`
- **RECIPE:** [`compute_ENT_ACCT_REV_REF`](#recipe-compute_ent_acct_rev_ref)

### ENT_MO_ACCT_ACTV_SUM

**File name:** `Y9rcgwX.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `ENT_MO_ACCT_ACTV_SUM`
- **RECIPE:** [`compute_ENT_MO_ACCT_ACTV_SUM`](#recipe-compute_ent_mo_acct_actv_sum)

### TEST

**File name:** `ydSCrs9.json`  
**Folder path:** `/aar_project/aar_entities/production/zones/`

- **DATASET:** `BUSINESS_DATE_CONTROL_HIVE`
- **RECIPE:** [`compute_BUSINESS_DATE_CONTROL_HIVE2`](#recipe-compute_business_date_control_hive2)
- **Shared objects:** `[{"objectId":"BUSINESS_DATE_CONTROL","objectType":"DATASET"}]`

