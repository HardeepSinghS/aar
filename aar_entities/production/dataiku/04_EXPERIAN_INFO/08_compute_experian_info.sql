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
    FROM dataiku_db.${projectKey}_cddc_info_company

    UNION ALL

    SELECT
        v_ucif_id,
        registration_date AS date_incorporated,
        expiry_date,
        update_date,
        status,
        nature_of_business
    FROM dataiku_db.${projectKey}_cddc_info_business
) base_table
LEFT JOIN
(
    SELECT
        v_ucif_id,
        COUNT(*) AS n_directors,
        CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
        CASE WHEN COUNT(*) = 1 THEN MAX(COALESCE(officer_nric, officer_old_ic)) END AS sole_director_id
    FROM dataiku_db.${projectKey}_cddc_officer_company
    WHERE officer_position = 'DIRECTOR'
    GROUP BY v_ucif_id
) b
    ON base_table.ucif = b.v_ucif_id
LEFT JOIN
(
    SELECT
        v_ucif_id,
        shareholder_name AS director_shareholder_name,
        COALESCE(shareholder_nric, shareholder_old_ic) AS shareholder_id,
        perc_of_shares AS shareholder_shares_perc
    FROM dataiku_db.${projectKey}_cddc_shareholder_company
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
            ROW_NUMBER() OVER (PARTITION BY v_ucif_id ORDER BY financial_year_end DESC) AS rnk
        FROM dataiku_db.${projectKey}_cddc_financial_company
        WHERE financial_year_end IS NOT NULL
    ) d1
    WHERE rnk = 1
) d
    ON base_table.ucif = d.v_ucif_id
;
