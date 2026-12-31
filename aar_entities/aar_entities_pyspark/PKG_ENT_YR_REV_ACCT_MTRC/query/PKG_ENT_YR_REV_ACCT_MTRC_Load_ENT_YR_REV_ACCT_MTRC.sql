WITH yr_agg AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        idstry_type,
        legal_strc,
        org_size,
        SUM(tot_mo_cr_amt)              AS tot_yrly_cr_amt,
        SUM(tot_mo_dr_amt)              AS tot_yrly_dr_amt,
        SUM(tot_mo_cr_cnt)              AS tot_yrly_cr_cnt,
        SUM(tot_mo_dr_cnt)              AS tot_yrly_dr_cnt,
        MAX(tot_mo_cr_amt)              AS max_mo_cr_amt,
        MAX(tot_mo_dr_amt)              AS max_mo_dr_amt,
        SUM(mo_bank_init_amt)           AS yrly_bank_init_amt,
        SUM(mo_non_bank_init_amt)       AS yrly_non_bank_init_amt,
        SUM(fl_1_mo_clean_cr_amt)       AS fl_1_yrly_clean_cr_amt,
        SUM(fl_5_mo_frgn_cr_amt)        AS fl_5_yrly_frgn_cr_amt,
        SUM(fl_6_mo_passthrough_cr_amt) AS fl_6_yrly_clean_cr_amt,
        SUM(fl_6_mo_passthrough_dr_amt) AS fl_6_yrly_clean_dr_amt,
        SUM(fl_7_mo_sngl_cp_cr_amt)     AS fl_7_yrly_clean_cr_amt,
        SUM(mo_cash_wdrw_cnt)           AS fl_10_yrly_cash_wdrw_cnt
    FROM getObjectName("L","ent_mo_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
      AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
      AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        idstry_type,
        legal_strc,
        org_size
)

INSERT OVERWRITE TABLE getObjectName("L","ent_yr_rev_acct_mtrc","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    CAST(cal_dt AS DATE)                             AS cal_dt,
    CAST(gcif AS STRING)                             AS gcif,
    CAST(ucif AS BIGINT)                             AS ucif,
    CAST(wrkf_id AS STRING)                          AS wrkf_id,
    CAST(acct_num AS STRING)                         AS acct_num,
    CAST(idstry_type AS STRING)                      AS idstry_type,
    CAST(legal_strc AS STRING)                       AS legal_strc,
    CAST(org_size AS STRING)                         AS org_size,
    CAST(tot_yrly_cr_amt AS DECIMAL(18,6))           AS tot_yrly_cr_amt,
    CAST(tot_yrly_dr_amt AS DECIMAL(18,6))           AS tot_yrly_dr_amt,
    CAST(tot_yrly_cr_cnt AS INT)                     AS tot_yrly_cr_cnt,
    CAST(tot_yrly_dr_cnt AS INT)                     AS tot_yrly_dr_cnt,
    CAST(max_mo_cr_amt AS DECIMAL(18,6))             AS max_mo_cr_amt,
    CAST(max_mo_dr_amt AS DECIMAL(18,6))             AS max_mo_dr_amt,
    CAST(yrly_bank_init_amt AS DECIMAL(18,6))        AS yrly_bank_init_amt,
    CAST(yrly_non_bank_init_amt AS DECIMAL(18,6))    AS yrly_non_bank_init_amt,
    CAST(fl_1_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_1_yrly_clean_cr_amt,
    CAST(fl_5_yrly_frgn_cr_amt AS DECIMAL(18,6))     AS fl_5_yrly_frgn_cr_amt,
    CAST(
        CASE
            WHEN idstry_type = 'Services & Other Sectors N.E.C'
             AND legal_strc IN ('PROF', 'SOLE', 'PTNR')
                THEN 2880000
            WHEN idstry_type = 'Manufacturing.'
             AND legal_strc IN ('PROF', 'SOLE', 'PTNR')
                THEN 14760000
            ELSE NULL
        END AS DECIMAL(18,6)
    )                                                AS fl_6_yrly_cr_thrsh,
    CAST(fl_6_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_6_yrly_clean_cr_amt,
    CAST(fl_6_yrly_clean_dr_amt AS DECIMAL(18,6))    AS fl_6_yrly_clean_dr_amt,
    CAST(
        CASE
            WHEN COALESCE(fl_6_yrly_clean_cr_amt, 0) > 0
             AND COALESCE(fl_6_yrly_clean_dr_amt, 0) > 0
                THEN ROUND(fl_6_yrly_clean_dr_amt / (CASE WHEN fl_6_yrly_clean_cr_amt = 0 THEN NULL ELSE fl_6_yrly_clean_cr_amt END), 2)
            ELSE NULL
        END AS DECIMAL(18,6)
    )                                                AS fl_6_yrly_clean_cr_dr_ratio,
    CAST(fl_7_yrly_clean_cr_amt AS DECIMAL(18,6))    AS fl_7_yrly_clean_cr_amt,
    CAST(fl_10_yrly_cash_wdrw_cnt AS INT)            AS fl_10_yrly_cash_wdrw_cnt,
    --PROCESS_RELATED_COLUMNS --DO NOT CHANGE
    ('{REDW_3B.VAR_Start_ts}')                                  AS start_ts,
    ('{REDW_3B.VAR_End_ts}')                                    AS end_ts,
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))           AS start_date,
    (TO_DATE('{REDW_3B.VAR_End_Date}'))                         AS end_date,
    '0'                                                         AS record_deleted_flag,
    NULL                                                        AS ctl_id,
    'PKG_ENT_YR_REV_ACCT_MTRC'                                                  AS process_name,
    '{SESS_NO}'                                                 AS process_id,
    NULL                                                        AS update_process_name,
    NULL                                                        AS update_process_id,
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'yyyy') AS year, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'MM')   AS month, --DO NOT CHANGE
    date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}', 'dd')   AS day --DO NOT CHANGE
FROM yr_agg

