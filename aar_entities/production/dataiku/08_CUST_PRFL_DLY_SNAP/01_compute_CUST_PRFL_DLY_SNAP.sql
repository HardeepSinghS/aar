SELECT
    '${pipeline_run_dt}' AS cal_dt
    , manual_gcif.TRAN_START_DT AS TXN_STRT_DT
    , manual_gcif.TRAN_END_DT AS TXN_END_DT
    , CONCAT_WS(' - ', CAST(TRAN_START_DT AS STRING), CAST(TRAN_END_DT AS STRING)) AS RVIEW_PRD
    -- , TRUNC(ADD_MONTHS(DATE_ADD(manual_gcif.TRAN_START_DT, -1), -11), 'MM') as prior_12_mo_start_dt
    -- , DATE_ADD(manual_gcif.TRAN_START_DT, -1) as prior_12_mo_end_dt
    , manual_gcif.gcif
    , cast(party_local.v_ucif_id as int) AS ucif
    , cust.cust_id
    , party_global.name AS nm

    , manual_gcif.V_PARTY_CLASS AS prty_clas
    , manual_gcif.WORKFLOW_ID AS wrkf_id
    , manual_gcif.V_WORKFLOW_TYPE AS wrkf_type
    , manual_gcif.WORKFLOW_CREATE_DT AS wrkf_crt_dt
    -- Additional entities cols
    , party_local.v_industry_code AS IDSTRY_CD
    , industry.v_industry_desc AS IDSTRY_DESC
    , industry_type.industry_type AS IDSTRY_TYPE
    , party_local.v_final_al AS FINAL_AL
    , party_global.v_legal_structure AS LEGAL_STRC
    , corp_profile.v_org_size AS ORG_SIZE

    , COALESCE(experian.incorp_dt, party_global.d_incorporation_date) as INC_DT
    , experian.expiry_dt AS EXP_DT
    , experian.update_dt AS EXP_DT_UPDT_DT
    , experian.status AS STS
    , experian.nature_of_business AS NOB
    , experian.financial_year_end as FIN_YE
    , COALESCE(experian.revenue, financials.n_annual_sales_turnover) as AST
    , COALESCE(experian.paidup_capital, financials.n_paid_up_capital)  as PAIDUP_CAP
    , COALESCE(experian.n_directors, party_relationship.n_directors) as N_DRCTRS
    -- , experian.sole_director_id
    -- , experian.shareholder_id
    -- , experian.shareholder_shares_perc
    , COALESCE(experian.single_cp_ind, party_relationship.redw_single_cp_ind) AS SNGL_CP_IND
    -- ESTR info
    -- , estr.`last_rview_dt`
    -- , estr.`rview_dt_list`
    -- , estr.`estr_tagging_list`
    -- , estr.`estr_raised_ind`
FROM
(
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS UCIF,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS GCIF,
        V_PARTY_CLASS,
        WORKFLOW_ID,
        V_WORKFLOW_TYPE,
        WORKFLOW_CREATE_DT,
        TRAN_START_DT,
        TRAN_END_DT
    -- SM: Replace with aar_case_gcif later
    FROM dataiku_db.aar_entities_gcif_listing
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'


) manual_gcif

LEFT JOIN
(
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') as v_ucif_id
        , v_regd_party_name AS name
        , v_legal_structure
        , d_incorporation_date
    FROM `sg_eprd_tb_si`.`si553014_trt_party_global`
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) party_global
ON manual_gcif.UCIF = party_global.v_ucif_id

LEFT JOIN
(
    SELECT
        party_local.v_ucif_id
        , party_local.d_last_review_date
        , v_industry_code
        , v_final_al
    FROM `sg_eprd_tb_si`.`si553016_trt_party_local` party_local
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
)  party_local
ON  manual_gcif.UCIF = party_local.v_ucif_id

LEFT JOIN
(
    SELECT
        cust_id,
        LPAD(gcif, 9, '0') AS gcif
    -- FROM `my_eprd_td_hdp_transit`.`cust_mo_snap`
    -- WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    -- AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    -- AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
    -- sm: workaround for UAT
    FROM `dataiku_db`.`aar_entities_cust_mo_snap_hive_uat`

) cust
ON manual_gcif.gcif = cust.gcif

LEFT JOIN
(
    SELECT
        v_industry_desc
        , v_industry_code
    FROM sg_eprd_vr_si.si553048_trt_industry
    WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) industry
ON party_local.v_industry_code = industry.v_industry_code

LEFT JOIN
(
    SELECT
        V_INDUSTRY_CODE
        , industry_type
    FROM `my_eprd_tb_si`.`si943013_ref_cddc_industry_type` ind_type
    INNER JOIN
    (
      SELECT
          MAX(concat_Ws('-', year, LPAD(month, 2 ,'0'), LPAD(day, 2, '0'))) as max_partition
      FROM  `my_eprd_tb_si`.`si943013_ref_cddc_industry_type`
    ) latest
    -- ON concat_Ws('-', ind_type.year, ind_type.month, ind_type.day) = concat_Ws('-', year, month, day)
    ON ind_type.year = SUBSTR(latest.max_partition, 1, 4)
    AND LPAD(ind_type.month, 2, '0') = SUBSTR(latest.max_partition, 6, 2)
    AND LPAD(ind_type.day, 2, '0') = SUBSTR(latest.max_partition, 9, 2)
) industry_type
ON industry_type.v_industry_code = party_local.V_INDUSTRY_CODE

LEFT JOIN
(
    SELECT
        v_ucif_id
        , v_org_size
    fROM sg_eprd_vr_si.si553004_trt_party_corp_profile
     WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) corp_profile
ON manual_gcif.ucif = corp_profile.v_ucif_id

LEFT JOIN
(
    SELECT
        ucif
        , incorp_dt
        , expiry_dt
        , update_dt
        , status
        , nature_of_business
        , n_directors
        , sole_director_id
        , shareholder_id
        , shareholder_shares_perc
        , financial_year_end
        , revenue
        , paidup_capital
        , single_cp_ind
    FROM dataiku_db.${projectKey}_experian_info
    -- SM: Pyspark code to exclude partitioned reading from experian info cte
    WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'
) experian
ON manual_gcif.ucif = experian.ucif

LEFT JOIN
(
    SELECT
        v_ucif_id
        , n_annual_sales_turnover
        , n_paid_up_capital
    fROM sg_eprd_vr_si.si553013_trt_party_financials
     WHERE year = SPLIT('${trt_party_table_day_key}', '-') [0]
    AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
    AND day = SPLIT('${trt_party_table_day_key}', '-') [2]
) financials
ON manual_gcif.ucif = financials.v_ucif_id

LEFT JOIN
(
    SELECT
        a.v_prim_pty_ucif_id as v_ucif_id
        , a.n_directors
        , a.sole_director_ucif_id
        , b.all_positions as sole_director_positions
        , CASE
             WHEN sort_array(all_positions) = array('AUSG', 'EXDR', 'UBOS')
                 THEN 1
             ELSE 0
          END AS redw_single_cp_ind
    FROM
    (
        SELECT
            v_prim_pty_ucif_id
            , count(*) as n_directors
            , CASE
                 WHEN count(*) = 1
                     THEN MAX(v_sec_pty_ucif_id)
                 ELSE null
              END as sole_director_ucif_id
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        AND v_relation_type_cd = 'EXDR'
        GROUP BY v_prim_pty_ucif_id
    ) a
    LEFT JOIN
    (
        SELECT
            v_prim_pty_ucif_id
            , v_sec_pty_ucif_id
            , COLLECT_LIST(v_relation_type_cd) as all_positions
        FROM sg_eprd_vr_si.si553017_trt_party_party_relationship a
        WHERE year = SPLIT('${trt_party_table_day_key}', '-')[0]
        AND month = SPLIT('${trt_party_table_day_key}', '-')[1]
        AND day = SPLIT('${trt_party_table_day_key}', '-')[2]
        GROUP BY v_prim_pty_ucif_id, v_sec_pty_ucif_id
    ) b
    ON a.v_prim_pty_ucif_id = b.v_prim_pty_ucif_id
    AND a.sole_director_ucif_id = b.v_sec_pty_ucif_id
) party_relationship
ON manual_gcif.ucif = party_relationship.v_ucif_id
-- LEFT JOIN
-- (
--     SELECT *
--     FROM `dataiku_db`.`aar_entities_historical_estr_custlvl`
--     WHERE year = '${pipeline_run_year}'
--     AND month = '${pipeline_run_month}'
--     AND day = '${pipeline_run_day}'
-- ) estr
-- ON manual_gcif.ucif = estr.ucif
;
