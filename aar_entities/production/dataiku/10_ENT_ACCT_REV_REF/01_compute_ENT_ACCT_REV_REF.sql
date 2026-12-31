SELECT 
    cal_dt
    , gcif
    , ucif
    , wrkf_id
    , rview_prd
    , acct_id -- for joining with mo_acct_bal & mo_acct_lmt
    , acct_num
    , DATE_FORMAT(me_dt, 'yyyy-MM') AS rview_mo
    , DATE_FORMAT(me_dt, 'yyyy') AS txn_yr -- for joining with mo_acct_bal & mo_acct_lmt
    , DATE_FORMAT(me_dt, 'MM') AS txn_mo -- for joining with mo_acct_bal & mo_acct_lmt
FROM 
(
    SELECT
        cal_dt
        , gcif
        , ucif
        , wrkf_id
        , rview_prd
        , acct_id -- for joining with mo_acct_bal & mo_acct_lmt
        , acct_num
        , ADD_MONTHS(
              TRUNC(CAST(txn_strt_dt AS DATE), 'MM'),
              m.pos
          ) AS me_dt
    FROM
    (
        SELECT
            acct.cal_dt
            , acct.gcif
            , acct.ucif
            , acct.wrkf_id
            , acct.rview_prd
            , acct.acct_id
            , acct.acct_num
            , acct.txn_strt_dt
            , acct.txn_end_dt    
        FROM 
        (
            SELECT *
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
            AND prod_hldng_type = 'CASA'
            AND acct_incl_ind = 1
        ) acct
    ) base
    LATERAL VIEW POSEXPLODE
    (
        SPLIT
        (
            SPACE
            (
                CAST(MONTHS_BETWEEN(
                    TRUNC(CAST(txn_end_dt AS DATE), 'MM'),
                    TRUNC(CAST(txn_strt_dt AS DATE), 'MM')
                ) AS INT)
            )
            , ''
        )
    ) m AS pos, dummy 
) base
;
