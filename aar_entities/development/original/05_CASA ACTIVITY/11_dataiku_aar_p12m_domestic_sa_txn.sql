/*
Annotations:
file_name: "11_dataiku_aar_p12m_domestic_sa_txn.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "si115002_remt_fttext MAPS TO my_eprd_tb_si.si115002_remt_fttext"
  - "si106006_svg_safjrn MAPS TO my_eprd_tb_si.si106006_svg_safjrn"
  - "dataiku_db.cddc_aar_entities_inward_remittance_dest_country"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_p12m_domestic_sa_txn"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/05_ent_dom_txn_24m_sum.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
  (Mirrors domestic monthly slice of my_eprd_tb_fcc_cdd.MO_REV_ACCT_MTRC in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L961-990).
- Standalone intermediate table dataiku_db.cddc_aar_entities_p12m_domestic_sa_txn is retired;
  files 11, 12, 13, 14, 14a (dead), 14b (dead), 15, and 19 are consolidated into 05_ent_dom_txn_24m_sum.sql
  (consuming upstream my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL and my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL):
    1. subquery a1 (raw SA scan) -> Moved upstream to 03_ent_dv_txn_dtl.sql CTE sa_txns (L94-118)
       and read via my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL in 05_ent_dom_txn_24m_sum.sql CTE dom_txns (L39-63).
    2. subquery a2 (inward remt) -> CTE fgn_inward_refs (05_ent_dom_txn_24m_sum.sql L23-29), reading ENT_REMT_TXN_DTL.
    3. subquery a3 (outward FTT) -> CTE fgn_outward_refs (05_ent_dom_txn_24m_sum.sql L31-37), reading ENT_REMT_TXN_DTL.
    4. domestic exclusion + filter -> CTE dom_txns (05_ent_dom_txn_24m_sum.sql L39-63).
    5. GROUP BY + outer window join -> Final SELECT (05_ent_dom_txn_24m_sum.sql L65-88), pivoting directly
       to tot_dom_cr_amt, tot_dom_dr_amt, tot_dom_cr_cnt, tot_dom_dr_cnt.
- Key bugfixes vs dev:
    * Bugfix #1 (missing partition filter & fan-out on a2): dev scanned inward_remittance_dest_country
      without year/month/day partition filter and without DISTINCT; prod filters ENT_REMT_TXN_DTL by
      cal_dt = '${business_date_key}' AND dr_cr_ind = 'C' AND txn_ref IS NOT NULL with SELECT DISTINCT txn_ref.
    * Bugfix #2 (fan-out on a3): prod uses SELECT DISTINCT acct_num, txn_ref with txn_ref IS NOT NULL.
    * Bugfix #3 (mid-month window truncation): dev compared truncated txn_month (day=01) against
      previous_12months_start_dt..previous_12months_end_dt on L107 (dropping mid-month start months);
      prod evaluates exact txn_dt window upstream in 03_ent_dv_txn_dtl.sql (L114-115, L132-136) into prd_lbl.
    * Eliminates 4x redundant raw scans of si106006_svg_safjrn / si100001_cbs_medtl / si115002_remt_fttext.
*/

-- [PROD -> Final SELECT (05_ent_dom_txn_24m_sum.sql L65-88)]
-- [PROD] Outer wrapper & separate C/D row grain retired; prod pivots directly to
--        tot_dom_cr_amt, tot_dom_dr_amt, tot_dom_cr_cnt, tot_dom_dr_cnt and carries
--        cal_dt, gcif, ucif, wrkf_id, rview_prd, acct_num, prd_lbl, txn_mo
--        (Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, MO_REV_ACCT_MTRC Cols 1-4, 6, 9, 25-26, 28-29, L961-969 & L985-989).
SELECT
     acct_number                            -- [PROD] Renamed to acct_num (STRING)
    , txn_month                             -- [PROD] Renamed to txn_mo (standardized to DATE via TRUNC in 03_ent_dv_txn_dtl.sql L98)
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
        , count(*) as ttl_txn_count         -- [PROD] Pivoted: SUM(CASE WHEN dr_cr_ind = 'C'/'D' THEN 1 ELSE 0 END) AS tot_dom_cr_cnt / tot_dom_dr_cnt
        , SUM(jtamt) as ttl_txn_amt         -- [PROD] Pivoted: SUM(CASE WHEN dr_cr_ind = 'C'/'D' THEN txn_amt ELSE 0 END) AS tot_dom_cr_amt / tot_dom_dr_amt
    FROM
    (
        -- [PROD -> CTE: dom_txns (05_ent_dom_txn_24m_sum.sql L39-63)]
        SELECT
            acct_number                     -- [PROD] t.acct_num
            , transaction_type              -- [PROD] t.dr_cr_ind
            , transaction_remarks_3         -- [PROD] t.txn_rmrk_3 (used in anti-join only; dropped from final SELECT)
            , counterparty_name             -- [PROD] Unused here; preserved in ENT_DV_TXN_DTL.cntpty
            , jtamt                         -- [PROD] t.txn_amt (DECIMAL(18,6) in 03_ent_dv_txn_dtl.sql L107)
            , txn_month                     -- [PROD] t.txn_mo (DATE)
            -- [PROD] Replaced CASE domestic_txn_ind + outer WHERE with direct anti-join predicates in CTE dom_txns (L61-62):
            --        WHERE ... AND fi.txn_ref IS NULL AND fo.txn_ref IS NULL.
            , CASE
                 WHEN (a2.src_beneacc is null AND  a3.debit_account_no IS NULL)
                     THEN 1
                 ELSE 0
              END AS domestic_txn_ind
        FROM
        (
        -- [PROD -> Upstream 03_ent_dv_txn_dtl.sql CTE sa_txns (L94-118) -> my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL]
        -- [PROD] Consumed in 05_ent_dom_txn_24m_sum.sql CTE dom_txns (L51, L57-60) filtered by:
        --        cal_dt = '${business_date_key}' AND acct_24m_elig_ind = 1 AND valid_txn_ind = 1 AND prd_lbl IS NOT NULL.
        SELECT
            jacct as acct_number            -- [PROD] CAST(s.jacct AS STRING) AS acct_num (03_ent_dv_txn_dtl.sql L96)

            , jcid as transaction_type      -- [PROD] s.jcid AS dr_cr_ind (03_ent_dv_txn_dtl.sql L101)


            , jdesc as transaction_remarks_3 -- [PROD] s.jdesc AS txn_rmrk_3 (03_ent_dv_txn_dtl.sql L104)
            , jsdrname as counterparty_name  -- [PROD] s.jsdrname AS cntpty (03_ent_dv_txn_dtl.sql L106)
            , jtamt                          -- [PROD] CAST(s.jtamt AS DECIMAL(18,6)) AS txn_amt (03_ent_dv_txn_dtl.sql L107)

            -- [PROD] Standardized from STRING 'yyyy-MM-01' to DATE via TRUNC(CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE), 'MM') AS txn_mo (03_ent_dv_txn_dtl.sql L98)
            , from_unixtime(unix_timestamp(jdate, 'ddMMyy'),'yyyy-MM-01') AS txn_month
        -- [PROD] View my_eprd_vr_si -> table my_eprd_tb_si.si106006_svg_safjrn (scanned once over full 24m in 03_ent_dv_txn_dtl.sql L111)
        --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (DV_TXN_DTL, L296).
        FROM my_eprd_vr_si.si106006_svg_safjrn a
        -- [PROD] Single 24-month partition scan '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}' in 03_ent_dv_txn_dtl.sql (L116)
        WHERE concat_ws('-', year, month, day)  between '${min_previous_12months_start_dt}' AND '${max_previous_12months_end_dt}'
            AND jcid <> 'I'                 -- [PROD] Preserved in 03_ent_dv_txn_dtl.sql (L117)


            -- [PROD] Replaced repeated IN (SELECT DISTINCT acct_num ...) with INNER JOIN casa_accts in 03_ent_dv_txn_dtl.sql (L112-115)
            --        and precomputed acct_24m_elig_ind = 1 filter in 05_ent_dom_txn_24m_sum.sql (L58).
            AND jacct in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA' AND months_between(review_period_end_dt, acct_opnd_dt) >=24)
        ) a1
        LEFT JOIN
        (
            -- [PROD -> CTE: fgn_inward_refs (05_ent_dom_txn_24m_sum.sql L23-29)]
            -- [PROD] Bugfix: dev had NO year/month/day partition filter and NO DISTINCT on payref (causing cross-run
            --        accumulation and join fan-out). Prod reads SELECT DISTINCT txn_ref FROM my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
            --        WHERE cal_dt = '${business_date_key}' AND dr_cr_ind = 'C' AND txn_ref IS NOT NULL.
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
            -- [PROD] Eliminates re-scan of my_eprd_vr_si.si115002_remt_fttext and fixes potential fan-out:
            --        reads SELECT DISTINCT acct_num, txn_ref FROM my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
            --        WHERE cal_dt = '${business_date_key}' AND dr_cr_ind = 'D' AND txn_ref IS NOT NULL.
            --        (Source table my_eprd_tb_si.si115002_remt_fttext scanned once in 04_ent_remt_txn_dtl.sql; REMT_TXN_DTL L749.)
            SELECT
                wi_trans_date
                , debit_account_no
                , tran_ref_no
                , currency
                , payment_details
                , ringgit_amount
                , dest_country as country_code
            FROM my_eprd_vr_si.si115002_remt_fttext b
            WHERE concat_Ws('-', year, month, day)  between '${min_previous_12months_start_dt}' AND '${max_previous_12months_end_dt}'
            AND debit_account_no  in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA' AND months_between(review_period_end_dt, acct_opnd_dt) >=24)
        ) a3
        ON a1.acct_number = a3.debit_account_no -- [PROD] ON t.acct_num = fo.acct_num (05_ent_dom_txn_24m_sum.sql L55)
        AND a1.transaction_remarks_3 = a3.tran_ref_no -- [PROD] AND t.txn_rmrk_3 = fo.txn_ref (05_ent_dom_txn_24m_sum.sql L56)
    ) a
    WHERE domestic_txn_ind = 1              -- [PROD] Replaced by AND fi.txn_ref IS NULL AND fo.txn_ref IS NULL in CTE dom_txns (L61-62)
    GROUP BY
         a.acct_number                      -- [PROD] Final SELECT groups by cal_dt, gcif, ucif, wrkf_id, rview_prd, acct_num, prd_lbl, txn_mo (L79-87)
        , a.txn_month
        , a.transaction_type
) a
-- [PROD] Outer INNER JOIN to cust_acct_info_review_entity retired; customer/review-window attributes are
--        already joined upstream in 03_ent_dv_txn_dtl.sql (L112-115, L132-136, L162-163).
INNER JOIN
(
    SELECT
        acct_num
        , previous_12months_start_dt
        , previous_12months_end_dt
    FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity`
    WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}'
    AND product_casa_category = 'CASA'
) b
ON a.acct_number = b.acct_num
-- [PROD] Bugfix: dev filtered truncated txn_month ('yyyy-MM-01') against previous_12months_start_dt..end_dt,
--        silently dropping mid-month start periods; prod filters exact txn_dt -> prd_lbl in 03_ent_dv_txn_dtl.sql (L132-136).
AND a.txn_month between b.previous_12months_start_dt AND previous_12months_end_dt
;
