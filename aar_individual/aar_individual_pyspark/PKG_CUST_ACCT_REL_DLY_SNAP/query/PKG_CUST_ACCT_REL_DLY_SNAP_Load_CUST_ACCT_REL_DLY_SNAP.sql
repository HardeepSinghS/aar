
INSERT OVERWRITE TABLE getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    (TO_DATE(acct.me_dt)) me_dt,
    CAST(cust_info.gcif AS STRING) gcif,
    CAST(cust_info.ucif AS BIGINT) ucif,
    CAST(cust_info.wrkf_id AS STRING) wrkf_id,
    CAST(cust_info.cust_id AS STRING) cust_id,
    CAST(cust_info.rview_prd AS STRING) rview_prd ,
    CAST(cust_info.nm AS STRING) nm,
    CAST(cust_info.v_prty_clas AS STRING) v_prty_clas,
    (TO_DATE(cust_info.txn_strt_dt)) txn_strt_dt,
    (TO_DATE(cust_info.txn_end_dt)) txn_end_dt,
    CAST(cust_info.emplr AS STRING) emplr,
    CAST(cust_info.mo_sal AS DECIMAL(20,2)) mo_sal,
    CAST(cust_info.anl_sal AS DECIMAL(20,2)) anl_sal,
    CAST(cust_info.mo_sal_blw_20k_ind AS TINYINT) mo_sal_blw_20k_ind,
    CAST(cust_info.incm_recency_ind AS TINYINT) incm_recency_ind,
    CAST(cust_info.stdnt_ind AS TINYINT) stdnt_ind,
    CAST(cust_info.housemaker_ind AS TINYINT) housemaker_ind,
    CAST(cust_info.unemployed_ind AS TINYINT) unemployed_ind,
    CAST(cust_info.stdnt_ovr_26_age_ind AS TINYINT) stdnt_ovr_26_age_ind,
    CAST(cust_info.busn_occp_ind AS TINYINT) busn_occp_ind,
    CAST(cust_info.chief_exec_ind AS TINYINT) chief_exec_ind,
    CAST(cust_info.whitelst_salr_ind AS TINYINT) whitelst_salr_ind,
    CAST(cust_info.prft_mrgn AS DECIMAL(18,6)) prft_mrgn,
    CAST(acct.acct_id AS BIGINT) acct_id,
    CAST(acct.acct_type AS STRING) acct_type,
    CAST(acct.parnt_acct_id AS BIGINT) parnt_acct_id,
    CAST(acct.acct_sts AS STRING) acct_sts,
    CAST(acct.prod_id AS BIGINT) prod_id,
    CAST(acct.prmry_cust_id AS BIGINT) prmry_cust_id,
    CAST(acct.acct_clsd_ind AS STRING) acct_clsd_ind,
    (TO_DATE(acct.acct_clsd_dt)) acct_clsd_dt,
    CAST(acct.acct_num AS STRING) acct_num,
    (TO_DATE(acct.acct_opnd_dt)) acct_opnd_dt,
    CAST(
		CASE
			WHEN COALESCE(
				DATEDIFF(
					acct.acct_clsd_dt,
					acct.acct_opnd_dt
				),
				DATEDIFF(
					cust_info.txn_end_dt,
					acct.acct_opnd_dt
				)
			) < 0
			THEN NULL
			ELSE COALESCE(
				DATEDIFF(
					acct.acct_clsd_dt,
					acct.acct_opnd_dt
				),
				DATEDIFF(
					cust_info.txn_end_dt,
					acct.acct_opnd_dt
				)
			)
		END AS INT
	) acct_age_days,
    CAST(acct.acct_sub_type AS STRING) acct_sub_type,
    CAST(acct.ent_cd AS STRING) ent_cd,
    CAST(acct.prod_lob AS STRING) prod_lob,
    CAST(
		CASE
			WHEN REGEXP_REPLACE(
					 TRIM(acct.acct_num),
					 '-',
					 ''
				 ) RLIKE '^[015][0-9]{{11}}$'
			THEN 'CASA'
			WHEN REGEXP_REPLACE(
					 TRIM(acct.acct_num),
					 '-',
					 ''
				 ) RLIKE '^[0-9]+$'
				 AND NOT REGEXP_REPLACE(
					 TRIM(acct.acct_num),
					 '-',
					 ''
				 ) RLIKE '^[015][0-9]{{11}}$'
			THEN 'Other'
			ELSE 'INVALID'
		END AS STRING
	) prod_hldng_type,
    CAST(
		CASE
			WHEN acct.sal_ind = 'Y' THEN 1
			ELSE 0
		END AS TINYINT
	) sal_ind,
    CAST(
		CASE
			WHEN acct.jnt_acct_ind = 'Y' THEN 1
			ELSE 0
		END AS TINYINT
	) jnt_acct_ind,
    CAST(rl.jnt_holder_list AS ARRAY<STRING>) jnt_hld_list,
    CAST(rl.primary_gcif_ind AS TINYINT) prim_gcif_ind,
    CAST(rl.secondary_gcif_ind AS TINYINT) sec_gcif_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_CUST_ACCT_REL_DLY_SNAP'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT *
    FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
	WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) cust_info
 
LEFT JOIN
(
    SELECT
        acct_ranked.rel_cust_id,
        acct_ranked.acct_id,
        acct_ranked.acct_num,
        acct_ranked.prmry_cust_id,
        acct_ranked.parnt_acct_id,
        acct_ranked.acct_type,
        acct_ranked.prod_id,
        acct_ranked.acct_sts,
        acct_ranked.acct_clsd_ind,
        acct_ranked.acct_opnd_dt,
        acct_ranked.aa_aprvd_dt,
        acct_ranked.acct_clsd_dt,
        acct_ranked.acct_sub_type,
        acct_ranked.ent_cd,
        acct_ranked.prod_lob,
        acct_ranked.sal_ind,
        acct_ranked.me_dt,
        acct_ranked.jnt_acct_ind
 
    FROM
    (
        SELECT
            cust_acct.cust_id AS rel_cust_id,
            acct_src.acct_id,
            acct_src.acct_num,
            acct_src.prmry_cust_id,
            acct_src.parnt_acct_id,
            acct_src.acct_type,
            acct_src.prod_id,
            acct_src.acct_sts,
            acct_src.acct_clsd_ind,
            acct_src.acct_opnd_dt,
            acct_src.aa_aprvd_dt,
            acct_src.acct_clsd_dt,
            acct_src.acct_sub_type,
            acct_src.ent_cd,
            acct_src.prod_lob,
            acct_src.sal_ind,
            acct_src.me_dt,
            acct_src.jnt_acct_ind,
 
            ROW_NUMBER() OVER
            (
                PARTITION BY
                    cust_acct.cust_id,
                    acct_src.acct_id
                ORDER BY
                    CASE
                        WHEN acct_src.acct_clsd_dt IS NOT NULL
                        THEN 1
                        ELSE 2
                    END,
                    acct_src.acct_clsd_dt DESC,
                    acct_src.me_dt DESC
            ) AS rn
 
        FROM
        (
            SELECT DISTINCT
                primary_acct.cust_id,
                primary_acct.acct_id
 
            FROM
            (
                SELECT
                    acct_primary.prmry_cust_id AS cust_id,
                    acct_primary.acct_id
 
                FROM getObjectName("L","acct_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE") acct_primary
 
                INNER JOIN
                (
                    SELECT DISTINCT
                        cust_id
                    FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                    WHERE
                      cust_id IS NOT NULL
                      AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
					  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
					  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                ) primary_cust_population
                    ON acct_primary.prmry_cust_id =
                       primary_cust_population.cust_id
            ) primary_acct
 
            UNION
 
            SELECT DISTINCT
                related_acct.cust_id,
                related_acct.acct_id
 
            FROM
            (
                SELECT
                    rel_ranked.cust_id,
                    rel_ranked.acct_id
 
                FROM
                (
                    SELECT
                        rel_union.cust_id,
                        rel_union.acct_id,
                        rel_union.rel_type,
                        rel_union.cal_dt,
 
                        ROW_NUMBER() OVER
                        (
                            PARTITION BY
                                rel_union.cust_id,
                                rel_union.acct_id
                            ORDER BY
                                rel_union.cal_dt DESC
                        ) AS rn
 
                    FROM
                    (
                        SELECT
                            prmry_cust_id AS cust_id,
                            acct_id,
                            rel_type,
                            cal_dt
                        FROM getObjectName("L","acct_to_cust_rl_dly_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
                        WHERE prmry_cust_id IS NOT NULL
                          AND rel_type <> 'SOLE PROPRIETOR'
                          AND rel_type <> 'MANDATE'
 
                        UNION
 
                        SELECT
                            src_cust_id AS cust_id,
                            acct_id,
                            rel_type,
                            cal_dt
                        FROM getObjectName("L","acct_to_cust_rl_dly_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
                        WHERE src_cust_id IS NOT NULL
                          AND rel_type <> 'SOLE PROPRIETOR'
                          AND rel_type <> 'MANDATE'
                    ) rel_union
 
                    INNER JOIN
                    (
                        SELECT DISTINCT
                            cust_id
                        FROM getObjectName("L","cust_prfl_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                        WHERE  cust_id IS NOT NULL
                          AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
						  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
						  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
                    ) related_cust_population
                        ON rel_union.cust_id =
                           related_cust_population.cust_id
                ) rel_ranked
 
                WHERE rel_ranked.rn = 1
            ) related_acct
        ) cust_acct
 
        INNER JOIN getObjectName("L","acct_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE") acct_src
            ON cust_acct.acct_id = acct_src.acct_id
 
        WHERE
            SUBSTR(
                REGEXP_REPLACE(
                    TRIM(acct_src.acct_num),
                    '-',
                    ''
                ),
                1,
                1
            ) IN ('0', '1', '2', '4', '5', '7')
 
            AND
            (
                SUBSTR(
                    REGEXP_REPLACE(
                        TRIM(acct_src.acct_num),
                        '-',
                        ''
                    ),
                    1,
                    1
                ) <> '2'
 
                OR acct_src.acct_sub_type =
                   'FIXED DEPOSIT - ACCOUNT'
            )
 
            AND
            (
                SUBSTR(
                    REGEXP_REPLACE(
                        TRIM(acct_src.acct_num),
                        '-',
                        ''
                    ),
                    1,
                    1
                ) <> '7'
 
                OR acct_src.acct_sub_type IN
                (
                    'FOREIGN CURRENCY ACCOUNT - MASTER',
                    'HIRE PURCHASE',
                    'GOLD INVESTMENT ACCOUNT',
                    'MAYBANK ISLAMIC GOLD ACCOUNT - I',
                    'SILVER INVESTMENT ACCOUNT',
                    'FOREIGN CURRENY LOAN - MASTER'
                )
            )
 
            AND UPPER(
                    TRIM(acct_src.acct_sub_type)
                ) NOT LIKE
                '%DEPOSIT - MAYA - GOAL SAVINGS PLAN%'
		
		    AND UPPER(TRIM(ACCT_TYPE)) <> 'UNIT TRUST'
    ) acct_ranked
 
    WHERE acct_ranked.rn = 1
 
      AND
      (
          acct_ranked.acct_sts IS NULL
          OR UPPER(
                 TRIM(acct_ranked.acct_sts)
             ) <> 'CLOSE'
      )
 
      AND acct_ranked.acct_clsd_dt IS NULL
) acct
    ON cust_info.cust_id = acct.rel_cust_id
 
LEFT JOIN
(
    SELECT
        acct_rel.acct_id,
 
        COLLECT_SET(
            CASE
                WHEN acct_rel.rel_type IN
                (
                    'SECONDARY GCIF CUSTOMER',
                    'YIPPIE>18 YRS'
                )
                AND UPPER(
                        TRIM(cust.cust_nm)
                    ) <> '** STAFF **'
                AND TRIM(
                        COALESCE(cust.cust_nm, '')
                    ) <> ''
                THEN SUBSTR(
                    TRIM(
                        REGEXP_REPLACE(
                            UPPER(cust.cust_nm),
                            '\\s+',
                            ' '
                        )
                    ),
                    1,
                    20
                )
            END
        ) AS jnt_holder_list,
 
        MAX(
            CASE
                WHEN acct_rel.rel_type =
                     'PRIMARY GCIF CUSTOMER'
                THEN 1
                ELSE 0
            END
        ) AS primary_gcif_ind,
 
        MAX(
            CASE
                WHEN acct_rel.rel_type IN
                (
                    'SECONDARY GCIF CUSTOMER',
                    'YIPPIE>18 YRS'
                )
                THEN 1
                ELSE 0
            END
        ) AS secondary_gcif_ind
 
    FROM getObjectName("L","acct_to_cust_rl_dly_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE") acct_rel
	
    LEFT JOIN
    (
        SELECT DISTINCT
            cust_id,
            cust_nm
        FROM getObjectName("L","cust_mo_snap","BDC_Hive.my_eprd_td_hdp_transit","D","HIVE")
    ) cust
        ON acct_rel.prmry_cust_id = cust.cust_id
 
    WHERE acct_rel.rel_type IN
      (
          'PRIMARY GCIF CUSTOMER',
          'SECONDARY GCIF CUSTOMER',
          'YIPPIE>18 YRS'
      )
 
    GROUP BY
        acct_rel.acct_id
) rl
    ON acct.acct_id = rl.acct_id
 
WHERE cust_info.year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
AND cust_info.month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
AND cust_info.day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}';