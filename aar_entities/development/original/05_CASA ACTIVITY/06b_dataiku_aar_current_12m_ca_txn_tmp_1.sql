/*
Annotations:
file_name: "06b_dataiku_aar_current_12m_ca_txn_tmp_1.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)"
  - "bank_initiated_codes_processed (This is an uploaded file and need to understand from"
  - "SDM how it will be ingested. For now assume MAPS TO my_edev_vr_cddc.v_tx_bank_initiated_codes)"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_current_12m_ca_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/03_ent_dv_txn_dtl.sql]
- STATUS: RETIRED (CRITICAL 3x TRIPLE-COUNTING BUG REMOVED).
- Target table replacing entire CA/SA extract suite: my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.DV_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L295-680).
- Why retired:
    * This file is a verbatim duplicate of 06_dataiku_aar_current_12m_ca_txn.sql and 06a,
      scanning the EXACT SAME hardcoded date window ('2025-08-01' AND '2026-07-31') from
      si100001_cbs_medtl (note: dev header above also copy-pasted the wrong output name
      `current_12m_ca_txn` instead of `current_12m_ca_txn_tmp_1`).
    * Because 09_dataiku_aar_current_12m_casa_txn.sql UNION ALLed all three tables
      (current_12m_ca_txn + current_12m_ca_txn_tmp + current_12m_ca_txn_tmp_1), every Current
      Account transaction count and amount was TRIPLE-COUNTED (3x) in dev!
- Production replacement in 03_ent_dv_txn_dtl.sql:
    * Single parameterized 24-month transaction-level scan in CTE ca_txns (L57-92) reading
      my_eprd_tb_si.si100001_cbs_medtl, joined to CTE casa_accts (L25-50) and CTE bank_init_codes (L52-55),
      unioned ONCE with CTE sa_txns (L94-118) in CTE combined_txns (L120-124), and output in Final SELECT (L126-166).
*/

-- [PROD] RETIRED DUPLICATE QUERY (3x CA triple-counting bug); replaced by single scan in
--        03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92) -> combined_txns (L120-124) -> Final SELECT (L126-166).
SELECT
    a.acct_number                                                           -- [PROD] Standardized to CAST(m.acct_number AS STRING) AS acct_num (DV_TXN_DTL Col 13, L377-382)
    , b.gcif
    , b.v_ucif_id                                                           -- [PROD] ca.ucif (BIGINT)
    , b.review_period_start_dt                                              -- [PROD] ca.txn_strt_dt
    , b.review_period_end_dt                                                -- [PROD] ca.txn_end_dt
    , b.previous_12months_start_dt                                          -- [PROD] ca.p12m_strt_dt
    , b.previous_12months_end_dt                                            -- [PROD] ca.p12m_end_dt
    , a.txn_month                                                           -- [PROD] Transaction grain: txn_dt + txn_mo + rview_mo + prd_lbl
    , a.transaction_description                                             -- [PROD] txn_desc
    , a.transaction_type                                                    -- [PROD] dr_cr_ind
    , a.transaction_remarks_1                                               -- [PROD] txn_rmrk_1
    , a.transaction_remarks_2                                               -- [PROD] txn_rmrk_2
    , a.transaction_remarks_3                                               -- [PROD] txn_rmrk_3
    , a.txn_code                                                            -- [PROD] txn_cd = COALESCE(r.tran_cd, m.external_trans_code)
    , a.counterparty_name                                                   -- [PROD] cntpty
    , a.ttl_txn_count                                                       -- [PROD] Removed (transaction-level grain)
    , a.ttl_txn_amt                                                         -- [PROD] Replaced by per-row txn_amt DECIMAL(18,6) (DV_TXN_DTL Col 37, L504)
    , a.trans_type_code                                                     -- [PROD] trans_type_cd
    , a.reversal_code                                                       -- [PROD] reversal_cd (+ valid_txn_ind TINYINT)
    , CASE
         WHEN c.txn_code is not null
             THEN 1
         ELSE 0
      END AS bank_initiated_txn_ind                                         -- [PROD] CAST(... AS TINYINT) AS bank_init_txn_ind (L160)
FROM
(
    SELECT
         a.acct_number
        , txn_month
        , b.tran_desc as transaction_description
        , a.transaction_type
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , b.tran_cd as txn_code
        , a.counterparty_name
        , count(*) as ttl_txn_count
        , SUM(amount) as ttl_txn_amt
        , a.trans_type_code
        , a.reversal_code
    FROM
    (
        SELECT
            acct_number
            , amount

            , trans_type_code
            , CASE
                WHEN trans_type_code IN ('1', '2')
                    THEN 'D'
                WHEN trans_type_code IN ('3', '4')
                    THEN 'C'


                ELSE NULL
            END AS transaction_type
            , oth_pymt_dtls AS transaction_remarks_1
            , recipient_ref AS transaction_remarks_2
            , serial_number AS transaction_remarks_3
            , counterparty_name
            , trans_source_code
            , external_trans_code
            , product
            , TRUNC(process_date, 'MM') as txn_month
            , reversal_code
        FROM my_eprd_vr_si.si100001_cbs_medtl                               -- [PROD] my_eprd_tb_si.si100001_cbs_medtl (scanned once in CTE ca_txns, L83)

        -- [PROD] BUG: Identical hardcoded range as 06 & 06a, causing 3x CA duplication in 09!
        --        Replaced by single parameterized 24m scan in 03_ent_dv_txn_dtl.sql L91 + per-account join L86.
        WHERE concat_ws('-', year, month, day) between '2025-08-01' AND '2026-07-31'


        AND acct_number in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA')
    ) a
    LEFT JOIN
    (
        SELECT
            tran_cd
            , src_chnl_cd
            , tran_desc
            , prod_type
        FROM my_eprd_vr_utl.tran_ref_core                                   -- [PROD] my_eprd_tb_utl.tran_ref_core (L87)
    ) b
    ON a.trans_source_code = b.src_chnl_cd
     AND a.external_trans_code = b.tran_cd
     AND a.product = b.prod_type
    GROUP BY                                                                -- [PROD] Removed (transaction-level grain)
        a.acct_number
        , b.tran_desc
        , a.txn_month
        , a.transaction_type
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , a.counterparty_name
        , b.tran_cd
        , a.trans_type_code
        , a.reversal_code
) a
LEFT JOIN
(
    SELECT
        acct_num
        , gcif
        , v_ucif_id
        , review_period_start_dt
        , review_period_end_dt
        , previous_12months_start_dt
        , previous_12months_end_dt
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`      -- [PROD] Replaced by CTE casa_accts (L25-50, ENT_CUST_ACCT_REL_DLY_SNAP)
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'
) b
ON a.acct_number = b.acct_num
LEFT JOIN
(
    SELECT distinct txn_code
    FROM dataiku_db.${projectKey}_bank_initiated_codes_processed            -- [PROD] Replaced by CTE bank_init_codes (L52-55, si943001_ref_fcc_bank_origin_txn_code)


) c
ON a.txn_code = c.txn_code
;
