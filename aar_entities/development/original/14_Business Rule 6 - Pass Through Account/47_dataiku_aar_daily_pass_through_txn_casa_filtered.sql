/*
Annotations:
file_name: "47_dataiku_aar_daily_pass_through_txn_casa_filtered.sql"
file_type: "sql"
dataiku_zone: "Business Rule 6 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "my_eprd_vr_si.si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "my_eprd_vr_si.si106006_svg_safjrn MAPS TO my_eprd_tb_si.si106006_svg_safjrn"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)ef_core"
outputs:
  - "dataiku_db.cddc_aar_entities_daily_pass_through_txn_casa_filtered"
  - "SELECT"
  - "CAST(acct_num as string) as acct_number"
  - ", gcif"
  - ", v_ucif_id"
  - ", date_format(txn_date, 'yyyy-MM-dd') as txn_date"
  - ", v_legal_structure"
  - ", v_industry_desc"
  - ", industry_type_mapped"
  - ", daily_credit_rf_threshold"
  - ", ttl_credit_amt"
  - ", ttl_debit_amt"
  - ", debit_credit_ratio"
  - ", daily_credit_threhsold_meet_acctlevel_ind"
  - ", daily_passthrough_acctlevel_red_flag"
  - "FROM dataiku_db.${projectKey}_daily_pass_through_txn_ca_filtered a"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - "UNION ALL"
  - "SELECT"
  - "CAST(acct_num as string) as acct_number"
  - ", gcif"
  - ", v_ucif_id"
  - ", txn_date"
  - ", v_legal_structure"
  - ", v_industry_desc"
  - ", industry_type_mapped"
  - ", daily_credit_rf_threshold"
  - ", ttl_credit_amt"
  - ", ttl_debit_amt"
  - ", debit_credit_ratio"
  - ", daily_credit_threhsold_meet_acctlevel_ind"
  - ", daily_passthrough_acctlevel_red_flag"
  - "FROM dataiku_db.${projectKey}_daily_pass_through_txn_sa_filtered b"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ";"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/06_ent_br6_pass_thru_indstry.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_BUSN_RULE_ACCT_13_YES
  in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv: CUST_RISK_PRFL Col 35 L1308, ACCT_RISK_PRFL Col 107 L1511,
  YR_REV_ACCT_MTRC Col 70-72 L1133-1135.)
- Standalone intermediate table dataiku_db.cddc_aar_entities_daily_pass_through_txn_casa_filtered is retired;
  this file (along with files 48, 49, 50, 51) is consolidated into 06_ent_br6_pass_thru_indstry.sql:
    * Subqueries b (SA & CA cust_acct + threshold) -> CTE elig_accts     (L21-48)
    * Subqueries a + c (raw SA & CA txn scans)     -> CTE qualified_txns (L51-81, single scan of ENT_DV_TXN_DTL)
    * Daily SUM(C)/SUM(D) subqueries               -> CTE daily_agg      (L83-91)
    * Ratio + threshold + red-flag filtering       -> CTE daily_hits     (L93-108)
- Key refactors & bugfixes:
    * Eliminates redundant raw table scans of si106006_svg_safjrn, si100001_cbs_medtl, and tran_ref_core;
      reuses my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL (already joined to tran_ref_core, date-windowed to
      prd_lbl = 'current_12_months', and pre-filtered via valid_txn_ind = 1).
    * Bugfix (NULL remarks): Dev applied NOT RLIKE directly to jpymtdtl/jcustref/jdesc and
      oth_pymt_dtls/recipient_ref/serial_number without COALESCE, silently dropping rows where ANY remark
      column was NULL. Prod wraps each remark in COALESCE(..., '') and concatenates with CONCAT_WS (L64-65).
      (Note: prod L65 uses single-backslash '\b(...)\b' vs dev's '\\b(...)\\b' — verify Hive/Spark escaping.)
    * Bugfix (SA branch LEFT JOIN & missing valid_txn_ind): Dev SA branch used LEFT JOIN to b (vs INNER JOIN
      on CA) and lacked reversal/trans_type filtering; prod uses unified INNER JOIN to elig_accts and valid_txn_ind = 1.
    * Removes typo column name daily_credit_threhsold_meet_acctlevel_ind (inlined into CTE daily_hits WHERE).
*/

-- [PROD -> SA + CA UNION ALL eliminated; consolidated into CTEs elig_accts (L21-48),
--          qualified_txns (L51-81), daily_agg (L83-91), and daily_hits (L93-108) in 06_ent_br6_pass_thru_indstry.sql]
SELECT
     CAST(acct_num as string) as acct_number        -- [PROD] acct_num (already STRING in ENT_DV_TXN_DTL per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL Col 13 L377-382)
     , gcif                                         -- [PROD] Carried via CTE elig_accts (9-char LPAD STRING per CUST_PRFL_DLY_SNAP L2 & L16)
     , v_ucif_id                                    -- [PROD] Renamed to ucif (BIGINT per CUST_PRFL_DLY_SNAP Col 4 L17) in CTE elig_accts
     , txn_date                                     -- [PROD] txn_dt (DATE) in daily_agg; DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str in daily_hits (L96)
     , v_legal_structure                            -- [PROD] Carried in CTE elig_accts (L29)
     , v_industry_desc                              -- [PROD] Carried in CTE elig_accts (L30)
     , industry_type_mapped                         -- [PROD] Renamed to industry_type in CTE elig_accts (L31)
     , daily_credit_rf_threshold                    -- [PROD] Renamed to dly_cr_threshold in CTE elig_accts (L34-38; 8000.0 / 41000.0)
     , ttl_credit_amt                               -- [PROD] Renamed to dly_cr_amt in CTE daily_agg (L87)
     , ttl_debit_amt                                -- [PROD] Renamed to dly_dr_amt in CTE daily_agg (L88)
     , debit_credit_ratio                           -- [PROD] Renamed to dly_dr_cr_ratio = d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) in CTE daily_hits (L99)
     , daily_credit_threhsold_meet_acctlevel_ind    -- [PROD] Dropped (typo 'threhsold'); condition inlined in CTE daily_hits WHERE (L104-105)
    -- [PROD] Converted from row-level 0/1 flag to WHERE filter in CTE daily_hits (L104-107):
    --        a.dly_cr_threshold > 1 AND d.dly_cr_amt > a.dly_cr_threshold AND d.dly_dr_amt > 0 AND (d.dly_dr_amt / d.dly_cr_amt) > 0.95;
    --        account-level flag emitted as CAST(1 AS TINYINT) AS fl_dly_pass_thru in CTE daily_summary (L118).
    , CASE
         WHEN daily_credit_threhsold_meet_acctlevel_ind = 1 AND debit_credit_ratio > 0.95
             THEN 1
         ELSE 0
      END AS daily_passthrough_acctlevel_red_flag
FROM
(
    -- [PROD -> CTE: daily_hits (06_ent_br6_pass_thru_indstry.sql L93-108)]
    SELECT
        acct_num
        , gcif
        , v_ucif_id
        , v_legal_structure
        , v_industry_desc
        , industry_type_mapped
        , txn_date
        , daily_credit_rf_threshold
        , ttl_credit_amt
        , ttl_debit_amt
        , CASE
             WHEN ttl_credit_amt > 0 AND ttl_debit_amt > 0
                 THEN ttl_debit_amt/ttl_credit_amt  -- [PROD] d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) AS dly_dr_cr_ratio (L99)
             ELSE 0
          END AS debit_credit_ratio
        , CASE
             WHEN (ttl_credit_amt > daily_credit_rf_threshold) AND daily_credit_rf_threshold > 1
                 THEN 1
             ELSE 0
          END AS daily_credit_threhsold_meet_acctlevel_ind
    FROM
    (
        -- [PROD -> CTE: daily_agg (06_ent_br6_pass_thru_indstry.sql L83-91), grouped by acct_num, txn_dt only]
        SELECT
            v_ucif_id
            , gcif
            , acct_num
            , review_period_start_dt
            , review_period_end_dt
            , v_legal_structure
            , v_industry_desc
            , industry_type_mapped
            , txn_date
            -- [PROD] Moved threshold lookup to CTE elig_accts (L34-38) as dly_cr_threshold (8000.0 / 41000.0)
            , CASE
                 WHEN industry_type_mapped = 'Services & Other Sectors N.E.C'
                     THEN 8000
                 WHEN industry_type_mapped = 'Manufacturing.'
                     THEN 41000
                 ELSE NULL
              END AS daily_credit_rf_threshold

            , SUM
            (
                CASE
                     WHEN transaction_type = 'C'    -- [PROD] q.dr_cr_ind = 'C' THEN q.txn_amt ELSE 0 (L87)
                         THEN amount
                     ELSE 0
                  END
              ) AS ttl_credit_amt
            , SUM
            (
                CASE
                     WHEN transaction_type = 'D'    -- [PROD] q.dr_cr_ind = 'D' THEN q.txn_amt ELSE 0 (L88)
                         THEN amount
                     ELSE 0
                END
              ) AS ttl_debit_amt
        FROM
        (
            -- [PROD -> Replaced by CTE qualified_txns (06_ent_br6_pass_thru_indstry.sql L51-81):
            --          reads my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL WHERE cal_dt = '${business_date_key}'
            --          AND prd_lbl = 'current_12_months' AND valid_txn_ind = 1 AND t.chnl = 'SA']
            SELECT
                jacct as acct_number                -- [PROD] t.acct_num (from ENT_DV_TXN_DTL)
                , from_unixtime(unix_timestamp(jdate, 'ddMMyy'), 'yyyy-MM-dd') AS txn_date -- [PROD] t.txn_dt (DATE in ENT_DV_TXN_DTL)
                , jtamt as amount                   -- [PROD] t.txn_amt
                , jcid AS transaction_type          -- [PROD] t.dr_cr_ind
            FROM my_eprd_vr_si.si106006_svg_safjrn a -- [PROD] Eliminated raw view scan; unified in ENT_DV_TXN_DTL (03_ent_dv_txn_dtl.sql)
            WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
                -- [PROD] Preserved SA txn_desc filter under t.chnl = 'SA' (L67-71)
                AND jtcdesc in ('CASH WITHDRAWAL', 'TRANSFER FROM A/C', 'IBK FUND TFR FR A/C', 'FUND TRANSFER TO A/C', 'TRANSFER TO A/C', 'IBK FUND TFR TO A/C', 'CLEARING CHQ DEP', 'HOUSE CHQ DEPOSIT')
                -- [PROD] Consolidated 3 NOT RLIKEs into 1 NULL-safe check (L64-65):
                --        UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, '')))
                --        NOT RLIKE '\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\b'
                --        (Bugfix: dev dropped rows where any of jpymtdtl/jcustref/jdesc was NULL;
                --         note prod uses single-backslash '\b' vs dev's '\\b'.)
                AND
                (
                     UPPER(jpymtdtl)  NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                    AND UPPER(jcustref) NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                    AND UPPER(jdesc) NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                )
                -- [PROD] Replaced correlated IN subquery with INNER JOIN elig_accts a ON t.acct_num = a.acct_num (L59-60)
                AND jacct in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA')
        ) a
        -- [PROD] Changed from LEFT JOIN to INNER JOIN elig_accts (L59-60); review-period windowing already applied in ENT_DV_TXN_DTL (prd_lbl = 'current_12_months')
        LEFT JOIN

        (
            -- [PROD -> CTE: elig_accts (06_ent_br6_pass_thru_indstry.sql L21-48)]
            SELECT
                v_ucif_id                           -- [PROD] ucif
                , gcif
                , review_period_start_dt            -- [PROD] Dropped (windowing handled by prd_lbl = 'current_12_months' in ENT_DV_TXN_DTL)
                , review_period_end_dt              -- [PROD] Dropped
                , acct_num
                , v_legal_structure
                , v_industry_desc
                , industry_type_mapped              -- [PROD] industry_type
            -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP (L44);
            --        cal_dt = '${business_date_key}', prod_hldng_type = 'CASA', v_legal_structure IN ('PROF', 'SOLE', 'PTNR') (L45-47).
            FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
            AND product_casa_category = 'CASA'      -- [PROD] prod_hldng_type = 'CASA' (L46)
        ) b
        ON a.acct_number = b.acct_num
        AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt
        GROUP BY
             v_ucif_id
            , gcif
            , acct_num
            , review_period_start_dt
            , review_period_end_dt
            , v_legal_structure
            , v_industry_desc
            , industry_type_mapped
            , txn_date
    ) sub
) sub
WHERE v_legal_structure in ('PROF', 'SOLE', 'PTNR') -- [PROD] Pushed upstream into CTE elig_accts (L47)

-- [PROD] UNION ALL eliminated: both SA and CA channels are scanned once from ENT_DV_TXN_DTL in CTE qualified_txns (L51-81).
UNION ALL

SELECT
    CAST(acct_num as string) as acct_number         -- [PROD] acct_num (STRING in ENT_DV_TXN_DTL)
    , gcif
    , v_ucif_id                                     -- [PROD] ucif
    , date_format(txn_date, 'yyyy-MM-dd') as txn_date -- [PROD] DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str in CTE daily_hits (L96)
    , v_legal_structure
    , v_industry_desc
    , industry_type_mapped                          -- [PROD] industry_type
    , daily_credit_rf_threshold                     -- [PROD] dly_cr_threshold
    , ttl_credit_amt                                -- [PROD] dly_cr_amt
    , ttl_debit_amt                                 -- [PROD] dly_dr_amt
    , debit_credit_ratio                            -- [PROD] dly_dr_cr_ratio
    , daily_credit_threhsold_meet_acctlevel_ind     -- [PROD] Dropped (inlined into CTE daily_hits WHERE, L104-105)
    , CASE
         WHEN daily_credit_threhsold_meet_acctlevel_ind = 1 AND debit_credit_ratio > 0.95
             THEN 1
         ELSE 0
      END AS daily_passthrough_acctlevel_red_flag   -- [PROD] Converted to WHERE filter in CTE daily_hits (L104-107)
FROM
(
    -- [PROD -> CTE: daily_hits (06_ent_br6_pass_thru_indstry.sql L93-108)]
    SELECT
        acct_num
        , gcif
        , v_ucif_id
        , v_legal_structure
        , v_industry_desc
        , industry_type_mapped
        , txn_date
        , daily_credit_rf_threshold
        , ttl_credit_amt
        , ttl_debit_amt
        , CASE
             WHEN ttl_credit_amt > 0 AND ttl_debit_amt > 0
                 THEN ttl_debit_amt/ttl_credit_amt
             ELSE 0
          END AS debit_credit_ratio
        , CASE
             WHEN (ttl_credit_amt > daily_credit_rf_threshold) AND daily_credit_rf_threshold > 1
                 THEN 1
             ELSE 0
          END AS daily_credit_threhsold_meet_acctlevel_ind
    FROM
    (
        -- [PROD -> CTE: daily_agg (06_ent_br6_pass_thru_indstry.sql L83-91)]
        SELECT
            v_ucif_id
            , gcif
            , acct_num
            , review_period_start_dt
            , review_period_end_dt
            , v_legal_structure
            , v_industry_desc
            , industry_type_mapped
            , txn_date
            , CASE
                 WHEN industry_type_mapped = 'Services & Other Sectors N.E.C'
                     THEN 8000
                 WHEN industry_type_mapped = 'Manufacturing.'
                     THEN 41000
                 ELSE NULL
              END AS daily_credit_rf_threshold

            , SUM
            (
                CASE
                     WHEN transaction_type = 'C'
                         THEN amount
                     ELSE 0
                  END
              ) AS ttl_credit_amt
            , SUM
            (
                CASE
                     WHEN transaction_type = 'D'
                         THEN amount
                     ELSE 0
                END
              ) AS ttl_debit_amt
        FROM
        (
            -- [PROD -> Replaced by CTE qualified_txns (06_ent_br6_pass_thru_indstry.sql L51-81):
            --          reads my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL WHERE cal_dt = '${business_date_key}'
            --          AND prd_lbl = 'current_12_months' AND valid_txn_ind = 1 AND t.chnl = 'CA']
            SELECT
                acct_number                         -- [PROD] t.acct_num (STRING in ENT_DV_TXN_DTL)
                , process_date as txn_date          -- [PROD] t.txn_dt
                , amount                            -- [PROD] t.txn_amt
                , CASE
                    WHEN trans_type_code = '1'
                        THEN 'D'
                    WHEN trans_type_code = '3'
                        THEN 'C'
                    ELSE NULL
                END AS transaction_type             -- [PROD] Pre-derived as t.dr_cr_ind in ENT_DV_TXN_DTL
                , trans_source_code
                , external_trans_code
                , product
            FROM my_eprd_vr_si.si100001_cbs_medtl   -- [PROD] Eliminated raw view scan; unified in ENT_DV_TXN_DTL (03_ent_dv_txn_dtl.sql)
            WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
                AND reversal_code = 0               -- [PROD] Pre-computed as t.valid_txn_ind = 1 (L63)
                AND trans_type_code in ('1', '3')   -- [PROD] Pre-computed as t.valid_txn_ind = 1 (L63)
                -- [PROD] Replaced with NULL-safe CONCAT_WS NOT RLIKE on txn_rmrk_1/2/3 (L64-65)
                AND
                (
                     UPPER(oth_pymt_dtls)  NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                    AND UPPER(recipient_ref) NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                    AND UPPER(serial_number) NOT RLIKE '\\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\\b'
                )
        ) a
        INNER JOIN

        (
            -- [PROD -> CTE: elig_accts (06_ent_br6_pass_thru_indstry.sql L21-48)]
            SELECT
                v_ucif_id
                , gcif
                , review_period_start_dt
                , review_period_end_dt
                , acct_num
                , v_legal_structure
                , v_industry_desc
                , industry_type_mapped
            FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
                AND product_casa_category = 'CASA'
        ) b
        ON a.acct_number = b.acct_num
        AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt
        -- [PROD] Eliminated separate tran_ref_core join: txn_desc is already resolved in ENT_DV_TXN_DTL
        LEFT JOIN
        (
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
        -- [PROD] Preserved CA txn_desc filter under t.chnl = 'CA' in CTE qualified_txns (L73-79)
        WHERE tran_desc in ('WITHDRAWAL/FASTCASH', 'ATM WITHDRAWAL', 'CARDLESS WITHDRAWAL', 'CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'TRANSFER FR A/C', 'INWARD CLEARING CHQ DEBIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C', 'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP', 'HOUSE CHEQUE DEPOSIT', 'CMS - CR PYMT MARS')
        GROUP BY
             v_ucif_id
            , gcif
            , acct_num
            , review_period_start_dt
            , review_period_end_dt
            , v_legal_structure
            , v_industry_desc
            , industry_type_mapped
            , txn_date
    ) sub
) sub
WHERE v_legal_structure in ('PROF', 'SOLE', 'PTNR') -- [PROD] Pushed upstream into CTE elig_accts (L47)
;
