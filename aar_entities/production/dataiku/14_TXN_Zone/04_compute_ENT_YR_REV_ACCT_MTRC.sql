SELECT 
  cal_dt
      , gcif 
      , ucif
      , wrkf_id 
      , acct_num 
      , idstry_type
      , legal_strc
      , org_size 
      , TOT_YRLY_CR_AMT
      , TOT_YRLY_DR_AMT
      , TOT_YRLY_CR_CNT
      , TOT_YRLY_DR_CNT
      , MAX_MO_CR_AMT
      , MAX_MO_DR_AMT
      , YRLY_BANK_INIT_AMT
      , YRLY_NON_BANK_INIT_AMT
      , FL_1_YRLY_CLEAN_CR_AMT
      , FL_5_YRLY_FRGN_CR_AMT
      , CASE 
          WHEN idstry_type = 'Services & Other Sectors N.E.C' 
          AND legal_strc in ('PROF', 'SOLE', 'PTNR') 
            THEN 2880000 
          WHEN idstry_type = 'Manufacturing.' 
          AND legal_strc in ('PROF', 'SOLE', 'PTNR') 
            THEN 14760000 
          ELSE NULL 
        END AS FL_6_YRLY_CR_THRSH
      , FL_6_YRLY_CR_AMT
      , FL_6_YRLY_DR_AMT
      , CASE 
          WHEN COALESCE(FL_6_YRLY_CR_AMT, 0) > 0 
          AND COALESCE(FL_6_YRLY_DR_AMT, 0) > 0 
            THEN ROUND(FL_6_YRLY_DR_AMT / FL_6_YRLY_CR_AMT, 2)
          ELSE NULL 
        END AS FL_6_YRLY_CR_DR_RATIO
      , FL_7_YRLY_CR_AMT
      , FL_10_YRLY_CASH_WDRW_CNT
FROM 
(
  SELECT 
      cal_dt
      , gcif 
      , ucif
      , wrkf_id 
      , acct_num 
      , `idstry_type`
      , `legal_strc`
      , `org_size` 
      , SUM(TOT_MO_CR_AMT) AS TOT_YRLY_CR_AMT
      , SUM(TOT_MO_DR_AMT) AS TOT_YRLY_DR_AMT 
      , SUM(tot_mo_cr_cnt) AS TOT_YRLY_CR_CNT
      , SUM(tot_mo_dr_cnt) AS TOT_YRLY_DR_CNT
      , MAX(TOT_MO_CR_AMT) AS MAX_MO_CR_AMT 
      , MAX(TOT_MO_DR_AMT) AS MAX_MO_DR_AMT 
      , SUM(MO_BANK_INIT_AMT) AS YRLY_BANK_INIT_AMT 
      , SUM(MO_NON_BANK_INIT_AMT) AS YRLY_NON_BANK_INIT_AMT
      , SUM(`fl_1_mo_clean_cr_amt`) AS FL_1_YRLY_CLEAN_CR_AMT
      , SUM(`fl_5_mo_frgn_cr_amt`) AS FL_5_YRLY_FRGN_CR_AMT
      , SUM(`fl_6_mo_passthrough_cr_amt`) AS FL_6_YRLY_CR_AMT
      , SUM(`fl_6_mo_passthrough_dr_amt`) AS FL_6_YRLY_DR_AMT
      , SUM(`fl_7_mo_sngl_cp_cr_amt`) AS FL_7_YRLY_CR_AMT
      , SUM(`mo_cash_wdrw_cnt`) AS FL_10_YRLY_CASH_WDRW_CNT
      
  FROM dataiku_db.aar_entities_ENT_MO_REV_ACCT_MTRC a 
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
  GROUP BY 
    cal_dt
    , gcif 
    , ucif
    , wrkf_id 
    , acct_num 
    , idstry_type
    , legal_strc
    , org_size 
) a 
;
