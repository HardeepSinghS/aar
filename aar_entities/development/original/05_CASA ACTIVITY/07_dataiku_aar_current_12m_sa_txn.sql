/*
Annotations:
file_name: "07_dataiku_aar_current_12m_sa_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "bank_initiated_codes_processed (This is an uploaded file and need to understand from SDM how it will be ingested. For now assume MAPS TO my_edev_vr_cddc.v_tx_bank_initiated_codes)"
  - "si106006_svg_safjrn MAPS TO my_eprd_tb_si.si106006_svg_safjrn"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_current_12m_sa_txn"
  - "sET hive.auto.convert.join=true ;"
  - "SET hive.ignore.mapjoin.hint=false;"
  - "SELECT /*+ MAPJOIN(b) */"
  - "a.acct_number -- join key"
  - ", b.gcif"
  - ", b.v_ucif_id"
  - ", b.review_period_start_dt"
  - ", b.review_period_end_dt"
  - ", b.previous_12months_start_dt"
  - ", b.previous_12months_end_dt"
  - ", a.txn_month"
  - ", a.transaction_description"
  - ", a.transaction_type"
  - ", a.transaction_remarks_1"
  - ", a.transaction_remarks_2"
  - ", a.transaction_remarks_3"
  - ", a.txn_code"
  - ", a.counterparty_name"
  - ", count(*) as ttl_txn_count"
  - ", SUM(jtamt) as ttl_txn_amt"
  - "FROM"
  - "("
  - "SELECT"
  - "jacct as acct_number"
  - ", jtcdesc as transaction_description"
  - ", jcid as transaction_type"
  - ", jpymtdtl as transaction_remarks_1"
  - ", jcustref as transaction_remarks_2"
  - ", jdesc as transaction_remarks_3"
  - ", jsdrname as counterparty_name"
  - ", jtamt"
  - ", jcode as txn_code"
  - ", from_unixtime(unix_timestamp(jdate, 'ddMMyy'),'yyyy-MM-01') AS txn_month"
  - "-- , TRUNC( from_unixtime(unix_timestamp(jdate, 'ddMMyy'), 'yyyy-MM-dd'), 'MM') as txn_month"
  - "FROM my_eprd_vr_si.si106006_svg_safjrn a"
  - "WHERE"
  - "("
  - "(year = '2025' AND month >= '08')"
  - "OR (year = '2026' AND month <= '07')"
  - ")"
  - "-- WHERE concat_ws('-', year, month, day)  between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'"
  - "AND jcid <> 'I' --AND jpymtdtl = 'blank'"
  - ") a"
  - "INNER JOIN"
  - "("
  - "SELECT"
  - "acct_num"
  - ", gcif"
  - ", v_ucif_id"
  - ", review_period_start_dt"
  - ", review_period_end_dt"
  - ", previous_12months_start_dt"
  - ", previous_12months_end_dt"
  - ", prod_id"
  - ", prod_cd"
  - ", prod_desc"
  - ", acct_type"
  - ", acct_sub_type"
  - "FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`"
  - "WHERE year = '${pipeline_run_year}'"
  - "AND month = '${pipeline_run_month}'"
  - "AND day = '${pipeline_run_day}'"
  - "AND product_casa_category = 'CASA'"
  - ") b"
  - "ON a.acct_number = b.acct_num"
  - "-- AND a.txn_month between b.review_period_start_dt AND b.review_period_end_dt"
  - "GROUP BY"
  - "a.acct_number -- join key"
  - ", b.gcif"
  - ", b.v_ucif_id"
  - ", b.review_period_start_dt"
  - ", b.review_period_end_dt"
  - ", b.previous_12months_start_dt"
  - ", b.previous_12months_end_dt"
  - ", a.txn_month"
  - ", a.transaction_description"
  - ", a.transaction_type"
  - ", a.transaction_remarks_1"
  - ", a.transaction_remarks_2"
  - ", a.transaction_remarks_3"
  - ", a.txn_code"
  - ", a.counterparty_name"
  - ";"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/03_ent_dv_txn_dtl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.DV_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L295-680).
- Standalone intermediate dataset dataiku_db.cddc_aar_entities_current_12m_sa_txn is retired;
  Savings Account extraction is folded into CTE sa_txns (L94-118) of 03_ent_dv_txn_dtl.sql
  at transaction/daily grain over a parameterized 24-month window:
    * subquery b (cust_acct_info_review_entity)  -> CTE casa_accts (L25-50, ENT_CUST_ACCT_REL_DLY_SNAP)
    * subquery c (bank_initiated_codes_processed)-> CTE bank_init_codes (L52-55, my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code)
    * subquery a (si106006_svg_safjrn)           -> CTE sa_txns (L94-118, NO monthly GROUP BY)
    * UNION ALL with CTE ca_txns (L57-92)        -> CTE combined_txns (L120-124)
    * outer SELECT                               -> Final SELECT (L126-166)
- Key standardization & bugfixes (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL):
    * Account join/output key: CAST(s.jacct AS STRING) AS acct_num (L295-296 & Col 13 ACCT_NUM, L377-382).
    * Date standardization: CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE) AS txn_dt
      (Col 5 TXN_DT, L330-332) + TRUNC(..., 'MM') AS txn_mo + DATE_FORMAT(t.txn_dt, 'yyyy-MM') AS rview_mo (Col 3, L319-320).
    * Hardcoded (year='2025' AND month>='08') OR (year='2026' AND month<='07') replaced by parameterized
      24m partition filter + per-account join filter BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt.
    * Explicitly typed schema-alignment columns added in sa_txns: 'SA' AS src_tbl,
      CAST(NULL AS STRING) AS trans_type_cd, CAST(NULL AS INT) AS reversal_cd, CAST(1 AS TINYINT) AS valid_txn_ind.
*/

-- [PROD -> Final SELECT (03_ent_dv_txn_dtl.sql L126-166) after CTE combined_txns (L120-124)]
SELECT
    a.acct_number                                                           -- [PROD] t.acct_num = CAST(s.jacct AS STRING) (Col 13 ACCT_NUM, L377-382)
    , b.gcif                                                                -- [PROD] ca.gcif (9-char LPAD STRING; Col 8 GCIF, L352)
    , b.v_ucif_id                                                           -- [PROD] ca.ucif (BIGINT; Col 9 UCIF, L357)
    , b.review_period_start_dt                                              -- [PROD] ca.txn_strt_dt (DATE)
    , b.review_period_end_dt                                                -- [PROD] ca.txn_end_dt (DATE)
    , b.previous_12months_start_dt                                          -- [PROD] ca.p12m_strt_dt (DATE)
    , b.previous_12months_end_dt                                            -- [PROD] ca.p12m_end_dt (DATE)
    , a.txn_month                                                           -- [PROD] t.txn_mo (DATE) + t.txn_dt (DATE) + rview_mo + prd_lbl ('current_12_months'/'prior_12_months')
    , a.transaction_description                                             -- [PROD] t.txn_desc (s.jtcdesc; mirrors Col 35 TXN_CAT L490-491)
    , a.transaction_type                                                    -- [PROD] t.dr_cr_ind (s.jcid; Col 32 DR_CR_IND, L474-475)
    , a.transaction_remarks_1                                               -- [PROD] t.txn_rmrk_1 (s.jpymtdtl)
    , a.transaction_remarks_2                                               -- [PROD] t.txn_rmrk_2 (s.jcustref)
    , a.transaction_remarks_3                                               -- [PROD] t.txn_rmrk_3 (s.jdesc)
    , a.txn_code                                                            -- [PROD] t.txn_cd (s.jcode)
    , a.counterparty_name                                                   -- [PROD] t.cntpty (s.jsdrname; Col 30 CNTPTY, L463-464)
    , ttl_txn_count                                                         -- [PROD] Dropped (table is now transaction-level grain, not pre-aggregated by month)
    , ttl_txn_amt                                                           -- [PROD] Replaced by per-row t.txn_amt = CAST(s.jtamt AS DECIMAL(18,6)) (Col 37 AMT, L504-505)
    -- [PROD] Explicitly cast to TINYINT and renamed to bank_init_txn_ind (03_ent_dv_txn_dtl.sql L160):
    --        CAST(CASE WHEN bi.txn_code IS NOT NULL THEN 1 ELSE 0 END AS TINYINT) AS bank_init_txn_ind
    , CASE
         WHEN c.txn_code is not null
             THEN 1
         ELSE 0
      END AS bank_initiated_txn_ind
FROM
(
    -- [PROD -> CTE: sa_txns (03_ent_dv_txn_dtl.sql L94-118)]
    -- [PROD] Monthly GROUP BY pre-aggregation removed; retains transaction-level rows so downstream
    --        daily/24m BRs & WLs reuse ENT_DV_TXN_DTL without re-scanning raw si106006_svg_safjrn.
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
        , count(*) as ttl_txn_count                                         -- [PROD] Removed (transaction-level grain)
        , SUM(jtamt) as ttl_txn_amt                                         -- [PROD] Replaced by CAST(s.jtamt AS DECIMAL(18,6)) AS txn_amt (L107)
    FROM
    (
        -- [PROD] Flattened directly into CTE sa_txns (03_ent_dv_txn_dtl.sql L94-118); also projects
        --        'SA' AS src_tbl, CAST(NULL AS STRING) AS trans_type_cd, CAST(NULL AS INT) AS reversal_cd,
        --        CAST(1 AS TINYINT) AS valid_txn_ind.
        SELECT
            jacct as acct_number                                            -- [PROD] CAST(s.jacct AS STRING) AS acct_num (L96)
            , jtcdesc as transaction_description                            -- [PROD] s.jtcdesc AS txn_desc
            , jcid as transaction_type                                      -- [PROD] s.jcid AS dr_cr_ind
            , jpymtdtl as transaction_remarks_1                             -- [PROD] s.jpymtdtl AS txn_rmrk_1
            , jcustref as transaction_remarks_2                             -- [PROD] s.jcustref AS txn_rmrk_2
            , jdesc as transaction_remarks_3                                -- [PROD] s.jdesc AS txn_rmrk_3
            , jsdrname as counterparty_name                                 -- [PROD] s.jsdrname AS cntpty
            , jtamt                                                         -- [PROD] CAST(s.jtamt AS DECIMAL(18,6)) AS txn_amt (L107)
            , jcode as txn_code                                             -- [PROD] s.jcode AS txn_cd
            -- [PROD] Split into true DATE txn_dt + DATE txn_mo (L97-98; Col 5 TXN_DT, L330-332):
            --        CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE) AS txn_dt,
            --        TRUNC(CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE), 'MM') AS txn_mo
            , from_unixtime(unix_timestamp(jdate, 'ddMMyy'),'yyyy-MM-01') AS txn_month

        -- [PROD] View schema my_eprd_vr_si -> table schema my_eprd_tb_si.si106006_svg_safjrn s
        --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L296).
        FROM my_eprd_vr_si.si106006_svg_safjrn a
        -- [PROD] Hardcoded 12m year/month ranges replaced by parameterized 24-month partition window (L116):
        --        WHERE concat_ws('-', s.year, s.month, s.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}'
        WHERE
        (
            (year = '2025' AND month >= '08')
            OR (year = '2026' AND month <= '07')
        )

        AND jcid <> 'I'
        -- [PROD] Replaced IN (SELECT DISTINCT ...) subquery with direct INNER JOIN casa_accts ca (L112-115):
        --        ON CAST(s.jacct AS STRING) = ca.acct_num
        --        AND CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
        --        (Fixes missing per-account review-period date filtering in dev!)
        AND jacct in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA')
    ) a
    GROUP BY                                                                -- [PROD] GROUP BY removed; transaction-level rows retained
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
    -- [PROD -> CTE: casa_accts (03_ent_dv_txn_dtl.sql L25-50)]
    -- [PROD] Replaced Dataiku table + year/month/day filter with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    --        WHERE cal_dt = '${business_date_key}' AND prod_hldng_type = 'CASA' AND acct_num IS NOT NULL
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L295).
    SELECT
        v_ucif_id
        , gcif
        , review_period_start_dt
        , review_period_end_dt
        , previous_12months_start_dt
        , previous_12months_end_dt
        , acct_num
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'
) b
ON a.acct_number = b.acct_num                                               -- [PROD] Changed to INNER JOIN casa_accts ca ON t.acct_num = ca.acct_num (L162-163)
LEFT JOIN
(
    -- [PROD -> CTE: bank_init_codes (03_ent_dv_txn_dtl.sql L52-55)]
    -- [PROD] Replaced manual Dataiku upload with my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, DV_TXN_DTL, L299 & L307).
    SELECT distinct txn_code
    FROM dataiku_db.${projectKey}_bank_initiated_codes_processed


) c
ON a.txn_code = c.txn_code                                                  -- [PROD] ON t.txn_cd = bi.txn_code (L165)
;
