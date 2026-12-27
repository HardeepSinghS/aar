
INSERT OVERWRITE TABLE getObjectName("L","ent_cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
WITH experian_info AS (
    SELECT
        base_table.ucif_str AS ucif,
        TO_DATE(base_table.incorp_dt) AS incorp_dt,
        TO_DATE(base_table.expiry_dt) AS expiry_dt,
        TO_DATE(base_table.update_dt) AS update_dt,
        CAST(base_table.status AS STRING) AS status,
        CAST(base_table.nature_of_business AS STRING) AS nature_of_business,
        CAST(b.n_directors AS INT) AS n_directors,
        CAST(b.sole_director_id AS STRING) AS sole_director_id,
        CAST(c.shareholder_id AS STRING) AS shareholder_id,
        CAST(c.shareholder_shares_perc AS DECIMAL(10,2)) AS shareholder_shares_perc,
        TO_DATE(d.financial_year_end) AS financial_year_end,
        CAST(d.revenue AS DECIMAL(20,2)) AS revenue,
        CAST(d.paidup_capital AS DECIMAL(20,2)) AS paidup_capital,
        CAST(
            CASE
                WHEN c.shareholder_shares_perc = 100 THEN 1
                ELSE 0
            END AS TINYINT
        ) AS single_cp_ind
    FROM
    (
        SELECT
            ucif_str,
            incorp_dt,
            CAST(NULL AS DATE) AS expiry_dt,
            update_dt,
            status,
            nature_of_business
        FROM
        (
            SELECT
                LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
                date_incorporated AS incorp_dt,
                update_date AS update_dt,
                status,
                nature_of_business,
                ROW_NUMBER() OVER (
                    PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
                    ORDER BY year DESC, LPAD(month, 2, '0') DESC, LPAD(day, 2, '0') DESC
                ) AS rnk
            FROM getObjectName("L","si943006_cddc_info_company","BDC_Hive.my_eprd_tb_si","D","HIVE")
            WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0')) <= '{REDW_3B.VAR_HDFS_Business_Date_STD}'
        ) company_info
        WHERE rnk = 1

        UNION ALL

        SELECT
            ucif_str,
            incorp_dt,
            expiry_dt,
            update_dt,
            status,
            nature_of_business
        FROM
        (
            SELECT
                LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
                registration_date AS incorp_dt,
                expiry_date AS expiry_dt,
                update_date AS update_dt,
                status,
                nature_of_business,
                ROW_NUMBER() OVER (
                    PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
                    ORDER BY year DESC, LPAD(month, 2, '0') DESC, LPAD(day, 2, '0') DESC
                ) AS rnk
            FROM getObjectName("L","si943010_cddc_info_business","BDC_Hive.my_eprd_tb_si","D","HIVE")
            WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0')) <= '{REDW_3B.VAR_HDFS_Business_Date_STD}'
        ) business_info
        WHERE rnk = 1
    ) base_table
    LEFT JOIN
    (
        SELECT
            ucif_str,
            COUNT(*) AS n_directors,
            CASE WHEN COUNT(*) = 1 THEN MAX(officer_name) END AS sole_director_name,
            CASE WHEN COUNT(*) = 1 THEN MAX(officer_id) END AS sole_director_id
        FROM
        (
            SELECT
                ucif_str,
                officer_name,
                officer_id,
                ROW_NUMBER() OVER (
                    PARTITION BY ucif_str, COALESCE(officer_id, officer_name)
                    ORDER BY officer_name
                ) AS officer_rnk
            FROM
            (
                SELECT
                    LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
                    officer_name,
                    COALESCE(NULLIF(TRIM(officer_nric), ''), officer_old_ic) AS officer_id,
                    DENSE_RANK() OVER (
                        PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
                        ORDER BY year DESC, LPAD(month, 2, '0') DESC, LPAD(day, 2, '0') DESC
                    ) AS part_rnk
                FROM getObjectName("L","si943007_cddc_officer_company","BDC_Hive.my_eprd_tb_si","D","HIVE")
                WHERE UPPER(TRIM(officer_position)) = 'DIRECTOR'
                  AND CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0')) <= '{REDW_3B.VAR_HDFS_Business_Date_STD}'
            ) b_latest_part
            WHERE part_rnk = 1
        ) b_dedup
        WHERE officer_rnk = 1
        GROUP BY ucif_str
    ) b
        ON base_table.ucif_str = b.ucif_str
    LEFT JOIN
    (
        SELECT
            ucif_str,
            director_shareholder_name,
            shareholder_id,
            shareholder_shares_perc
        FROM
        (
            SELECT
                ucif_str,
                director_shareholder_name,
                shareholder_id,
                shareholder_shares_perc,
                ROW_NUMBER() OVER (
                    PARTITION BY ucif_str, COALESCE(shareholder_id, director_shareholder_name)
                    ORDER BY shareholder_shares_perc DESC
                ) AS sh_rnk
            FROM
            (
                SELECT
                    LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
                    shareholder_name AS director_shareholder_name,
                    COALESCE(NULLIF(TRIM(shareholder_nric), ''), shareholder_old_ic) AS shareholder_id,
                    perc_of_shares AS shareholder_shares_perc,
                    DENSE_RANK() OVER (
                        PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
                        ORDER BY year DESC, LPAD(month, 2, '0') DESC, LPAD(day, 2, '0') DESC
                    ) AS part_rnk
                FROM getObjectName("L","si943008_cddc_shareholder_company","BDC_Hive.my_eprd_tb_si","D","HIVE")
                WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0')) <= '{REDW_3B.VAR_HDFS_Business_Date_STD}'
            ) c_latest_part
            WHERE part_rnk = 1
        ) c_dedup
        WHERE sh_rnk = 1
    ) c
        ON b.ucif_str = c.ucif_str
       AND b.sole_director_id = c.shareholder_id
    LEFT JOIN
    (
        SELECT
            ucif_str,
            financial_year_end,
            revenue,
            paidup_capital
        FROM
        (
            SELECT
                LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif_str,
                financial_year_end,
                revenue,
                paidup_capital,
                ROW_NUMBER() OVER (
                    PARTITION BY LPAD(CAST(v_ucif_id AS STRING), 16, '0')
                    ORDER BY financial_year_end DESC, year DESC, LPAD(month, 2, '0') DESC, LPAD(day, 2, '0') DESC
                ) AS rnk
            FROM getObjectName("L","si943009_cddc_financial_company","BDC_Hive.my_eprd_tb_si","D","HIVE")
            WHERE financial_year_end IS NOT NULL
              AND CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0')) <= '{REDW_3B.VAR_HDFS_Business_Date_STD}'
        ) d1
        WHERE rnk = 1
    ) d
        ON base_table.ucif_str = d.ucif_str
)
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(manual_gcif.tran_start_dt AS DATE) txn_strt_dt,
    CAST(manual_gcif.tran_end_dt AS DATE) txn_end_dt,
    CONCAT_WS(
        ' - ',
        CAST(manual_gcif.tran_start_dt AS STRING),
        CAST(manual_gcif.tran_end_dt AS STRING)
    ) AS rview_prd,
    CAST(ADD_MONTHS(CAST(manual_gcif.tran_start_dt AS DATE), -12) AS DATE) prior_12m_strt_dt,
    CAST(DATE_SUB(CAST(manual_gcif.tran_start_dt AS DATE), 1) AS DATE) prior_12m_end_dt,
    CAST(manual_gcif.gcif AS STRING) gcif,
    CAST(COALESCE(party_local.v_ucif_id, manual_gcif.v_ucif_id_raw) AS BIGINT) ucif,
    CAST(cust.cust_id AS STRING) cust_id,
    CAST(party_global.name AS STRING) nm,
    CAST(manual_gcif.v_party_class AS STRING) v_prty_clas,
    CAST(manual_gcif.workflow_id AS STRING) wrkf_id,
    CAST(manual_gcif.v_workflow_type AS STRING) v_wrkf_type,
    CAST(manual_gcif.workflow_create_dt AS DATE) wrkf_crt_dt,
    CAST(party_local.v_industry_code AS STRING) v_industr_cd,
    CAST(industry.v_industry_desc AS STRING) v_industry_desc,
    CAST(industry_type.industry_type AS STRING) industry_type,
    CAST(party_local.v_final_al AS STRING) v_final_al,
    CAST(party_global.v_legal_structure AS STRING) v_legal_structure,
    CAST(corp_profile.v_org_size AS STRING) v_org_size,
    (TO_DATE(COALESCE(experian.incorp_dt, party_global.d_incorporation_date))) incorp_dt,
    (TO_DATE(experian.expiry_dt)) expiry_dt,
    (TO_DATE(experian.update_dt)) update_dt,
    CAST(experian.status AS STRING) status,
    CAST(experian.nature_of_business AS STRING) nature_of_business,
    (TO_DATE(experian.financial_year_end)) financial_year_end,
    CAST(COALESCE(experian.revenue, financials.n_annual_sales_turnover) AS DECIMAL(20,2)) annual_sales_turnover,
    CAST(COALESCE(experian.paidup_capital, financials.n_paid_up_capital) AS DECIMAL(20,2)) paidup_capital,
    CAST(COALESCE(experian.n_directors, party_relationship.n_directors) AS INT) n_directors,
    CAST(
        CASE
            WHEN COALESCE(experian.single_cp_ind, 0) = 1
              OR COALESCE(party_relationship.redw_single_cp_ind, 0) = 1
                THEN 1
            ELSE 0
        END AS TINYINT
    ) single_cp_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_CUST_PRFL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT DISTINCT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS ucif,
        v_ucif_id AS v_ucif_id_raw,
        LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS gcif,
        v_party_class,
        workflow_id,
        v_workflow_type,
        workflow_create_dt,
        tran_start_dt,
        tran_end_dt
    FROM getObjectName("L","si943002_cddc_aar_case_gcif","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND UPPER(TRIM(v_party_class)) = 'O'
) manual_gcif

LEFT JOIN
(
    SELECT
        LPAD(CAST(party_global.v_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        party_global.v_regd_party_name AS name,
        party_global.v_legal_structure,
        party_global.d_incorporation_date
    FROM getObjectName("L","si553014_trt_party_global","BDC_Hive.sg_eprd_tb_si","D","HIVE") party_global
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) party_global
    ON manual_gcif.ucif = party_global.v_ucif_id

LEFT JOIN
(
    SELECT
        LPAD(CAST(party_local.v_ucif_id AS STRING), 16, '0') AS v_ucif_id_padded,
        party_local.v_ucif_id,
        party_local.d_last_review_date,
        party_local.v_industry_code,
        party_local.v_final_al
    FROM getObjectName("L","si553016_trt_party_local","BDC_Hive.sg_eprd_tb_si","D","HIVE") party_local
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) party_local
    ON manual_gcif.ucif = party_local.v_ucif_id_padded

LEFT JOIN
(
    SELECT
        cust_id,
        gcif
    FROM
    (
        SELECT
            cust_id,
            LPAD(CAST(gcif AS STRING), 9, '0') AS gcif,
            ROW_NUMBER() OVER (
                PARTITION BY LPAD(CAST(gcif AS STRING), 9, '0')
                ORDER BY me_dt DESC
            ) AS rn
        FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
        WHERE me_dt <= TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')
    ) cust_latest
    WHERE rn = 1
) cust
    ON manual_gcif.gcif = cust.gcif

LEFT JOIN
(
    SELECT
        v_industry_desc,
        v_industry_code
    FROM getObjectName("L","si553048_trt_industry","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) industry
    ON party_local.v_industry_code = industry.v_industry_code

LEFT JOIN
(
    SELECT DISTINCT
        v_industry_code,
        industry_type
    FROM getObjectName("L","si943013_ref_cddc_industry_type","BDC_Hive.my_eprd_tb_si","D","HIVE")
) industry_type
    ON industry_type.v_industry_code = party_local.v_industry_code

LEFT JOIN
(
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        v_org_size
    FROM getObjectName("L","si553004_trt_party_corp_profile","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) corp_profile
    ON manual_gcif.ucif = corp_profile.v_ucif_id

LEFT JOIN experian_info experian
    ON manual_gcif.ucif = experian.ucif

LEFT JOIN
(
    SELECT
        LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        n_annual_sales_turnover,
        n_paid_up_capital
    FROM getObjectName("L","si553013_trt_party_financials","BDC_Hive.sg_eprd_tb_si","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) financials
    ON manual_gcif.ucif = financials.v_ucif_id

LEFT JOIN
(
    SELECT
        LPAD(CAST(a.v_prim_pty_ucif_id AS STRING), 16, '0') AS v_ucif_id,
        a.n_directors,
        a.sole_director_ucif_id,
        b.all_positions AS sole_director_positions,
        CASE
            WHEN sort_array(b.all_positions) = array('AUSG', 'EXDR', 'UBOS')
                THEN 1
            ELSE 0
        END AS redw_single_cp_ind
    FROM
    (
        SELECT
            v_prim_pty_ucif_id,
            COUNT(DISTINCT v_sec_pty_ucif_id) AS n_directors,
            CASE
                WHEN COUNT(DISTINCT v_sec_pty_ucif_id) = 1
                    THEN MAX(v_sec_pty_ucif_id)
                ELSE NULL
            END AS sole_director_ucif_id
        FROM getObjectName("L","si553017_trt_party_party_relationship","BDC_Hive.sg_eprd_tb_si","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND v_relation_type_cd = 'EXDR'
        GROUP BY v_prim_pty_ucif_id
    ) a
    LEFT JOIN
    (
        SELECT
            v_prim_pty_ucif_id,
            v_sec_pty_ucif_id,
            COLLECT_SET(v_relation_type_cd) AS all_positions
        FROM getObjectName("L","si553017_trt_party_party_relationship","BDC_Hive.sg_eprd_tb_si","D","HIVE")
        WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
          AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
          AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        GROUP BY v_prim_pty_ucif_id, v_sec_pty_ucif_id
    ) b
        ON a.v_prim_pty_ucif_id = b.v_prim_pty_ucif_id
       AND a.sole_director_ucif_id = b.v_sec_pty_ucif_id
) party_relationship
    ON manual_gcif.ucif = party_relationship.v_ucif_id
;
