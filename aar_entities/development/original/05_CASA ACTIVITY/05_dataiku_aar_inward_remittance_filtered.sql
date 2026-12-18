/*
Annotations:
file_name: "05_dataiku_aar_inward_remittance_filtered.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "si115004_remt_iwttext MAPS TO my_eprd_tb_si.si115004_remt_iwttext"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_inward_remittance_filtered"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/04_ent_remt_txn_dtl.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
  (Mirrors my_eprd_tb_fcc_cdd.REMT_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L746-770).
- Standalone intermediate table dataiku_db.cddc_aar_entities_inward_remittance_filtered is retired;
  this query is folded directly into 04_ent_remt_txn_dtl.sql (together with 08_*.py and 10_*.sql):
    1. subquery a -> CTE elig_casa_accts (04_ent_remt_txn_dtl.sql L20-38)
    2. subquery b + outer SELECT/INNER JOIN -> CTE iwtt_base (04_ent_remt_txn_dtl.sql L51-84)
- Key improvements:
    * Reads my_eprd_tb_si.si115004_remt_iwttext (table schema) instead of view my_eprd_vr_si
      (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, REMT_TXN_DTL, L747).
    * Replaces Dataiku snapshot table + year/month/day filters with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
      filtered by cal_dt = '${business_date_key}', prod_hldng_type = 'CASA', and precomputed acct_24m_elig_ind = 1.
    * Bugfix: NULLIF(TRIM(odrcusadd1/2/3), ' ') -> NULLIF(TRIM(...), '') (trimmed string can never equal a space),
      and folds Python address normalization (UPPER + REGEXP_REPLACE) directly into iwtt_base.addr_cleaned.
    * Explicit type casts on txn_dt (DATE), acct_num (STRING), and amt (DECIMAL(18,6) per REMT_TXN_DTL Col 10, L766-768).
*/

-- [PROD -> CTE: iwtt_base (04_ent_remt_txn_dtl.sql L51-84)]
-- [PROD] Also carries ca.cal_dt, ca.rview_prd, ca.ucif, ca.cust_id, ca.wrkf_id, ca.acct_opnd_dt,
--        ca.txn_strt_dt, ca.txn_end_dt, ca.p12m_strt_dt, ca.p12m_end_dt from CTE elig_casa_accts
--        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, REMT_TXN_DTL Cols 1, 3-7, L751 & L757-761).
SELECT

     b.src_beneacc                          -- [PROD] CAST(i.src_beneacc AS STRING) AS acct_num (REMT_TXN_DTL Col 8 ACCT_NUM, L762)
    , a.gcif                                -- [PROD] ca.gcif (REMT_TXN_DTL Col 3 GCIF, L757)

    , b.payref                              -- [PROD] Renamed to i.payref AS txn_ref (retained for foreign exclusion in 05_ent_dom_txn_24m_sum.sql)
    , b.exec_date                           -- [PROD] CAST(i.exec_date AS DATE) AS txn_dt (REMT_TXN_DTL Col 2 TXN_DT, L752-756)

    , b.pymtamt1myr                         -- [PROD] CAST(i.pymtamt1myr AS DECIMAL(18,6)) AS amt (REMT_TXN_DTL Col 10 AMT, L766-768)

    , b.crdesc                              -- [PROD] Dropped (unused downstream)


    , odrcusadd1                            -- [PROD] Raw address columns dropped from output; consolidated into addr_cleaned (L69-78)
    , odrcusadd2                            -- [PROD] Dropped; consolidated into addr_cleaned
    , odrcusadd3                            -- [PROD] Dropped; consolidated into addr_cleaned
    , b.odrcusadd                           -- [PROD] Replaced by UPPER(REGEXP_REPLACE(CONCAT_WS(' ', ...), '[^A-Za-z0-9\s]', ' ')) AS addr_cleaned (absorbs Python 08 cleaning)
    , b.pymtccy                             -- [PROD] Renamed to i.pymtccy AS ccy

FROM
(
    -- [PROD -> CTE: elig_casa_accts (04_ent_remt_txn_dtl.sql L20-38)]
    -- [PROD] SELECT * replaced with explicit 12-column list (cal_dt, rview_prd, gcif, ucif, cust_id,
    --        wrkf_id, acct_num, acct_opnd_dt, txn_strt_dt, txn_end_dt, p12m_strt_dt, p12m_end_dt).
    SELECT *
    -- [PROD] Replaced dev table with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    --        (Mirrors CUST_ACCT_REL_DLY_SNAP in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, REMT_TXN_DTL, L746).
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`
    WHERE year = '${pipeline_run_year}'     -- [PROD] Replaced year/month/day pipeline_run filter with WHERE cal_dt = '${business_date_key}' (REMT_TXN_DTL Col 1 CAL_DT, L751)
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'      -- [PROD] Renamed to AND prod_hldng_type = 'CASA'
     AND months_between(review_period_end_dt, acct_opnd_dt) >=24 -- [PROD] Replaced by precomputed flag AND acct_24m_elig_ind = 1 (02_ent_cust_acct_rel_dly_snap.sql L180-186)
) a
INNER JOIN
(
    -- [PROD -> Folded directly into CTE iwtt_base (04_ent_remt_txn_dtl.sql L51-84); wrapper subquery removed]
    -- [PROD] Unused columns (beneacc_key, beneacc, exec_time, pymtamt2myr, crdesc, drdesc, tag20,
    --        odrcusname, odrcusacc, benename) dropped in prod.
    SELECT
        beneacc_key
        , src_beneacc
        , beneacc
        , payref
        , exec_date

        , exec_time
        , pymtamt1myr
        , pymtamt2myr
        , crdesc
        , drdesc
        , tag20
        , odrcusname
        , odrcusacc
        , odrcusadd1
        , odrcusadd2
        , odrcusadd3
        -- [PROD] Bugfix: NULLIF(TRIM(...), ' ') was a no-op because TRIM strips all spaces; fixed to NULLIF(TRIM(...), '').
        --        Also wrapped in UPPER(REGEXP_REPLACE(..., '[^A-Za-z0-9\s]', ' ')) AS addr_cleaned (replaces Python 08 L42).
        , concat_ws
            (' ',
              NULLIF(TRIM(odrcusadd1), ' '),
              NULLIF(TRIM(odrcusadd2), ' '),
              NULLIF(TRIM(odrcusadd3), ' ')
          ) AS odrcusadd
        , pymtccy
        , benename
    -- [PROD] View schema my_eprd_vr_si -> table schema my_eprd_tb_si.si115004_remt_iwttext (alias i)
    --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (REMT_TXN_DTL, L747).
    FROM my_eprd_vr_si.si115004_remt_iwttext a
    WHERE concat_ws('-', year, month, day) between '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}' -- [PROD] Preserved in iwtt_base (L83)

) b
ON a.acct_num = b.src_beneacc               -- [PROD] Hardened to ON CAST(i.src_beneacc AS STRING) = ca.acct_num (04_ent_remt_txn_dtl.sql L81)
AND b.exec_date between a.previous_12months_start_dt AND a.review_period_end_dt -- [PROD] Hardened to AND CAST(i.exec_date AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt (L82)
;
