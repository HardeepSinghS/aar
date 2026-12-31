-- =====================================================================
-- NON-DOMESTIC CONSISTENCY RULE 1
-- 1 = No new country in current 12 months
-- 0 = New country detected
-- =====================================================================

SELECT
    a.CAL_DT
    , wrkf_id
    , a.GCIF
    , a.UCIF
    , a.ACCT_NUM
    , a.prior_12_mo_cr_ctry
    , a.cur_12_mo_cr_ctry
    , a.prior_12_mo_dr_ctry
    , a.cur_12_mo_dr_ctry
    , COALESCE(cr.credit_country_consistent_ind, 1) AS cr_ctry_cnsty_ind
    , COALESCE(dr.debit_country_consistent_ind, 1) AS dr_ctry_cnsty_ind
    , `estr_raised_ind`
    , UNID_CTRY_IND 
    , CASE
        WHEN COALESCE(cr.credit_country_consistent_ind, 1) = 1
        AND COALESCE(dr.debit_country_consistent_ind, 1) = 1
        AND `rview_dt_list` is not null 
        AND estr_raised_ind = 0
        AND UNID_CTRY_IND = 0
            THEN 1
        ELSE 0
      END AS WHITELIST_FRGN_CTRY_CNSTY_IND
-- ROLL UP AT ACCT_RISK_PRFL 1 only if acct_age_days > than 730 days , COALESCE 730 days CASA account with 1 as no foreign txn 
-- Cannot identify inward country... handle scenario

FROM
(
    -- Create prior/current country lists for Credit and Debit
    SELECT
        CAL_DT
        , wrkf_id
        , GCIF
        , UCIF
        , ACCT_NUM
        , MAX(CASE WHEN TXN_PRD_LBL = 'PRIOR_12_MO' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12_mo_cr_ctry
        , MAX(CASE WHEN TXN_PRD_LBL = 'CUR_12_MO' AND dr_cr_ind = 'C' THEN country_array END) AS cur_12_mo_cr_ctry
        , MAX(CASE WHEN TXN_PRD_LBL = 'PRIOR_12_MO' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12_mo_dr_ctry
        , MAX(CASE WHEN TXN_PRD_LBL = 'CUR_12_MO' AND dr_cr_ind = 'D' THEN country_array END) AS cur_12_mo_dr_ctry
    FROM
    (
        SELECT
            CAL_DT
            , wrkf_id
            , GCIF
            , UCIF
            , ACCT_NUM
            , dr_cr_ind
            , TXN_PRD_LBL
            , COLLECT_SET(ctry_cd) AS country_array
        FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
        WHERE year = '${pipeline_run_year}' 
        AND month = '${pipeline_run_month}' 
        AND day = '${pipeline_run_day}'
        GROUP BY 
             CAL_DT
            , wrkf_id
            , GCIF
            , UCIF
            , ACCT_NUM
            , dr_cr_ind
            , TXN_PRD_LBL -- change to txn_prd_lbl
    ) x
    GROUP BY 
        CAL_DT
        , wrkf_id
        , GCIF
        , UCIF
        , ACCT_NUM
) a


-- Credit / Inward: check current countries exist in prior countries
LEFT JOIN
(
    SELECT
        acct_num
        , CASE
            WHEN SUM(CASE WHEN array_contains(prior_12m_cr_ctry, current_country) THEN 1 ELSE 0 END)
                 = SIZE(current_12m_cr_ctry)
            THEN 1
            ELSE 0
          END AS credit_country_consistent_ind
    FROM
    (
        SELECT
            acct_num
            , MAX(CASE WHEN TXN_PRD_LBL = 'p12m' AND dr_cr_ind = 'C' THEN country_array END) AS prior_12m_cr_ctry
            , MAX(CASE WHEN TXN_PRD_LBL = 'c12m' AND dr_cr_ind = 'C' THEN country_array END) AS current_12m_cr_ctry
        FROM
        (
            SELECT
                acct_num
                , dr_cr_ind
                , TXN_PRD_LBL
                , COLLECT_SET(ctry_cd) AS country_array
            FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
            WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}' 
            AND day = '${pipeline_run_day}'
            GROUP BY acct_num, dr_cr_ind, TXN_PRD_LBL
        ) x
        GROUP BY acct_num
    ) b

    LATERAL VIEW EXPLODE(COALESCE(current_12m_cr_ctry, ARRAY())) e AS current_country

    GROUP BY acct_num, prior_12m_cr_ctry, current_12m_cr_ctry
) cr
    ON a.acct_num = cr.acct_num


-- Debit / Outward: check current countries exist in prior countries
LEFT JOIN
(
    SELECT
        acct_num
        , CASE
            WHEN SUM(CASE WHEN array_contains(prior_12m_dr_ctry, current_country) THEN 1 ELSE 0 END)
                 = SIZE(current_12m_dr_ctry)
            THEN 1
            ELSE 0
          END AS debit_country_consistent_ind
    FROM
    (
        SELECT
            acct_num
            , MAX(CASE WHEN TXN_PRD_LBL = 'p12m' AND dr_cr_ind = 'D' THEN country_array END) AS prior_12m_dr_ctry
            , MAX(CASE WHEN TXN_PRD_LBL = 'c12m' AND dr_cr_ind = 'D' THEN country_array END) AS current_12m_dr_ctry
        FROM
        (
            SELECT
                acct_num
                , dr_cr_ind
                , TXN_PRD_LBL
                , COLLECT_SET(ctry_cd) AS country_array
            FROM dataiku_db.${projectKey}_ent_remt_txn_dtl
            WHERE year = '${pipeline_run_year}' 
            AND month = '${pipeline_run_month}' 
            AND day = '${pipeline_run_day}'
            GROUP BY acct_num, dr_cr_ind, TXN_PRD_LBL
        ) x
        GROUP BY acct_num
    ) c

    LATERAL VIEW EXPLODE(COALESCE(current_12m_dr_ctry, ARRAY())) e AS current_country

    GROUP BY acct_num, prior_12m_dr_ctry, current_12m_dr_ctry
) dr
    ON a.acct_num = dr.acct_num
    
LEFT JOIN 
(
    SELECT *
    FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
    WHERE year = '${pipeline_run_year}' 
    AND month = '${pipeline_run_month}' 
    AND day = '${pipeline_run_day}'
) estr
ON a.gcif = estr.gcif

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
ON a.acct_num = no_cntry_cd.acct_num

;
