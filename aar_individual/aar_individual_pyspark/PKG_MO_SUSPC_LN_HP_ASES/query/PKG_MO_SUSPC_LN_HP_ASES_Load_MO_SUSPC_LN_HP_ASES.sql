
INSERT OVERWRITE TABLE getObjectName("L","mo_suspc_ln_hp_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(gcif AS STRING) gcif,
    CAST(ucif AS BIGINT) ucif,
    CAST(wrkf_id AS STRING) wrkf_id,
    CAST(cust_id AS STRING) cust_id,
    CAST(rview_prd AS STRING) rview_prd,
    CAST(acct_num AS STRING) acct_num,
    CAST(acct_sub_type AS STRING) acct_sub_type,
    CAST(acct_age_days AS INT) acct_age_days,
    CAST(COALESCE(cr_lmt_amt, 0.00) AS DECIMAL(18,6)) cr_lmt_amt,
    CAST(COALESCE(curr_bal_amt, 0.00) AS DECIMAL(18,6)) curr_bal_amt,
    CAST((cr_lmt_amt - curr_bal_amt) AS DECIMAL(18,6)) var_amt,
	CAST(
		COALESCE(
			CASE
				WHEN cr_lmt_amt IS NOT NULL
				 AND cr_lmt_amt <> 0
				THEN (cr_lmt_amt - curr_bal_amt) / cr_lmt_amt
				ELSE NULL
			END,
			0.00
		) * 100 AS DECIMAL(18,6)
	) var_pct,
    CAST(ln_acct_ind AS TINYINT) ln_acct_ind,
    CAST(hp_acct_ind AS TINYINT) hp_acct_ind,
    CAST(
		CASE
			WHEN (
					ln_acct_ind = 1
					OR hp_acct_ind = 1
				 )
			 AND LENGTH(TRIM(acct_num)) = 12
			 AND acct_age_days <= 730
			 AND cr_lmt_amt IS NOT NULL
			 AND curr_bal_amt IS NOT NULL
			 AND curr_bal_amt < 0.5 * cr_lmt_amt
			THEN 1
			ELSE 0
		END AS TINYINT
	) fl_oos_suspc_ln_hp,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_SUSPC_LN_HP_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT
        ca.cal_dt,
        ca.gcif,
        ca.ucif,
        ca.wrkf_id,
        ca.cust_id,
        ca.rview_prd,
        ca.acct_num,
        ca.acct_sub_type,
        ca.acct_age_days,

        COALESCE(
            ma.CR_LMT_UTILISED_GLOBL_AMT,
            ila.original_advance,
            lns.original_advance
        ) AS cr_lmt_amt,

        COALESCE(
            ma.BAL_OUTST_GLOBL_AMT,
            ila.current_balance,
            lns.current_balance
        ) AS curr_bal_amt,

        CASE
            WHEN SUBSTR(TRIM(ca.acct_num), 1, 1) = '4'
            THEN 1
            ELSE 0
        END AS ln_acct_ind,

        CASE
            WHEN REGEXP_REPLACE(TRIM(ca.acct_num), '^0+', '') LIKE '7%'
             AND ca.acct_sub_type = 'HIRE PURCHASE'
            THEN 1
            ELSE 0
        END AS hp_acct_ind,

        CASE
            WHEN REGEXP_REPLACE(TRIM(ca.acct_num), '^0+', '') LIKE '7%'
             AND ca.acct_sub_type IN (
                'FOREIGN CURRENCY ACCOUNT - MASTER',
                'GOLD INVESTMENT ACCOUNT',
                'MAYBANK ISLAMIC GOLD ACCOUNT - I',
                'SILVER INVESTMENT ACCOUNT',
                'FOREIGN CURRENY LOAN - MASTER'
             )
            THEN 1
            ELSE 0
        END AS miga_acct_ind

    FROM
    (
        SELECT *
        FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
        WHERE acct_num IS NOT NULL
          AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
    ) ca

    LEFT JOIN
    (
        SELECT
            bal.ACCT_ID,
            bal.BAL_OUTST_GLOBL_AMT,
            lmt.CR_LMT_UTILISED_GLOBL_AMT

        FROM
        (
            SELECT *
            FROM
            (
                SELECT
                    ACCT_ID,
                    BAL_OUTST_GLOBL_AMT,

                    ROW_NUMBER() OVER (
                        PARTITION BY ACCT_ID
                        ORDER BY ME_DT DESC
                    ) AS rn

                FROM getObjectName("L","cdd_mo_acct_bal","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            ) a
            WHERE rn = 1
        ) bal

        LEFT JOIN
        (
            SELECT *
            FROM
            (
                SELECT
                    ACCT_ID,
                    CR_LMT_UTILISED_GLOBL_AMT,

                    ROW_NUMBER() OVER (
                        PARTITION BY ACCT_ID
                        ORDER BY CAL_DT DESC
                    ) AS rn

                FROM getObjectName("L","cdd_mo_acct_lmt","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
            ) b
            WHERE rn = 1
        ) lmt
            ON bal.ACCT_ID = lmt.ACCT_ID

    ) ma
        ON ca.acct_id = ma.acct_id

    LEFT JOIN
    (
        SELECT
            acct_num,
            original_advance,
            current_balance

        FROM
        (
            SELECT
                x.acct_num,
                ila.original_advance,
                ABS(ila.current_balance) AS current_balance,

                ROW_NUMBER() OVER (
                    PARTITION BY x.acct_num
                    ORDER BY CAST(
                        CONCAT(
                            ila.year,
                            '-',
                            LPAD(ila.month, 2, '0'),
                            '-',
                            LPAD(ila.day, 2, '0')
                        ) AS DATE
                    ) DESC
                ) AS rn

            FROM
            (
                SELECT
                    acct_num,
                    txn_end_dt
                FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE acct_num IS NOT NULL
                  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) x

            INNER JOIN getObjectName("L","si109010_loan_ilaext","BDC_Hive.my_eprd_tb_si","D","HIVE") ila
                ON x.acct_num = LPAD(ila.account_number, 12, '0')

            WHERE CAST(
                CONCAT(
                    ila.year,
                    '-',
                    LPAD(ila.month, 2, '0'),
                    '-',
                    LPAD(ila.day, 2, '0')
                ) AS DATE
            ) <= x.txn_end_dt
        ) ila_ranked

        WHERE rn = 1
    ) ila
        ON ca.acct_num = ila.acct_num

    LEFT JOIN
    (
        SELECT
            acct_num,
            original_advance,
            current_balance

        FROM
        (
            SELECT
                x.acct_num,
                lns.original_advance,
                ABS(lns.current_balance) AS current_balance,

                ROW_NUMBER() OVER (
                    PARTITION BY x.acct_num
                    ORDER BY CAST(
                        CONCAT(
                            lns.year,
                            '-',
                            LPAD(lns.month, 2, '0'),
                            '-',
                            LPAD(lns.day, 2, '0')
                        ) AS DATE
                    ) DESC
                ) AS rn

            FROM
            (
                SELECT
                    acct_num,
                    txn_end_dt
                FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
                WHERE acct_num IS NOT NULL
                  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
				  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
				  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            ) x

            INNER JOIN getObjectName("L","si109012_loan_lnsext","BDC_Hive.my_eprd_tb_si","D","HIVE") lns
                ON x.acct_num = LPAD(lns.account_number, 12, '0')

            WHERE CAST(
                CONCAT(
                    lns.year,
                    '-',
                    LPAD(lns.month, 2, '0'),
                    '-',
                    LPAD(lns.day, 2, '0')
                ) AS DATE
            ) <= x.txn_end_dt
        ) lns_ranked

        WHERE rn = 1
    ) lns
        ON ca.acct_num = lns.acct_num

) base

WHERE
    LENGTH(TRIM(acct_num)) = 12
    AND (
        ln_acct_ind = 1
        OR hp_acct_ind = 1
        OR miga_acct_ind = 1
    );