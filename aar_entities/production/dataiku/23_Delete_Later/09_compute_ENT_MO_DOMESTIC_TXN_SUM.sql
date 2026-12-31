SELECT
    cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , prior_12m_strt_dt
    , prior_12m_end_dt
    , acct_opnd_dt
    , acct_age_days
    , CHNL
    , rview_mo
    , period_label
    , mo_dr_amt
    , mo_cr_amt
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_ca_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'

UNION ALL

SELECT
     cal_dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , prior_12m_strt_dt
    , prior_12m_end_dt
    , acct_opnd_dt
    , acct_age_days
    , CHNL
    , rview_mo
    , period_label
    , mo_dr_amt
    , mo_cr_amt
FROM `dataiku_db`.`aar_entities_ent_mo_domestic_sa_txn_sum`
WHERE year  = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day   = '${pipeline_run_day}'
;
