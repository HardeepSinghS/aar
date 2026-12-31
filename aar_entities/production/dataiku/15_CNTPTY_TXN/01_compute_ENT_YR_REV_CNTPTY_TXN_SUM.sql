SELECT 
  txn_cntpty_level2.cal_dt
  , txn_cntpty_level2.gcif 
  , txn_cntpty_level2.ucif 
  , txn_cntpty_level2.wrkf_id  
 -- , txn_cntpty_level2.cust_id 
 -- , txn_cntpty_level2.rview_prd 
  , txn_cntpty_level2.acct_num 
  , txn_cntpty_level2.cntpty 
  , txn_cntpty_level2.YRLY_CNTPTY_DR_AMT
  , txn_cntpty_level2.YRLY_CNTPTY_DR_CNT
  , txn_cntpty_level2.YRLY_CNTPTY_CR_AMT
  , txn_cntpty_level2.YRLY_CNTPTY_CR_CNT
  , txn_cntpty_level2.n_cntpty_nm_match
  , CASE WHEN txn_cntpty_level2.n_cntpty_nm_match = 1 THEN 1 ELSE 0 END AS CNTPTY_CUST_NM_MATCH_IND
  , cross_ref.v_ucif_id as cntpty_ucif 
  , txn_cntpty_level2.CNTPTY_GCIF
  , industry.v_industry_desc as CNTPTY_IDSTRY_DESC
  , COALESCE(NULLIF(TRIM(party_local.v_final_al), ''), 'NA') as CNTPTY_FINAL_AL
  , COALESCE(watchlist.v_info_source, 'NA') as CNTPTY_MULE_MLEX_INFO_SOURCE
  , COALESCE(watchlist.v_resolution, 'NA') as CNTPTY_MULE_MLEX_RESOLUTION
  
  , CASE 
    WHEN (txn_cntpty_level2.YRLY_CNTPTY_DR_CNT > 150 OR txn_cntpty_level2.YRLY_CNTPTY_CR_CNT > 150) 
    AND COALESCE(TRIM(party_local.v_final_al), '') != '' 
      THEN 1 
    WHEN txn_cntpty_level2.YRLY_CNTPTY_CR_AMT > 25000 
    AND watchlist.v_info_source in ('MULE', 'MLEX') 
    AND watchlist.v_resolution = 'TH'
    AND COALESCE(TRIM(party_local.v_final_al), '') != ''  
      THEN 1 
    ELSE 0 
  END AS FL_2_SUSPC_CNTPTY
FROM 
(
  SELECT 
    *
    , CASE 
        WHEN n_cntpty_nm_match = 1 
          THEN match_gcif_list[0]
        ELSE NULL 
      END AS CNTPTY_GCIF
  FROM  
  (
    SELECT 
      txn.cal_dt
      , txn.gcif 
      , txn.ucif 
      , txn.wrkf_id  

      , txn.acct_num 
      , txn.cntpty 
      , txn.YRLY_CNTPTY_DR_AMT
      , txn.YRLY_CNTPTY_DR_CNT
      , txn.YRLY_CNTPTY_CR_AMT
      , txn.YRLY_CNTPTY_CR_CNT
      , SIZE(COLLECT_LIST(cust.gcif)) as n_cntpty_nm_match
      , COLLECT_LIST(cust.gcif) as match_gcif_list
  FROM 
    (
      SELECT 
        cal_dt
        , gcif 
        , ucif 
        , wrkf_id  
        , acct_num 
        , cntpty 
        , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) AS YRLY_CNTPTY_DR_AMT
        , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) AS YRLY_CNTPTY_DR_CNT
        , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) AS YRLY_CNTPTY_CR_AMT
        , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) AS YRLY_CNTPTY_CR_CNT
      FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL txn
      WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND reversal_ind = 0 
      AND monetary_txn_ind = 1 
      -- AND TXN_PRD_LBL = 'CUR_12_MO'
      GROUP BY 
         cal_dt
        , gcif 
        , ucif 
        , wrkf_id  
        , acct_num 
        , cntpty 
    ) txn 
    LEFT JOIN 
    (
      SELECT 
        SUBSTR(TRIM(UPPER(regexp_replace(cust_nm, '[^a-zA-Z0-9 ]', ''))), 1,19) AS cust_nm
        , gcif 
      -- SM: UAT WORKAROUND
      -- FROM my_eprd_td_hdp_transit.cust_mo_snap 
        FROM `dataiku_db`.`aar_entities_cust_mo_snap_hive_uat`
    ) cust 
    ON txn.cntpty = cust.cust_nm
    
    GROUP BY 
      txn.cal_dt  
      , txn.gcif 
      , txn.ucif 
      , txn.wrkf_id  
      , txn.acct_num 
      , txn.cntpty 
      , txn.YRLY_CNTPTY_DR_AMT
      , txn.YRLY_CNTPTY_DR_CNT
      , txn.YRLY_CNTPTY_CR_AMT
      , txn.YRLY_CNTPTY_CR_CNT
    
  ) txn_cntpty_level1
) txn_cntpty_level2
LEFT JOIN 
(
  SELECT 
      v_ucif_id
      , CAST(v_cust_cif_id as int) as gcif 
  FROM sg_eprd_vr_si.si553001_trt_cross_reference 
  WHERE year = '${fcc_txn_end_year}'
  AND month = '${fcc_txn_end_month}'
  AND day = '${fcc_txn_end_day}'
) cross_ref
ON txn_cntpty_level2.CNTPTY_GCIF = cross_ref.gcif 
AND txn_cntpty_level2.n_cntpty_nm_match = 1
LEFT JOIN 
(
  SELECT 
      v_ucif_id 
      , v_industry_code
      , v_final_al 
  FROM sg_eprd_vr_si.si553016_trt_party_local 
  WHERE year = '${fcc_txn_end_year}'
  AND month = '${fcc_txn_end_month}'
  AND day = '${fcc_txn_end_day}'
) party_local
ON cross_ref.v_ucif_id = party_local.v_ucif_id
LEFT JOIN 
(
  SELECT 
      v_industry_desc
      , v_industry_code
  FROM sg_eprd_vr_si.si553048_trt_industry 
  WHERE year = '${fcc_txn_end_year}'
  AND month = '${fcc_txn_end_month}'
  AND day = '${fcc_txn_end_day}'
) industry
ON party_local.v_industry_code = industry.v_industry_code
LEFT JOIN 
(
    SELECT DISTINCT
        v_ucif_id
        , v_info_source
        , v_resolution
    FROM sg_eprd_vr_si.si553022_trt_party_watchlist_match
    WHERE year = '${fcc_txn_end_year}'
    AND month = '${fcc_txn_end_month}'
    AND day = '${fcc_txn_end_day}'
    AND V_INFO_SOURCE in ('MULE', 'MLEX')
    AND V_RESOLUTION = 'TH'
) watchlist
ON cross_ref.v_ucif_id = watchlist.v_ucif_id
;
