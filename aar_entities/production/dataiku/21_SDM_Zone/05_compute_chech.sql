EXPLAIN
SELECT
    cust_acct.acct_num,
    medtl.tran_src_cd_id

FROM
(
    SELECT
        acct_num,
        CAST(acct_num AS BIGINT) AS acct_num_bigint

    FROM dataiku_db.aar_entities_cust_acct_rel_dly_snap

    WHERE year = '${pipeline_run_year}'
      AND month = '${pipeline_run_month}'
      AND day = '${pipeline_run_day}'
      AND prod_hldng_type = 'CASA'
      AND ACCT_INCL_IND = 1
) cust_acct

INNER JOIN
(
    SELECT
        tran_src_cd_id,
        acct_number

    FROM my_eprd_tb_si.si100001_cbs_medtl

    WHERE trans_type_code <> 5

      AND (
             (year = '${p12m_fcc_txn_start_year}'
              AND month >= LPAD('${p12m_fcc_txn_start_month}', 2, '0'))

          OR (year > '${p12m_fcc_txn_start_year}'
              AND year < '${fcc_txn_end_year}')

          OR (year = '${fcc_txn_end_year}'
              AND month <= LPAD('${fcc_txn_end_month}', 2, '0'))
      )
) medtl

ON cust_acct.acct_num_bigint = medtl.acct_number;
