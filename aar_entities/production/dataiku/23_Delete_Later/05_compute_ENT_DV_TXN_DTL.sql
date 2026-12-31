SELECT 
    cal_dt
    -- , rview_prd
    , rview_mo
    , txn_id
    , txn_dt
    , txn_dttm
    , chnl
    , gcif
    , ucif
    -- , cust_id
    , wrkf_id
    -- , acct_id
    , acct_num
    -- , acct_age_days
    -- , acct_sub_type
    , TRIM(UPPER(regexp_replace(cntpty, '[^a-zA-Z0-9 ]', ''))) as cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amt
    , statutory_pay_ind
    , qr_cash_ind
    , amanah_saham_ind
    , frgn_txn_ind
    , sens_gmbl_man_ind
    , sens_gmbl_kywd
    , sens_legal_gmbl_man_cntpty_ind
    , small_txn_ind
    , bank_init_man_ind
    , bank_init_man_desc
    , reversal_cd
    , reversal_ind
    -- , trans_type_code
    , monetary_txn_ind
    , internal_transfers_desc_ind AS INTRNL_TFR_DESC_IND 
    , passthrough_txn_cat_incl_ind
    , new_acct_cr_txn_cat_incl_ind
    , util_dr_ind
    , br10_dr_txn_cat_incl_ind
    , cash_wdrw_ind
    , cash_dep_ind
    , br1_cr_txn_cat_incl_ind AS ABNML_CR_TXN_CAT_INCL_IND
    , investment_desc_ind AS INV_DESC_IND 
    , remt_join_key
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl_ca`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'


UNION ALL 


SELECT 
    cal_dt
    -- , rview_prd
    , rview_mo
    , txn_id
    , CAST(txn_dt as date) as txn_dt 
    , txn_dttm
    , chnl
    , gcif
    , ucif
   -- , cust_id
    , wrkf_id
    -- , acct_id
    , acct_num
    , TRIM(UPPER(regexp_replace(cntpty, '[^a-zA-Z0-9 ]', ''))) AS cntpty
    , dr_cr_ind
    , txn_cat
    , txn_desc
    , amt
    , statutory_pay_ind
    , qr_cash_ind
    , amanah_saham_ind
    , frgn_txn_ind
    , sens_gmbl_man_ind
    , sens_gmbl_kywd
    , sens_legal_gmbl_man_cntpty_ind
    , small_txn_ind
    , bank_init_man_ind
    , bank_init_man_desc
    , CAST(reversal_cd as int) as reversal_cd
    , reversal_ind
    , monetary_txn_ind
    , internal_transfers_desc_ind AS INTRNL_TFR_DESC_IND 
    , passthrough_txn_cat_incl_ind
    , new_acct_cr_txn_cat_incl_ind
    , util_dr_ind
    , br10_dr_txn_cat_incl_ind
    , cash_wdrw_ind
    , cash_dep_ind
    , br1_cr_txn_cat_incl_ind AS ABNML_CR_TXN_CAT_INCL_IND
    , investment_desc_ind AS INV_DESC_IND 
    , remt_join_key
FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl_sa`
WHERE year = '${pipeline_run_year}'
AND month = '${pipeline_run_month}'
AND day = '${pipeline_run_day}'

;
