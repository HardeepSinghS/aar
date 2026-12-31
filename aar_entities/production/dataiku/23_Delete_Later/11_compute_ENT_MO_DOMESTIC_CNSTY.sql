SELECT 
  domestic_txn.cal_dt 
  , domestic_txn.wrkf_id
  , domestic_txn.gcif 
  , domestic_txn.ucif 
  , domestic_txn.acct_num
  , domestic_txn.rview_prd
  , domestic_txn.txn_strt_dt
  , domestic_txn.txn_end_dt
  , domestic_txn.PRIOR_12m_strt_dt
  , domestic_txn.PRIOR_12m_end_dt
  , domestic_txn.acct_opnd_dt
  , domestic_txn.acct_age_days

  , domestic_txn.rview_mo
  , domestic_txn.mo_cr_amt
  , domestic_txn.mo_dr_amt
  , mo_threshold.mo_domestic_cr_amt_q1
  , mo_threshold.mo_domestic_cr_amt_q3
  , mo_threshold.mo_domestic_cr_amt_iqr
  , mo_threshold.mo_domestic_dr_amt_q1
  , mo_threshold.mo_domestic_dr_amt_q3
  , mo_threshold.mo_domestic_dr_amt_iqr
  , mo_threshold.domestic_mo_cr_amt_threshold
  , mo_threshold.domestic_mo_dr_amt_threshold
  , `review_dates_list`
  , `estr_tagging_list`
  , `estr_raised_ind`
  , CASE
      WHEN domestic_txn.mo_cr_amt <= mo_threshold.domestic_mo_cr_amt_threshold
      AND review_dates_list is not null 
      AND estr_raised_ind = 0
        THEN 1
      ELSE 0
    END AS whitelist_domestic_no_outlier_ind
  -- ROLL up at ACCT_RISK_PRFL IF MIN(COALESCE(whitelist_domestic_no_outlier_ind, 1)) = 1 THEN whitelist 
  -- (if null, no domestic txn, CASA account automatically whitelisted)
FROM 
(
  SELECT *
  FROM dataiku_db.AAR_ENTITIES_ENT_MO_DOMESTIC_TXN_SUM 
  WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
    AND period_label = 'c12m'
) domestic_txn
LEFT JOIN 
(
  SELECT 
    cal_dt 
    , wrkf_id
    , gcif 
    , ucif 
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , PRIOR_12m_strt_dt
    , PRIOR_12m_end_dt
    , acct_opnd_dt
    , acct_age_days

    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25) AS mo_domestic_cr_amt_q1
  
    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) AS mo_domestic_cr_amt_q3
  
    , PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25) AS mo_domestic_cr_amt_iqr
  
    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25) AS mo_domestic_dr_amt_q1
  
    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) AS mo_domestic_dr_amt_q3
  
    , PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25) AS mo_domestic_dr_amt_iqr
  
    , CASE
         WHEN PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_cr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_cr_amt AS bigint), 0.25)))
      END AS domestic_mo_cr_amt_threshold
  
    , CASE
         WHEN PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(mo_dr_amt AS bigint), 0.75) - PERCENTILE(CAST(mo_dr_amt AS bigint), 0.25)))
      END AS domestic_mo_dr_amt_threshold
  
  FROM 
  (
    SELECT 
      ref.cal_dt 
      , ref.wrkf_id
      , ref.gcif 
      , ref.ucif 
      , ref.acct_num
      , ref.rview_prd
      , domestic_txn.txn_strt_dt
      , domestic_txn.txn_end_dt
      , domestic_txn.PRIOR_12m_strt_dt
      , domestic_txn.PRIOR_12m_end_dt
      , domestic_txn.acct_opnd_dt
      , domestic_txn.acct_age_days 
      , COALESCE(domestic_txn.mo_cr_amt, 0) AS mo_cr_amt
      , COALESCE(domestic_txn.mo_dr_amt, 0) AS mo_dr_amt
    FROM 
    (
      SELECT *
      fROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF a 
       WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) ref 
    LEFT JOIN 
    (
      SELECT *
      FROM dataiku_db.AAR_ENTITIES_ENT_MO_DOMESTIC_TXN_SUM 
      WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) domestic_txn 
    ON ref.acct_num = domestic_txn.acct_num 
  ) mo_txn
  GROUP BY 
    cal_dt 
    , wrkf_id
    , gcif 
    , ucif 
    , acct_num
    , rview_prd
    , txn_strt_dt
    , txn_end_dt
    , PRIOR_12m_strt_dt
    , PRIOR_12m_end_dt
    , acct_opnd_dt
    , acct_age_days
) mo_threshold
ON domestic_txn.acct_num = mo_threshold.acct_num

LEFT JOIN 
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}'
) estr
ON domestic_txn.gcif = estr.gcif

;
