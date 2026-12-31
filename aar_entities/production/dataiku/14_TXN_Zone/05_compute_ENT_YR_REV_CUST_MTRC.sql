SELECT 
  yr_txn.cal_dt
  , yr_txn.gcif 
  , yr_txn.ucif
  , yr_txn.wrkf_id 
  , yr_txn.LEGAL_STRC
  , cust.PAIDUP_CAP
  , DATEDIFF(TXN_END_DT, INC_DT) AS TXN_END_DT_INC_DT_DIFF
  , cust.`SNGL_CP_IND`
  , yr_txn.TOT_YRLY_CR_AMT
  , yr_txn.TOT_YRLY_DR_AMT
  , yr_txn.TOT_YRLY_CR_CNT
  , yr_txn.TOT_YRLY_DR_CNT
  , yr_txn.FL_7_YRLY_CR_AMT
  
FROM 
(
  SELECT 
      cal_dt
      , gcif 
      , ucif
      , wrkf_id 
      , LEGAL_STRC
      , SUM(TOT_YRLY_CR_AMT) AS TOT_YRLY_CR_AMT
      , SUM(TOT_YRLY_DR_AMT) AS TOT_YRLY_DR_AMT 
      , SUM(tot_YRLY_cr_cnt) AS TOT_YRLY_CR_CNT
      , SUM(tot_YRLY_dr_cnt) AS TOT_YRLY_DR_CNT
      , SUM(FL_7_YRLY_CR_AMT) AS FL_7_YRLY_CR_AMT 
  FROM dataiku_db.aar_entities_ent_yr_rev_acct_mtrc
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  GROUP BY 
    cal_dt
    , gcif 
    , ucif
    , wrkf_id 
    , LEGAL_STRC

) yr_txn
LEFT JOIN 
(
    SELECT 
      ucif 
      , `ORG_SIZE`
      , `LEGAL_STRC`
      , `PAIDUP_CAP`
      , `INC_DT`
      , `SNGL_CP_IND`
      , `TXN_END_DT`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust 
ON yr_txn.ucif = cust.ucif
;
