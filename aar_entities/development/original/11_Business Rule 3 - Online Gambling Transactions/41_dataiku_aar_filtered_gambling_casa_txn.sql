/*
Annotations:
file_name: "41_dataiku_aar_filtered_gambling_casa_txn.sql"
file_type: "sql"
dataiku_zone: "Business Rule 3 - Online Gambling Transactions"
inputs:
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "si106006_svg_safjrn MAPS TO my_eprd_tb_si.si106006_svg_safjrn"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)"
outputs:
  - "dataiku_db.cddc_aar_entities_filtered_gambling_casa_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/03_ent_br3_onln_gmbl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL [FL_BUSN_RULE_ACCT_18_YES, Col 117, L1521] /
  CUST_RISK_PRFL [FL_18_ONLN_GMBL, Col 40, L1313] in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv).
- Standalone intermediate table dataiku_db.cddc_aar_entities_filtered_gambling_casa_txn is retired;
  the entire dual-source UNION ALL re-scan of raw core transaction tables (si106006_svg_safjrn,
  si100001_cbs_medtl, tran_ref_core) is replaced by 2 CTEs in 03_ent_br3_onln_gmbl.sql:
    1. subqueries b (entity legal structure filter) -> CTE elig_entities (L18-23)
    2. Branch 1 (SVG) UNION ALL Branch 2 (CBS)      -> CTE gambling_txns (L25-59)
- Key architectural & logic improvements:
    * Reads directly from the unified pre-built transaction mart my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
      (mirrors DV_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L295-304, L490-496), which already
      unifies si106006_svg_safjrn (Savings) and si100001_cbs_medtl + my_eprd_tb_utl.tran_ref_core
      (Current), filters CASA review accounts & review period (prd_lbl = 'current_12_months'), and
      pre-computes valid_txn_ind = 1 (covering reversal_code = 0 and trans_type_code IN ('1','3')).
    * Eliminates two redundant IN (SELECT DISTINCT acct_num ...) subqueries and 6 unused columns in
      Branch 2 subquery b (prod_id, prod_cd, prod_desc, acct_type, acct_sub_type, financial_revenue).
    * Combines the 3 separate remark RLIKE predicates into a single CONCAT_WS + RLIKE check (L57-58)
      and moves keyword extraction upstream via REGEXP_EXTRACT(..., 1) AS matched_keyword (L34-38),
      replacing the 19-branch CASE WHEN in dev files 42 and 43.
    * Standardizes txn_date (Branch 1 used TIMESTAMP(txn_date), Branch 2 used process_date) to
      ENT_DV_TXN_DTL.txn_dt (DATE) and carries forward cal_dt, wrkf_id.
    * NOTE (regex escape watch-out): Dev used double-escaped '\\b(...)\\b' for Hive string literals;
      prod 03_ent_br3_onln_gmbl.sql L36 & L58 uses single backslash '\b(...)\b' (verify Spark/Hive
      escapedStringLiterals behavior in prod runtime so \b is not parsed as ASCII backspace 0x08).
*/

-- [PROD -> CTE: gambling_txns (03_ent_br3_onln_gmbl.sql L25-59)]
-- [PROD] Both Savings (si106006_svg_safjrn) and Current (si100001_cbs_medtl + tran_ref_core) branches
--        are collapsed into a single SELECT from my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t INNER JOIN elig_entities e.
SELECT
     CAST(a.acct_number as string) as acct_number                   -- [PROD] t.acct_num (already STRING in ENT_DV_TXN_DTL)
     , b.gcif                                                       -- [PROD] t.gcif (plus t.cal_dt, t.wrkf_id)
     , b.v_ucif_id                                                  -- [PROD] t.ucif (BIGINT per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP Col 4 UCIF, L17)
     , b.v_legal_structure                                          -- [PROD] Used as filter in CTE elig_entities (L18-23); not projected downstream
    , TIMESTAMP(txn_date) as txn_date                               -- [PROD] Standardized to t.txn_dt (DATE in ENT_DV_TXN_DTL)
    , txn_amt                                                       -- [PROD] t.txn_amt
    , transaction_description                                       -- [PROD] Filtered via t.txn_desc (L47-50); not projected downstream
    -- [PROD] Raw remarks dropped from output; replaced by REGEXP_EXTRACT(..., 1) AS matched_keyword (L34-38)
    , a.transaction_remarks_1
    , a.transaction_remarks_2
    , a.transaction_remarks_3
FROM

(
    -- [PROD] Raw SVG scan retired; si106006_svg_safjrn is pre-ingested into my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L296, L490-496).
    SELECT
        jacct as acct_number
        , from_unixtime(unix_timestamp(jdate, 'ddMMyy'), 'yyyy-MM-dd') AS txn_date
        , jtcdesc as transaction_description
        , jcid as transaction_type
        , jpymtdtl as transaction_remarks_1
        , jcustref as transaction_remarks_2
        , jdesc as transaction_remarks_3
        , jsdrname as counterparty_name
        , jtamt as txn_amt
        , jcode as txn_code                                         -- [PROD] Unused in dev outer SELECT; dropped
    FROM my_eprd_vr_si.si106006_svg_safjrn a                        -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t (L39)
    WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}' -- [PROD] Replaced by t.cal_dt = '${business_date_key}' AND t.prd_lbl = 'current_12_months' AND t.valid_txn_ind = 1 (L42-44)
        AND jcid = 'C'                                              -- [PROD] AND t.dr_cr_ind = 'C' (L45)
        AND
        (
            -- [PROD] Collapsed 3 OR RLIKE checks into single CONCAT_WS check (L57-58):
            --        AND UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, '')))
            --            RLIKE '\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\b'
            --        (Note: prod uses single backslash \b vs dev \\b — verify parser escape mode.)
            UPPER(jpymtdtl) RLIKE '\\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\\b'
            OR  UPPER(jcustref) RLIKE '\\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\\b'
            OR UPPER(jdesc) RLIKE '\\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\\b'
        )
        AND COALESCE(UPPER(TRIM(jsdrname)), '') NOT IN ('MAGNUM 4D BERHAD', 'SPORTS TOTO BERHAD', 'SPORTS TOTO M SDN BHD', 'PAN MALAYSIAN POOLS', 'DAMACAI', 'ENE (SELANGOR) SDN B', 'ENE (EAST MALAYSIA)', 'ENE (EAST COAST) SD', 'ENE (SELANGOR) SDN', 'ENE (EAST COAST) SDN', 'ENE (PERAK) SDN BHD') -- [PROD] Retained on t.cntpty (L51-56)
    AND jtamt < 100                                                 -- [PROD] AND t.txn_amt < 100 (L46)
    AND UPPER(TRIM(jtcdesc)) in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT') -- [PROD] Retained on t.txn_desc (L47-50)
    AND jacct in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA') -- [PROD] Removed; ENT_DV_TXN_DTL is already scoped to review-entity CASA accounts
) a
LEFT JOIN                                                           -- [PROD] Replaced by explicit INNER JOIN elig_entities e ON t.ucif = e.ucif (L40-41)

(
    -- [PROD -> CTE: elig_entities (03_ent_br3_onln_gmbl.sql L18-23)]
    -- [PROD] Reads SELECT ucif, v_legal_structure FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    --        WHERE cal_dt = '${business_date_key}' AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR').
    SELECT
        acct_num
        , gcif
        , v_ucif_id
        , review_period_start_dt
        , review_period_end_dt
        , v_legal_structure
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity      -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE year = '${pipeline_run_year}'                             -- [PROD] Replaced by WHERE cal_dt = '${business_date_key}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    AND `product_casa_category` = 'CASA'                            -- [PROD] Already scoped in ENT_DV_TXN_DTL
) b
ON a.acct_number = b.acct_num                                       -- [PROD] Replaced by INNER JOIN elig_entities e ON t.ucif = e.ucif (L40-41)
AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt -- [PROD] Replaced by t.prd_lbl = 'current_12_months' (L43)
WHERE b.v_legal_structure in ('PVLT', 'SOLE', 'PTNR')               -- [PROD] Pushed into CTE elig_entities WHERE clause (L22)

UNION ALL                                                           -- [PROD] UNION ALL eliminated; ENT_DV_TXN_DTL already unions Savings and Current accounts

SELECT
    CAST(a.acct_number as string) as acct_number
    , b.gcif
    , b.v_ucif_id
    , b.v_legal_structure
    , txn_date
    , a.amount as txn_amt
    , c.tran_desc as transaction_description
    , a.transaction_remarks_1
    , a.transaction_remarks_2
    , a.transaction_remarks_3
FROM

(
    -- [PROD] Raw CBS scan retired; si100001_cbs_medtl + tran_ref_core are pre-ingested into my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L303-304, L490-496).
    SELECT
        acct_number
        , process_date
        , amount

        , CASE


            WHEN trans_type_code = '1'
                THEN 'D'
            WHEN trans_type_code = '3'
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
        , process_date as txn_date
    FROM my_eprd_vr_si.si100001_cbs_medtl                           -- [PROD] Replaced by my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t (L39)
    WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
        AND trans_type_code = '3'                                   -- [PROD] t.dr_cr_ind = 'C' AND t.valid_txn_ind = 1 (L44-45)
        AND reversal_code = 0                                       -- [PROD] Covered by t.valid_txn_ind = 1 (L44)
        AND acct_number in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA') -- [PROD] Removed; already scoped in ENT_DV_TXN_DTL
        AND
        (
            UPPER(oth_pymt_dtls) RLIKE '\\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\\b'
            OR  UPPER(recipient_ref) RLIKE '\\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\\b'
            OR UPPER(serial_number) RLIKE '\\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\\b'
        )
       AND COALESCE(UPPER(TRIM(counterparty_name)), '') NOT IN ('MAGNUM 4D BERHAD', 'SPORTS TOTO BERHAD', 'SPORTS TOTO M SDN BHD', 'PAN MALAYSIAN POOLS', 'DAMACAI', 'ENE (SELANGOR) SDN B', 'ENE (EAST MALAYSIA)', 'ENE (EAST COAST) SD', 'ENE (SELANGOR) SDN', 'ENE (EAST COAST) SDN', 'ENE (PERAK) SDN BHD')
       AND amount < 100
) a
LEFT JOIN

(
    -- [PROD] Retired; replaced by CTE elig_entities (L18-23).
    SELECT
       acct_num
        , gcif
        , v_ucif_id
        , review_period_start_dt
        , review_period_end_dt
        , v_legal_structure
        -- [PROD] All 6 columns below were unused in dev outer SELECT; dropped:
        , prod_id
        , prod_cd
        , prod_desc
        , acct_type
        , acct_sub_type
        , financial_revenue
    FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND product_casa_category = 'CASA'
) b
ON a.acct_number = b.acct_num
AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt
LEFT JOIN
(
    -- [PROD] tran_ref_core lookup is already resolved into ENT_DV_TXN_DTL.txn_desc via my_eprd_tb_utl.tran_ref_core
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L304, L490-495).
    SELECT
        tran_cd
        , src_chnl_cd
        , tran_desc
        , prod_type
    FROM my_eprd_vr_utl.tran_ref_core                               -- [PROD] Schema my_eprd_vr_utl -> my_eprd_tb_utl (upstream in ENT_DV_TXN_DTL)
) c
ON a.trans_source_code = c.src_chnl_cd
AND a.external_trans_code = c.tran_cd
AND a.product = c.prod_type
WHERE b.v_legal_structure in ('PVLT', 'SOLE', 'PTNR')
AND UPPER(TRIM(tran_desc)) in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT')
;
