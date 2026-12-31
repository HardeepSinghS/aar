SELECT 
    cal_dt
    , txn_dt 
    , GCIF
    , UCIF 
    , WRKF_ID
    , DLY_CR_AMT
    , DLY_CR_CNT
    , DLY_DR_AMT
    , DLY_DR_CNT
    , DLY_SMALL_GMBL_CR_CNT
    , sens_gmbl_kywd_LIST
    , CASE WHEN DLY_SMALL_GMBL_CR_CNT > 10 then 1 ELSE 0 END AS DLY_G10_GMBL_CR_IND

FROM

(
    SELECT 
        cal_dt
      , txn_dt
      , gcif
      , ucif
      , `wrkf_id`
      , SUM(dly_cr_amt) as DLY_CR_AMT
      , SUM(dly_cr_cnt) as DLY_CR_CNT
      , SUM(dly_dr_amt) as DLY_DR_AMT
      , SUM(dly_dr_cnt) as DLY_DR_CNT
      , SUM(DLY_SMALL_GMBL_CR_CNT) AS DLY_SMALL_GMBL_CR_CNT
      , COLLECT_SET(kw.kywd) AS sens_gmbl_kywd_LIST
    FROM dataiku_db.AAR_ENTITIES_ENT_DLY_ACCT_TXN_SUM a 
     LATERAL VIEW OUTER posexplode(a.sens_gmbl_kywd_list) kw AS pos, kywd
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
    GROUP BY 
      txn_dt 
      , ucif
      , cal_dt
      , gcif
      , wrkf_id

) DV_TXN

;
