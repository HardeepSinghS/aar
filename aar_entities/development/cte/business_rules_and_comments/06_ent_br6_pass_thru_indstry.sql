/*
================================================================================
FILE_NAME:                   06_ent_br6_pass_thru_indstry.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 6 - Pass Through Account
REPLACES_FILES:              46_dataiku_aar_annual_adb_acctlevel.sql (folded into base_data/02),
                             47_dataiku_aar_daily_pass_through_txn_casa_filtered.sql,
                             48_dataiku_aar_annual_pass_through_txn_casa_filtered.sql,
                             49_dataiku_aar_passthrough_acctlevel_industry_writeup.sql,
                             50_dataiku_aar_daily_pass_through_ind_acctlevel.sql,
                             51_dataiku_aar_pass_through_ind_acctlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (FL_13_IMMDT_WDRW)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR6_PASS_THRU_INDSTRY
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
================================================================================
*/

WITH elig_accts AS (
    SELECT
        cal_dt,
        gcif,
        ucif,
        wrkf_id,
        acct_id,
        acct_num,
        v_legal_structure,
        v_industry_desc,
        industry_type,
        anl_adb,
        n_months_adb_data,
        CASE
            WHEN industry_type = 'Services & Other Sectors N.E.C' THEN 8000.0
            WHEN industry_type = 'Manufacturing.'                 THEN 41000.0
            ELSE NULL
        END AS dly_cr_threshold,
        CASE
            WHEN industry_type = 'Services & Other Sectors N.E.C' THEN 2880000.0
            WHEN industry_type = 'Manufacturing.'                 THEN 14760000.0
            ELSE NULL
        END AS anl_cr_threshold
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'CASA'
      AND v_legal_structure IN ('PROF', 'SOLE', 'PTNR')
),

-- Fix: Restored missing comma between 'CMS - CR PYMT MARS' and 'CASH WITHDRAWAL' from original file 48
qualified_txns AS (
    SELECT
        t.cal_dt,
        t.acct_num,
        t.txn_dt,
        t.dr_cr_ind,
        t.txn_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    INNER JOIN elig_accts a
        ON t.acct_num = a.acct_num
    WHERE t.cal_dt = '${business_date_key}'
      AND t.prd_lbl = 'current_12_months'
      AND t.valid_txn_ind = 1
      AND UPPER(CONCAT_WS(' ', COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, '')))
          NOT RLIKE '\b(REVERSE SWEEP|ILCS|OBA ACCOUNT|MAIN ACCOUNT|SERVICE CHARGE)\b'
      AND (
          (t.chnl = 'SA' AND t.txn_desc IN (
              'CASH WITHDRAWAL', 'TRANSFER FROM A/C', 'IBK FUND TFR FR A/C',
              'FUND TRANSFER TO A/C', 'TRANSFER TO A/C', 'IBK FUND TFR TO A/C',
              'CLEARING CHQ DEP', 'HOUSE CHQ DEPOSIT'
          ))
          OR
          (t.chnl = 'CA' AND t.txn_desc IN (
              'WITHDRAWAL/FASTCASH', 'ATM WITHDRAWAL', 'CARDLESS WITHDRAWAL',
              'CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'TRANSFER FR A/C',
              'INWARD CLEARING CHQ DEBIT', 'CDM CASH DEPOSIT', 'TRANSFER TO A/C',
              'INTER-BANK PAYMENT INTO A/C', 'CLEARING CHQ DEP',
              'HOUSE CHEQUE DEPOSIT', 'CMS - CR PYMT MARS'
          ))
      )
),

daily_agg AS (
    SELECT
        q.acct_num,
        q.txn_dt,
        SUM(CASE WHEN q.dr_cr_ind = 'C' THEN q.txn_amt ELSE 0 END) AS dly_cr_amt,
        SUM(CASE WHEN q.dr_cr_ind = 'D' THEN q.txn_amt ELSE 0 END) AS dly_dr_amt
    FROM qualified_txns q
    GROUP BY q.acct_num, q.txn_dt
),

daily_hits AS (
    SELECT
        d.acct_num,
        DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd') AS txn_dt_str,
        d.dly_cr_amt,
        d.dly_dr_amt,
        d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) AS dly_dr_cr_ratio,
        ROW_NUMBER() OVER (PARTITION BY d.acct_num ORDER BY d.dly_cr_amt DESC) AS rnk
    FROM daily_agg d
    INNER JOIN elig_accts a
        ON d.acct_num = a.acct_num
    WHERE a.dly_cr_threshold > 1
      AND d.dly_cr_amt > a.dly_cr_threshold
      AND d.dly_dr_amt > 0
      AND (d.dly_dr_amt / d.dly_cr_amt) > 0.95
),

daily_summary AS (
    SELECT
        acct_num,
        COUNT(*)                                                                  AS n_days_hit,
        COLLECT_LIST(CASE WHEN rnk <= 10 THEN txn_dt_str END)                     AS top10_txn_dt_list,
        COLLECT_LIST(CASE WHEN rnk <= 10 THEN FORMAT_NUMBER(dly_cr_amt, 2) END)   AS top10_cr_amt_list,
        COLLECT_LIST(CASE WHEN rnk <= 10 THEN FORMAT_NUMBER(dly_dr_amt, 2) END)   AS top10_dr_amt_list,
        COLLECT_LIST(CASE WHEN rnk <= 10 THEN FORMAT_NUMBER(dly_dr_cr_ratio, 2) END) AS top10_ratio_list,
        CAST(1 AS TINYINT)                                                        AS fl_dly_pass_thru
    FROM daily_hits
    GROUP BY acct_num
),

annual_summary AS (
    SELECT
        q.acct_num,
        SUM(CASE WHEN q.dr_cr_ind = 'C' THEN q.txn_amt ELSE 0 END) AS anl_cr_amt,
        SUM(CASE WHEN q.dr_cr_ind = 'D' THEN q.txn_amt ELSE 0 END) AS anl_dr_amt
    FROM qualified_txns q
    GROUP BY q.acct_num
)

SELECT
    a.cal_dt,
    a.acct_num,
    a.acct_id,
    a.gcif,
    a.ucif,
    a.wrkf_id,
    a.v_legal_structure,
    a.v_industry_desc,
    a.industry_type,
    a.dly_cr_threshold,
    a.anl_cr_threshold,
    COALESCE(ds.n_days_hit, 0)                                     AS n_days_hit,
    ds.top10_txn_dt_list,
    ds.top10_cr_amt_list,
    ds.top10_dr_amt_list,
    ds.top10_ratio_list,
    COALESCE(ds.fl_dly_pass_thru, CAST(0 AS TINYINT))              AS fl_dly_pass_thru,
    CAST(an.anl_cr_amt AS DECIMAL(20,2))                           AS anl_cr_amt,
    CAST(an.anl_dr_amt AS DECIMAL(20,2))                           AS anl_dr_amt,
    CASE
        WHEN an.anl_cr_amt > 0 AND an.anl_dr_amt > 0 THEN an.anl_dr_amt / an.anl_cr_amt
        ELSE 0.0
    END                                                            AS anl_dr_cr_ratio,
    CAST(
        CASE
            WHEN a.anl_cr_threshold > 1
                 AND an.anl_cr_amt > a.anl_cr_threshold
                 AND an.anl_dr_amt > 0
                 AND (an.anl_dr_amt / an.anl_cr_amt) > 0.95
            THEN 1 ELSE 0
        END AS TINYINT
    )                                                              AS fl_anl_pass_thru,
    a.anl_adb,
    a.n_months_adb_data,
    CAST(CASE WHEN a.anl_adb <= 100 THEN 1 ELSE 0 END AS TINYINT)  AS low_anl_adb_ind,
    CAST(
        CASE
            WHEN (
                COALESCE(ds.fl_dly_pass_thru, 0) = 1
                OR (
                    a.anl_cr_threshold > 1
                    AND an.anl_cr_amt > a.anl_cr_threshold
                    AND an.anl_dr_amt > 0
                    AND (an.anl_dr_amt / an.anl_cr_amt) > 0.95
                )
            )
            AND a.anl_adb <= 100
            THEN 1 ELSE 0
        END AS TINYINT
    )                                                              AS fl_br6_pass_thru
FROM elig_accts a
LEFT JOIN daily_summary ds
    ON a.acct_num = ds.acct_num
LEFT JOIN annual_summary an
    ON a.acct_num = an.acct_num
WHERE ds.acct_num IS NOT NULL
   OR an.acct_num IS NOT NULL
;
