SELECT
    cal_dt
    , wrkf_id
    , gcif 
    , ucif 
    , acct_num
    , dr_cr_ind
    , ctry_cd
    , PRIOR_12_MO_CTRY_AMT
    , PRIOR_12_MO_TTL_TXN_AMT
    , PRIOR_12_MO_CTRY_DIST
    , CUR_12_MO_CTRY_AMT
    , CUR_12_MO_TTL_TXN_AMT
    , CUR_12_MO_CTRY_DIST
    , `estr_raised_ind`
    , UNID_CTRY_IND
    , CTRY_DIST_DIFF_PCT

    , CASE 
        WHEN ABS(CTRY_DIST_DIFF_PCT) < 25 
        AND `rview_dt_list` is not null 
        AND estr_raised_ind = 0
        AND UNID_CTRY_IND = 0
            THEN 1 
        ELSE 0 
    END AS WHITELIST_FRGN_CTRY_DIST_CNSTY_IND
FROM
(
    SELECT
        cntry.cal_dt
        , cntry.wrkf_id
        , cntry.gcif 
        , cntry.ucif 
        , cntry.acct_num
        , cntry.dr_cr_ind
        , cntry.ctry_cd
        , cntry.PRIOR_12_MO_CTRY_AMT
        , cntry.PRIOR_12_MO_TTL_TXN_AMT
        , cntry.PRIOR_12_MO_CTRY_DIST
        , cntry.CUR_12_MO_CTRY_AMT
        , cntry.CUR_12_MO_TTL_TXN_AMT
        , cntry.CUR_12_MO_CTRY_DIST

        , ROUND(((CUR_12_MO_CTRY_DIST - PRIOR_12_MO_CTRY_DIST) / (PRIOR_12_MO_CTRY_DIST + 1)) * 100, 2) AS CTRY_DIST_DIFF_PCT
        , `rview_dt_list`
        , estr_raised_ind
        , UNID_CTRY_IND
    FROM
    (
        -- Separate prior and current country distributions
        SELECT
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            -- , rview_prd
            -- , TXN_STRT_DT
            -- , TXN_END_DT
            -- , PRIOR_12M_STRT_DT
            -- , PRIOR_12M_END_DT
            -- , ACCT_OPND_DT
            -- , acct_age_days
            , dr_cr_ind
            , ctry_cd
            , SUM(CASE WHEN txn_prd_lbl = 'PRIOR_12_MO' THEN ttl_txn_amt ELSE 0 END) AS prior_12_mo_ctry_amt
            , MAX(CASE WHEN txn_prd_lbl = 'PRIOR_12_MOvc' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS prior_12_mo_ttl_txn_amt
            , MAX(CASE WHEN txn_prd_lbl = 'PRIOR_12_MO' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS prior_12_mo_ctry_dist
            , SUM(CASE WHEN txn_prd_lbl = 'CUR_12_MO' THEN ttl_txn_amt ELSE 0 END) AS cur_12_mo_ctry_amt
            , MAX(CASE WHEN txn_prd_lbl = 'CUR_12_MO' THEN ttl_txn_amt_acct_ctry_period_level ELSE 0 END) AS cur_12_mo_ttl_txn_amt
            , MAX(CASE WHEN txn_prd_lbl = 'CUR_12_MO' THEN ctry_txn_amt_dist_perc ELSE 0 END) AS cur_12_mo_ctry_dist

        FROM
        (
            -- Calculate each country's distribution within its period
            SELECT
                cal_dt
                , wrkf_id
                , gcif 
                , ucif 
                , acct_num
                , dr_cr_ind
                , ctry_cd
                , txn_prd_lbl
                , ttl_txn_amt
                , SUM(ttl_txn_amt) OVER(PARTITION BY acct_num, txn_prd_lbl, dr_cr_ind) AS ttl_txn_amt_acct_ctry_period_level
                , ROUND(ttl_txn_amt / SUM(ttl_txn_amt) OVER(PARTITION BY acct_num, txn_prd_lbl, dr_cr_ind), 2) * 100 AS ctry_txn_amt_dist_perc
            FROM
            (
                -- Total Credit and Debit amount by account, country and period
                SELECT
                    cal_dt
                    , wrkf_id
                    , gcif 
                    , ucif 
                    , acct_num
                   

                    , dr_cr_ind
                    , ctry_cd
                    , txn_prd_lbl
                    , ROUND(SUM(amt), 2) AS ttl_txn_amt
                FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
                WHERE year = '${pipeline_run_year}' 
                AND month = '${pipeline_run_month}' 
                AND day = '${pipeline_run_day}'
                  AND dr_cr_ind IN ('C', 'D')
                GROUP BY 
                  cal_dt
                    , wrkf_id
                    , gcif 
                    , ucif 
                    , acct_num
                    , dr_cr_ind
                    , ctry_cd
                    , txn_prd_lbl
            ) remt
        ) remt_agg
        GROUP BY 
            cal_dt
            , wrkf_id
            , gcif 
            , ucif 
            , acct_num
            , dr_cr_ind
            , ctry_cd
    ) cntry
    LEFT JOIN 
    (
        SELECT 
            ucif
            , `rview_dt_list`
            , `estr_raised_ind`
        FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
        WHERE year = '${pipeline_run_year}' 
        AND month = '${pipeline_run_month}' 
        AND day = '${pipeline_run_day}'
    ) estr
    ON cntry.ucif = estr.ucif
    LEFT JOIN 
    (
      SELECT 
          acct_num
          
          , CASE
            WHEN ARRAY_CONTAINS(COLLECT_SET(ctry_cd) , 'no_match')
              THEN 1 
          ELSE 0 
        END AS UNID_CTRY_IND
      FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
      WHERE year = '${pipeline_run_year}' 
        AND month = '${pipeline_run_month}' 
        AND day = '${pipeline_run_day}'
      GROUP BY acct_num
    ) no_cntry_cd
    ON cntry.acct_num = no_cntry_cd.acct_num
) b

;
