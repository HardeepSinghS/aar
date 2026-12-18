/*
Annotations:
file_name: "10_dataiku_aar_24m_foreign_casa_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "si115002_remt_fttext MAPS TO my_eprd_tb_si.si115002_remt_fttext"
  - "dataiku_db.cddc_aar_entities_inward_remittance_dest_country"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_24m_foreign_casa_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/04_ent_remt_txn_dtl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.REMT_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L746-770).
- Consolidates 05_dataiku_aar_inward_remittance_filtered.sql, 08_dataiku_aar_inward_remittance_dest_country.py,
  and this file (10_dataiku_aar_24m_foreign_casa_txn.sql) into a single pure-SQL script:
    1. subquery b (+ repeated IN subquery on L48) -> CTE elig_casa_accts (04_ent_remt_txn_dtl.sql L20-38)
    2. UNION branch 1 (inward remittance)         -> CTEs iwtt_base (L51-84) + iwtt_country_resolved (L86-108)
    3. UNION branch 2 (outward remittance FTT)    -> CTE ftt_base (L110-134)
    4. subquery a (UNION ALL)                     -> CTE combined_remt (L136-150)
    5. outer SELECT (period_label derivation)     -> Final SELECT (L152-172)
- Key improvements:
    * Eliminates Python recipe 08 and intermediate table dataiku_db.*_inward_remittance_dest_country.
    * Pushes INNER JOIN elig_casa_accts + 24-month date filter into both iwtt_base and ftt_base,
      eliminating redundant scans of cust_acct_info_review_entity and turning the effective LEFT JOIN+WHERE into explicit INNER JOIN.
    * Aligns schema & column names to AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (REMT_TXN_DTL, L751-770):
      adds cal_dt, wrkf_id, cust_id, rview_prd; casts txn_dt (DATE), acct_num (STRING), amt (DECIMAL(18,6)).
*/

-- [PROD -> Final SELECT (04_ent_remt_txn_dtl.sql L152-172)]
-- [PROD] SELECT * replaced with explicit 15-column projection mirroring REMT_TXN_DTL (L751-770):
--        cal_dt, txn_dt, gcif, ucif, wrkf_id, cust_id, rview_prd, acct_num, acct_opnd_dt,
--        txn_ref, ccy, ctry_cd, amt, dr_cr_ind, prd_lbl.
--        (Added cal_dt, wrkf_id, cust_id, rview_prd; dropped intermediate review-window date columns.)
SELECT
    *
    , CASE
         WHEN txn_date between review_period_start_dt AND review_period_end_dt       -- [PROD] WHEN txn_dt BETWEEN txn_strt_dt AND txn_end_dt
             THEN 'current_12_months'
         WHEN txn_date between previous_12months_start_dt AND previous_12months_end_dt -- [PROD] WHEN txn_dt BETWEEN p12m_strt_dt AND p12m_end_dt
             THEN 'prior_12_months'
         ELSE null
      END AS period_label                                                            -- [PROD] Renamed to prd_lbl (04_ent_remt_txn_dtl.sql L171)
FROM
(
-- [PROD -> CTE: combined_remt (04_ent_remt_txn_dtl.sql L136-150)]
-- [PROD -> Branch 1 reads CTE iwtt_country_resolved (L86-108), replacing Python intermediate table]
SELECT
    TO_DATE(exec_date) as txn_date          -- [PROD] CAST(i.exec_date AS DATE) AS txn_dt (iwtt_base L64; REMT_TXN_DTL Col 2 TXN_DT, L752-756)
    , src_beneacc as acct_number            -- [PROD] CAST(i.src_beneacc AS STRING) AS acct_num (iwtt_base L65; REMT_TXN_DTL Col 8 ACCT_NUM, L762)
    , payref as transaction_ref             -- [PROD] Renamed to txn_ref (iwtt_base L66)
    , `pymtccy` as currency                 -- [PROD] Renamed to ccy (iwtt_base L67)
    , pymtamt1myr as ringgit_amount         -- [PROD] CAST(i.pymtamt1myr AS DECIMAL(18,6)) AS amt (iwtt_base L68; REMT_TXN_DTL Col 10 AMT, L766-768)
    , closest_matched_country_code as country_code -- [PROD] Derived inline in SQL CTE iwtt_country_resolved as ctry_cd (L89-100; mirrors REMT_TXN_DTL Col 9 HR_CTRY, L763-765)
    ,'C' as transaction_type                -- [PROD] Renamed to 'C' AS dr_cr_ind (combined_remt L140; REMT_TXN_DTL Col 11 DR_CR_IND, L769-770)
-- [PROD] Intermediate Python output table retired; replaced by CTE iwtt_country_resolved (L86-108) built from my_eprd_tb_si.si115004_remt_iwttext.
FROM dataiku_db.${projectKey}_inward_remittance_dest_country a
 WHERE year = '${pipeline_run_year}'        -- [PROD] Pipeline run partition filter removed; source partitioned by min_previous_12months_start_dt..max_review_period_end_dt in iwtt_base (L83)
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
UNION ALL
-- [PROD -> CTE: ftt_base (04_ent_remt_txn_dtl.sql L110-134), selected in combined_remt (L145-149)]
SELECT
    TO_DATE(wi_trans_date) as txn_date      -- [PROD] CAST(f.wi_trans_date AS DATE) AS txn_dt (ftt_base L123; REMT_TXN_DTL Col 2 TXN_DT, L752-756)
    , debit_account_no as acct_number       -- [PROD] CAST(f.debit_account_no AS STRING) AS acct_num (ftt_base L124; REMT_TXN_DTL Col 8 ACCT_NUM, L762)
    , tran_ref_no as transaction_ref        -- [PROD] Renamed to txn_ref (ftt_base L125)
    , currency                              -- [PROD] Renamed to ccy (ftt_base L126)
    , ringgit_amount                        -- [PROD] CAST(f.ringgit_amount AS DECIMAL(18,6)) AS amt (ftt_base L127; REMT_TXN_DTL Col 10 AMT, L766-768)
    , dest_country as country_code          -- [PROD] Hardened & renamed: UPPER(TRIM(f.dest_country)) AS ctry_cd (ftt_base L128; mirrors REMT_TXN_DTL Col 9 HR_CTRY, L763-765)
    , 'D' as transaction_type               -- [PROD] Renamed to 'D' AS dr_cr_ind (combined_remt L148; REMT_TXN_DTL Col 11 DR_CR_IND, L769-770)
-- [PROD] View schema my_eprd_vr_si -> table schema my_eprd_tb_si.si115002_remt_fttext (alias f)
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (REMT_TXN_DTL, L749).
FROM my_eprd_vr_si.si115002_remt_fttext b
WHERE concat_Ws('-', year, month, day)  between '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}' -- [PROD] Preserved in ftt_base (L133)
-- [PROD] Repeated IN (SELECT DISTINCT acct_num ...) subquery retired; replaced by INNER JOIN elig_casa_accts ca
--        ON CAST(f.debit_account_no AS STRING) = ca.acct_num AND CAST(f.wi_trans_date AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt (ftt_base L130-132).
AND debit_account_no  in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA'  AND months_between(review_period_end_dt, acct_opnd_dt) >=24 )
) a
-- [PROD] Redundant outer LEFT JOIN (effectively INNER JOIN due to WHERE on b.* below) removed;
--        CTE elig_casa_accts is INNER JOINed directly inside iwtt_base (L80-82) and ftt_base (L130-132).
LEFT JOIN
(
    -- [PROD -> CTE: elig_casa_accts (04_ent_remt_txn_dtl.sql L20-38)]
    -- [PROD] Also selects cal_dt, rview_prd, cust_id, wrkf_id from my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    --        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, REMT_TXN_DTL, L746 & Cols 1, 3-8, L751, L757-762).
     SELECT
         acct_num
         , `review_period_start_dt`         -- [PROD] Renamed to txn_strt_dt
         , `review_period_end_dt`           -- [PROD] Renamed to txn_end_dt
         , `previous_12months_start_dt`     -- [PROD] Renamed to p12m_strt_dt
         , `previous_12months_end_dt`       -- [PROD] Renamed to p12m_end_dt
         , gcif
         , v_ucif_id                        -- [PROD] Renamed to ucif (BIGINT per REMT_TXN_DTL Col 4 UCIF, L758)
         , `acct_opnd_dt`
    -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`
    WHERE year = '${pipeline_run_year}'     -- [PROD] Replaced year/month/day filter with WHERE cal_dt = '${business_date_key}' (L35)
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'      -- [PROD] Renamed to AND prod_hldng_type = 'CASA' (L36)
     AND months_between(review_period_end_dt, acct_opnd_dt) >=24 -- [PROD] Replaced by precomputed flag AND acct_24m_elig_ind = 1 (L37)
) b
ON a.acct_number = b.acct_num               -- [PROD] Pushed into iwtt_base (L81) and ftt_base (L131) with CAST(... AS STRING) = ca.acct_num
WHERE a.txn_date between b.previous_12months_start_dt AND b.review_period_end_dt; -- [PROD] Pushed into iwtt_base (L82) and ftt_base (L132) as CAST(... AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
