SELECT 
    a.acct_num
    , a.gcif
    , a.domestic_no_monthly_outlier_ind
FROM 
(
    SELECT 
        acct_num
        , gcif
        , CASE WHEN MIN(consistent_domestic_monthly_txn_ind) = 1 THEN 1 ELSE 0 END AS domestic_no_monthly_outlier_ind
    FROM 
    (
        SELECT 
            a.acct_num
            , a.rview_mo
            , a.gcif
            , a.tot_mo_cr_amt
            , a.tot_mo_dr_amt
            , b.domestic_cr_mo_txn_amt_threshold
            , b.domestic_dr_mo_txn_amt_threshold
            , CASE 
                 WHEN (a.tot_mo_cr_amt <= b.domestic_cr_mo_txn_amt_threshold
                   AND a.tot_mo_dr_amt <= b.domestic_dr_mo_txn_amt_threshold)
                     THEN 1
                 ELSE 0 
             END AS consistent_domestic_monthly_txn_ind
        FROM 
        (
            SELECT 
                acct_num
                , gcif
                , rview_mo
                , tot_mo_cr_amt
                , tot_mo_dr_amt
           FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_sum a 
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
        ) a 
        LEFT JOIN 
        (
            SELECT 
                acct_num
                , domestic_cr_mo_txn_amt_threshold
                , domestic_dr_mo_txn_amt_threshold
            FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_threshold_acctlevel b 
            WHERE year = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day = '${pipeline_run_day}'
    
        ) b 
        ON CAST(a.acct_num as bigint) = CAST(b.acct_num as bigint) 
    ) a1 
    GROUP BY 
        acct_num
        , gcif
) a 
;
