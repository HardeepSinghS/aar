/*
================================================================================
FILE_NAME:                   10_ent_br10_pass_thru_dly.sql
FOLDER:                      aar_entities/development/cte/business_rules_and_comments
ORIGINAL_DATAIKU_ZONES:      Business Rule 10 - Pass Through Account
REPLACES_FILES:              64_dataiku_aar_pass_through_account_daily_credit_threshold.sql,
                             65_dataiku_aar_ca_daily_passthrough_acct_ind_tmp1.sql (dead),
                             66_dataiku_aar_passthrough_account_cash_withdrawal_ind.sql,
                             67_dataiku_aar_ca_daily_passthrough_acct_ind.sql,
                             68_dataiku_aar_ca_daily_passthrough_acct_ind_tmp.sql,
                             69_dataiku_aar_sa_daily_passthrough_acct_ind.sql,
                             70_dataiku_aar_sa_daily_passthrough_acct_ind_tmp.sql,
                             71_dataiku_aar_casa_daily_passthrough_acct_ind.sql,
                             72_dataiku_aar_passthrough_acct_ind_acctlevel.sql,
                             73_dataiku_aar_daily_passthrough_ind_acctlevel_writeup.sql,
                             74_dataiku_aar_passthrough_acct_flag_acctlevel.sql,
                             75_dataiku_aar_passthrough_acct_ind_acctlevel_custagg.sql (dead),
                             76_dataiku_aar_passthough_acct_final_writeup_info.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL (FL_13_IMMDT_WDRW / FL_8_ABNML_CSH_WDRW)
GRANULARITY:                 ACCOUNT
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_BR10_PASS_THRU_DLY
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
================================================================================
*/

WITH elig_accts AS (
    SELECT
        cal_dt,
        ucif,
        gcif,
        wrkf_id,
        acct_num,
        v_legal_structure,
        v_industry_desc,
        industry_type,
        v_org_size,
        CASE
            WHEN v_org_size = 'MC' THEN 25000.0
            WHEN v_org_size = 'MI' THEN 50000.0
            ELSE NULL
        END AS dly_dep_threshold
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'CASA'
      AND v_org_size IN ('MC', 'MI')
      AND v_legal_structure IN ('PVLT', 'SOLE', 'PTNR', 'LLPR', 'PROF', 'TRUS', 'CLUB', 'COOP')
      AND TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT RLIKE '(FISH|FISHING|AUTOMOTIVE|PLANTATION|PAWN)'
      AND (
          TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%FOOD%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
      )
      AND (
          TRIM(UPPER(COALESCE(v_industry_desc, ''))) NOT LIKE '%BEVERAGE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%MANUFACTURE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%WHOLESALE%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%PACKING%'
          OR TRIM(UPPER(v_industry_desc)) LIKE '%GROWING%'
      )
),

-- Fix: Unified CA + SA daily pass-through filter (escaped \(DEBIT\), consistent >= 0.9 ratio)
dly_pass_thru_txns AS (
    SELECT
        t.acct_num,
        t.txn_dt,
        SUM(CASE WHEN t.dr_cr_ind = 'C' THEN t.txn_amt ELSE 0 END) AS dly_cr_amt,
        SUM(CASE WHEN t.dr_cr_ind = 'D' THEN t.txn_amt ELSE 0 END) AS dly_dr_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    INNER JOIN elig_accts a
        ON t.acct_num = a.acct_num
    WHERE t.cal_dt = '${business_date_key}'
      AND t.prd_lbl = 'current_12_months'
      AND t.valid_txn_ind = 1
      AND TRIM(UPPER(CONCAT_WS(' ', COALESCE(t.cntpty, ''), COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, ''), COALESCE(t.txn_desc, ''))))
          NOT RLIKE '\b(KWSP|EPF|LHDN|TABUNG HAJI|ASB|CARSOME|AMANAH SAHAM|QR CASH REWARDS)\b'
      AND (
          t.dr_cr_ind = 'C'
          OR (
              t.dr_cr_ind = 'D'
              AND TRIM(UPPER(CONCAT_WS(' ', COALESCE(t.cntpty, ''), COALESCE(t.txn_rmrk_1, ''), COALESCE(t.txn_rmrk_2, ''), COALESCE(t.txn_rmrk_3, ''), COALESCE(t.txn_desc, ''))))
                  NOT RLIKE '\b(ESI PAYMENT DEBIT|DEBIT ADVICE|MISC NON CASH DEBIT)\b'
              AND TRIM(UPPER(COALESCE(t.txn_desc, '')))
                  RLIKE 'CASH WITHDRAWAL|PAYMENT FR A/C|TRANSFER FR A/C|DUITNOW PAYMENT \(DEBIT\)|INWARD CLEARING CHQ DEBIT|CLEARING CHEQUE DEBIT|DEBIT HOUSE CHEQUE|ELECTRONIC REMITTANCE - GIRO'
          )
      )
    GROUP BY t.acct_num, t.txn_dt
),

dly_hits AS (
    SELECT
        d.acct_num,
        DATE_FORMAT(d.txn_dt, 'yyyy-MM-dd')    AS txn_dt_str,
        d.dly_cr_amt,
        d.dly_dr_amt,
        d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0) AS dr_cr_ratio,
        ROW_NUMBER() OVER (PARTITION BY d.acct_num ORDER BY d.dly_cr_amt DESC) AS rnk,
        COUNT(*) OVER (PARTITION BY d.acct_num) AS n_days_hit
    FROM dly_pass_thru_txns d
    INNER JOIN elig_accts a
        ON d.acct_num = a.acct_num
    WHERE d.dly_cr_amt >= a.dly_dep_threshold
      AND (d.dly_dr_amt / NULLIF(d.dly_cr_amt, 0)) >= 0.9
),

dly_writeup AS (
    SELECT
        acct_num,
        MAX(n_days_hit) AS n_days_hit,
        SORT_ARRAY(
            COLLECT_LIST(
                NAMED_STRUCT(
                    'dt', txn_dt_str,
                    'cr', FORMAT_NUMBER(dly_cr_amt, 2),
                    'dr', FORMAT_NUMBER(dly_dr_amt, 2),
                    'ratio', FORMAT_NUMBER(dr_cr_ratio, 2)
                )
            )
        ) AS top10_structs
    FROM dly_hits
    WHERE rnk <= 10
    GROUP BY acct_num
),

phys_cash_wdrw AS (
    SELECT
        t.acct_num,
        COUNT(*)     AS tot_phys_csh_wdrw_cnt,
        SUM(t.txn_amt) AS tot_phys_csh_wdrw_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    INNER JOIN elig_accts a
        ON t.acct_num = a.acct_num
    WHERE t.cal_dt = '${business_date_key}'
      AND t.prd_lbl = 'current_12_months'
      AND t.valid_txn_ind = 1
      AND UPPER(TRIM(t.txn_desc)) IN (
          'CASH WITHDRAWAL', 'MISC CASH WITHDRAWAL', 'ATM WITHDRAWAL',
          'WITHDRAWAL/FASTCASH', 'CARDLESS WITHDRAWAL'
      )
    GROUP BY t.acct_num
)

SELECT
    a.cal_dt,
    a.ucif,
    a.gcif,
    a.wrkf_id,
    a.acct_num,
    a.v_legal_structure,
    a.v_industry_desc,
    a.industry_type,
    a.v_org_size,
    a.dly_dep_threshold,
    COALESCE(dw.n_days_hit, 0)                                     AS n_days_hit,
    COALESCE(TRANSFORM(dw.top10_structs, x -> x.dt), ARRAY('NA'))  AS flgd_txn_dt_list,
    COALESCE(TRANSFORM(dw.top10_structs, x -> x.cr), ARRAY('NA'))  AS flgd_cr_amt_list,
    COALESCE(TRANSFORM(dw.top10_structs, x -> x.dr), ARRAY('NA'))  AS flgd_dr_amt_list,
    COALESCE(TRANSFORM(dw.top10_structs, x -> x.ratio), ARRAY('NA')) AS flgd_ratio_list,
    COALESCE(pc.tot_phys_csh_wdrw_cnt, 0)                          AS tot_phys_csh_wdrw_cnt,
    CAST(COALESCE(pc.tot_phys_csh_wdrw_amt, 0) AS DECIMAL(20,2))   AS tot_phys_csh_wdrw_amt,
    CAST(CASE WHEN COALESCE(dw.n_days_hit, 0) >= 1 THEN 1 ELSE 0 END AS TINYINT)            AS fl_dly_spike,
    CAST(CASE WHEN COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) >= 300 THEN 1 ELSE 0 END AS TINYINT) AS fl_excs_phys_csh_wdrw,
    CAST(
        CASE
            WHEN COALESCE(dw.n_days_hit, 0) >= 1 OR COALESCE(pc.tot_phys_csh_wdrw_cnt, 0) >= 300 THEN 1
            ELSE 0
        END AS TINYINT
    )                                                              AS fl_br10_pass_thru_dly
FROM elig_accts a
LEFT JOIN dly_writeup dw
    ON a.acct_num = dw.acct_num
LEFT JOIN phys_cash_wdrw pc
    ON a.acct_num = pc.acct_num
;
