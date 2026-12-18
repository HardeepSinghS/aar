/*
Annotations:
file_name: "77_dataiku_aar_creditcard_txn_limit_info.sql"
file_type: "sql"
dataiku_zone: "Business Rule - Non CASA"
inputs:
  - "my_eprd_vr_si.si640012_d_cpdstmt MAPS TO my_eprd_tb_si.si640012_d_cpdstmt"
  - "my_eprd_vr_si.si640006_d_cpdcrd MAPS TO my_eprd_tb_si.si640006_d_cpdcrd"
  - "cust_mo_snap_hive  MAPS TO my_edev_td_hdp_transit.cust_mo_snap"
outputs:
  - "dataiku_db.cddc_aar_entities_creditcard_txn_limit_info"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/11_ent_non_casa_oos_ases.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
  (Mirrors my_eprd_tb_fcc_cdd.MO_SUSPC_CC_ASES + MO_SUSPC_LN_HP_ASES in
   AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1153-1209).
- Standalone intermediate table dataiku_db.cddc_aar_entities_creditcard_txn_limit_info is retired;
  this file is consolidated with files 78-83 into 11_ent_non_casa_oos_ases.sql:
    * Subquery a (si640012_d_cpdstmt) -> CTE card_stmt_mo (L57-68; single scan computing BOTH
                                         cc_mo_amt and chg_mo_amt via conditional SUM).
    * Subquery b (si640006_d_cpdcrd)  -> CTE card_master (L70-83; single scan classifying BOTH
                                         card_cat = 'CREDIT' and 'CHARGE' via CASE on i_type).
    * Table d (cust_mo_snap_hive)     -> CTE non_ind_cust (L85-90; my_eprd_td_hdp_transit.cust_mo_snap
                                         with me_dt partition filter & DISTINCT 9-char LPAD gcif).
    * Outer SELECT + thresholds       -> Folded directly into CTE rf_card_gcifs (L92-103) together
                                         with file 81's HAVING COUNT(DISTINCT txn_mo) >= 4 logic.
- Key standardization:
    * i_gcif and cust_mo_snap.gcif standardized via LPAD(CAST(... AS STRING), 9, '0') AS gcif
      (replaces CAST(... AS INT) join; Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv,
       MO_SUSPC_CC_ASES L1162 LPAD(i_gcif, 9, '0') and CUST_PRFL_DLY_SNAP L5 LPAD(gcif, 9, '0')).
    * i_cardholder cast via CAST(i_cardholder AS BIGINT) AS cardno (L73; matches MO_SUSPC_CC_ASES L1175).
*/

-- [PROD -> CTE: rf_card_gcifs (11_ent_non_casa_oos_ases.sql L92-103)]
-- [PROD] Intermediate card-month columns are not materialized; CTE rf_card_gcifs projects only cm.gcif
--        after applying thresholds and HAVING COUNT(DISTINCT sm.txn_mo) >= 4 (merging files 77, 78, 81, 82).
SELECT
    COL_CARDNO
    , SUB_MKT_SEGMT
    , txn_month                                                                   -- [PROD] Renamed to txn_mo in CTE card_stmt_mo (L60)
    , ttl_monthly_txn_amt                                                         -- [PROD] Renamed to cc_mo_amt in CTE card_stmt_mo (L61)
    , I_GCIF                                                                      -- [PROD] Standardized to LPAD(CAST(i_gcif AS STRING), 9, '0') AS gcif (L72)
    , I_CARDHOLDER                                                                -- [PROD] Cast to CAST(i_cardholder AS BIGINT) AS cardno in CTE card_master (L73)
    , i_type
    , I_CRLIMIT
FROM
(
    SELECT *
    FROM
    (
        -- [PROD -> CTE: card_stmt_mo (11_ent_non_casa_oos_ases.sql L57-68)]
        -- [PROD] Unified single scan for both Credit Cards (cc_mo_amt) and Charge Cards (chg_mo_amt).
        SELECT
            COL_CARDNO
            , date_format(COL_TRAN_JDATE, 'yyyyMM') AS txn_month                  -- [PROD] Aliased AS txn_mo (L60)
            -- [PROD] Conditional float division: SUM(CASE WHEN col_trn_code IN (...) THEN col_trn_amount / 100.0 ELSE 0 END) AS cc_mo_amt (L61)
            , SUM(COL_TRN_AMOUNT/100) as ttl_monthly_txn_amt
        fROM `my_eprd_vr_si`.`si640012_d_cpdstmt`                                 -- [PROD] View schema my_eprd_vr_si -> table schema my_eprd_tb_si.si640012_d_cpdstmt (L63)
        WHERE concat_ws('-', year, month, day) BETWEEN '${min_review_period_start_dt}' AND '${max_review_period_end_dt}'
        AND (COL_TRAN_JDATE  BETWEEN '${min_review_period_start_dt}' AND '${max_review_period_end_dt}')
        AND COL_TRN_CODE IN ('19','20','21','22','23','30','35','40','65','67')
        GROUP BY
            COL_CARDNO
            , date_format(COL_TRAN_JDATE, 'yyyyMM')
    ) a
    INNER JOIN
    (
        -- [PROD -> CTE: card_master (11_ent_non_casa_oos_ases.sql L70-83)]
        -- [PROD] Unified single scan classifying BOTH Credit Cards ('CREDIT') and Charge Cards ('CHARGE') into card_cat (L76-80).
        SELECT
            -- [PROD] LPAD(CAST(i_gcif AS STRING), 9, '0') AS gcif (L72)
            --        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (MO_SUSPC_CC_ASES, L1162: LPAD i_gcif to 9 chars).
            I_GCIF
            , I_CARDHOLDER                                                        -- [PROD] CAST(i_cardholder AS BIGINT) AS cardno (L73; matches MO_SUSPC_CC_ASES L1175)
            , i_type
            , I_CRLIMIT
        FROM `my_eprd_vr_si`.`si640006_d_cpdcrd`                                  -- [PROD] View schema my_eprd_vr_si -> table schema my_eprd_tb_si.si640006_d_cpdcrd (L81)
        WHERE concat_ws('-', year, month, day) = '${max_review_period_end_dt}'
        -- [PROD] Moved from WHERE into CASE WHEN i_type IN (...) THEN 'CREDIT' ... AS card_cat (L77) so Charge Cards share the same scan.
        AND i_type IN ('001','003','004','005','006','007','008','009','011','012','013','014','015','016','017','018','019','020','022','023','024','025','026','027','028','029','031','032','033','034','035','036','037','038','039','041','043','046','047','051','081','082','083','088','089','090','091','092','093','094','096','097','099')
    ) b
    ON a.COL_CARDNO = CAST(b.I_CARDHOLDER AS BIGINT)                              -- [PROD] Joined ON cm.cardno = sm.col_cardno in CTE rf_card_gcifs (L95-96)
) c
-- [PROD -> CTE: non_ind_cust (11_ent_non_casa_oos_ases.sql L85-90)]
-- [PROD] Replaced dev Hive sync with my_eprd_td_hdp_transit.cust_mo_snap, added missing partition filter
--        WHERE me_dt = '${base_mo_table_refresh_dates}' AND sub_mkt_segmt <> 'CFS - INDIVIDUAL',
--        deduplicated via SELECT DISTINCT LPAD(CAST(gcif AS STRING), 9, '0') AS gcif, and changed
--        LEFT JOIN (implicitly INNER via WHERE d.SUB_MKT_SEGMT <> ...) to explicit INNER JOIN non_ind_cust c ON cm.gcif = c.gcif (L97-98).
LEFT JOIN dataiku_db.${projectKey}_cust_mo_snap_hive d
-- [PROD] Replaced CAST(... AS INT) join with 9-char LPAD STRING join: ON cm.gcif = c.gcif (L98)
--        Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv (MO_SUSPC_CC_ASES L1162 & CUST_PRFL_DLY_SNAP L5).
ON CAST(c.I_GCIF  as int) = CAST(d.gcif as int)
-- [PROD] Moved into CTE rf_card_gcifs (L99): WHERE (cm.card_cat = 'CREDIT' AND cm.i_crlimit >= 50000 AND sm.cc_mo_amt >= 50000) OR (...)
WHERE I_CRLIMIT >= 50000
AND ttl_monthly_txn_amt >=50000
AND d.SUB_MKT_SEGMT <> 'CFS - INDIVIDUAL'                                         -- [PROD] Pushed into CTE non_ind_cust (L89)

;
