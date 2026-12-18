/*
Annotations:
file_name: "14_dataiku_aar_current_12m_domestic_ca_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "dataiku_db.cddc_aar_entities_inward_remittance_dest_country"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)" -- [PROD] Unused in this query; joined upstream in 03_ent_dv_txn_dtl.sql via my_eprd_tb_utl.tran_ref_core.
  - "si115002_remt_fttext MAPS TO my_eprd_tb_si.si115002_remt_fttext"
outputs:
  - "dataiku_db.cddc_aar_entities_current_12m_domestic_ca_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/05_ent_dom_txn_24m_sum.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
  (Mirrors domestic monthly slice of my_eprd_tb_fcc_cdd.MO_REV_ACCT_MTRC in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L961-990).
- Standalone intermediate table dataiku_db.cddc_aar_entities_current_12m_domestic_ca_txn is retired;
  current-12m CA domestic extraction is unified with prior-12m SA/CA (files 11, 12, 13, 14, 14a, 14b, 15, 19)
  into 05_ent_dom_txn_24m_sum.sql reading upstream ENT_DV_TXN_DTL and ENT_REMT_TXN_DTL:
    1. subquery a1 (raw CA scan) -> Moved upstream to 03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92),
       read via ENT_DV_TXN_DTL in 05_ent_dom_txn_24m_sum.sql CTE dom_txns (L39-63).
    2. subquery a2 (inward remt) -> CTE fgn_inward_refs (05_ent_dom_txn_24m_sum.sql L23-29).
    3. subquery a3 (outward FTT) -> CTE fgn_outward_refs (05_ent_dom_txn_24m_sum.sql L31-37).
    4. domestic exclusion + filter -> CTE dom_txns (05_ent_dom_txn_24m_sum.sql L39-63).
    5. GROUP BY + outer window join -> Final SELECT (05_ent_dom_txn_24m_sum.sql L65-88).
- Key bugfixes vs dev:
    * Bugfix #1 (missing partition filter & fan-out on a2): prod reads SELECT DISTINCT txn_ref FROM ENT_REMT_TXN_DTL
      WHERE cal_dt = '${business_date_key}' AND dr_cr_ind = 'C' AND txn_ref IS NOT NULL.
    * Bugfix #2 (fan-out on a3): prod uses SELECT DISTINCT acct_num, txn_ref with txn_ref IS NOT NULL.
    * Bugfix #3 (mid-month window truncation on L111): prod filters exact txn_dt -> prd_lbl upstream in 03_ent_dv_txn_dtl.sql (L86, L132-136).
    * Encodes trans_type_code IN ('1','3') AND reversal_code = 0 as precomputed valid_txn_ind = 1 in ENT_DV_TXN_DTL (03_ent_dv_txn_dtl.sql L77-82).
*/

-- [PROD -> Final SELECT (05_ent_dom_txn_24m_sum.sql L65-88)]
-- [PROD] Pivots directly to tot_dom_cr_amt, tot_dom_dr_amt, tot_dom_cr_cnt, tot_dom_dr_cnt and carries
--        cal_dt, gcif, ucif, wrkf_id, rview_prd, acct_num, prd_lbl, txn_mo
--        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, MO_REV_ACCT_MTRC Cols 1-4, 6, 9, 25-26, 28-29, L961-969 & L985-989).
SELECT
     acct_number                            -- [PROD] Renamed to acct_num (STRING)
    , txn_month                             -- [PROD] Renamed to txn_mo (DATE)
    , transaction_type                      -- [PROD] Pivoted via CASE WHEN dr_cr_ind = 'C' / 'D' (L74-77)
    , ttl_txn_count                         -- [PROD] Split into tot_dom_cr_cnt & tot_dom_dr_cnt (L76-77)
    , ttl_txn_amt                           -- [PROD] Split into tot_dom_cr_amt & tot_dom_dr_amt (L74-75)
FROM
(
    -- [PROD -> Final SELECT aggregation (05_ent_dom_txn_24m_sum.sql L65-88)]
    SELECT
         a.acct_number
        , a.txn_month
        , a.transaction_type
        , count(*) as ttl_txn_count         -- [PROD] Pivoted into tot_dom_cr_cnt / tot_dom_dr_cnt
        , SUM(amount) as ttl_txn_amt        -- [PROD] Pivoted into tot_dom_cr_amt / tot_dom_dr_amt (SUM of t.txn_amt)
    FROM
    (
        -- [PROD -> CTE: dom_txns (05_ent_dom_txn_24m_sum.sql L39-63)]
        SELECT
            acct_number                     -- [PROD] t.acct_num
            , transaction_type              -- [PROD] t.dr_cr_ind
            , transaction_remarks_3         -- [PROD] t.txn_rmrk_3
            , amount                        -- [PROD] t.txn_amt (DECIMAL(18,6) in 03_ent_dv_txn_dtl.sql L74)
            , txn_month                     -- [PROD] t.txn_mo (DATE)
            -- [PROD] Replaced CASE domestic_txn_ind + outer WHERE with anti-join predicates:
            --        AND fi.txn_ref IS NULL AND fo.txn_ref IS NULL (05_ent_dom_txn_24m_sum.sql L61-62).
            , CASE
                 WHEN (a2.src_beneacc is null AND  a3.debit_account_no IS NULL)
                     THEN 1
                 ELSE 0
              END AS domestic_txn_ind
        FROM
        (
        -- [PROD -> Upstream 03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92) -> my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL]
        -- [PROD] Consumed in 05_ent_dom_txn_24m_sum.sql CTE dom_txns (L51, L57-60) filtered by:
        --        cal_dt = '${business_date_key}' AND acct_24m_elig_ind = 1 AND valid_txn_ind = 1 AND prd_lbl IS NOT NULL.
         SELECT
            acct_number                     -- [PROD] CAST(m.acct_number AS STRING) AS acct_num (03_ent_dv_txn_dtl.sql L59)
            , amount                        -- [PROD] CAST(m.amount AS DECIMAL(18,6)) AS txn_amt (03_ent_dv_txn_dtl.sql L74)
            , CASE
                WHEN trans_type_code IN ('1', '2')
                    THEN 'D'
                WHEN trans_type_code IN ('3', '4')
                    THEN 'C'


                ELSE NULL
            END AS transaction_type         -- [PROD] Renamed to dr_cr_ind (03_ent_dv_txn_dtl.sql L64-68)
            , serial_number AS transaction_remarks_3 -- [PROD] Renamed to txn_rmrk_3 (03_ent_dv_txn_dtl.sql L71)
            , TRUNC(process_date, 'MM') as txn_month -- [PROD] TRUNC(CAST(m.process_date AS DATE), 'MM') AS txn_mo (03_ent_dv_txn_dtl.sql L61)
        -- [PROD] View my_eprd_vr_si -> table my_eprd_tb_si.si100001_cbs_medtl (scanned once over full 24m in 03_ent_dv_txn_dtl.sql L83)
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (DV_TXN_DTL, L303).
        FROM my_eprd_vr_si.si100001_cbs_medtl
        -- [PROD] Unified into single 24-month partition scan '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}' in 03_ent_dv_txn_dtl.sql (L91)
        WHERE concat_ws('-', year, month, day) between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
        -- [PROD] Encoded as valid_txn_ind (TINYINT) in 03_ent_dv_txn_dtl.sql (L77-82) and filtered via AND t.valid_txn_ind = 1 in 05_ent_dom_txn_24m_sum.sql (L59)
        AND trans_type_code in ('1', '3')
        AND reversal_code = 0
        -- [PROD] Replaced repeated IN (SELECT DISTINCT acct_num ...) with INNER JOIN casa_accts in 03_ent_dv_txn_dtl.sql (L84-86)
        --        and precomputed acct_24m_elig_ind = 1 filter in 05_ent_dom_txn_24m_sum.sql (L58).
        AND acct_number in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA' AND months_between(review_period_end_dt, acct_opnd_dt) >=24)
        ) a1
        LEFT JOIN
        (
            -- [PROD -> CTE: fgn_inward_refs (05_ent_dom_txn_24m_sum.sql L23-29)]
            -- [PROD] Bugfix: adds cal_dt = '${business_date_key}' partition filter, dr_cr_ind = 'C', txn_ref IS NOT NULL,
            --        and SELECT DISTINCT txn_ref on my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL (eliminates cross-run & fan-out bugs).
            SELECT
                 src_beneacc
                , payref
                , pymtamt1myr as ringgit_amount
                , matched_country_code as country_code
            FROM dataiku_db.${projectKey}_inward_remittance_dest_country a
        ) a2
        ON a1.transaction_remarks_3 = a2.payref -- [PROD] ON t.txn_rmrk_3 = fi.txn_ref (05_ent_dom_txn_24m_sum.sql L53)
        LEFT JOIN
        (
            -- [PROD -> CTE: fgn_outward_refs (05_ent_dom_txn_24m_sum.sql L31-37)]
            -- [PROD] Eliminates re-scan of si115002_remt_fttext; reads SELECT DISTINCT acct_num, txn_ref FROM ENT_REMT_TXN_DTL
            --        WHERE cal_dt = '${business_date_key}' AND dr_cr_ind = 'D' AND txn_ref IS NOT NULL (REMT_TXN_DTL L749).
            SELECT
                wi_trans_date
                , debit_account_no
                , tran_ref_no
                , currency
                , payment_details
                , ringgit_amount
                , dest_country as country_code
            FROM my_eprd_vr_si.si115002_remt_fttext b
            WHERE concat_Ws('-', year, month, day)  between '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
            AND debit_account_no  in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA' AND months_between(review_period_end_dt, acct_opnd_dt) >=24)
        ) a3
        ON a1.acct_number = a3.debit_account_no -- [PROD] ON t.acct_num = fo.acct_num (05_ent_dom_txn_24m_sum.sql L55)
        AND a1.transaction_remarks_3 = a3.tran_ref_no -- [PROD] AND t.txn_rmrk_3 = fo.txn_ref (05_ent_dom_txn_24m_sum.sql L56)
    ) a
    WHERE domestic_txn_ind = 1              -- [PROD] Replaced by AND fi.txn_ref IS NULL AND fo.txn_ref IS NULL (05_ent_dom_txn_24m_sum.sql L61-62)
    GROUP BY
         a.acct_number                      -- [PROD] Final SELECT groups by cal_dt, gcif, ucif, wrkf_id, rview_prd, acct_num, prd_lbl, txn_mo (L79-87)
        , a.txn_month
        , a.transaction_type
) a
-- [PROD] Outer INNER JOIN retired; review-window matching handled on exact txn_dt upstream in 03_ent_dv_txn_dtl.sql (L84-86, L132-136).
INNER JOIN
(
    SELECT
        acct_num
        , review_period_start_dt
        , review_period_end_dt
        , previous_12months_start_dt
        , previous_12months_end_dt
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`
    WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'
) b
ON a.acct_number = b.acct_num
-- [PROD] Bugfix: dev compared truncated txn_month (day=01) against review_period_start_dt..end_dt;
--        prod evaluates exact txn_dt into prd_lbl upstream in 03_ent_dv_txn_dtl.sql (L132-136).
AND a.txn_month between b.review_period_start_dt AND b.review_period_end_dt;
