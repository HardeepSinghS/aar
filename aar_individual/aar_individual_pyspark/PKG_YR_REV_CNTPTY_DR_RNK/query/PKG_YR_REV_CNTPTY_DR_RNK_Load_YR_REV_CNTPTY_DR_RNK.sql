
INSERT OVERWRITE TABLE getObjectName("L","yr_rev_cntpty_dr_rnk","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    CAST(amt.gcif AS STRING) gcif,
    CAST(amt.ucif AS BIGINT) ucif,
    CAST(amt.wrkf_id AS STRING) wrkf_id,
    CAST(amt.cust_id AS STRING) cust_id,
    CAST(amt.RVIEW_PRD AS STRING) RVIEW_PRD,
    CAST(amt.acct_num AS STRING) acct_num,
    CAST(amt.cntpty_dr_amt_rank_list AS STRING) cntpty_dr_amt_rank_list,
    CAST(cnt.cntpty_dr_cnt_rank_list AS STRING) cntpty_dr_cnt_rank_list,
    CAST(udp.uniq_cntpty_dr_cnt AS BIGINT) uniq_cntpty_dr_cnt,
    CAST(udp.max_yrly_cntpty_dr_cnt AS BIGINT) max_yrly_cntpty_dr_cnt,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_YR_REV_CNTPTY_DR_RNK'  process_name ,
	'{SESS_NO}'  process_id ,
	NULL  update_process_name ,
	NULL  update_process_id ,
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','yyyy') year, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','MM') month, --DO NOT CHANGE
	date_format('{REDW_3B.VAR_HDFS_Business_Date_STD}','dd') day --DO NOT CHANGE
	
FROM (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        CONCAT_WS(
            '|',
            COLLECT_LIST(
                CONCAT(
                    '[',
                    cntpty,
                    ']'
                )
            )
        ) AS cntpty_dr_amt_rank_list
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            yrly_cntpty_dr_amt,
            ROW_NUMBER() OVER (
                PARTITION BY
                    cal_dt,
                    gcif,
                    ucif,
                    wrkf_id,
                    cust_id,
                    RVIEW_PRD,
                    acct_num
                ORDER BY yrly_cntpty_dr_amt DESC
            ) AS amt_rank
        FROM (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty,
                SUM(yrly_cntpty_dr_amt) AS yrly_cntpty_dr_amt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            -- 02/11/26
            AND cntpty IS NOT NULL
            -- 02/11/26
            AND TRIM(cntpty) <> ''
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty
        ) annual_amt
        WHERE COALESCE(yrly_cntpty_dr_amt, 0) > 0
    ) x
    WHERE amt_rank <= 5
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) amt

LEFT JOIN (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        CONCAT_WS(
            '|',
            COLLECT_LIST(
                CONCAT(
                    '[',
                    cntpty,
                    ', ',
                    CAST(yrly_cntpty_dr_cnt AS STRING),
                    ']'
                )
            )
        ) AS cntpty_dr_cnt_rank_list
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            yrly_cntpty_dr_cnt,
            ROW_NUMBER() OVER (
                PARTITION BY
                    cal_dt,
                    gcif,
                    ucif,
                    wrkf_id,
                    cust_id,
                    RVIEW_PRD,
                    acct_num
                ORDER BY yrly_cntpty_dr_cnt DESC
            ) AS cnt_rank
        FROM (
            SELECT
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty,
                SUM(yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt
            FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
			WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
			AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
			AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
            -- 02/11/26
            AND cntpty IS NOT NULL
            -- 02/11/26
            AND TRIM(cntpty) <> ''
            GROUP BY
                cal_dt,
                gcif,
                ucif,
                wrkf_id,
                cust_id,
                RVIEW_PRD,
                acct_num,
                cntpty
        ) annual_cnt
        WHERE COALESCE(yrly_cntpty_dr_cnt, 0) > 96 --added threshold for BR4 comment
    ) y
    WHERE cnt_rank <= 5
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) cnt
ON  amt.cal_dt = cnt.cal_dt
AND amt.gcif = cnt.gcif
AND amt.ucif = cnt.ucif
AND amt.wrkf_id = cnt.wrkf_id
AND amt.cust_id = cnt.cust_id
AND amt.RVIEW_PRD = cnt.RVIEW_PRD
AND amt.acct_num = cnt.acct_num
   
LEFT JOIN (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num,
        COUNT(DISTINCT cntpty) AS uniq_cntpty_dr_cnt,
        MAX(yrly_cntpty_dr_cnt) AS max_yrly_cntpty_dr_cnt
    FROM (
        SELECT
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty,
            SUM(yrly_cntpty_dr_cnt) AS yrly_cntpty_dr_cnt
        FROM getObjectName("L","yr_rev_cntpty_txn_sum","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
		WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
		AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
		AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
          AND cntpty IS NOT NULL
          -- 02/11/26
          AND TRIM(cntpty) <> ''
        GROUP BY
            cal_dt,
            gcif,
            ucif,
            wrkf_id,
            cust_id,
            RVIEW_PRD,
            acct_num,
            cntpty
    ) annual_dr
    WHERE COALESCE(yrly_cntpty_dr_cnt, 0) > 0
    GROUP BY
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        cust_id,
        RVIEW_PRD,
        acct_num
) udp
ON  amt.cal_dt = udp.cal_dt
AND amt.gcif = udp.gcif
AND amt.ucif = udp.ucif
AND amt.wrkf_id = udp.wrkf_id
AND amt.cust_id = udp.cust_id
AND amt.RVIEW_PRD = udp.RVIEW_PRD
AND amt.acct_num = udp.acct_num
;