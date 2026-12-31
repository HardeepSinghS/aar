SELECT
    CAST(acct_num AS STRING) AS acct_num
    , cal_dt
    , gcif
    , ucif
    , cust_id
    , wrkf_id
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , p12m_txn_strt_dt
    , p12m_txn_end_dt
    , acct_opnd_dt
    , rview_mo
    , period_label
    , tot_mo_dr_amt
    , tot_mo_cr_amt
    , 'Current Account' AS account_type
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_ca_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'

UNION ALL

SELECT
    acct_num
    , cal_dt
    , gcif
    , ucif
    , cust_id
    , wrkf_id
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , p12m_txn_strt_dt
    , p12m_txn_end_dt
    , acct_opnd_dt
    , rview_mo
    , period_label
    , tot_mo_dr_amt
    , tot_mo_cr_amt
    , 'Saving Account' AS account_type
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'
;
