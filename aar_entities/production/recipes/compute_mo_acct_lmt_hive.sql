SELECT 
    cal_dt
    , acct_id
    , cury_cd
    , shr_lmt_ind
    , prod_id
    , prmry_cust_id
    , CR_LMT_APPR_AMT
    , CR_LMT_APPR_GLOBL_AMT
    , CR_LMT_UTILISED_AMT
    , CR_LMT_UTILISED_GLOBL_AMT
    , RECORD_DELETED_FLAG
FROM MY_EPRD2_VR_CDM.MO_ACCT_LMT
WHERE cal_dt = '${fcc_txn_end_date}'
; 
