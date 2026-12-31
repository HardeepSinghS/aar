SELECT
    cal_Dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    --,  acct.acct_opnd_dt
    -- , acct.acct_age_days
    , rview_mo
    , txn_prd_lbl
    , SUM(CASE WHEN dr_cr_ind = 'D' THEN amt ELSE 0 END) AS mo_dr_amt
    , SUM(CASE WHEN dr_cr_ind = 'C' THEN amt ELSE 0 END) AS mo_cr_amt
FROM
(
    SELECT
        txn.cal_dt
        , txn.ucif
        , txn.gcif 
        , txn.wrkf_id
        , txn.acct_num
        , txn.rview_mo
        , txn.txn_prd_lbl
        , txn.dr_cr_ind
        , txn.amt
        , CASE
             WHEN remt.acct_num IS NULL THEN 1
             ELSE 0
          END AS dom_txn_ind
    FROM
    (
        SELECT
            cal_dt
            , ucif
            , gcif 
            , wrkf_id
            , acct_num
            , rview_mo
            , txn_prd_lbl
            , remt_join_key
            , dr_cr_ind
            , amt
        FROM `dataiku_db`.`aar_entities_ent_dv_txn_dtl`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
        AND REVERSAL_IND = 0 
        AND MONETARY_TXN_IND = 1 
    ) txn
    LEFT JOIN
    (
        SELECT DISTINCT
            acct_num
            , transaction_ref
        FROM `dataiku_db`.`aar_entities_ent_remt_txn_dtl`
        WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
    ) remt
    ON txn.remt_join_key = remt.transaction_ref
) txn
WHERE txn.dom_txn_ind = 1      
GROUP BY
     cal_Dt
    , wrkf_id
    , gcif
    , ucif
    , acct_num
    , rview_mo
    , txn_prd_lbl
;
