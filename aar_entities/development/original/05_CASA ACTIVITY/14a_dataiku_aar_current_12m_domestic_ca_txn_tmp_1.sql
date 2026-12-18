/*
Annotations:
file_name: "14a_dataiku_aar_current_12m_domestic_ca_txn_tmp_1.sql"
file_type: "sql"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "dataiku_db.cddc_aar_entities_inward_remittance_dest_country"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
  - "si100001_cbs_medtl MAPS TO my_eprd_tb_si.si100001_cbs_medtl"
  - "tran_ref_core MAPS TO my_eprd_vr_utl.tran_ref_core (though the name of db \"my_eprd_vr_utl\" may change)" -- [PROD] Unused in this query; joined upstream in 03_ent_dv_txn_dtl.sql via my_eprd_tb_utl.tran_ref_core.
  - "si115002_remt_fttext MAPS TO my_eprd_tb_si.si115002_remt_fttext"
outputs:
  - "dataiku_db.cddc_aar_entities_inward_current_12m_domestic_ca_txn_tmp1"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/base_data/05_ent_dom_txn_24m_sum.sql]
- STATUS: RETIRED AS DEAD / AD-HOC TEMP CHUNK.
- Target table replacing domestic CASA pipeline: my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
  (Mirrors domestic monthly slice of my_eprd_tb_fcc_cdd.MO_REV_ACCT_MTRC in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L961-990).
- Why retired:
    * Ad-hoc manual 6-month chunk of 14_dataiku_aar_current_12m_domestic_ca_txn.sql with HARDCODED dates
      '2026-04-01' AND '2026-09-30' (paired with dead sibling 14b covering '2025-10-01' AND '2026-03-31').
    * Output table dataiku_db.cddc_aar_entities_inward_current_12m_domestic_ca_txn_tmp1 (note stray 'inward_'
      typo in output name) is never consumed by 15_dataiku_aar_24m_domestic_casa_txn.sql or any downstream recipe.
    * All current/prior 12m CA & SA domestic logic is consolidated into:
        - 03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92, single parameterized 24m scan of my_eprd_tb_si.si100001_cbs_medtl)
        - 04_ent_remt_txn_dtl.sql (my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL)
        - 05_ent_dom_txn_24m_sum.sql CTEs fgn_inward_refs (L23-29), fgn_outward_refs (L31-37),
          dom_txns (L39-63), and Final SELECT (L65-88).
- Inherits the same dev bugs fixed in prod (missing partition filter & DISTINCT on a2, non-DISTINCT a3,
  truncated txn_month vs exact txn_dt window comparison on L111, view my_eprd_vr_si -> table my_eprd_tb_si).
*/

-- [PROD] Entire dead ad-hoc temp query retired; see 05_ent_dom_txn_24m_sum.sql (L23-88) for production equivalent.
SELECT
     acct_number                            -- [PROD] Standardized to acct_num (STRING) in 03_ent_dv_txn_dtl.sql / 05_ent_dom_txn_24m_sum.sql
    , txn_month                             -- [PROD] Standardized to txn_mo (DATE)
    , transaction_type                      -- [PROD] Pivoted via dr_cr_ind ('C'/'D') into tot_dom_cr_* / tot_dom_dr_*
    , ttl_txn_count                         -- [PROD] Split into tot_dom_cr_cnt & tot_dom_dr_cnt
    , ttl_txn_amt                           -- [PROD] Split into tot_dom_cr_amt & tot_dom_dr_amt
FROM
(
    SELECT
         a.acct_number
        , a.txn_month
        , a.transaction_type
        , count(*) as ttl_txn_count
        , SUM(amount) as ttl_txn_amt
    FROM
    (
        SELECT
            acct_number
            , transaction_type
            , transaction_remarks_3
            , amount
            , txn_month
            , CASE
                 WHEN (a2.src_beneacc is null AND  a3.debit_account_no IS NULL)
                     THEN 1
                 ELSE 0
              END AS domestic_txn_ind
        FROM
        (
         -- [PROD] Replaced by 03_ent_dv_txn_dtl.sql CTE ca_txns (L57-92) on my_eprd_tb_si.si100001_cbs_medtl (DV_TXN_DTL L303)
         SELECT
            acct_number
            , amount
            , CASE
                WHEN trans_type_code IN ('1', '2')
                    THEN 'D'
                WHEN trans_type_code IN ('3', '4')
                    THEN 'C'


                ELSE NULL
            END AS transaction_type
            , serial_number AS transaction_remarks_3
            , TRUNC(process_date, 'MM') as txn_month
        FROM my_eprd_vr_si.si100001_cbs_medtl -- [PROD] View my_eprd_vr_si -> table my_eprd_tb_si.si100001_cbs_medtl
        -- [PROD] Bug/dead code: hardcoded 6-month date range ('2026-04-01'..'2026-09-30') replaced by parameterized
        --        24m window '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}' in 03_ent_dv_txn_dtl.sql (L91).
        WHERE concat_ws('-', year, month, day) between '2026-04-01' AND '2026-09-30'
        AND trans_type_code in ('1', '3')   -- [PROD] Encoded as valid_txn_ind = 1 in 03_ent_dv_txn_dtl.sql (L77-82)
        AND reversal_code = 0
        AND acct_number in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA' AND months_between(review_period_end_dt, acct_opnd_dt) >=24)
        ) a1
        LEFT JOIN
        (
            -- [PROD] Replaced by CTE fgn_inward_refs (05_ent_dom_txn_24m_sum.sql L23-29): SELECT DISTINCT txn_ref FROM ENT_REMT_TXN_DTL
            --        WHERE cal_dt = '${business_date_key}' AND dr_cr_ind = 'C' AND txn_ref IS NOT NULL (fixes missing partition filter & fan-out).
            SELECT
                 src_beneacc
                , payref
                , pymtamt1myr as ringgit_amount
                , matched_country_code as country_code
            FROM dataiku_db.${projectKey}_inward_remittance_dest_country a
        ) a2
        ON a1.transaction_remarks_3 = a2.payref
        LEFT JOIN
        (
            -- [PROD] Replaced by CTE fgn_outward_refs (05_ent_dom_txn_24m_sum.sql L31-37): SELECT DISTINCT acct_num, txn_ref FROM ENT_REMT_TXN_DTL
            --        WHERE cal_dt = '${business_date_key}' AND dr_cr_ind = 'D' AND txn_ref IS NOT NULL (removes hardcoded dates & FTT re-scan).
            SELECT
                wi_trans_date
                , debit_account_no
                , tran_ref_no
                , currency
                , payment_details
                , ringgit_amount
                , dest_country as country_code
            FROM my_eprd_vr_si.si115002_remt_fttext b
            -- [PROD] Hardcoded dates '2026-04-01'..'2026-09-30' retired with this dead temp file.
            WHERE concat_Ws('-', year, month, day)  between '2026-04-01' AND '2026-09-30'
            AND debit_account_no  in (SELECT DISTINCT acct_num FROM `dataiku_db`.`cddc_aar_entities_cust_acct_info_review_entity` WHERE year = '${pipeline_run_year}' AND month = '${pipeline_run_month}' AND day = '${pipeline_run_day}' AND product_casa_category = 'CASA' AND months_between(review_period_end_dt, acct_opnd_dt) >=24)
        ) a3
        ON a1.acct_number = a3.debit_account_no
        AND a1.transaction_remarks_3 = a3.tran_ref_no
    ) a
    WHERE domestic_txn_ind = 1
    GROUP BY
         a.acct_number
        , a.txn_month
        , a.transaction_type
) a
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
-- [PROD] Truncated txn_month window filter replaced by exact txn_dt -> prd_lbl upstream in 03_ent_dv_txn_dtl.sql (L132-136).
AND a.txn_month between b.review_period_start_dt AND b.review_period_end_dt;
