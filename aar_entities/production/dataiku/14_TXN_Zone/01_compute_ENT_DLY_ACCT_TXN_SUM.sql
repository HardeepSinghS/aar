SELECT 
  * 
  , CASE
      WHEN BR6_DLY_CLEAN_CR_AMT > 0 
      AND BR6_DLY_CLEAN_CR_THRSH > 0
      AND BR6_DLY_CLEAN_CR_AMT > BR6_DLY_CLEAN_CR_THRSH
      AND BR6_DLY_CLEAN_DR_CR_RATIO > 0.95
        THEN 1  
      ELSE 0 
    END AS BR6_DLY_PASSTHROUGH_IND 
  , CASE 
      WHEN BR10_DLY_CLEAN_CR_THRSH > 0 
      AND BR10_DLY_CLEAN_CR_AMT > 0 
      AND BR10_DLY_CLEAN_DR_CR_RATIO > 0.9 
      AND BR10_DLY_CLEAN_CR_AMT > BR10_DLY_CLEAN_CR_THRSH
        THEN 1  
      ELSE 0 
    END AS BR10_PASSTHROUGH_IND
FROM 
(
  SELECT 
    dv_txn.cal_dt
    -- , cust_acct.rview_prd
    -- , DV_TXN.RVIEW_MO
    , DV_TXN.txn_dt 
    -- , DV_TXN.CHNL
    , dv_txn.GCIF
    , dv_txn.UCIF 
    -- , cust_acct.CUST_ID
    , dv_txn.WRKF_ID
    -- , cust_acct.ACCT_ID
    , dv_txn.ACCT_NUM
    
    , cust.`IDSTRY_TYPE`
    , cust.`LEGAL_STRC`
    , cust.`ORG_SIZE`
    
    , DV_TXN.DLY_CR_AMT
    , DLY_CR_CNT
    , DLY_DR_AMT
    , DLY_DR_CNT
    , DV_TXN.DLY_SMALL_GMBL_CR_CNT
    , CASE WHEN DLY_SMALL_GMBL_CR_CNT > 10 then 1 ELSE 0 END AS DLY_G10_GMBL_CR_IND
    , sens_gmbl_kywd_LIST
    , CASE 
        WHEN `IDSTRY_TYPE` = 'Services & Other Sectors N.E.C'
          AND LEGAL_STRC in ('PROF', 'SOLE', 'PTNR')
          THEN 8000   
        WHEN `IDSTRY_TYPE` = 'Manufacturing.' 
          AND LEGAL_STRC in ('PROF', 'SOLE', 'PTNR')
          THEN 41000
        ELSE null -- not applicable 
      END AS BR6_DLY_CLEAN_CR_THRSH
    , BR6_DLY_CLEAN_CR_AMT
    , BR6_DLY_CLEAN_DR_AMT
    , CASE 
        WHEN COALESCE(BR6_DLY_CLEAN_DR_AMT, 0) >0 
        AND COALESCE(BR6_DLY_CLEAN_DR_AMT, 0) >0 
          THEN ROUND(BR6_DLY_CLEAN_DR_AMT/BR6_DLY_CLEAN_CR_AMT, 2)
        ELSE NULL 
      END AS BR6_DLY_CLEAN_DR_CR_RATIO
    , BR8_DLY_CLEAN_CR_AMT
    , CASE 
        WHEN `ORG_SIZE` = 'MC' 
        AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
          THEN 25000 
        WHEN ORG_SIZE = 'MI' 
        AND LEGAL_STRC in ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
          THEN 50000 
        ELSE NULL --NOT APPLICABLE 
      END AS BR10_DLY_CLEAN_CR_THRSH
    , BR10_DLY_CLEAN_CR_AMT
    , BR10_DLY_CLEAN_DR_AMT
    , CASE 
        WHEN COALESCE(BR10_DLY_CLEAN_DR_AMT, 0) > 0 
        AND COALESCE(BR10_DLY_CLEAN_DR_AMT, 0) > 0 
          THEN ROUND(BR10_DLY_CLEAN_DR_AMT/BR10_DLY_CLEAN_CR_AMT, 2)
        ELSE NULL 
      END AS BR10_DLY_CLEAN_DR_CR_RATIO
  FROM 
    (
    SELECT 
        cal_dt
      ,txn_dt
      , gcif 
      , ucif 
      , wrkf_id
      , acct_num
      , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) as DLY_CR_AMT
      , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) as DLY_CR_CNT
      , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) as DLY_DR_AMT
      , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) as DLY_DR_CNT
      , SUM
        (
          CASE 
            WHEN dr_cr_ind = 'C' 
              AND SMALL_TXN_IND = 1 
              AND SENS_GMBL_MAN_IND = 1 
              AND SENS_LEGAL_GMBL_MAN_CNTPTY_IND = 0 
              AND txn_cat in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT')
                THEN 1 
            ELSE 0 
          END
        ) AS DLY_SMALL_GMBL_CR_CNT
      , COLLECT_SET(sens_gmbl_kywd) AS sens_gmbl_kywd_LIST
      , SUM
        (
          CASE 
            WHEN dr_cr_ind = 'C' 
            AND `intrnl_tfr_desc_ind` = 0 
            AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
              THEN amt
            ELSE 0 
          END 
        ) AS BR6_DLY_CLEAN_CR_AMT
      , SUM 
        (
          CASE WHEN dr_cr_ind = 'D' 
          AND `intrnl_tfr_desc_ind` = 0 
          AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
            THEN amt 
          ELSE 0 
          END
        ) AS BR6_DLY_CLEAN_DR_AMT
      , SUM
        (
          CASE WHEN dr_cr_ind = 'C' 
            AND NEW_ACCT_CR_TXN_CAT_INCL_IND = 1  
            THEN AMT
          ELSE 0 
          END 
        ) AS BR8_DLY_CLEAN_CR_AMT
      ,SUM 
        (
          CASE
            WHEN dr_cr_ind = 'C' 
            AND STATUTORY_PAY_IND = 0 
            AND QR_CASH_IND = 0
            AND AMANAH_SAHAM_IND = 0 
              THEN AMT
            ELSE 0 
          END 
        ) AS BR10_DLY_CLEAN_CR_AMT
      ,SUM
        (
          CASE 
            WHEN dr_cr_ind = 'D' 
            AND STATUTORY_PAY_IND = 0
            AND QR_CASH_IND = 0
            AND AMANAH_SAHAM_IND = 0 
            AND UTIL_DR_IND = 0 
            AND BR10_DR_TXN_CAT_INCL_IND = 1
              THEN AMT 
            ELSE 0 
          END 
        ) AS BR10_DLY_CLEAN_DR_AMT
  
    FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND REVERSAL_IND = 0 
      AND MONETARY_TXN_IND = 1 
      -- AND TXN_PRD_LBL = 'CUR_12_MO'
    GROUP BY 
      cal_dt
      , txn_dt
      , gcif 
      , ucif 
      , wrkf_id
      , acct_num
  ) DV_TXN
      
  -- FROM
  -- (
  --     SELECT
  --         cal_dt
  --         , gcif
  --         , ucif
  --         , wrkf_id
  --         , acct_num
  --         , acct_sub_type
  --     FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
  --     WHERE year = '${pipeline_run_year}'
  --     AND month = '${pipeline_run_month}'
  --     AND day = '${pipeline_run_day}'
  -- ) cust_acct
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
  ON dv_txn.ucif = cust.ucif
  
 -- LEFT JOIN 
 -- (
 --   SELECT 
 --     chnl
 --     , acct_num
 --     , txn_dt
 --     , rview_mo
 --     , SUM(CASE WHEN dr_cr_ind = 'C' THEN AMT ELSE 0 END) as DLY_CR_AMT
 --     , SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END) as DLY_CR_CNT
 --     , SUM(CASE WHEN dr_cr_ind = 'D' THEN AMT ELSE 0 END) as DLY_DR_AMT
 --     , SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END) as DLY_DR_CNT
 --     , SUM
 --       (
 --         CASE 
 --           WHEN dr_cr_ind = 'C' 
 --             AND SMALL_TXN_IND = 1 
 --             AND SENS_GMBL_MAN_IND = 1 
 --             AND SENS_LEGAL_GMBL_MAN_CNTPTY_IND = 0 
 --             AND txn_cat in ('TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C', 'FUND TRANSFER TO A/C','CASH DEPOSIT', 'CDM CASH DEPOSIT')
 --               THEN 1 
 --           ELSE 0 
 --         END
 --       ) AS DLY_SMALL_GMBL_CR_CNT
 --     , COLLECT_SET(sens_gmbl_kywd) AS sens_gmbl_kywd_LIST
 --     , SUM
 --       (
 --         CASE 
 --           WHEN dr_cr_ind = 'C' 
 --           AND `intrnl_tfr_desc_ind` = 0 
 --           AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
 --             THEN amt
 --           ELSE 0 
 --         END 
 --       ) AS BR6_DLY_CLEAN_CR_AMT
 --     , SUM 
 --       (
 --         CASE WHEN dr_cr_ind = 'D' 
 --         AND `intrnl_tfr_desc_ind` = 0 
 --         AND PASSTHROUGH_TXN_CAT_INCL_IND = 1 
 --           THEN amt 
 --         ELSE 0 
 --         END
 --       ) AS BR6_DLY_CLEAN_DR_AMT
 --     , SUM
 --       (
 --         CASE WHEN dr_cr_ind = 'C' 
 --           AND NEW_ACCT_CR_TXN_CAT_INCL_IND = 1  
 --           THEN AMT
 --         ELSE 0 
 --         END 
 --       ) AS BR8_DLY_CLEAN_CR_AMT
 --     ,SUM 
 --       (
 --         CASE
 --           WHEN dr_cr_ind = 'C' 
 --           AND STATUTORY_PAY_IND = 0 
 --           AND QR_CASH_IND = 0
 --           AND AMANAH_SAHAM_IND = 0 
 --             THEN AMT
 --           ELSE 0 
 --         END 
 --       ) AS BR10_DLY_CLEAN_CR_AMT
 --     ,SUM
 --       (
 --         CASE 
 --           WHEN dr_cr_ind = 'D' 
 --           AND STATUTORY_PAY_IND = 0
 --           AND QR_CASH_IND = 0
 --           AND AMANAH_SAHAM_IND = 0 
 --           AND UTIL_DR_IND = 0 
 --           AND BR10_DR_TXN_CAT_INCL_IND = 1
 --             THEN AMT 
 --           ELSE 0 
 --         END 
 --       ) AS BR10_DLY_CLEAN_DR_AMT
 -- 
 --   FROM dataiku_db.AAR_ENTITIES_ENT_DV_TXN_DTL
 --   WHERE year = '${pipeline_run_year}'
 --     AND month = '${pipeline_run_month}'
 --     AND day = '${pipeline_run_day}'
 --     AND REVERSAL_IND = 0 
 --     AND MONETARY_TXN_IND = 1 
 --     AND TXN_PRD_LBL = 'CUR_12_MO'
 --   GROUP BY 
 --     txn_dt 
 --     , chnl
 --     , acct_num
 --     , rview_mo
 -- ) DV_TXN
 -- ON cust_acct.acct_num = DV_TXN.acct_num
) a
;
