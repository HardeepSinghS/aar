/*
Annotations:
file_name: "07a_dataiku_aar_current_12m_sa_txn_tmp.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "bank_initiated_codes_processed (This is an uploaded file and need to understand from SDM how it will be ingested. For now assume MAPS TO my_edev_vr_cddc.v_tx_bank_initiated_codes)"
  - "si106006_svg_safjrn MAPS TO my_eprd_tb_si.si106006_svg_safjrn"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_current_12m_sa_txn_tmp"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/03_ent_dv_txn_dtl.sql]
- STATUS: RETIRED (DEAD / ORPHANED CHUNK SCRIPT).
- Target table replacing entire CA/SA extract suite: my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.DV_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L295-680).
- Why retired:
    * Output table `dataiku_db.cddc_aar_entities_current_12m_sa_txn_tmp` is NEVER consumed by
      09_dataiku_aar_current_12m_casa_txn.sql or any downstream recipe (abandoned half-year
      SA chunking experiment; note also its hardcoded upper bound '2026-04-31' is an invalid
      calendar date and its Nov 2025-Apr 2026 window did not even align with 07's Aug 2025-Jul 2026).
- Production replacement in 03_ent_dv_txn_dtl.sql:
    * Single parameterized 24-month transaction-level scan in CTE sa_txns (L94-118) reading
      my_eprd_tb_si.si106006_svg_safjrn, joined to CTE casa_accts (L25-50) and CTE bank_init_codes (L52-55),
      unioned with CTE ca_txns (L57-92) in CTE combined_txns (L120-124), and output in Final SELECT (L126-166).
*/

-- [PROD] RETIRED DEAD CHUNK SCRIPT; replaced by single parameterized 24m scan in
--        03_ent_dv_txn_dtl.sql CTE sa_txns (L94-118) -> combined_txns (L120-124) -> Final SELECT (L126-166).
SELECT
    a.acct_number                                                           -- [PROD] Standardized to CAST(s.jacct AS STRING) AS acct_num (DV_TXN_DTL Col 13, L377-382)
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
    , a.txn_code                                                            -- [PROD] txn_cd
    , a.counterparty_name                                                   -- [PROD] cntpty
    , ttl_txn_count                                                         -- [PROD] Removed (transaction-level grain)
    , ttl_txn_amt                                                           -- [PROD] Replaced by per-row txn_amt DECIMAL(18,6) (DV_TXN_DTL Col 37, L504)
    , CASE
         WHEN c.txn_code is not null
             THEN 1
         ELSE 0
      END AS bank_initiated_txn_ind                                         -- [PROD] CAST(... AS TINYINT) AS bank_init_txn_ind (L160)
FROM
(
    SELECT
         a.acct_number
        , a.txn_month
        , a.transaction_description
        , a.transaction_type
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , a.txn_code
        , a.counterparty_name
        , count(*) as ttl_txn_count
        , SUM(jtamt) as ttl_txn_amt
    FROM
    (
        SELECT
            jacct as acct_number
            , jtcdesc as transaction_description
            , jcid as transaction_type
            , jpymtdtl as transaction_remarks_1
            , jcustref as transaction_remarks_2
            , jdesc as transaction_remarks_3
            , jsdrname as counterparty_name
            , jtamt
            , jcode as txn_code
            , from_unixtime(unix_timestamp(jdate, 'ddMMyy'),'yyyy-MM-01') AS txn_month

        FROM my_eprd_vr_si.si106006_svg_safjrn a                            -- [PROD] my_eprd_tb_si.si106006_svg_safjrn (scanned once in CTE sa_txns, L111)
        -- [PROD] Dead hardcoded half-year chunk (with invalid date '2026-04-31'); replaced by parameterized 24m scan
        --        WHERE concat_ws('-', s.year, s.month, s.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}' (L116).
        WHERE concat_ws('-', year, month, day)  between '2025-11-01' AND '2026-04-31'
        AND jcid <> 'I'
        AND jacct in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA')
    ) a
    GROUP BY                                                                -- [PROD] Removed (transaction-level grain)
         a.acct_number
        , a.txn_month
        , a.transaction_description
        , a.transaction_type
        , a.transaction_remarks_1
        , a.transaction_remarks_2
        , a.transaction_remarks_3
        , a.txn_code
        , a.counterparty_name
) a
LEFT JOIN
(
    SELECT
        v_ucif_id
        , gcif
        , review_period_start_dt
        , review_period_end_dt
        , previous_12months_start_dt
        , previous_12months_end_dt
        , acct_num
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
