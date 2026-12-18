/*
================================================================================
FILE_NAME:                   03_ent_br3_onln_gmbl.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 3 - Online Gambling Transactions
REPLACES_FILES:              41_dataiku_aar_filtered_gambling_casa_txn.sql,
                             42_dataiku_aar_suspicious_txn_desc_ind_acctlevel.sql,
                             43_dataiku_aar_suspicious_txn_desc_ind_custlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (FL_18_ONLN_GMBL)
GRANULARITY:                 ACCOUNT and CUSTOMER (distinguished by GRNLT column)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR3_ONLN_GMBL
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
================================================================================
*/

WITH elig_entities AS (
    SELECT ucif, v_legal_structure
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_PRFL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR')
),

gambling_txns AS (
    SELECT
        t.cal_dt,
        t.gcif,
        t.ucif,
        t.wrkf_id,
        t.acct_num,
        t.txn_dt,
        t.txn_amt,
        REGEXP_EXTRACT(
            UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, ''))),
            '\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\b',
            1
        ) AS matched_keyword
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    INNER JOIN elig_entities e
        ON t.ucif = e.ucif
    WHERE t.cal_dt = '${business_date_key}'
      AND t.prd_lbl = 'current_12_months'
      AND t.valid_txn_ind = 1
      AND t.dr_cr_ind = 'C'
      AND t.txn_amt < 100
      AND UPPER(TRIM(t.txn_desc)) IN (
          'TRANSFER TO A/C', 'IBK FUND TRANSFER TO A/C',
          'FUND TRANSFER TO A/C', 'CASH DEPOSIT', 'CDM CASH DEPOSIT'
      )
      AND COALESCE(UPPER(TRIM(t.cntpty)), '') NOT IN (
          'MAGNUM 4D BERHAD', 'SPORTS TOTO BERHAD', 'SPORTS TOTO M SDN BHD',
          'PAN MALAYSIAN POOLS', 'DAMACAI', 'ENE (SELANGOR) SDN B',
          'ENE (EAST MALAYSIA)', 'ENE (EAST COAST) SD', 'ENE (SELANGOR) SDN',
          'ENE (EAST COAST) SDN', 'ENE (PERAK) SDN BHD'
      )
      AND UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, '')))
          RLIKE '\b(BAJU|ONG|LUCK|888|KASUT|AYAM|OK|WINNER|COIN|REZEKI|BOLA|WIN|BABI|ABC|123|SIAL|IN|CUCI|LUCKY)\b'
),

-- Fix: Consistent >= 10 daily threshold for both keyword collection and totals
daily_hits AS (
    SELECT
        cal_dt,
        'ACCOUNT' AS grnlt,
        gcif,
        ucif,
        wrkf_id,
        acct_num,
        txn_dt,
        COUNT(*)                  AS daily_dep_cnt,
        SUM(txn_amt)              AS daily_dep_amt,
        COLLECT_SET(matched_keyword) AS daily_kw_set
    FROM gambling_txns
    GROUP BY cal_dt, gcif, ucif, wrkf_id, acct_num, txn_dt
    HAVING COUNT(*) >= 10

    UNION ALL

    SELECT
        cal_dt,
        'CUSTOMER' AS grnlt,
        gcif,
        ucif,
        wrkf_id,
        CAST(NULL AS STRING)      AS acct_num,
        txn_dt,
        COUNT(*)                  AS daily_dep_cnt,
        SUM(txn_amt)              AS daily_dep_amt,
        COLLECT_SET(matched_keyword) AS daily_kw_set
    FROM gambling_txns
    GROUP BY cal_dt, gcif, ucif, wrkf_id, txn_dt
    HAVING COUNT(*) >= 10
),

kw_exploded AS (
    SELECT
        cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num,
        COLLECT_SET(kw) AS suspc_odd_narration
    FROM daily_hits
    LATERAL VIEW EXPLODE(daily_kw_set) e AS kw
    GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num
),

totals AS (
    SELECT
        cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num,
        SUM(daily_dep_cnt) AS n_suspc_desc_dep,
        SUM(daily_dep_amt) AS tot_suspc_desc_amt
    FROM daily_hits
    GROUP BY cal_dt, grnlt, gcif, ucif, wrkf_id, acct_num
)

SELECT
    t.cal_dt,
    t.grnlt,
    t.gcif,
    t.ucif,
    t.wrkf_id,
    t.acct_num,
    t.n_suspc_desc_dep,
    CAST(t.tot_suspc_desc_amt AS DECIMAL(18,6)) AS tot_suspc_desc_amt,
    k.suspc_odd_narration,
    CAST(1 AS TINYINT)                          AS fl_br3_onln_gmbl
FROM totals t
LEFT JOIN kw_exploded k
    ON t.grnlt = k.grnlt
    AND t.ucif = k.ucif
    AND COALESCE(t.acct_num, 'CUST') = COALESCE(k.acct_num, 'CUST')
;
