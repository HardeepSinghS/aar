/*
================================================================================
FILE_NAME:                   05_ent_dom_txn_24m_sum.sql
FOLDER:                      aar_entities/development/cte/base_data
ORIGINAL_DATAIKU_ZONES:      CASA ACTIVITY; White list 3 - consistency MOD
REPLACES_FILES:              11_dataiku_aar_p12m_domestic_sa_txn.sql,
                             12_dataiku_aar_p12m_domestic_ca_txn.sql,
                             13_dataiku_aar_current_12m_domestic_sa_txn.sql,
                             14_dataiku_aar_current_12m_domestic_ca_txn.sql,
                             14a_dataiku_aar_current_12m_domestic_ca_txn_tmp_1.sql (dead),
                             14b_dataiku_aar_current_12m_domestic_ca_txn_tmp.sql (dead),
                             15_dataiku_aar_24m_domestic_casa_txn.sql,
                             19_dataiku_aar_domestic_monthly_txn_acctlevel.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.MO_REV_ACCT_MTRC (domestic monthly slice)
GRANULARITY:                 ACCOUNT_MONTH (24-MONTH DOMESTIC CASA)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_DOM_TXN_24M_SUM
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
  - my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
================================================================================
*/

WITH fgn_inward_refs AS (
    SELECT DISTINCT txn_ref
    FROM my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND dr_cr_ind = 'C'
      AND txn_ref IS NOT NULL
),

fgn_outward_refs AS (
    SELECT DISTINCT acct_num, txn_ref
    FROM my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
    WHERE cal_dt = '${business_date_key}'
      AND dr_cr_ind = 'D'
      AND txn_ref IS NOT NULL
),

dom_txns AS (
    SELECT
        t.cal_dt,
        t.gcif,
        t.ucif,
        t.wrkf_id,
        t.rview_prd,
        t.acct_num,
        t.prd_lbl,
        t.txn_mo,
        t.dr_cr_ind,
        t.txn_amt
    FROM my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL t
    LEFT JOIN fgn_inward_refs fi
        ON t.txn_rmrk_3 = fi.txn_ref
    LEFT JOIN fgn_outward_refs fo
        ON t.acct_num = fo.acct_num
        AND t.txn_rmrk_3 = fo.txn_ref
    WHERE t.cal_dt = '${business_date_key}'
      AND t.acct_24m_elig_ind = 1
      AND t.valid_txn_ind = 1
      AND t.prd_lbl IS NOT NULL
      AND fi.txn_ref IS NULL
      AND fo.txn_ref IS NULL
)

SELECT
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    rview_prd,
    acct_num,
    prd_lbl,
    txn_mo,
    SUM(CASE WHEN dr_cr_ind = 'C' THEN txn_amt ELSE 0 END) AS tot_dom_cr_amt,
    SUM(CASE WHEN dr_cr_ind = 'D' THEN txn_amt ELSE 0 END) AS tot_dom_dr_amt,
    SUM(CASE WHEN dr_cr_ind = 'C' THEN 1 ELSE 0 END)       AS tot_dom_cr_cnt,
    SUM(CASE WHEN dr_cr_ind = 'D' THEN 1 ELSE 0 END)       AS tot_dom_dr_cnt
FROM dom_txns
GROUP BY
    cal_dt,
    gcif,
    ucif,
    wrkf_id,
    rview_prd,
    acct_num,
    prd_lbl,
    txn_mo
;
