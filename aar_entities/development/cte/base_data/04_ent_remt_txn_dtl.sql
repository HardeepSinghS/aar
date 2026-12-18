/*
================================================================================
FILE_NAME:                   04_ent_remt_txn_dtl.sql
FOLDER:                      aar_entities/development/cte/base_data
ORIGINAL_DATAIKU_ZONES:      CASA ACTIVITY
REPLACES_FILES:              05_dataiku_aar_inward_remittance_filtered.sql,
                             08_dataiku_aar_inward_remittance_dest_country.py,
                             10_dataiku_aar_24m_foreign_casa_txn.sql
MIRRORS_AAR_INDIVIDUAL:      my_eprd_tb_fcc_cdd.REMT_TXN_DTL
GRANULARITY:                 TRANSACTION (24-MONTH FOREIGN REMITTANCE)
OUTPUT_TABLE:                my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
INPUT_TABLES:
  - my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
  - my_eprd_tb_si.si115004_remt_iwttext
  - my_eprd_tb_si.si115002_remt_fttext
  - my_eprd_tb_si.si943014_ref_fcc_country_list
================================================================================
*/

WITH elig_casa_accts AS (
    SELECT
        cal_dt,
        rview_prd,
        gcif,
        ucif,
        cust_id,
        wrkf_id,
        acct_num,
        acct_opnd_dt,
        txn_strt_dt,
        txn_end_dt,
        p12m_strt_dt,
        p12m_end_dt
    FROM my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
    WHERE cal_dt = '${business_date_key}'
      AND prod_hldng_type = 'CASA'
      AND acct_24m_elig_ind = 1
),

country_iso_ref AS (
    SELECT DISTINCT
        UPPER(REGEXP_REPLACE(country, '[^A-Za-z0-9\s]', '')) AS country_name,
        CASE
            WHEN UPPER(TRIM(country)) = 'NAMIBIA' THEN 'NA'
            ELSE UPPER(TRIM(country_iso2))
        END AS iso2
    FROM my_eprd_tb_si.si943014_ref_fcc_country_list
    WHERE country_iso2 IS NOT NULL
),

iwtt_base AS (
    SELECT
        ca.cal_dt,
        ca.rview_prd,
        ca.gcif,
        ca.ucif,
        ca.cust_id,
        ca.wrkf_id,
        ca.acct_opnd_dt,
        ca.txn_strt_dt,
        ca.txn_end_dt,
        ca.p12m_strt_dt,
        ca.p12m_end_dt,
        CAST(i.exec_date AS DATE)                          AS txn_dt,
        CAST(i.src_beneacc AS STRING)                      AS acct_num,
        i.payref                                           AS txn_ref,
        i.pymtccy                                          AS ccy,
        CAST(i.pymtamt1myr AS DECIMAL(18,6))               AS amt,
        UPPER(
            REGEXP_REPLACE(
                CONCAT_WS(' ',
                    NULLIF(TRIM(i.odrcusadd1), ''),
                    NULLIF(TRIM(i.odrcusadd2), ''),
                    NULLIF(TRIM(i.odrcusadd3), '')
                ),
                '[^A-Za-z0-9\s]', ' '
            )
        )                                                  AS addr_cleaned
    FROM my_eprd_tb_si.si115004_remt_iwttext i
    INNER JOIN elig_casa_accts ca
        ON CAST(i.src_beneacc AS STRING) = ca.acct_num
        AND CAST(i.exec_date AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
    WHERE concat_ws('-', i.year, i.month, i.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}'
),

iwtt_country_resolved AS (
    SELECT
        b.*,
        CASE
            WHEN b.addr_cleaned RLIKE '\b(MALAYSIA|PENANG|KUALA LUMPUR|PULAU PINANG|SELANGOR|PERAK|PAHANG|KEDAH|JOHOR|KELANTAN|MELAKA|SABAH|NEGERI SEMBILAN|SARAWAK|TERENGGANU|LABUAN|PUTRAJAYA|PERLIS|IPOH|PETALING JAYA|DAMANSARA|KOTA KINABALU|SHAH ALAM|PORT KLANG|KUCHING|AMPANG|SUNGAI NIBONG|SUNGAI PETANI|TAIPING|KLUANG)\b' THEN 'MY'
            WHEN b.addr_cleaned RLIKE '\b(SINGAPORE|MARINA BAY|MARINABAY)\b' THEN 'SG'
            WHEN b.addr_cleaned RLIKE '\b(CHINA|BEIJING|GUANGZHOU|SHANGHAI|SHENZEN|SHENZHEN)\b' THEN 'CN'
            WHEN b.addr_cleaned RLIKE '\b(TURKIYE|TURKEY)\b' THEN 'TR'
            WHEN b.addr_cleaned RLIKE '\b(SOUTH KOREA|SOUTHKOREA|KOREA SOUTH)\b' THEN 'KR'
            WHEN b.addr_cleaned RLIKE '\b(UNITED ARAB EMIRATES|UAE|DUBAI|ABU DHABI)\b' THEN 'AE'
            WHEN b.addr_cleaned RLIKE '\b(INDONESIA|INDONES)\b' THEN 'ID'
            WHEN b.addr_cleaned RLIKE '\b(THAILAND|BANGKOK)\b' THEN 'TH'
            WHEN b.addr_cleaned LIKE '% US %' THEN 'US'
            ELSE COALESCE(iso_end.iso2, iso_l2.iso2)
        END AS ctry_cd
    FROM iwtt_base b
    LEFT JOIN country_iso_ref iso_end
        ON LENGTH(TRIM(b.addr_cleaned)) >= 3
        AND SUBSTR(TRIM(b.addr_cleaned), -3, 1) = ' '
        AND SUBSTR(TRIM(b.addr_cleaned), -2) = iso_end.iso2
    LEFT JOIN country_iso_ref iso_l2
        ON SUBSTR(TRIM(b.addr_cleaned), -2) = iso_l2.iso2
),

ftt_base AS (
    SELECT
        ca.cal_dt,
        ca.rview_prd,
        ca.gcif,
        ca.ucif,
        ca.cust_id,
        ca.wrkf_id,
        ca.acct_opnd_dt,
        ca.txn_strt_dt,
        ca.txn_end_dt,
        ca.p12m_strt_dt,
        ca.p12m_end_dt,
        CAST(f.wi_trans_date AS DATE)        AS txn_dt,
        CAST(f.debit_account_no AS STRING)   AS acct_num,
        f.tran_ref_no                        AS txn_ref,
        f.currency                           AS ccy,
        CAST(f.ringgit_amount AS DECIMAL(18,6)) AS amt,
        UPPER(TRIM(f.dest_country))          AS ctry_cd
    FROM my_eprd_tb_si.si115002_remt_fttext f
    INNER JOIN elig_casa_accts ca
        ON CAST(f.debit_account_no AS STRING) = ca.acct_num
        AND CAST(f.wi_trans_date AS DATE) BETWEEN ca.p12m_strt_dt AND ca.txn_end_dt
    WHERE concat_ws('-', f.year, f.month, f.day) BETWEEN '${min_previous_12months_start_dt}' AND '${max_review_period_end_dt}'
),

combined_remt AS (
    SELECT
        cal_dt, rview_prd, gcif, ucif, cust_id, wrkf_id, acct_opnd_dt,
        txn_strt_dt, txn_end_dt, p12m_strt_dt, p12m_end_dt,
        txn_dt, acct_num, txn_ref, ccy, amt, ctry_cd, 'C' AS dr_cr_ind
    FROM iwtt_country_resolved

    UNION ALL

    SELECT
        cal_dt, rview_prd, gcif, ucif, cust_id, wrkf_id, acct_opnd_dt,
        txn_strt_dt, txn_end_dt, p12m_strt_dt, p12m_end_dt,
        txn_dt, acct_num, txn_ref, ccy, amt, ctry_cd, 'D' AS dr_cr_ind
    FROM ftt_base
)

SELECT
    cal_dt,
    txn_dt,
    gcif,
    ucif,
    wrkf_id,
    cust_id,
    rview_prd,
    acct_num,
    acct_opnd_dt,
    txn_ref,
    ccy,
    ctry_cd,
    amt,
    dr_cr_ind,
    CASE
        WHEN txn_dt BETWEEN txn_strt_dt AND txn_end_dt   THEN 'current_12_months'
        WHEN txn_dt BETWEEN p12m_strt_dt AND p12m_end_dt THEN 'prior_12_months'
        ELSE NULL
    END AS prd_lbl
FROM combined_remt
;
