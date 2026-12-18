/*
Annotations:
file_name: "58_dataiku_aar_new_incorp_acct_deposits.sql"
file_type: "sql"
dataiku_zone: "Business Rule 8 - New Account Excess Deposit"
inputs:
  - "dataiku_db.cddc_aar_entities_new_incorp_accounts"
  - "my_eprd_vr_si.si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)ef_core"
outputs:
  - "dataiku_db.cddc_aar_entities_new_incorp_acct_deposits"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/08_ent_br8_new_acct_excs_dep.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR8_NEW_ACCT_EXCS_DEP (Granularity: ACCOUNT)
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone CA-only intermediate table dataiku_db.cddc_aar_entities_new_incorp_acct_deposits is retired;
  this query is consolidated with 57_dataiku_aar_new_incorp_acct_deposits_sa.sql (SA) and
  59_dataiku_aar_new_incorp_act_deposit_casa.sql (UNION ALL) into a single Final SELECT
  in 08_ent_br8_new_acct_excs_dep.sql (L39-67):
    * subquery a (raw CA journal my_eprd_vr_si.si100001_cbs_medtl) + subquery c (my_eprd_vr_utl.tran_ref_core)
      -> Replaced by pre-unified CASA transaction detail table my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t (L52-63),
         which already joins tran_ref_core to resolve txn_desc, maps trans_type_code '1'/'3' to dr_cr_ind 'D'/'C',
         encodes reversal_code = 0 in valid_txn_ind = 1, and unifies CA + SA transactions.
    * subquery b (dataiku_db.${projectKey}_new_incorp_accounts)
      -> CTE new_incorp_accts a (L19-37), driving the INNER JOIN (L51-52).
    * outer SELECT -> Final SELECT (L39-67).
- Key schema/type changes:
    * Added cal_dt and wrkf_id to SELECT and GROUP BY.
    * Cast tot_dep_amt to DECIMAL(20,2) and fl_br8_new_acct_excs_dep to TINYINT.
    * Retired separate ${new_account_review_period_start_dt}/${new_account_review_period_end_dt} params
      in favor of t.cal_dt = '${business_date_key}' + per-account 30-day window predicate.
*/

-- [PROD -> Final SELECT (08_ent_br8_new_acct_excs_dep.sql L39-67)]
-- [PROD] New columns added to SELECT & GROUP BY: a.cal_dt (L40), a.wrkf_id (L44).
SELECT
     a.acct_number                                              -- [PROD] Renamed to a.acct_num (from CTE new_incorp_accts, L41)
    , b.v_ucif_id                                               -- [PROD] Renamed to a.ucif (BIGINT, L42)
    , b.gcif                                                    -- [PROD] a.gcif (9-char LPAD STRING, L43)
    , b.v_legal_structure                                       -- [PROD] a.v_legal_structure (L45)
    , b.v_org_size                                              -- [PROD] a.v_org_size (L46)
    , b.acct_opnd_dt                                            -- [PROD] a.acct_opnd_dt (DATE, L47)
    , b.check_period_end_dt                                     -- [PROD] Renamed to a.chk_prd_end_dt (DATE, L48)
    , SUM(a.amount) as ttl_deposit_amt                          -- [PROD] Cast & renamed: CAST(SUM(t.txn_amt) AS DECIMAL(20,2)) AS tot_dep_amt (L49)
    , CASE                                                      -- [PROD] Cast & renamed: CAST(CASE WHEN SUM(t.txn_amt) > 25000 THEN 1 ELSE 0 END AS TINYINT) AS fl_br8_new_acct_excs_dep (L50)
         WHEN SUM(a.amount) > 25000
             THEN 1
         ELSE 0
      END AS new_acct_annual_deposit_acctlevel_red_flag
FROM
(
    -- [PROD -> Replaced by INNER JOIN my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t (08_ent_br8_new_acct_excs_dep.sql L52-63)]
    -- [PROD] Raw CA journal scan retired; ENT_DV_TXN_DTL already unifies CA & SA transactions upstream
    --        and pre-resolves dr_cr_ind, valid_txn_ind, and tran_ref_core.tran_desc -> txn_desc.
    --        Unused remark/counterparty/code columns are dropped.
    SELECT
        acct_number                                             -- [PROD] t.acct_num (standardized STRING)
        , amount                                                -- [PROD] t.txn_amt
        , CASE                                                  -- [PROD] Pre-computed upstream as t.dr_cr_ind in ENT_DV_TXN_DTL
            WHEN trans_type_code = '1'
                THEN 'D'
            WHEN trans_type_code = '3'
                THEN 'C'
            ELSE NULL
        END AS transaction_type
        , oth_pymt_dtls AS transaction_remarks_1                -- [PROD] Dropped (unused in BR8)
        , recipient_ref AS transaction_remarks_2                -- [PROD] Dropped (unused in BR8)
        , serial_number AS transaction_remarks_3                -- [PROD] Dropped (unused in BR8)
        , counterparty_name                                     -- [PROD] Dropped (unused in BR8)
        , trans_source_code                                     -- [PROD] Dropped (tran_ref_core lookup performed upstream in ENT_DV_TXN_DTL)
        , external_trans_code                                   -- [PROD] Dropped (tran_ref_core lookup performed upstream in ENT_DV_TXN_DTL)
        , product                                               -- [PROD] Dropped (tran_ref_core lookup performed upstream in ENT_DV_TXN_DTL)
        , concat_ws('-', year, month, day) as txn_date          -- [PROD] t.txn_dt (DATE)
    FROM my_eprd_vr_si.si100001_cbs_medtl                       -- [PROD] Replaced with my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t (L52)
    WHERE concat_ws('-', year, month, day) between '${new_account_review_period_start_dt}' AND '${new_account_review_period_end_dt}' -- [PROD] Replaced with t.cal_dt = '${business_date_key}' (L54) + exact 30-day join window (L57)
    AND trans_type_code = '3'                                   -- [PROD] Replaced by t.dr_cr_ind = 'C' (L56)
    AND reversal_code = 0                                       -- [PROD] Replaced by t.valid_txn_ind = 1 (L55)
) a
INNER JOIN                                                      -- [PROD] Preserved as INNER JOIN with CTE new_incorp_accts a driving (L51-52)
(
    -- [PROD -> CTE: new_incorp_accts a (08_ent_br8_new_acct_excs_dep.sql L19-37)]
    SELECT
        acct_num
        , v_ucif_id                                             -- [PROD] ucif
        , gcif
        , v_legal_structure
        , v_org_size
        , acct_opnd_dt
        , check_period_end_dt                                   -- [PROD] chk_prd_end_dt
    FROM dataiku_db.${projectKey}_new_incorp_accounts a         -- [PROD] Replaced by CTE new_incorp_accts (reading ENT_CUST_ACCT_REL_DLY_SNAP, L19-37)
    WHERE year = '${pipeline_run_year}'                         -- [PROD] Replaced with cal_dt = '${business_date_key}' + prod_hldng_type = 'CASA' in CTE new_incorp_accts (L31-32)
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) b
ON a.acct_number = b.acct_num                                   -- [PROD] ON a.acct_num = t.acct_num (L53)
AND a.txn_date between b.acct_opnd_dt AND b.check_period_end_dt -- [PROD] AND t.txn_dt BETWEEN a.acct_opnd_dt AND a.chk_prd_end_dt (L57)
LEFT JOIN
(
    -- [PROD] Eliminated here: tran_ref_core lookup is already resolved upstream into ENT_DV_TXN_DTL.txn_desc.
    SELECT
        tran_cd
        , src_chnl_cd
        , tran_desc
        , prod_type
    FROM my_eprd_vr_utl.tran_ref_core
) c
ON a.trans_source_code = c.src_chnl_cd
 AND a.external_trans_code = c.tran_cd
 AND a.product = c.prod_type
WHERE TRIM(UPPER(tran_desc)) IN ('ACTIVATE ACCOUNT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'HOUSE CHEQUE DEPOSIT', 'CLEARING CHEQUE DEPOSIT', 'CLEARING CHQ DEP', 'HOUSE CHQ DEP', 'CMS CR-PYMT MARS') -- [PROD] Preserved verbatim on t.txn_desc inside INNER JOIN ON clause (L58-63)
GROUP BY                                                        -- [PROD] Updated GROUP BY with a.cal_dt, a.wrkf_id, and renamed keys (L64-66)
     a.acct_number
    , b.v_ucif_id
    , b.gcif
    , b.v_legal_structure
    , b.v_org_size
    , b.acct_opnd_dt
    , b.check_period_end_dt
;
