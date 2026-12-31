SELECT
  acct.cal_dt 
  , acct.gcif 
  , acct.ucif 
  , acct.WRKF_ID 

  , acct.ACCT_NUM
  , acct.rview_mo
  , cust.IDSTRY_TYPE 
  , cust.LEGAL_STRC 
  , cust.ORG_SIZE 
  , COALESCE(txn.BANK_INIT_AMT , 0) AS MO_BANK_INIT_AMT
  , COALESCE(txn.NON_BANK_INIT_AMT , 0) AS MO_NON_BANK_INIT_AMT 
  , COALESCE(txn.TOT_MO_CR_AMT, 0) AS TOT_MO_CR_AMT
  , COALESCE(txn.TOT_MO_DR_AMT , 0) AS TOT_MO_DR_AMT 
  , COALESCE(txn.TOT_AMT, 0) AS TOT_AMT
  , COALESCE(txn.TOT_MO_CR_CNT, 0) AS TOT_MO_CR_CNT
  , COALESCE(txn.TOT_MO_DR_CNT, 0) AS TOT_MO_DR_CNT
  , COALESCE(txn.TOT_TXN_CNT, 0) AS TOT_TXN_CNT
  , COALESCE(txn.MO_EXCESSIVE_DEP_CLEAN_CR_AMT, 0) AS FL_1_MO_CLEAN_CR_AMT
      , COALESCE(txn.MO_FRGN_CR_AMT, 0) AS FL_5_MO_FRGN_CR_AMT
  , COALESCE(txn.MO_PASSTHROUGH_CR_AMT, 0) AS FL_6_MO_PASSTHROUGH_CR_AMT
  , COALESCE(txn.MO_PASSTHROUGH_DR_AMT, 0) AS FL_6_MO_PASSTHROUGH_DR_AMT
  , COALESCE(txn.MO_SINGLE_CP_CR_AMT , 0) AS FL_7_MO_SNGL_CP_CR_AMT 
  , CASE 
      WHEN IDSTRY_TYPE = 'Services & Other Sectors N.E.C' 
      AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR') 
      AND ORG_SIZE in ('MC', 'MI') 
        THEN 240000 
      WHEN IDSTRY_TYPE ='Manufacturing.' 
      AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR') 
      AND ORG_SIZE in ('MC', 'MI') 
        THEN 1230000 
      ELSE NULL -- NOT APPLICABLE
    END AS FL_9_MO_CASH_DEP_THRSH
   , COALESCE(MO_CASH_DEP_AMT, 0) AS MO_CASH_DEP_AMT
   , COALESCE(MO_CASH_WDRW_CNT, 0) AS MO_CASH_WDRW_CNT
FROM 
(
  SELECT 
    call_dt
    , gcif 
    , ucif
    , WRKF_ID
    , rview_mo
    
  FROM dataiku_db.AAR_ENTITIES_ENT_ACCT_REV_REF 
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) acct 
LEFT JOIN  
(

  SELECT 
    ucif
    , `IDSTRY_TYPE` 
    , `LEGAL_STRC` 
    , `ORG_SIZE` 
  FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
) cust 
ON acct.ucif = cust.ucif
LEFT JOIN 
(
  SELECT 
    ucif 
    , acct_num
    , rview_mo
    , SUM(CASE WHEN bank_init_man_ind=1 THEN AMT ELSE 0 END) as BANK_INIT_AMT 
    , SUM(CASE WHEN bank_init_man_ind = 0 THEN AMT ELSE 0 END) AS NON_BANK_INIT_AMT 
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) as TOT_MO_CR_AMT 
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS TOT_MO_DR_AMT 
    , SUM(AMT) AS TOT_AMT
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) as TOT_MO_CR_CNT
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) as TOT_MO_DR_CNT
    , COUNT(*) AS TOT_TXN_CNT
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'C' 
          AND `abnml_cr_txn_cat_incl_ind` = 1 
          AND `inv_desc_ind` = 0 
          AND STATUTORY_PAY_IND = 0 
          AND QR_CASH_IND = 0 
          AND AMANAH_SAHAM_IND = 0 
            THEN AMT 
          ELSE 0 
        END
      ) AS MO_EXCESSIVE_DEP_CLEAN_CR_AMT 
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'C' 
          AND FRGN_TXN_IND = 1 
            THEN AMT 
          ELSE 0 
        END
      ) AS MO_FRGN_CR_AMT 
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'C' 
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
          AND `intrnl_tfr_desc_ind` = 0 
            THEN AMT 
          ELSE 0 
        END
      ) AS MO_PASSTHROUGH_CR_AMT 
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'D' 
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
          AND `intrnl_tfr_desc_ind` = 0 
            THEN AMT 
          ELSE 0 
        END
      ) AS MO_PASSTHROUGH_DR_AMT 
    , SUM
      (
        CASE 
          WHEN DR_CR_IND = 'C' 
          AND `inv_desc_ind`= 0 
          AND STATUTORY_PAY_IND= 0 
          AND QR_CASH_IND = 0 
          AND AMANAH_SAHAM_IND = 0 
            THEN AMT
          ELSE 0 
        END
      ) AS MO_SINGLE_CP_CR_AMT 
    , SUM(CASE WHEN CASH_DEP_IND = 1 THEN AMT ELSE 0 END) AS MO_CASH_DEP_AMT 
    , SUM(CASE WHEN CASH_WDRW_IND = 1 THEN 1 ELSE 0 END) AS MO_CASH_WDRW_CNT 
  fROM Dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL 
  WHERE year = '${pipeline_run_year}'
  AND month = '${pipeline_run_month}'
  AND day = '${pipeline_run_day}'
  AND monetary_txn_ind = 1
  AND reversal_ind = 0 
  -- AND TXN_PRD_LBL = 'CUR_12_MO'
  GROUP BY
    ucif 
    , acct_num
    , rview_mo
  -- ORDER BY acct_num, rview_mo
) txn 
ON acct.acct_num = txn.acct_num
AND acct.rview_mo = txn.rview_mo
;
