SELECT 
    "me_dt",
    "ACCT_ID",
    "ME_DT",
    "BUSN_SEGMT_ID",
    "LN_OF_BUS_ID",
    "PROD_ID",
    "CURY_CD",
    "PRMRY_CUST_ID",
    "BAL_OUTST_AMT",
    "BAL_OUTST_GLOBL_AMT",
    "DR_CR_IND",
    "RECORD_DELETED_FLAG"

  FROM "MY_EPRD2_VR_CDM"."MO_ACCT_BAL"
  WHERE me_dt = '${fcc_txn_end_date}' ;
