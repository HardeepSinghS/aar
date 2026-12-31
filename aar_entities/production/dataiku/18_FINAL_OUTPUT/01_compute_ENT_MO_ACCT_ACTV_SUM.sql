-- SELECT 
--   acct_ref.WRKF_ID
--   , acct_ref.GCIF
--   , acct_ref.UCIF
--   , acct_ref.ACCT_NUM
--   , acct_ref.RVIEW_MO
--   , COALESCE(DEP_AMT, 0) AS DEP_AMT
--   , COALESCE(DEP_CNT, 0) AS DEP_CNT
--   , COALESCE(WDRW_AMT, 0) AS WDRW_AMT
--   , COALESCE(WDRW_CNT, 0) AS WDRW_CNT
--   , CNTPTY
--   , TXN_DESC AS `DESC`
--   , COALESCE(TOT_CNT, 0) AS TOT_CNT
--   , COALESCE(TOT_AMT, 0) AS TOT_AMT
--   , TXN_CAT AS CAT
-- FROM 
-- (
--   SELECT *
--   FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF
--   WHERE year = '${pipeline_run_year}'
--   AND month = '${pipeline_run_month}'
--   AND day = '${pipeline_run_day}'
-- ) acct_ref 
-- LEFT JOIN 
-- (
--   SELECT 
--     CAL_DT
--     , WRKF_ID
--     , GCIF
--     , UCIF
--     , ACCT_NUM
--     , RVIEW_MO
--     , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) AS DEP_AMT
--     , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END ) AS DEP_CNT
--     , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) AS WDRW_AMT
--     , SUM(CASE WHEN dr_Cr_ind = 'D' THEN 1 ELSE 0 END) AS WDRW_CNT
--     , CNTPTY
--     , TXN_DESC
--     , SUM(AMT) AS TOT_AMT
--     , COUNT(*) AS TOT_CNT
--     , TXN_CAT
--   FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL 
--   WHERE year = '${pipeline_run_year}'
--   AND month = '${pipeline_run_month}'
--   AND day = '${pipeline_run_day}'
--   GROUP BY 
--     CAL_DT
--     , WRKF_ID
--     , GCIF
--     , UCIF
--     , ACCT_NUM
--     , RVIEW_MO
--     , CNTPTY
--     , TXN_DESC
--     , TXN_CAT
-- ) txn 
-- ON acct_ref.ACCT_NUM = txn.acct_num 
-- AND acct_ref.RVIEW_MO = txn.RVIEW_MO
-- ;

-- cntpty debit
SELECT 
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , cntpty
    , NULL AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'debit' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
AND dr_cr_ind = 'D'
GROUP BY
    wrkf_id
    , ucif
    , gcif 
    , acct_num
    , cntpty
    -- , txn_cat
-- cntpty credit

UNION ALL
SELECT 
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , cntpty
    , NULL AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'credit' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND dr_cr_ind = 'C'
GROUP BY
    cal_dt
    , wrkf_id
    , ucif
    , gcif
    , acct_num
    , cntpty
    -- txn_cat

-- TXN DESC DEBIT
UNION ALL
SELECT 
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , NULL AS cntpty
    , txn_cat AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'withdrawal' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
AND dr_cr_ind = 'D'
GROUP BY
    cal_dt
    , wrkf_id
    , ucif
    , gcif
    , acct_num
    , txn_cat

-- TXN DESC CREDIT
UNION ALL
SELECT 
    wrkf_id
    , gcif
    , ucif
    , acct_num
    , NULL AS rview_mo
    , CAST(NULL AS DECIMAL(18,6)) dep_amt
    , CAST(NULL AS BIGINT) dep_cnt
    , CAST(NULL AS DECIMAL(18,6)) wdrw_amt
    , CAST(NULL AS BIGINT) wdrw_cnt
    , NULL AS cntpty
    , txn_cat AS `desc`
    , CAST(COUNT(txn_id) AS BIGINT) tot_cnt
    , CAST(SUM(amt) AS DECIMAL(18,6)) tot_amt
    , 'deposit' AS cat
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND dr_cr_ind = 'C'
GROUP BY
    cal_dt
    , wrkf_id
    , ucif
    , gcif
    , acct_num
    , txn_cat

-- TTL monthly txn sum 
UNION ALL 
SELECT 
  acct_ref.WRKF_ID
  , acct_ref.GCIF
  , acct_ref.UCIF
  , acct_ref.ACCT_NUM
  , acct_ref.RVIEW_MO
  , COALESCE(DEP_AMT, 0) AS DEP_AMT
  , COALESCE(DEP_CNT, 0) AS DEP_CNT
  , COALESCE(WDRW_AMT, 0) AS WDRW_AMT
  , COALESCE(WDRW_CNT, 0) AS WDRW_CNT
  , CNTPTY
  , TXN_CAT AS `DESC`
  , COALESCE(TOT_CNT, 0) AS TOT_CNT
  , COALESCE(TOT_AMT, 0) AS TOT_AMT
  , 'acct_summ' AS CAT
FROM 
(
  SELECT 
       WRKF_ID
      , GCIF
      , UCIF
      , ACCT_NUM
      , RVIEW_MO
  FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) acct_ref 
LEFT JOIN 
(
  SELECT 
    CAL_DT
    , WRKF_ID
    , GCIF
    , UCIF
    , ACCT_NUM
    , RVIEW_MO
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) AS DEP_AMT
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END ) AS DEP_CNT
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) AS WDRW_AMT
    , SUM(CASE WHEN dr_Cr_ind = 'D' THEN 1 ELSE 0 END) AS WDRW_CNT
    , CNTPTY
    , SUM(AMT) AS TOT_AMT
    , COUNT(*) AS TOT_CNT
    , TXN_CAT
  FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL 
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  GROUP BY 
    CAL_DT
    , WRKF_ID
    , GCIF
    , UCIF
    , ACCT_NUM
    , RVIEW_MO
    , CNTPTY
    , TXN_CAT
) txn 
ON acct_ref.ACCT_NUM = txn.acct_num 
AND acct_ref.RVIEW_MO = txn.RVIEW_MO
; 





    
;
