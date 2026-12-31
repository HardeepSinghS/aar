
SELECT
    '${pipeline_run_dt}' as cal_dt
    , base_table.ucif
    , base_table.incorp_dt
    , base_table.expiry_dt
    , base_table.update_dt
    , base_table.status
    , base_table.nature_of_business
    , b.n_directors
    -- , b.sole_director_name
    , b.sole_director_id
    , c.shareholder_id
    , c.shareholder_shares_perc
    , d.financial_year_end
    , d.revenue
    , d.paidup_capital
    , CASE WHEN shareholder_shares_perc = 100 THEN 1 ELSE 0 END AS single_cp_ind
    
FROM
(
    SELECT
        v_ucif_id as ucif, 
        date_incorporated as incorp_dt, 
        NULL  as expiry_dt, 
        update_date as update_dt, 
        status,
        nature_of_business
    FROM 
    (
        SELECT 
            v_ucif_id 
            , date_incorporated
            , update_date
            , status
            , nature_of_business
            , ROW_NUMBER() OVER (PARTITION BY V_UCIF_ID ORDER BY year DESC, month DESC, day DESC) AS RNK
        FROM my_eprd_tb_si.si943006_cddc_info_company
    ) company_info
    WHERE rnk = 1 

    UNION ALL

    SELECT
        v_ucif_id,
        registration_date AS date_incorporated,
        expiry_date,
        update_date,
        status,
        nature_of_business
    FROM 
    (
        SELECT 
            v_ucif_id
            , registration_date
            , expiry_date
            , update_date
            , status
            , nature_of_business
            , ROW_NUMBER() OVER(PARTITION BY v_ucif_id ORDER BY year desc, month DESC, day DESC) as rnk
        FROM `my_eprd_tb_si`.`si943010_cddc_info_business`
    ) business_info
    WHERE rnk = 1 
) base_table
LEFT JOIN
(
    SELECT
        v_ucif_id,
        COUNT(*) AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_id) END AS sole_director_id
    FROM 
    (
        SELECT 
            v_ucif_id
            , officer_name
            , COALESCE(NULLIF(TRIM(officer_nric) ,  ''), officer_old_ic) as officer_id
            , ROW_NUMBER() OVER(PARTITION BY v_ucif_id, COALESCE(NULLIF(TRIM(officer_nric) ,  ''), officer_old_ic) ORDER BY year DESC, month DESC, day DESC) as RNK
        FROM `my_eprd_tb_si`.`si943007_cddc_officer_company` a 
        WHERE officer_position = 'DIRECTOR'
    ) b1
    WHERE rnk = 1 
    GROUP BY v_ucif_id
) b
    ON base_table.ucif = b.v_ucif_id
LEFT JOIN
(
    SELECT 
        v_ucif_id
        , director_shareholder_name
        , shareholder_id
        , shareholder_shares_perc
    FROM 
    (
        SELECT
            v_ucif_id
            , shareholder_name AS director_shareholder_name
            , COALESCE(shareholder_nric, shareholder_old_ic) AS shareholder_id
            , perc_of_shares AS shareholder_shares_perc
            , ROW_NUMBER() OVER(PARTITION BY v_ucif_id, COALESCE(NULLIF(TRIM(shareholder_nric), ''), shareholder_old_ic) ORDER BY year dESC, month DESC, day DESC) AS RNK
        FROM `my_eprd_tb_si`.`si943008_cddc_shareholder_company`
    ) c1
    WHERE rnk = 1 
) c
    ON b.v_ucif_id = c.v_ucif_id
    AND b.sole_director_id = c.shareholder_id
LEFT JOIN
(
    SELECT
        v_ucif_id,
        financial_year_end,
        revenue,
        paidup_capital
    FROM
    (
        SELECT
            v_ucif_id,
            financial_year_end,
            revenue,
            paidup_capital,
            ROW_NUMBER() OVER (PARTITION BY v_ucif_id ORDER BY financial_year_end, year DESC, month DESC, day DESC) AS rnk
        FROM `my_eprd_tb_si`.`si943009_cddc_financial_company`
        WHERE financial_year_end IS NOT NULL
    ) d1
    WHERE rnk = 1
) d
    ON base_table.ucif = d.v_ucif_id
;
