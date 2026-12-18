/*
================================================================================
FILE_NAME:                  03_ent_dv_txn_dtl.sql
FOLDER:                     aar_entities/development/cte/base_data
ORIGINAL_DATAIKU_ZONES:     CASA ACTIVITY (replaces monthly-only CA/SA + 5 raw scans)
REPLACES_FILES:             06_dataiku_aar_current_12m_ca_txn.sql,
                            06a_dataiku_aar_current_12m_ca_txn_tmp.sql (3x bug),
                            06b_dataiku_aar_current_12m_ca_txn_tmp_1.sql (3x bug),
                            07_dataiku_aar_current_12m_sa_txn.sql,
                            07a_dataiku_aar_current_12m_sa_txn_tmp.sql (dead),
                            07b_dataiku_aar_current_12m_sa_txn_tmp1.sql (dead),
                            09_dataiku_aar_current_12m_casa_txn.sql
MIRRORS_AAR_INDIVIDUAL:     my_eprd_tb_fcc_cdd.DV_TXN_DTL
GRANULARITY:                TRANSACTION / DAILY-GRAIN CASA (24-MONTH WINDOW)
OUTPUT_TABLE:               my_eprd_tb_fcc_cdd.ENT_DV_TXN_DTL
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_si.si100001_cbs_medtl
  - my_eprd_tb_si.si106006_svg_safjrn
  - my_eprd_tb_utl.tran_ref_core
  - my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
================================================================================
*/

WITH casa_accts AS (
    SELECT
        cal_dt,
        rview_prd,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        acct_id,
        acct_num,
        acct_opnd_dt,
        acct_sub_type,
        v_legal_structure,
        v_industry_desc,
        industry_type,
        v_org_size,
        txn_strt_dt,
        txn_end_dt,
        p12m_strt_dt,
        p12m_end_dt,
        acct_24m_elig_ind
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'CASA'
      AND acct_num IS NOT NULL
),

bank_init_codes AS (
    SELECT DISTINCT txn_code
    FROM my_eprd_tb_si.si943001_ref_fcc_bank_origin_txn_code
),

ca_txns AS (
    SELECT
        CAST(m.acct_number AS STRING)                       AS acct_num,
        CAST(m.process_date AS DATE)                        AS txn_dt,
        TRUNC(CAST(m.process_date AS DATE), 'MM')           AS txn_mo,
        'CA'                                                AS src_tbl,
        r.tran_desc                                         AS txn_desc,
        CASE
            WHEN m.trans_type_code IN ('1', '2') THEN 'D'
            WHEN m.trans_type_code IN ('3', '4') THEN 'C'
            ELSE NULL
        END                                                 AS dr_cr_ind,
        m.oth_pymt_dtls                                     AS txn_rmrk_1,
        m.recipient_ref                                     AS txn_rmrk_2,
        m.serial_number                                     AS txn_rmrk_3,
        COALESCE(r.tran_cd, m.external_trans_code)          AS txn_cd,
        m.counterparty_name                                 AS cntpty,
        CAST(m.amount AS DECIMAL(18,6))                     AS txn_amt,
        m.trans_type_code                                   AS trans_type_cd,
        m.reversal_code                                     AS reversal_cd,
        CAST(
            CASE
                WHEN m.reversal_code = 0 AND m.trans_type_code IN ('1', '3') THEN 1
                ELSE 0
            END AS TINYINT
        )                                                   AS valid_txn_ind
    FROM my_eprd_tb_si.si100001_cbs_medtl m
    INNER JOIN casa_accts ca
        ON CAST(m.acct_number AS STRING) = ca.acct_num
        AND CAST(m.process_date AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
    LEFT JOIN my_eprd_tb_utl.tran_ref_core r
        ON m.trans_source_code = r.src_chnl_cd
        AND m.external_trans_code = r.tran_cd
        AND m.product = r.prod_type
    WHERE concat_ws('-', m.year, m.month, m.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}'
),

sa_txns AS (
    SELECT
        CAST(s.jacct AS STRING)                                                 AS acct_num,
        CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE) AS txn_dt,
        TRUNC(CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE), 'MM') AS txn_mo,
        'SA'                                                                    AS src_tbl,
        s.jtcdesc                                                               AS txn_desc,
        s.jcid                                                                  AS dr_cr_ind,
        s.jpymtdtl                                                              AS txn_rmrk_1,
        s.jcustref                                                              AS txn_rmrk_2,
        s.jdesc                                                                 AS txn_rmrk_3,
        s.jcode                                                                 AS txn_cd,
        s.jsdrname                                                              AS cntpty,
        CAST(s.jtamt AS DECIMAL(18,6))                                          AS txn_amt,
        CAST(NULL AS STRING)                                                    AS trans_type_cd,
        CAST(NULL AS INT)                                                       AS reversal_cd,
        CAST(1 AS TINYINT)                                                      AS valid_txn_ind
    FROM my_eprd_tb_si.si106006_svg_safjrn s
    INNER JOIN casa_accts ca
        ON CAST(s.jacct AS STRING) = ca.acct_num
        AND CAST(from_unixtime(unix_timestamp(s.jdate, 'ddMMyy'), 'yyyy-MM-dd') AS DATE)
            BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
    WHERE concat_ws('-', s.year, s.month, s.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}'
      AND s.jcid <> 'I'
),

combined_txns AS (
    SELECT * FROM ca_txns
    UNION ALL
    SELECT * FROM sa_txns
)

SELECT
    ca.cal_dt,
    ca.rview_prd,
    DATE_FORMAT(t.txn_dt, 'yyyy-MM')                        AS rview_mo,
    t.txn_dt,
    t.txn_mo,
    CASE
        WHEN t.txn_dt BETWEEN ca.txn_strt_dt AND ca.txn_end_dt   THEN 'current_12_months'
        WHEN t.txn_dt BETWEEN ca.p12m_strt_dt AND ca.p12m_end_dt THEN 'prior_12_months'
        ELSE NULL
    END                                                     AS prd_lbl,
    t.src_tbl                                               AS chnl,
    ca.gcif,
    ca.ucif,
    ca.cust_id,
    ca.wrkf_id,
    ca.acct_id,
    t.acct_num,
    ca.txn_strt_dt,
    ca.txn_end_dt,
    ca.p12m_strt_dt,
    ca.p12m_end_dt,
    ca.acct_24m_elig_ind,
    t.txn_desc,
    t.dr_cr_ind,
    t.txn_rmrk_1,
    t.txn_rmrk_2,
    t.txn_rmrk_3,
    t.txn_cd,
    t.cntpty,
    t.txn_amt,
    t.trans_type_cd,
    t.reversal_cd,
    t.valid_txn_ind,
    CAST(CASE WHEN bi.txn_code IS NOT NULL THEN 1 ELSE 0 END AS TINYINT) AS bank_init_txn_ind
FROM combined_txns t
INNER JOIN casa_accts ca
    ON t.acct_num = ca.acct_num
LEFT JOIN bank_init_codes bi
    ON t.txn_cd = bi.txn_code
;
