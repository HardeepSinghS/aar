SELECT
    cust_info.cal_dt
    , acct.me_dt
    , cust_info.gcif -- Unique Key
    , cust_info.ucif -- Unique Key
    , cust_info.wrkf_id  -- Unique Key
    -- , cust_info.cust_id
    , cust_info.RVIEW_PRD
    -- , cust_info.nm
    -- , cust_info.v_prty_clas
    , cust_info.TXN_STRT_DT
    , cust_info.TXN_END_DT
    -- , cust_info.`prior_12m_start_dt`
    -- , cust_info.``prior_12m_end_dt``

    , acct.acct_id
    , acct.acct_num
    , acct.acct_type
    , acct.acct_sub_type
    , acct.acct_sts
    , acct.acct_clsd_ind
    , acct.acct_clsd_dt
    , acct.acct_opnd_dt

    , DATEDIFF(cust_info.txn_end_dt, acct.acct_opnd_dt) as acct_age_days -- For WL3

    , acct.prod_id
    , prod.prod_level4_desc as PROD_LVL4_DESC
    , prod.prod_level5_desc as PROD_LVL5_DESC
    , bal.BAL_OUTST_GLOBL_AMT as CURR_BAL_AMT
    , adb.ANL_ADB
    , CASE
         WHEN  (prod.prod_level4_desc in ('Savings', 'Current Account', 'OD') AND acct.acct_sub_type != 'FOREIGN CURRENCY ACCOUNT - SUB ACCOUNT')
             THEN 'CASA'
         WHEN prod.prod_level4_desc = 'Term Deposits' AND (bal_outst_globl_amt = 0 OR bal_outst_globl_amt is null)
             THEN 'Term Deposits without balance'
         WHEN TRIM(prod.prod_level5_desc) in ('Floor Stocking', 'Hire Purchase', 'Mortgage', 'Credit Cards', 'Charge Cards') OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal.BAL_OUTST_GLOBL_AMT,0) > 0)
             THEN 'Non CASA'
         WHEN acct_num is null
             THEN 'No product holding'
      ELSE 'Other products'
      END AS prod_hldng_type
      , CASE
           WHEN (prod.prod_level4_desc != 'Term Deposits' AND (acct_clsd_dt is null OR acct_clsd_dt > TXN_STRT_DT) )
           OR (prod.prod_level4_desc = 'Term Deposits' AND COALESCE(bal_outst_globl_amt, 0) > 0)
               THEN 1
           ELSE 0
       END AS ACCT_INCL_IND

FROM
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_ent_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) cust_info
LEFT JOIN
(
    SELECT
        acct_id
       , acct_num
       , acct_type
       , acct_sts
       , acct_clsd_ind
       , acct_opnd_dt
       , acct_clsd_dt
       , acct_sub_type
       , prmry_cust_id
       , prod_id
       , me_dt
    -- SM: UAT workaround
    -- FROM `dataiku_db`.`aar_entities_acct_mo_snap_hive_uat`
    FROM `my_eprd_td_hdp_transit`.`acct_mo_snap`


) acct
ON cust_info.cust_id = acct.prmry_cust_id
LEFT JOIN
(
    SELECT
        prod_id
        , prod_level4_desc
        , prod_level5_desc
     -- SM: UAT workaround
    FROM `dataiku_db`.`aar_entities_prod_mo_snap_hive_uat`
    -- FROM my_eprd_td_hdp_transit.prod_mo_snap

) prod
ON acct.prod_id = prod.prod_id
LEFT JOIN
(
    SELECT
        acct_id
        , BAL_OUTST_GLOBL_AMT
    -- SM: UAT WORKAROUND
    FROM `dataiku_db`.`aar_entities_mo_acct_bal_hive`
    -- FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
    -- WHERE year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
    -- AND month =  SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
    -- AND day = SUBSTR('${cdd_mo_bal_latest_partition}', 9, 2)

) bal
ON acct.acct_id = bal.acct_id
LEFT JOIN
(
    SELECT
        acct_id
        , aVG(avg_bal_out_globl_amt) as ANL_ADB
    -- SM: UAT WORKAROUND
    -- FROM `dataiku_db`.`aar_entities_annual_adb_uat`

    FROM `my_eprd_vr_fcc_cdd`.`cdd_mo_acct_bal`
    WHERE
    (
      year > SUBSTR(add_months('${cdd_mo_bal_latest_partition}', -11), 1, 4)
      OR (year = SUBSTR(add_months('${cdd_mo_bal_latest_partition}', -11), 1, 4) )
         AND month >= SUBSTR(add_months('${cdd_mo_bal_latest_partition}', -11), 6, 2)
    )
    AND
    (
        year < SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4)
     OR (year = SUBSTR('${cdd_mo_bal_latest_partition}', 1, 4))
         AND month <= SUBSTR('${cdd_mo_bal_latest_partition}', 6, 2)
    )
     GROUP BY acct_id

) adb
ON acct.acct_id = adb.acct_id

;
