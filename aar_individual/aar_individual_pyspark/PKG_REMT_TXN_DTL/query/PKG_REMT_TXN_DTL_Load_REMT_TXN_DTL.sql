
INSERT OVERWRITE TABLE getObjectName("L","remt_txn_dtl","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE") PARTITION (year, month, day) --DO NOT CHANGE
SELECT
    (TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}')) cal_dt, --DO NOT CHANGE
    (TO_DATE(t.txn_dt)) txn_dt,
    CAST(ca.gcif AS STRING) gcif,
    CAST(ca.ucif AS BIGINT) ucif,
    CAST(ca.wrkf_id AS STRING) wrkf_id,
    CAST(ca.cust_id AS STRING) cust_id,
    CAST(ca.rview_prd AS STRING) rview_prd,
    CAST(ca.acct_num AS STRING) acct_num,
    CAST(t.hr_ctry AS STRING) hr_ctry,
    CAST(t.amt AS DECIMAL(18,6)) amt,
    CAST(t.dr_cr_ind AS STRING) dr_cr_ind,
	--PROCESS_RELATED_COLUMNS --DO NOT CHANGE
	('{REDW_3B.VAR_Start_ts}')  start_ts ,
	('{REDW_3B.VAR_End_ts}')  end_ts ,
	(TO_DATE('{REDW_3B.VAR_HDFS_Business_Date_STD}'))  start_date ,
	(TO_DATE('{REDW_3B.VAR_End_Date}'))  end_date ,
	'0'  record_deleted_flag ,
	NULL  ctl_id ,  
	'PKG_REMT_TXN_DTL'  process_name ,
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
        rview_prd,
        acct_num
    FROM getObjectName("L","cust_acct_rel_dly_snap","BDC_Hive.my_eprd_tb_fcc_cdd","D","HIVE")
    WHERE year = '{REDW_3B.VAR_DAILY_PARTITION_YYYY_STD}'
	AND month = '{REDW_3B.VAR_DAILY_PARTITION_MM_STD}'
	AND day = '{REDW_3B.VAR_DAILY_PARTITION_DD_STD}'
) ca

INNER JOIN (
    SELECT
        filtered.beneacc AS hr_account_no,
        filtered.exec_date AS txn_dt,
        filtered.hr_ctry,
        filtered.amt,
        filtered.dr_cr_ind
    FROM (
        SELECT
            base.beneacc,
            base.exec_date,
            base.full_address,

            CASE
                WHEN full_address RLIKE '(?i)\\b(AFGHANISTAN|AFG)\\b' THEN 'AF'
                WHEN full_address RLIKE '(?i)\\b(ALBANIA|ALB)\\b' THEN 'AL'
                WHEN full_address RLIKE '(?i)\\b(ANTIGUA (&|AND) BARBUDA|ATG)\\b' THEN 'AG'
                WHEN full_address RLIKE '(?i)\\b(BARBADOS|BRB)\\b' THEN 'BB'
                WHEN full_address RLIKE '(?i)\\b(BOTSWANA|BWA)\\b' THEN 'BW'
                WHEN full_address RLIKE '(?i)\\b(BURKINA FASO|BFA)\\b' THEN 'BF'
                WHEN full_address RLIKE '(?i)\\b(CAMBODIA|KHM)\\b' THEN 'KH'
                WHEN full_address RLIKE '(?i)\\b(CHINA|CHN)\\b' THEN 'CN'
                WHEN full_address RLIKE '(?i)\\b(COLOMBIA|COL)\\b' THEN 'CO'
                WHEN full_address RLIKE '(?i)\\b(EGYPT|EGY)\\b' THEN 'EG'
                WHEN full_address RLIKE '(?i)\\b(ETHIOPIA|ETH)\\b' THEN 'ET'
                WHEN full_address RLIKE '(?i)\\b(HAITI|HTI)\\b' THEN 'HT'
                WHEN full_address RLIKE '(?i)\\b(INDONESIA|IDN)\\b' THEN 'ID'
                WHEN full_address RLIKE '(?i)\\b(IRAN|IRN)\\b' THEN 'IR'
                WHEN full_address RLIKE '(?i)\\b(IRAQ|IRQ)\\b' THEN 'IQ'
                WHEN full_address RLIKE '(?i)\\b(ISRAEL|ISR)\\b' THEN 'IL'
                WHEN full_address RLIKE '(?i)\\b(JORDAN|JOR)\\b' THEN 'JO'
                WHEN full_address RLIKE '(?i)\\b(LEBANON|LBN)\\b' THEN 'LB'
                WHEN full_address RLIKE '(?i)\\b(LIBYA|LIBYAN|LIBYAN ARAB JAMAHIRIYA|LBY)\\b' THEN 'LY'
                WHEN full_address RLIKE '(?i)\\b(MADAGASCAR|MDG)\\b' THEN 'MG'
                WHEN full_address RLIKE '(?i)\\b(MAURITANIA|MRT)\\b' THEN 'MR'
                WHEN full_address RLIKE '(?i)\\b(MAURITIUS|MUS)\\b' THEN 'MU'
                WHEN full_address RLIKE '(?i)\\b(MONGOLIA|MNG)\\b' THEN 'MN'
                WHEN full_address RLIKE '(?i)\\b(MOROCCO|MAR)\\b' THEN 'MA'
                WHEN full_address RLIKE '(?i)\\b(MYANMAR|MMR)\\b' THEN 'MM'
                WHEN full_address RLIKE '(?i)\\b(NICARAGUA|NIC)\\b' THEN 'NI'
                WHEN full_address RLIKE '(?i)\\b(NIGERIA|NGA)\\b' THEN 'NG'
                WHEN full_address RLIKE '(?i)\\b(NORTH KOREA|DPRK|THE DEMOCRATIC PEOPLE''S REPUBLIC OF KOREA|PRK)\\b' THEN 'KP'
                WHEN full_address RLIKE '(?i)\\b(PALAU|PLW)\\b' THEN 'PW'
                WHEN full_address RLIKE '(?i)\\b(PALESTINE|PALESTINIAN TERR OCCPD|PALESTINIAN TERRITORIES|PSE)\\b' THEN 'PS'
                WHEN full_address RLIKE '(?i)\\b(QATAR|QAT)\\b' THEN 'QA'
                WHEN full_address RLIKE '(?i)\\b(RUSSIA|RUSSIAN|RUSSIAN FEDERATION|RUS)\\b' THEN 'RU'
                WHEN full_address RLIKE '(?i)\\b(SAMOA|WSM)\\b' THEN 'WS'
                WHEN full_address RLIKE '(?i)\\b(SAUDI ARABIA|SAU)\\b' THEN 'SA'
                WHEN full_address RLIKE '(?i)\\b(SENEGAL|SEN)\\b' THEN 'SN'
                WHEN full_address RLIKE '(?i)\\b(SEYCHELLES|SYC)\\b' THEN 'SC'
                WHEN full_address RLIKE '(?i)\\b(SOMALIA|SOM)\\b' THEN 'SO'
                WHEN full_address RLIKE '(?i)\\b(SRI LANKA|LKA)\\b' THEN 'LK'
                WHEN full_address RLIKE '(?i)\\b(SUDAN|SDN)\\b' THEN 'SD'
                WHEN full_address RLIKE '(?i)\\b(SYRIA|SYRIAN ARAB REPUBLIC|SYR)\\b' THEN 'SY'
                WHEN full_address RLIKE '(?i)\\b(TAJIKISTAN|TJK)\\b' THEN 'TJ'
                WHEN full_address RLIKE '(?i)\\b(TUNISIA|TUN)\\b' THEN 'TN'
                WHEN full_address RLIKE '(?i)\\b(UGANDA|UGA)\\b' THEN 'UG'
                WHEN full_address RLIKE '(?i)\\b(UKRAINE|UKR)\\b' THEN 'UA'
                WHEN full_address RLIKE '(?i)\\b(VENEZUELA|VEN)\\b' THEN 'VE'
                WHEN full_address RLIKE '(?i)\\b(YEMEN|YEM)\\b' THEN 'YE'
                WHEN full_address RLIKE '(?i)\\b(ZAMBIA|ZMB)\\b' THEN 'ZM'
                WHEN full_address RLIKE '(?i)\\b(ZIMBABWE|ZWE)\\b' THEN 'ZW'
            END AS hr_ctry,

            base.amt,
            base.dr_cr_ind
        FROM (
            SELECT
                beneacc,
                exec_date,

                CONCAT_WS(
                    ' ',
                    COALESCE(odrcusadd1,''),
                    COALESCE(odrcusadd2,''),
                    COALESCE(odrcusadd3,'')
                ) AS full_address,

                pymtamt1myr AS amt,
                'C' AS dr_cr_ind  -- iwtt is credit (money going in)
            FROM getObjectName("L","si115004_remt_iwttext","BDC_Hive.my_eprd_tb_si","D","HIVE")
            WHERE 
                CAST(exec_date AS DATE) 
                    BETWEEN CAST('{FCC_DM.VAR_TRAN_START_DT}' AS DATE) AND CAST('{FCC_DM.VAR_TRAN_END_DT}' AS DATE)
                AND year IN (
                  '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}',
                  '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
                )

        ) base
    ) filtered
    WHERE filtered.hr_ctry IS NOT NULL
      AND filtered.full_address NOT RLIKE '(?i)\\b(INDIA|HONG KONG)\\b'

    UNION ALL

    SELECT
        CAST(debit_account_no AS STRING) AS hr_account_no,
        wi_trans_date AS txn_dt,
        dest_country AS hr_ctry,
        ringgit_amount AS amt,
        'D' AS dr_cr_ind  -- ftt is debit (money going out)
    FROM getObjectName("L","si115002_remt_fttext","BDC_Hive.my_eprd_tb_si","D","HIVE")
    WHERE dest_country IN (
        'AF','AL','AG','BF','BB','BW','CN','CO','EG','ET','HT','ID',
        'IR','IQ','IL','JO','KH','LB','LY','LK','MA','MG','MM','MN',
        'MR','MU','NG','NI','PW','KP','PS','QA','RU','SA','SD','SN',
        'SO','SC','SY','TJ','TN','UG','UA','VE','WS','YE','ZM','ZW'
    )
        AND CAST(wi_trans_date AS DATE) 
            BETWEEN CAST('{FCC_DM.VAR_TRAN_START_DT}' AS DATE) AND CAST('{FCC_DM.VAR_TRAN_END_DT}' AS DATE)
        AND year IN (
          '{FCC_DM.VAR_TRAN_START_DT_YYYY_STD}',
          '{FCC_DM.VAR_TRAN_END_DT_YYYY_STD}'
        )
) t
    ON ca.acct_num = t.hr_account_no
;