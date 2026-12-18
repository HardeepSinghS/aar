
INSERT OVERWRITE TABLE getObjectName("L","mo_suspc_cc_ases","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT DISTINCT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(acct.gcif AS STRING) gcif,
    CAST(acct.acct_num AS STRING) acct_num,
    CAST(acct.acct_sub_type AS STRING) acct_sub_type,
    CAST(
		CASE
			WHEN sus.I_GCIF IS NOT NULL THEN 1
			ELSE 0
		END AS TINYINT
	) fl_oos_suspc_cc,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_MO_SUSPC_CC_ASES'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
FROM
(
    SELECT DISTINCT
        cal_dt,
        gcif,
        acct_num,
        acct_sub_type
    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE acct_num IS NOT NULL
      AND acct_sub_type = 'CREDIT CARD'
	  AND year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	  AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	  AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) acct

LEFT JOIN
(
    SELECT
        overlimit_mth.I_GCIF,
        COUNT(DISTINCT overlimit_mth.MTH_ID) AS OVERLIMIT_COUNT,
        1 AS flag_oos_sus_cc
    FROM
    (
        SELECT
            monthly_trn.I_GCIF,
            monthly_trn.MTH_ID
        FROM
        (
            SELECT
                dedup_trn.I_GCIF,
                dedup_trn.MTH_ID,
                SUM(dedup_trn.TXN_AMT) AS AMT,
                MIN(
                    CASE
                        WHEN dedup_trn.I_CRLIMIT >= 50000
                        THEN dedup_trn.I_CRLIMIT
                    END
                ) AS ELIGIBLE_CRLIMIT
            FROM
            (
                SELECT
                    joined_trn.I_GCIF,
                    joined_trn.MTH_ID,
                    joined_trn.TXN_AMT,
                    joined_trn.I_CRLIMIT,
                    ROW_NUMBER() OVER
                    (
                        PARTITION BY
                            joined_trn.I_GCIF,
                            joined_trn.COL_TRAN_JDATE,
                            joined_trn.COL_TRN_AMOUNT,
                            joined_trn.I_CARDHOLDER
                        ORDER BY joined_trn.COL_CARDNO
                    ) AS RN
                FROM
                (
                    SELECT
                        card.I_GCIF,
                        card.I_CARDHOLDER,
                        card.I_CRLIMIT,
                        trnx.COL_CARDNO,
                        trnx.COL_TRAN_JDATE,
                        trnx.COL_TRN_AMOUNT,
                        CAST(trnx.COL_TRN_AMOUNT AS DOUBLE) / 100 AS TXN_AMT,
                        DATE_FORMAT(trnx.COL_TRAN_JDATE, 'yyyyMM') AS MTH_ID
                    FROM
                    (
                        SELECT
                            latest_card.I_GCIF,
                            latest_card.I_CARDHOLDER,
                            latest_card.I_CRLIMIT
                        FROM
                        (
                            SELECT
                                I_GCIF,
                                I_CARDHOLDER,
                                CAST(I_CRLIMIT AS DOUBLE) AS I_CRLIMIT,
                                ROW_NUMBER() OVER
                                (
                                    PARTITION BY I_GCIF, I_CARDHOLDER
                                    ORDER BY
                                        CAST(`year` AS INT) DESC,
                                        CAST(`month` AS INT) DESC
                                ) AS RN
                            FROM getObjectName("L","si640006_d_cpdcrd","BDC_Hive.my_eprd_tb_si","D","HIVE")
                            WHERE I_GCIF IS NOT NULL
                              AND I_GCIF > 0
                              AND I_CARDHOLDER IS NOT NULL
                        ) latest_card
                        WHERE latest_card.RN = 1
                    ) card

                    INNER JOIN getObjectName("L","si640012_d_cpdstmt","BDC_Hive.my_eprd_tb_si","D","HIVE") trnx
                        ON CAST(card.I_CARDHOLDER AS BIGINT) = trnx.COL_CARDNO

                    WHERE trnx.COL_TRN_CODE IN
                          ('11', '17', '19', '20', '21', '31', '41', '43')

                      -- AND trnx.COL_TRAN_JDATE >=
                          -- ADD_MONTHS(TRUNC(CURRENT_DATE, 'MM'), -12)

                      -- AND trnx.COL_TRAN_JDATE <
                          -- TRUNC(CURRENT_DATE, 'MM')
						  
						 AND trnx.COL_TRAN_JDATE >=
							ADD_MONTHS(
								TRUNC(CAST('{REDW_3B.VAR_HDFS_Business_Date_STD}' AS DATE), 'MM'),
								-12
								)
						 AND trnx.COL_TRAN_JDATE <
							TRUNC(CAST('{REDW_3B.VAR_HDFS_Business_Date_STD}' AS DATE), 'MM')

                      AND COALESCE(trnx.COL_DESC, '') NOT RLIKE
                          'CASH REBATE|REVERSAL|RESTRUCTURE|WAIVER|CONVERSION|REV OF LC|REV OF FC|AKPK|CASHBACK|CASH BACK'
                ) joined_trn
            ) dedup_trn

            WHERE dedup_trn.RN = 1

            GROUP BY
                dedup_trn.I_GCIF,
                dedup_trn.MTH_ID
        ) monthly_trn

        LEFT SEMI JOIN
        (
            SELECT DISTINCT
                gcif
            FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
        ) cust
            ON CAST(monthly_trn.I_GCIF AS BIGINT) = cust.gcif

        WHERE monthly_trn.AMT >= 50000
          AND monthly_trn.ELIGIBLE_CRLIMIT IS NOT NULL
          AND monthly_trn.AMT > monthly_trn.ELIGIBLE_CRLIMIT
    ) overlimit_mth

    GROUP BY
        overlimit_mth.I_GCIF

    HAVING COUNT(DISTINCT overlimit_mth.MTH_ID) >= 4

) sus
    ON CAST(acct.gcif AS BIGINT) = CAST(sus.I_GCIF AS BIGINT);