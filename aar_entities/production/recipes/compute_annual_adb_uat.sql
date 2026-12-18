SELECT 

     b."txn_strt_dt"
    , b."txn_end_dt"
    , b."acct_num"
    , b."acct_id"
    , a.acct_id as acct_id_acct_bal
    , AVG(a.AVG_BAL_OUT_GLOBL_AMT) as avg_annual_adb
    , COUNT(*) as n_months_data
    , b."acct_opnd_dt"
    , b."acct_clsd_dt"
FROM MY_EPRD2_VR_CDM.MO_ACCT_BAL a
INNER JOIN "MY_EPRD_TB_DATAIKU_DB"."AAR_ENTITIES_review_acct_uat_teradata" b 
    ON a.acct_id = b.acct_id 
WHERE a.me_dt BETWEEN '${fcc_txn_start_date}' AND '${fcc_txn_end_date}'
GROUP BY 

    b."txn_strt_dt"
    , b."txn_end_dt"
    , b."acct_num"
    , b."acct_id"
    , a.acct_id
    , b."acct_opnd_dt"
    , b."acct_clsd_dt"
; 
