
INSERT OVERWRITE TABLE getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CONCAT_WS(
        ' - ',
        CAST(TRAN_START_DT AS STRING),
        CAST(TRAN_END_DT AS STRING)
    ) AS rview_prd,
    CAST(manual_gcif.gcif AS STRING) gcif,
    CAST(party_local.v_ucif_id as BIGINT) ucif,
    CAST(cust.cust_id AS STRING) cust_id,
    CAST(party_global.name AS STRING) nm,
    (TO_DATE(party_global.dob)) dob,
    CAST(party_global.age AS INT) age, 
    CAST(manual_gcif.v_party_class AS STRING) v_prty_clas,
    CAST(manual_gcif.workflow_id AS STRING) wrkf_id,
    CAST(manual_gcif.v_workflow_type AS STRING) v_wrkf_type,
    CAST(manual_gcif.workflow_create_dt AS DATE) wrkf_crt_dt,
    CAST(manual_gcif.tran_start_dt AS DATE) txn_strt_dt,
    CAST(manual_gcif.tran_end_dt AS DATE) txn_end_dt,
    CAST(income_range.v_income_range_desc AS STRING) incm_rng_desc,
    CAST(party_local.d_last_review_date AS DATE) incm_last_updt,
    CAST(income_range.monthly_salary AS DECIMAL(20,2)) mo_sal,
    CAST(
		CASE
			WHEN income_range.monthly_salary IS NULL THEN 0
			ELSE income_range.monthly_salary * 12
		END AS DECIMAL(20,2)
	) anl_sal,
    CAST(
		CASE
			WHEN income_range.monthly_salary < 20000 THEN 1
			ELSE 0
		END AS TINYINT
	) mo_sal_blw_20k_ind,
    CAST(party_local.ok_income_recency AS TINYINT) incm_recency_ind,
    CAST(occupation.v_occ_desc AS STRING) occp,
    CAST(occupation_sector.v_occ_sector_desc AS STRING) occp_sectr,
    CAST(party_local.v_occ_sector_code AS STRING) occp_sectr_cd,
    CAST(party_local.v_employer_name AS STRING) emplr,
    CAST(employment_type.v_employment_type_desc AS STRING) emp_type,
    CAST(CASE
        WHEN resident_status.v_resident_status_code = 'MM2H' THEN 1
        ELSE 0
    END AS TINYINT) mm2h_ind,
    CAST(profit_margin.profit_margin AS DECIMAL(18,6)) prft_mrgn,
    CAST(occupation.business_occupation_ind AS TINYINT) busn_occp_ind,
    CAST(occupation.student_ind AS TINYINT) stdnt_ind,
    CAST(occupation.housemaker_ind AS TINYINT) housemaker_ind,
    CAST(employment_type.unemployed_ind AS TINYINT) unemployed_ind,
    CAST(CASE
        WHEN occupation.student_ind = 1
         AND party_global.age > 26
        THEN 1
        ELSE 0
    END AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(occupation.managing_director_and_chief_executive_ind AS TINYINT) chief_exec_ind,
    CAST(CASE
        WHEN employment_type.v_employment_type_desc IN (
            'PRIVATE EMPLOYEE',
            'GOVERNMENT EMPLOYEE'
        ) THEN 1
        ELSE 0
    END AS TINYINT) whitelst_salr_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_PRFL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
	SELECT 
		DISTINCT
		LPAD(CAST(v_ucif_id AS STRING), 16, '0') AS UCIF,
		LPAD(CAST(v_cust_cif_id AS STRING), 9, '0') AS GCIF,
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
	) manual_gcif 

	LEFT JOIN (
		SELECT
			LPAD(CAST(party_global.v_ucif_id AS STRING), 16, '0') as v_ucif_id,
			party_global.v_regd_party_name AS name,
			party_global.d_dob AS dob,
			CAST(
				FLOOR(
					MONTHS_BETWEEN(
					    TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'),
						CAST(party_global.d_dob AS DATE)
					) / 12
				) AS INT
			) AS age
		FROM getObjectName("L","si553014_trt_party_global","BDC_Hive.sg_eprd_tb_si","D","HIVE") party_global
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) party_global
		ON manual_gcif.UCIF = party_global.v_ucif_id
    
    LEFT JOIN
    (
		SELECT
			party_local.v_ucif_id,
			party_local.v_employer_name,
			party_local.v_monthly_income_range,
			party_local.d_last_review_date,
			party_local.v_occ_code,
			party_local.v_occ_sector_code,
			party_local.v_employment_type_code,
			party_local.v_resident_status,
		 
			CASE
				WHEN DATEDIFF(
					current_date(),
					party_local.d_last_review_date
				) <= 365
				THEN 1
				ELSE 0
			END AS ok_income_recency

		FROM getObjectName("L","si553016_trt_party_local","BDC_Hive.sg_eprd_tb_si","D","HIVE") party_local
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	)  party_local
		ON  manual_gcif.UCIF = party_local.v_ucif_id
		
	LEFT JOIN (
		SELECT
			cust_id,
			LPAD(gcif, 9, '0') AS gcif
		FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
	) cust
		ON manual_gcif.gcif = cust.gcif

	LEFT JOIN (
		SELECT
			income_range.v_income_range_code,
			income_range.v_income_range_desc,

			CASE
				WHEN income_range.v_income_range_desc IS NULL THEN 0

				WHEN UPPER(income_range.v_income_range_desc) LIKE 'ABOVE RM%'
				THEN CAST(
					REGEXP_REPLACE(
						REGEXP_EXTRACT(
							UPPER(income_range.v_income_range_desc),
							'(\\d[\\d,]*)',
							1
						),
						',',
						''
					) AS INT
				)

				WHEN UPPER(income_range.v_income_range_desc) LIKE '%TO%'
				THEN CAST(
					REGEXP_REPLACE(
						REGEXP_EXTRACT(
							UPPER(income_range.v_income_range_desc),
							'TO RM (\\d[\\d,]*)',
							1
						),
						',',
						''
					) AS INT
				)

				ELSE CAST(
					REGEXP_REPLACE(
						REGEXP_EXTRACT(
							UPPER(income_range.v_income_range_desc),
							'(\\d[\\d,]*)',
							1
						),
						',',
						''
					) AS INT
				)
			END AS monthly_salary

		FROM getObjectName("L","si553047_trt_income_range","BDC_Hive.sg_eprd_tb_si","D","HIVE") income_range
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) income_range
		ON party_local.v_monthly_income_range =
		   income_range.v_income_range_code
       
    LEFT JOIN (
		SELECT
			occupation.v_occ_code,
			occupation.v_occ_desc,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%SOLE-PROPRIETOR%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%DIRECTOR%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSMAN%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSWOMAN%'
				THEN 1
				ELSE 0
			END AS business_occupation_ind,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%SOLE-PROPRIETOR%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%MANAGING DIRECTORS AND CHIEF EXECUTIVES%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSMAN%'
				  OR UPPER(occupation.v_occ_desc) LIKE '%BUSINESSWOMAN%'
				THEN 1
				ELSE 0
			END AS managing_director_and_chief_executive_ind,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%STUDENT%' THEN 1
				ELSE 0
			END AS student_ind,

			CASE
				WHEN UPPER(occupation.v_occ_desc) LIKE '%HOUSEWIFE%' THEN 1
				WHEN UPPER(occupation.v_occ_desc) LIKE '%HOUSEHUSBAND%' THEN 1
				ELSE 0
			END AS housemaker_ind

		FROM getObjectName("L","si553059_trt_occupation","BDC_Hive.sg_eprd_tb_si","D","HIVE") occupation
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) occupation
		ON party_local.v_occ_code = occupation.v_occ_code
		
    LEFT JOIN(
		SELECT
			V_OCC_SEC_CODE,
			PROFIT_MARGIN
		FROM getObjectName("L","si943003_ref_fcc_occ_profit_margin","BDC_Hive.my_eprd_tb_si","D","HIVE")
	) profit_margin
		ON party_local.v_occ_sector_code =
		   profit_margin.V_OCC_SEC_CODE
       
    LEFT JOIN (
        SELECT
			occupation_sector.v_occ_sector_code,
			occupation_sector.v_occ_sector_desc
		FROM getObjectName("L","si553060_trt_occupation_sector","BDC_Hive.sg_eprd_tb_si","D","HIVE") occupation_sector
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) occupation_sector
		ON party_local.v_occ_sector_code =
		   occupation_sector.v_occ_sector_code
		   
    LEFT JOIN (
		SELECT
			employment_type.v_employment_type_code,
			employment_type.v_employment_type_desc,

			CASE
				WHEN UPPER(employment_type.v_employment_type_desc)
					 LIKE '%UNEMPLOYED%'
				THEN 1

				WHEN UPPER(employment_type.v_employment_type_desc)
					 LIKE '%NOT%EMPLOYED%'
				THEN 1

				ELSE 0
			END AS unemployed_ind

		FROM getObjectName("L","si553034_trt_employment_type","BDC_Hive.sg_eprd_tb_si","D","HIVE") employment_type
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) employment_type
		ON party_local.v_employment_type_code =
		   employment_type.v_employment_type_code

	LEFT JOIN (
		SELECT
			resident_status.v_resident_status_code
		FROM getObjectName("L","si553082_trt_resident_status","BDC_Hive.sg_eprd_tb_si","D","HIVE") resident_status
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
	) resident_status
		ON party_local.v_resident_status = resident_status.v_resident_status_code
;