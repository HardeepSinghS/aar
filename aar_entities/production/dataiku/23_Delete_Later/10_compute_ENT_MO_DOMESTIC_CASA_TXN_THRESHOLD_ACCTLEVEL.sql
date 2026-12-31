SELECT
    acct_num
    , gcif
    , PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25) AS tot_domestic_cr_txn_amt_q1
    , PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) AS tot_domestic_cr_txn_amt_q3
    , PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25) AS tot_domestic_cr_txn_amt_iqr
    , PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25) AS tot_domestic_dr_txn_amt_q1
    , PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) AS tot_domestic_dr_txn_amt_q3
    , PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25) AS tot_domestic_dr_txn_amt_iqr
    , CASE
         WHEN PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_cr_txn_amt AS bigint), 0.25)))
      END AS domestic_cr_mo_txn_amt_threshold
    , CASE
         WHEN PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25))) < 1000
             THEN 1000
         ELSE PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) + (1.5 * (PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.75) - PERCENTILE(CAST(tot_domestic_dr_txn_amt AS bigint), 0.25)))
      END AS domestic_dr_mo_txn_amt_threshold
FROM
(
    SELECT
        b.acct_num
        , b.gcif
        , b.target_month AS rview_mo
        , COALESCE(a.tot_mo_cr_txn, 0) AS tot_domestic_cr_txn_amt
        , COALESCE(a.tot_mo_dr_txn, 0) AS tot_domestic_dr_txn_amt
    FROM
    (
        SELECT
            acct_num
            , gcif
            , CAST(TRUNC(add_months(CAST(txn_strt_dt AS date), m.month_offset), 'MM') AS date) AS target_month
        FROM
        (
            SELECT acct_num, gcif, txn_strt_dt
            FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_sum
            WHERE year = '${pipeline_run_year}'
              AND month = '${pipeline_run_month}'
              AND day = '${pipeline_run_day}'
              AND period_label = 'c12m'
            GROUP BY acct_num, gcif, txn_strt_dt
        ) b1
        LATERAL VIEW explode(array(0,1,2,3,4,5,6,7,8,9,10,11)) m AS month_offset
    ) b
    LEFT JOIN
    (
        SELECT
            acct_num
            , rview_mo
            , SUM(tot_mo_cr_amt) AS tot_mo_cr_txn
            , SUM(tot_mo_dr_amt) AS tot_mo_dr_txn
        FROM dataiku_db.aar_entities_ent_mo_domestic_casa_txn_sum
        WHERE year = '${pipeline_run_year}'
          AND month = '${pipeline_run_month}'
          AND day = '${pipeline_run_day}'
          AND period_label = 'c12m'
        GROUP BY acct_num, rview_mo
    ) a
    ON CAST(a.acct_num AS bigint) = CAST(b.acct_num AS bigint)
   AND CAST(a.rview_mo AS date) = b.target_month
) base
GROUP BY
    acct_num
    , gcif
