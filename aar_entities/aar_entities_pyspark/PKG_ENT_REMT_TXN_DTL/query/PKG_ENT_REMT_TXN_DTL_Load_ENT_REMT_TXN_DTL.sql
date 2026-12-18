
INSERT OVERWRITE TABLE getObjectName("L","ent_remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
-- =====================================================================
-- ENT 24M FOREIGN CASA TXN
-- Logic : any remittance (inward IWTT or outward FTT) = foreign txn
-- Period: prior_12m_strt_dt to txn_end_dt (24 months)
-- =====================================================================
WITH accts AS (
    SELECT
        cal_dt,
        wrkf_id,
        gcif,
        ucif,
        acct_num,
        rview_prd,
        txn_strt_dt,
        txn_end_dt,
        prior_12m_strt_dt,
        prior_12m_end_dt,
        acct_opnd_dt,
        acct_age_days
    FROM getObjectName("L","ent_cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
      AND prod_hldng_type = 'CASA'
      AND acct_incl_ind = 1
      AND MONTHS_BETWEEN(txn_end_dt, acct_opnd_dt) >= 24
),

country_list AS (
    SELECT
        TRIM(country) AS country,
        TRIM(iso2) AS iso2,
        TRIM(iso3) AS iso3,
        TRIM(admin_name) AS admin_name,
        TRIM(city_ascii) AS city_ascii
    FROM getObjectName("L","si943014_ref_fcc_country_list","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE iso2 IS NOT NULL
      AND TRIM(iso2) <> ''
),

inward_filtered AS (
    SELECT
        accts.cal_dt,
        accts.wrkf_id,
        accts.gcif,
        accts.ucif,
        accts.acct_num,
        accts.rview_prd,
        accts.txn_strt_dt,
        accts.txn_end_dt,
        accts.prior_12m_strt_dt,
        accts.prior_12m_end_dt,
        accts.acct_opnd_dt,
        accts.acct_age_days,
        inward.exec_date,
        inward.payref,
        inward.pymtccy,
        inward.pymtamt1myr,
        inward.src_beneacc,
        REGEXP_REPLACE(
            CONCAT_WS(
                ' ',
                NULLIF(TRIM(inward.odrcusadd1), ''),
                NULLIF(TRIM(inward.odrcusadd2), ''),
                NULLIF(TRIM(inward.odrcusadd3), '')
            ),
            '[^A-Za-z0-9/]+',
            ' '
        ) AS odrcusadd_cleaned
    FROM (
        SELECT *
        FROM getObjectName("L","si115004_remt_iwttext","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))
              BETWEEN DATE_FORMAT(
                  ADD_MONTHS(
                      TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'), LPAD('{FCC_DM.VAR_TRAN_START_DT_DD_STD}', 2, '0'))),
                      -12
                  ),
                  'yyyy-MM-dd'
              )
              AND CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'), LPAD('{FCC_DM.VAR_TRAN_END_DT_DD_STD}', 2, '0'))
    ) inward
    INNER JOIN accts
        ON accts.acct_num = CAST(inward.src_beneacc AS STRING)
),

country_match_final AS (
    SELECT
        country_match.odrcusadd_cleaned,
        CASE
            WHEN SIZE(country_match.matched_country_code) = 1 THEN country_match.matched_country_code[0]
            WHEN SIZE(country_match.matched_iso2_priority1) = 1 THEN country_match.matched_iso2_priority1[0]
            WHEN SIZE(country_match.matched_iso2_priority2) = 1 THEN country_match.matched_iso2_priority2[0]
            WHEN SIZE(country_match.matched_iso3_code) = 1 THEN country_match.matched_iso3_code[0]
            WHEN SIZE(country_match.matched_iso2) = 1 THEN country_match.matched_iso2[0]
            WHEN SIZE(country_match.matched_admin_code) = 1 THEN country_match.matched_admin_code[0]
            WHEN SIZE(country_match.matched_city_code) = 1 THEN country_match.matched_city_code[0]
            ELSE NULL
        END AS country_code
    FROM (
        SELECT
            ad.odrcusadd_cleaned,
            COLLECT_SET(b.country) AS matched_country,
            COLLECT_SET(b.iso2) AS matched_country_code,
            COLLECT_SET(c.iso2) AS matched_iso2_priority1,
            COLLECT_SET(d.iso2) AS matched_iso2_priority2,
            COLLECT_SET(e.iso3) AS matched_iso3,
            COLLECT_SET(e.iso2) AS matched_iso3_code,
            COLLECT_SET(f.iso2) AS matched_iso2,
            COLLECT_SET(g.admin_name_cleaned) AS matched_admin,
            COLLECT_SET(g.iso2) AS matched_admin_code,
            COLLECT_SET(h.city_ascii_cleaned) AS matched_city,
            COLLECT_SET(h.iso2) AS matched_city_code
        FROM (
            SELECT DISTINCT odrcusadd_cleaned
            FROM inward_filtered
        ) ad
        LEFT JOIN (
            SELECT country, iso2
            FROM country_list
            GROUP BY country, iso2
        ) b
            ON LOWER(ad.odrcusadd_cleaned) RLIKE CONCAT('(^|\\W)', LOWER(b.country), '(\\W|$)')
        LEFT JOIN (
            SELECT DISTINCT iso2
            FROM country_list
        ) c
            ON TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE CONCAT('/', LOWER(c.iso2), '/')
            OR TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE CONCAT('(^|\\W)', LOWER(c.iso2), '$')
        LEFT JOIN (
            SELECT DISTINCT iso2
            FROM country_list
        ) d
            ON TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE CONCAT('(\\W|$)', LOWER(d.iso2), '/')
            OR TRIM(LOWER(ad.odrcusadd_cleaned)) RLIKE CONCAT('/', LOWER(d.iso2), '(\\W|$)')
        LEFT JOIN (
            SELECT iso2, iso3
            FROM country_list
            GROUP BY iso2, iso3
        ) e
            ON LOWER(ad.odrcusadd_cleaned) RLIKE CONCAT('(^|\\W)', LOWER(e.iso3), '(\\W|$)')
        LEFT JOIN (
            SELECT DISTINCT iso2
            FROM country_list
        ) f
            ON LOWER(ad.odrcusadd_cleaned) RLIKE CONCAT('(^|\\W)', LOWER(f.iso2), '(\\W|$)')
        LEFT JOIN (
            SELECT
                iso2,
                REGEXP_REPLACE(admin_name, '[^A-Za-z0-9]+', '') AS admin_name_cleaned
            FROM country_list
            WHERE LENGTH(REGEXP_REPLACE(COALESCE(admin_name, ''), '[^A-Za-z0-9]+', '')) > 2
            GROUP BY REGEXP_REPLACE(admin_name, '[^A-Za-z0-9]+', ''), iso2
        ) g
            ON LOWER(ad.odrcusadd_cleaned) RLIKE CONCAT('(^|\\W)', LOWER(g.admin_name_cleaned), '(\\W|$)')
        LEFT JOIN (
            SELECT
                iso2,
                REGEXP_REPLACE(city_ascii, '[^A-Za-z0-9]+', '') AS city_ascii_cleaned
            FROM country_list
            WHERE LENGTH(REGEXP_REPLACE(COALESCE(city_ascii, ''), '[^A-Za-z0-9]+', '')) > 3
            GROUP BY REGEXP_REPLACE(city_ascii, '[^A-Za-z0-9]+', ''), iso2
        ) h
            ON LOWER(ad.odrcusadd_cleaned) RLIKE CONCAT('(^|\\W)', LOWER(h.city_ascii_cleaned), '(\\W|$)')
        GROUP BY ad.odrcusadd_cleaned
    ) country_match
),

remt AS (
    SELECT
        inward_filtered.cal_dt,
        inward_filtered.wrkf_id,
        inward_filtered.gcif,
        inward_filtered.ucif,
        inward_filtered.acct_num,
        inward_filtered.rview_prd,
        inward_filtered.txn_strt_dt,
        inward_filtered.txn_end_dt,
        inward_filtered.prior_12m_strt_dt,
        inward_filtered.prior_12m_end_dt,
        inward_filtered.acct_opnd_dt,
        inward_filtered.acct_age_days,
        TO_DATE(inward_filtered.exec_date) AS txn_dt,
        inward_filtered.payref AS txn_ref,
        inward_filtered.pymtccy AS currency,
        inward_filtered.pymtamt1myr AS amt,
        COALESCE(country_match_final.country_code, 'no_match') AS ctry_cd,
        'C' AS dr_cr_ind
    FROM inward_filtered
    LEFT JOIN country_match_final
        ON inward_filtered.odrcusadd_cleaned = country_match_final.odrcusadd_cleaned

    UNION ALL

    SELECT
        accts.cal_dt,
        accts.wrkf_id,
        accts.gcif,
        accts.ucif,
        accts.acct_num,
        accts.rview_prd,
        accts.txn_strt_dt,
        accts.txn_end_dt,
        accts.prior_12m_strt_dt,
        accts.prior_12m_end_dt,
        accts.acct_opnd_dt,
        accts.acct_age_days,
        TO_DATE(outward.wi_trans_date) AS txn_dt,
        outward.tran_ref_no AS txn_ref,
        outward.currency,
        outward.ringgit_amount AS amt,
        COALESCE(outward.dest_country, 'no_match') AS ctry_cd,
        'D' AS dr_cr_ind
    FROM (
        SELECT *
        FROM getObjectName("L","si115002_remt_fttext","BDC_Hive.my_eprd_tb_si","D","HIVE")
        WHERE CONCAT_WS('-', year, LPAD(month, 2, '0'), LPAD(day, 2, '0'))
              BETWEEN DATE_FORMAT(
                  ADD_MONTHS(
                      TO_DATE(CONCAT_WS('-', '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_START_DT_MM_STD}', 2, '0'), LPAD('{FCC_DM.VAR_TRAN_START_DT_DD_STD}', 2, '0'))),
                      -12
                  ),
                  'yyyy-MM-dd'
              )
              AND CONCAT_WS('-', '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}', LPAD('{FCC_DM.VAR_TRAN_END_DT_MM_STD}', 2, '0'), LPAD('{FCC_DM.VAR_TRAN_END_DT_DD_STD}', 2, '0'))
    ) outward
    INNER JOIN accts
        ON CAST(outward.debit_account_no AS STRING) = accts.acct_num
)

SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(remt.wrkf_id AS STRING) wrkf_id,
    CAST(remt.gcif AS STRING) gcif,
    CAST(remt.ucif AS BIGINT) ucif,
    CAST(remt.acct_num AS STRING) acct_num,
    CAST(remt.rview_prd AS STRING) rview_prd,
    (TO_DATE(remt.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(remt.txn_end_dt)) txn_end_dt,
    (TO_DATE(remt.prior_12m_strt_dt)) prior_12m_strt_dt,
    (TO_DATE(remt.prior_12m_end_dt)) prior_12m_end_dt,
    (TO_DATE(remt.acct_opnd_dt)) acct_opnd_dt,
    CAST(remt.acct_age_days AS INT) acct_age_days,
    (TO_DATE(remt.txn_dt)) txn_dt,
    CAST(
        CASE
            WHEN remt.txn_dt BETWEEN remt.prior_12m_strt_dt AND remt.prior_12m_end_dt THEN 'p12m'
            WHEN remt.txn_dt BETWEEN remt.txn_strt_dt AND remt.txn_end_dt THEN 'c12m'
            ELSE NULL
        END AS STRING
    ) period_label,
    CAST(remt.txn_ref AS STRING) txn_ref,
    CAST(remt.currency AS STRING) currency,
    CAST(remt.amt AS DECIMAL(20,2)) amt,
    CAST(remt.ctry_cd AS STRING) ctry_cd,
    CAST(remt.dr_cr_ind AS STRING) dr_cr_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_ENT_REMT_TXN_DTL'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM remt
WHERE remt.txn_dt BETWEEN remt.prior_12m_strt_dt AND remt.txn_end_dt
;
