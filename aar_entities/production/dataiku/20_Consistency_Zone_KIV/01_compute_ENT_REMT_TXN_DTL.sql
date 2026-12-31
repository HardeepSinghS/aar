-- =====================================================================
-- ENT 24M FOREIGN CASA TXN
-- Logic : any remittance (inward IWTT or outward FTT) = foreign txn
-- Period: prior_12m_start_dt to txn_end_dt (24 months)
-- =====================================================================

SELECT
    remt.cal_dt
    , remt.wrkf_id
    , remt.gcif
    , remt.ucif
    , remt.acct_num
    , remt.txn_dt
    , CASE
        WHEN remt.txn_dt BETWEEN cust.`PRIOR_12_MO_STRT_DT` AND cust.`PRIOR_12_MO_END_DT` THEN 'PRIOR_12_MO'
        WHEN remt.txn_dt BETWEEN cust.`TXN_STRT_DT` AND cust.`TXN_END_DT`  THEN 'CUR_12_MO'
        ELSE NULL
      END AS TXN_PRD_LBL

    , remt.transaction_ref AS TXN_REF
    , remt.currency AS CURY
    , remt.amt 
    , remt.ctry_cd
    , remt.DR_CR_IND
FROM
(

    SELECT
       cal_dt
        , wrkf_id
        , gcif
        , ucif
        , acct_num
        , TO_DATE(inward_filtered.exec_date) AS txn_dt
        , inward_filtered.payref AS transaction_ref
        , inward_filtered.pymtccy AS currency
        , inward_filtered.pymtamt1myr AS amt
        , COALESCE(country_match_final.country_code, 'no_match') AS CTRY_CD
        , 'C' AS DR_CR_IND
    FROM
    (
        -- B. Inward remittances for accounts under review -- [2]
        SELECT
            accts.cal_dt
            , accts.wrkf_id
            , accts.gcif
            , accts.ucif
            , accts.acct_num
            , inward.exec_date
            , inward.payref
            , inward.pymtccy
            , inward.pymtamt1myr
            , inward.src_beneacc
            , regexp_replace
              (
                    concat_ws
                    (
                        ' '
                        , NULLIF(TRIM(inward.odrcusadd1), ' ')
                        , NULLIF(TRIM(inward.odrcusadd2), ' ')
                        , NULLIF(TRIM(inward.odrcusadd3), ' ')
                    )
                , '[^A-Za-z0-9/]+'
                , ' '
              ) AS odrcusadd_cleaned
        FROM 
        (
            SELECT *
            FROM my_eprd_vr_si.si115004_remt_iwttext 
            WHERE concat_ws('-', year, month, day) 
            BETWEEN '${p12m_fcc_txn_start_date}' AND '${fcc_txn_end_date}'
        ) inward
        INNER JOIN
        (
            SELECT DISTINCT
                cal_dt
                , wrkf_id
                , gcif
                , ucif
                , acct_num
                
            FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND `prod_hldng_type` = 'CASA'
              AND acct_incl_ind = 1
        ) accts
        ON accts.acct_num = inward.src_beneacc
    ) inward_filtered
    -- Get country code from inward address
    LEFT JOIN
    (

        SELECT
            country_match.odrcusadd_cleaned
            , CASE
                WHEN SIZE(country_match.matched_country_code) = 1 THEN country_match.matched_country_code[0]
                WHEN SIZE(country_match.matched_iso2_priority1) = 1 THEN country_match.matched_iso2_priority1[0]
                WHEN SIZE(country_match.matched_iso2_priority2) = 1 THEN country_match.matched_iso2_priority2[0]
                WHEN SIZE(country_match.matched_iso3_code) = 1 THEN country_match.matched_iso3_code[0]
                WHEN SIZE(country_match.matched_iso2) = 1 THEN country_match.matched_iso2[0]
                WHEN SIZE(country_match.matched_admin_code) = 1 THEN country_match.matched_admin_code[0]
                ELSE NULL
              END AS country_code
        FROM
        (
            SELECT
                ad.odrcusadd_cleaned
                , COLLECT_SET(b.country) AS matched_country
                , COLLECT_SET(b.iso2) AS matched_country_code
                , COLLECT_SET(c.iso2) AS matched_iso2_priority1
                , COLLECT_SET(d.iso2) AS matched_iso2_priority2
                , COLLECT_SET(e.iso3) AS matched_iso3
                , COLLECT_SET(e.iso2) AS matched_iso3_code
                , COLLECT_SET(f.iso2) AS matched_iso2
                , COLLECT_SET(g.admin_name_cleaned) AS matched_admin
                , COLLECT_SET(g.iso2) AS matched_admin_code
                , COLLECT_SET(h.city_ascii_cleaned) AS matched_city
                , COLLECT_SET(h.iso2) AS matched_city_code
            FROM
            (
                -- C. Unique cleaned addresses -- [3]
                SELECT DISTINCT
                    regexp_replace
                    (
                        concat_ws
                        (
                            ' '
                            , NULLIF(TRIM(inward.odrcusadd1), ' ')
                            , NULLIF(TRIM(inward.odrcusadd2), ' ')
                            , NULLIF(TRIM(inward.odrcusadd3), ' ')
                        )
                        , '[^A-Za-z0-9/]+'
                        , ' '
                    ) AS odrcusadd_cleaned
                FROM 
                (
                    SELECT *
                    FROM my_eprd_vr_si.si115004_remt_iwttext 
                    WHERE concat_ws('-', year, month, day) 
                        BETWEEN '${p12m_fcc_txn_start_date}' AND '${fcc_txn_end_date}'
                ) inward
                INNER JOIN
                (
                    SELECT 
                        acct_num
                    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
                    WHERE year = '${pipeline_run_year}'
                      AND month = '${pipeline_run_month}'
                      AND day = '${pipeline_run_day}'
                      AND `prod_hldng_type` = 'CASA'
                ) accts
                ON accts.acct_num = inward.src_beneacc
            ) ad

            -- B. Country name
            LEFT JOIN 
            (
                SELECT 
                    country
                    , iso2
                FROM dataiku_db.AAR_ENTITIES_country_list_hive
                GROUP BY 
                    country
                    , iso2
            ) b
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(b.country), '(\\W|$)')

            -- C. ISO2 1st priority
            LEFT JOIN 
            (
                SELECT DISTINCT iso2
                FROM dataiku_db.${projectKey}_country_list_hive
            ) c
            ON TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('/', LOWER(c.iso2), '/')
            OR TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('(^|\\W)', LOWER(c.iso2), '$')

            -- D. ISO2 2nd priority
            LEFT JOIN 
            (
                SELECT DISTINCT iso2
                FROM dataiku_db.${projectKey}_country_list_hive
            ) d
            ON TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('(\\W|$)', LOWER(d.iso2), '/')
            OR TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE concat('/', LOWER(d.iso2), '(\\W|$)')

            -- E. ISO3
            LEFT JOIN 
            (
                SELECT 
                    iso2
                    , iso3
                FROM dataiku_db.${projectKey}_country_list_hive
                GROUP BY 
                    iso2
                    , iso3
            ) e
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(e.iso3), '(\\W|$)')

            -- F. ISO2 normal
            LEFT JOIN 
            (
                SELECT DISTINCT iso2
                FROM dataiku_db.${projectKey}_country_list_hive
            ) f
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(f.iso2), '(\\W|$)')

            -- G. Admin name (state/province)
            LEFT JOIN 
            (
                SELECT iso2, regexp_replace(admin_name, '[^A-Za-z0-9]+', '') AS admin_name_cleaned
                FROM dataiku_db.${projectKey}_country_list_hive
                GROUP BY regexp_replace(admin_name, '[^A-Za-z0-9]+', ''), iso2
            ) g
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(g.admin_name_cleaned), '(\\W|$)')

            -- H. City name (more than 3 characters)
            LEFT JOIN 
            (
                SELECT iso2, regexp_replace(city_ascii, '[^A-Za-z0-9]+', '') AS city_ascii_cleaned
                FROM dataiku_db.${projectKey}_country_list_hive
                WHERE LENGTH(regexp_replace(city_ascii, '[^A-Za-z0-9]+', '')) > 3
                GROUP BY regexp_replace(city_ascii, '[^A-Za-z0-9]+', ''), iso2
            ) h
            ON LOWER(ad.odrcusadd_cleaned) RLIKE concat('(^|\\W)', LOWER(h.city_ascii_cleaned), '(\\W|$)')

            GROUP BY ad.odrcusadd_cleaned
        ) country_match
    ) country_match_final
    ON inward_filtered.odrcusadd_cleaned = country_match_final.odrcusadd_cleaned

    UNION ALL

    SELECT
        accts.cal_dt
        , accts.wrkf_id
        , accts.gcif
        , accts.ucif
        , accts.acct_num
        
        , TO_DATE(outward.wi_trans_date) AS txn_date
        , outward.tran_ref_no AS transaction_ref
        , outward.currency
        , outward.ringgit_amount as amt
        , COALESCE(outward.dest_country, 'no_match') AS CTRY_CD
        , 'D' AS DR_CR_IND

    FROM 
    (
        SELECT *
        FROM my_eprd_vr_si.si115002_remt_fttext outward
        WHERE concat_ws('-', year, month, day) 
        BETWEEN '${p12m_fcc_txn_start_date}' AND '${fcc_txn_end_date}'
    ) outward 

    INNER JOIN
    (
        SELECT DISTINCT
            cal_dt
            , wrkf_id
            , gcif
            , ucif
            , acct_num
            
        FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
        WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND `prod_hldng_type` = 'CASA'
          AND acct_incl_ind = 1
    ) accts
    ON CAST(outward.debit_account_no AS STRING) = accts.acct_num

) remt
LEFT JOIN 
(
    SELECT 
        ucif
        , `PRIOR_12_MO_STRT_DT`
        , `PRIOR_12_MO_END_DT`
        , `TXN_STRT_DT`
        , `TXN_END_DT`
    FROM `dataiku_db`.`aar_entities_cust_prfl_dly_snap`
    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
) cust
ON remt.ucif = cust.ucif
;
