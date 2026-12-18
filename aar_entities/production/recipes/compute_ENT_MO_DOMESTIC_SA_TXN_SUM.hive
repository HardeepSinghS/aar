SELECT
    b.cal_dt
    , b.wrkf_id
    , b.gcif
    , b.ucif
    , b.acct_num
    , b.rview_prd
    , b.txn_strt_dt
    , b.txn_end_dt
    , b.prior_12m_strt_dt  
    , b.prior_12m_end_dt    
    , b.acct_opnd_dt
    , b.acct_age_days
    , 'SAVING' as CHNL
    , a.rview_mo
    , CASE
        WHEN a.txn_date BETWEEN b.prior_12m_strt_dt AND b.prior_12m_end_dt THEN 'p12m'
        WHEN a.txn_date BETWEEN b.txn_strt_dt        AND b.txn_end_dt       THEN 'c12m'
        ELSE NULL
      END AS period_label
    , SUM(CASE WHEN a.transaction_type = 'D' THEN a.jtamt ELSE 0 END) AS mo_dr_amt
    , SUM(CASE WHEN a.transaction_type = 'C' THEN a.jtamt ELSE 0 END) AS mo_cr_amt
FROM
(
    SELECT
          a1.acct_number
        , a1.transaction_type
        , a1.jdesc
        , a1.jtamt
        , a1.txn_date
        , a1.rview_mo
        , CASE
             WHEN a2.acct_num IS NULL THEN 1
             ELSE 0
          END AS domestic_txn_ind
    FROM
    (
        -- Journal transactions
        SELECT
              jacct AS acct_number
            , jcid AS transaction_type
            , jtamt
            , jdesc
            , DATE_FORMAT(CAST(FROM_UNIXTIME(UNIX_TIMESTAMP(jdate,'ddMMyy')) AS DATE), 'yyyy-MM-dd') AS txn_date
            , from_unixtime(unix_timestamp(jdate, 'ddMMyy'), 'yyyy-MM') AS rview_mo 
        FROM `my_eprd_tb_si`.`si106006_svg_safjrn`
        WHERE
        (
            -- 1. Full years in between (e.g. all of 2025)
            (
                year > '${p12m_fcc_txn_start_year}'
                AND year < '${fcc_txn_end_year}'
            )
            OR
            -- 2. Start and end in the same year
            -- SM: Same comment, can remove this clause, no scenario where '${p12m_fcc_txn_start_year}' = '${fcc_txn_end_year}'
            -- (
            --     '${p12m_fcc_txn_start_year}' = '${fcc_txn_end_year}'
            --     AND year = '${p12m_fcc_txn_start_year}'
            --     AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0')
            --     AND month <= LPAD('${fcc_txn_end_month}', 2, '0')
            -- )
            -- OR
            -- 3. Start year from start month + end year up to end month
            (
                '${p12m_fcc_txn_start_year}' < '${fcc_txn_end_year}'
                AND
                (
                    (year = '${p12m_fcc_txn_start_year}' AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))
                    OR (year = '${fcc_txn_end_year}' AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
                )
            )
        )
          AND jcid <> 'I' 
          AND TRIM(jacct) IN
          (
              SELECT DISTINCT TRIM(acct_num)
              FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
              WHERE year  = '${pipeline_run_year}'
                AND month = '${pipeline_run_month}'
                AND day   = '${pipeline_run_day}'
                AND prod_hldng_type = 'CASA'
                -- AND months_between(txn_end_dt, acct_opnd_dt) >= 24
          )
    ) a1
    LEFT JOIN
    (
        -- Accounts with any remittance
        SELECT DISTINCT
              acct_num
            , transaction_ref
        FROM `dataiku_db`.`aar_entities_ent_remt_txn_dtl`
    ) a2
    ON a1.jdesc = a2.transaction_ref
) a

LEFT JOIN
(
    -- Accounts under review
    SELECT
         acct_num 
        , cal_dt
        , gcif
        , ucif
        , wrkf_id
        , cust_id
        , rview_prd
        , txn_strt_dt
        , txn_end_dt
        , prior_12m_strt_dt
        , prior_12m_end_dt
        , acct_opnd_dt
        , acct_age_days
    FROM `dataiku_db`.`aar_entities_cust_acct_rel_dly_snap`
    WHERE year  = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day   = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      -- AND months_between(txn_end_dt, acct_opnd_dt) >= 24
) b
ON a.acct_number = b.acct_num
WHERE a.domestic_txn_ind = 1
GROUP BY
     b.cal_dt
    , b.wrkf_id
    , b.gcif
    , b.ucif
    , b.acct_num
    , b.rview_prd
    , b.txn_strt_dt
    , b.txn_end_dt
    , b.prior_12m_strt_dt  
    , b.prior_12m_end_dt    
    , b.acct_opnd_dt
    , b.acct_age_days
    , a.rview_mo
    , CASE
        WHEN a.txn_date BETWEEN b.prior_12m_strt_dt AND b.prior_12m_end_dt THEN 'p12m'
        WHEN a.txn_date BETWEEN b.txn_strt_dt        AND b.txn_end_dt       THEN 'c12m'
        ELSE NULL
      END
    , a.domestic_txn_ind
;
