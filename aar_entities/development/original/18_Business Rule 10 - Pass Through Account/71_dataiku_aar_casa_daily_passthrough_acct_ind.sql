/*
Annotations:
file_name: "71_dataiku_aar_casa_daily_passthrough_acct_ind.sql"
file_type: "sql"
dataiku_zone: "Business Rule 10 - Pass Through Account"
inputs:
  - "dataiku_db.cddc_aar_entities_ca_daily_passthrough_acct_ind"
  - "dataiku_db.cddc_aar_entities_sa_daily_passthrough_acct_ind"
  - "dataiku_db.cddc_aar_entities_ca_daily_passthrough_acct_ind_tmp"
  - "dataiku_db.cddc_aar_entities_sa_daily_passthrough_acct_ind_tmp"
outputs:
  - "dataiku_db.cddc_aar_entities_casa_daily_passthrough_acct_ind"
  - "SELECT"
  - "v_ucif_id"
  - ", acct_num"
  - ", v_legal_structure"
  - ", v_industry_desc"
  - ", v_org_size"
  - "-- , review_period_start_dt"
  - "-- , review_period_end_dt"
  - ", daily_deposit_threshold"
  - ", date_format(txn_date, 'yyyy-MM-dd') as txn_date"
  - ", SUM(ttl_credit_amt) AS ttl_credit_amt"
  - ", SUM(ttl_debit_amt) AS ttl_debit_amt"
  - ", SUM(ttl_debit_amt) / SUM(ttl_credit_amt) as debit_credit_ratio"
  - ", CASE"
  - "WHEN SUM(ttl_credit_amt) >= daily_deposit_threshold"
  - "THEN 1"
  - "ELSE 0"
  - "END AS exceed_credit_threshold_ind"
  - ", CASE"
  - "WHEN SUM(ttl_debit_amt) / SUM(ttl_credit_amt) >= 0.9"
  - "THEN 1"
  - "ELSE 0"
  - "END AS exceed_debit_credit_ratio_ind"
  - "FROM"
  - "("
  - "SELECT"
  - "b.v_ucif_id"
  - ", b.acct_num"
  - ", b.v_legal_structure"
  - ", b.v_industry_desc"
  - ", b.v_org_size"
  - ", b.review_period_start_dt"
  - ", b.review_period_end_dt"
  - ", b.daily_deposit_threshold"
  - ", a.txn_date"
  - ", a.transaction_type"
  - ", CASE"
  - "WHEN transaction_type = 'C'"
  - "THEN SUM(amount)"
  - "ELSE 0"
  - "END AS ttl_credit_amt"
  - ", CASE"
  - "WHEN transaction_type = 'D'"
  - "THEN SUM(amount)"
  - "ELSE 0"
  - "END AS ttl_debit_amt"
  - ", c.tran_desc as transaction_description"
  - ", a.transaction_remarks_1"
  - ", a.transaction_remarks_2"
  - ", a.transaction_remarks_3"
  - ", a.counterparty_name"
  - "FROM"
  - "("
  - "SELECT"
  - "acct_number"
  - ", amount"
  - ", CASE"
  - "WHEN trans_type_code = '1'"
  - "THEN 'D'"
  - "WHEN trans_type_code = '3'"
  - "THEN 'C'"
  - "ELSE NULL"
  - "END AS transaction_type"
  - ", oth_pymt_dtls AS transaction_remarks_1"
  - ", recipient_ref AS transaction_remarks_2"
  - ", serial_number AS transaction_remarks_3"
  - ", counterparty_name"
  - ", trans_source_code -- join key"
  - ", external_trans_code -- join key"
  - ", product -- join key"
  - ", process_date as txn_date"
  - "FROM my_eprd_vr_si.si100001_cbs_medtl"
  - "WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'"
  - "AND reversal_code = 0"
  - "AND trans_type_code in ('1', '3')"
  - "AND acct_number in (SELECT DISTINCT acct_num FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}')"
  - "AND"
  - "("
  - "TRIM(UPPER(counterparty_name)) NOT RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b'"
  - "AND TRIM(UPPER(oth_pymt_dtls)) NOT RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b'"
  - "AND TRIM(UPPER(recipient_ref)) NOT RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b'"
  - "AND TRIM(UPPER(serial_number)) NOT RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b'"
  - "AND TRIM(UPPER(counterparty_name)) NOT RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b'"
  - "AND TRIM(UPPER(oth_pymt_dtls)) NOT RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b'"
  - "AND TRIM(UPPER(recipient_ref)) NOT RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b'"
  - "AND TRIM(UPPER(serial_number)) NOT RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b'"
  - ")"
  - ") a"
  - "INNER JOIN"
  - "("
  - "SELECT"
  - "*"
  - "FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold b"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") b"
  - "ON a.acct_number = b.acct_num"
  - "AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt"
  - "LEFT JOIN"
  - "("
  - "SELECT"
  - "tran_cd"
  - ", src_chnl_cd"
  - ", tran_desc"
  - ", prod_type"
  - "FROM my_eprd_vr_utl.tran_ref_core"
  - ") c"
  - "ON a.trans_source_code = c.src_chnl_cd"
  - "AND a.external_trans_code = c.tran_cd"
  - "AND a.product = c.prod_type"
  - "GROUP BY"
  - "b.v_ucif_id"
  - ", b.acct_num"
  - ", b.v_legal_structure"
  - ", b.v_industry_desc"
  - ", b.v_org_size"
  - ", b.review_period_start_dt"
  - ", b.review_period_end_dt"
  - ", b.daily_deposit_threshold"
  - ", a.txn_date"
  - ", a.transaction_type"
  - ", tran_desc"
  - ", a.transaction_remarks_1"
  - ", a.transaction_remarks_2"
  - ", a.transaction_remarks_3"
  - ", a.counterparty_name"
  - ") sub_table"
  - "WHERE"
  - "("
  - "transaction_type = 'C'"
  - "AND TRIM(UPPER(transaction_description)) NOT RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b'"
  - ")"
  - "OR"
  - "("
  - "transaction_type = 'D'"
  - "AND TRIM(UPPER(transaction_description)) NOT RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b'"
  - "AND TRIM(UPPER(transaction_description)) NOT RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b'"
  - "AND TRIM(UPPER(transaction_description)) RLIKE '\\\\b(CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT (DEBIT)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO)\\\\b'"
  - ")"
  - "GROUP BY"
  - "v_ucif_id"
  - ", acct_num"
  - ", v_legal_structure"
  - ", v_industry_desc"
  - ", v_org_size"
  - ", daily_deposit_threshold"
  - ", txn_date"
  - "UNION ALL"
  - "SELECT"
  - "v_ucif_id"
  - ", CAST(acct_num as string) as acct_num"
  - ", v_legal_structure"
  - ", v_industry_desc"
  - ", v_org_size"
  - "-- , review_period_start_dt"
  - "-- , review_period_end_dt"
  - ", daily_deposit_threshold"
  - ", txn_date"
  - ", SUM(ttl_credit_amt) AS ttl_credit_amt"
  - ", SUM(ttl_debit_amt) AS ttl_debit_amt"
  - ", SUM(ttl_debit_amt) / SUM(ttl_credit_amt) as debit_credit_ratio"
  - ", CASE"
  - "WHEN SUM(ttl_credit_amt) >= daily_deposit_threshold"
  - "THEN 1"
  - "ELSE 0"
  - "END AS exceed_credit_threshold_ind"
  - ", CASE"
  - "WHEN SUM(ttl_debit_amt) / SUM(ttl_credit_amt) >= 0.9"
  - "THEN 1"
  - "ELSE 0"
  - "END AS exceed_debit_credit_ratio_ind"
  - "FROM"
  - "("
  - "SELECT"
  - "jacct AS acct_number"
  - ", jtcdesc AS transaction_description"
  - ", jcid AS transaction_type"
  - ", jpymtdtl AS transaction_remarks_1"
  - ", jcustref AS transaction_remarks_2"
  - ", jdesc AS transaction_remarks_3"
  - ", jsdrname AS counterparty_name"
  - ", SUM(CASE WHEN jcid = 'C' THEN jtamt ELSE 0 END) AS ttl_credit_amt"
  - ", SUM(CASE WHEN jcid = 'D' THEN jtamt ELSE 0 END) AS ttl_debit_amt"
  - ", jcode AS txn_code"
  - ", concat_ws('-', year, month, day) AS txn_date"
  - "FROM my_eprd_vr_si.si106006_svg_safjrn a"
  - "WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'"
  - "AND jcid <> 'I'"
  - "AND jacct in (SELECT DISTINCT acct_num FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}')"
  - "AND ("
  - "-- RULE 1: IF TRANSACTION IS CREDIT ('C')"
  - "("
  - "jcid = 'C'"
  - "AND NOT (TRIM(UPPER(jsdrname)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jpymtdtl)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jcustref)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jdesc)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jtcdesc)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - ")"
  - "OR"
  - "-- RULE 2: IF TRANSACTION IS DEBIT ('D')"
  - "("
  - "jcid = 'D'"
  - "AND NOT (TRIM(UPPER(jsdrname)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jpymtdtl)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jcustref)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jdesc)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "AND NOT (TRIM(UPPER(jtcdesc)) RLIKE '\\\\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\\\\b')"
  - "-- Additional Debit Exclusions"
  - "AND NOT (TRIM(UPPER(jsdrname)) RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b')"
  - "AND NOT (TRIM(UPPER(jpymtdtl)) RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b')"
  - "AND NOT (TRIM(UPPER(jcustref)) RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b')"
  - "AND NOT (TRIM(UPPER(jdesc)) RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b')"
  - "AND NOT (TRIM(UPPER(jtcdesc)) RLIKE '\\\\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\\\\b')"
  - "-- Mandatory Debit Inclusion Filter (Escaped / and () characters for regex safety)"
  - "AND TRIM(UPPER(jtcdesc)) RLIKE 'CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \\\\(DEBIT\\\\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO'"
  - ")"
  - ")"
  - "GROUP BY"
  - "jacct"
  - ", jtcdesc"
  - ", year"
  - ", month"
  - ", day"
  - ", jcid"
  - ", jpymtdtl"
  - ", jcustref"
  - ", jsdrname"
  - ", jcode"
  - ", jdesc"
  - ") a"
  - "INNER JOIN"
  - "("
  - "SELECT"
  - "*"
  - "FROM dataiku_db.${projectKey}_pass_through_account_daily_credit_threshold b"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - ") b"
  - "ON a.acct_number = b.acct_num"
  - "AND a.txn_date between b.review_period_start_dt AND b.review_period_end_dt"
  - "GROUP BY"
  - "v_ucif_id"
  - ", acct_num"
  - ", v_legal_structure"
  - ", v_industry_desc"
  - ", v_org_size"
  - "-- , review_period_start_dt"
  - "-- , review_period_end_dt"
  - ", daily_deposit_threshold"
  - ", txn_date"
  - ";"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/10_ent_br10_pass_thru_dly.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY (ACCOUNT granularity).
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW;
   see AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1303, L1308, L1134-1135, L1422-1423.)
- STATUS: RETIRED / CONSOLIDATED.
  Standalone intermediate table dataiku_db.cddc_aar_entities_casa_daily_passthrough_acct_ind
  (which stitched together 4 manually date-split CA/SA tables: 67, 68, 69, 70) is completely eliminated.
- In 10_ent_br10_pass_thru_dly.sql, CA + SA transactions across the entire 12-month review window
  are processed in a single unified pass via:
    * CTE dly_pass_thru_txns (L65-90): reads my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
      (cal_dt = '${business_date_key}', prd_lbl = 'current_12_months', valid_txn_ind = 1)
    * CTE dly_hits (L92-106): evaluates dly_cr_amt >= dly_dep_threshold AND dly_dr_amt / NULLIF(dly_cr_amt, 0) >= 0.9
- Key bugfixes resolved by eliminating this 4-way UNION ALL:
  1. Threshold inconsistency bugfix: dev unioned 67 & 69 (first 6 months, using > 0.9) with 68 & 70
     (second 6 months, using >= 0.9); prod enforces >= 0.9 uniformly across the full 12-month window (L105).
  2. Hardcoded project prefix bugfix: branch 4 hardcoded `cddc_aar_entities_ca_daily_passthrough_acct_ind_tmp`
     instead of `${projectKey}_...`; retired along with all 4 intermediate tables.
  3. Confirms 65_dataiku_aar_ca_daily_passthrough_acct_ind_tmp1.sql is dead code (omitted from this UNION ALL).
  4. Note: Lines 13-266 inside the header comment above contain an abandoned Dataiku draft of a unified CA/SA query;
     prod achieves that single-pass design cleanly via ENT_DV_TXN_DTL.
*/

-- [PROD -> Replaced by single-pass CTE dly_pass_thru_txns (L65-90) + CTE dly_hits (L92-106) in 10_ent_br10_pass_thru_dly.sql]
SELECT
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
    , txn_date
    , ttl_credit_amt
    , ttl_debit_amt
    , debit_credit_ratio
    , exceed_credit_threshold_ind
    , exceed_debit_credit_ratio_ind
-- [PROD] Branch 1 (CA 2025-08-01..2026-01-31, from file 67; had > 0.9 bug) -> retired; unified in ENT_DV_TXN_DTL (L71)
FROM dataiku_db.${projectKey}_ca_daily_passthrough_acct_ind
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL

SELECT
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
    , txn_date
    , ttl_credit_amt
    , ttl_debit_amt
    , debit_credit_ratio
    , exceed_credit_threshold_ind
    , exceed_debit_credit_ratio_ind
-- [PROD] Branch 2 (SA 2025-08-01..2026-01-31, from file 69; had > 0.9 bug) -> retired; unified in ENT_DV_TXN_DTL (L71)
fROM dataiku_db.${projectKey}_sa_daily_passthrough_acct_ind
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL

SELECT
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
    , txn_date
    , ttl_credit_amt
    , ttl_debit_amt
    , debit_credit_ratio
    , exceed_credit_threshold_ind
    , exceed_debit_credit_ratio_ind
-- [PROD] Branch 3 (SA 2026-02-01..2026-07-31, from file 70; used >= 0.9) -> retired; unified in ENT_DV_TXN_DTL (L71)
fROM dataiku_db.${projectKey}_sa_daily_passthrough_acct_ind_tmp
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

UNION ALL
SELECT
    v_ucif_id
    , acct_num
    , v_legal_structure
    , v_industry_desc
    , v_org_size
    , daily_deposit_threshold
    , txn_date
    , ttl_credit_amt
    , ttl_debit_amt
    , debit_credit_ratio
    , exceed_credit_threshold_ind
    , exceed_debit_credit_ratio_ind
-- [PROD] Branch 4 (CA 2026-02-01..2026-07-31, from file 68; used >= 0.9 & hardcoded project prefix instead of ${projectKey})
--        -> retired; unified in ENT_DV_TXN_DTL (L71)
fROM `dataiku_db`.`cddc_aar_entities_ca_daily_passthrough_acct_ind_tmp`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'
;
