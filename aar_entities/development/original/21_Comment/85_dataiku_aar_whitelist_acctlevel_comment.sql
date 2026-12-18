/*
Annotations:
file_name: "85_dataiku_aar_whitelist_acctlevel_comment.sql"
file_type: "sql"
dataiku_zone: "Comment"
inputs:
  - "dataiku_db.cddc_aar_entities_bank_intiated_account_level"
  - "dataiku_db.cddc_aar_entities_minimal_activity_ind_acct_level"
  - "dataiku_db.cddc_aar_entities_consistent_txn_ind_acctlevel"
  - "dataiku_db.cddc_aar_entities_cust_product_holding_info_review_entity"
  - "dataiku_db.cddc_aar_entities_cust_acct_info_review_entity"
outputs:
  - "dataiku_db.cddc_aar_entities_whitelist_acctlevel_comment"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/whitelist/04_ent_wl_acct_summary.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_WL_ACCT_SUMMARY
  (Mirrors my_eprd_tb_fcc_cdd.ACCT_RISK_PRFL Whitelist section in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv:
  L1338-1344 keys, L1290 CUST_WHITELST_IND referencing ACCT_RISK_PRFL.ACCT_WL_IND, L1531-1552 whitelist flags).
- Subquery-to-CTE mapping in 04_ent_wl_acct_summary.sql:
    1. Subquery a                                 -> CTE acct_base (L18-22), reading ENT_CUST_ACCT_REL_DLY_SNAP
                                                     WHERE cal_dt = '${business_date_key}'.
    2. Subquery e (cust_product_holding_info)     -> Eliminated; cust_prod_hldng is already pre-joined onto
                                                     ENT_CUST_ACCT_REL_DLY_SNAP (removes extra scan + CAST(gcif AS INT) join).
    3. Subquery sub_table (LEFT JOINs b, c, d)    -> CTE wl_joined (L24-86), joining ENT_WL1_BANK_INIT_ACCT (w1),
                                                     ENT_WL2_MIN_ACTV_ACCT (w2), ENT_WL3_CNSTY_ACCT (w3) on acct_num + cal_dt.
    4. Outer SELECT                               -> Final SELECT (L88-111).
- Key bugfixes & additions in prod:
    * Bugfix #1: Removed invalid/ambiguous `ORDER BY acct_number` inside subquery sub_table (L125 below).
    * Bugfix #2: Hardened `b.acct_no_txn_ind = 0` on minimal_activity_comment to `COALESCE(w1.acct_no_txn_ind, 0) = 0` (L62)
      so accounts absent from WL1 (NULL) are not falsely excluded from minimal-activity comment.
    * Bugfix #3: Replaced trailing-newline `CONCAT(CASE WHEN ... '\n' ELSE '' END, ...)` with clean `CONCAT_WS('\n', ...)` (L103-109).
    * Null-safe TINYINT whitelist flags: COALESCE(..., CAST(0 AS TINYINT)) applied to all 4 WL indicators (L52-55).
    * New columns added: cal_dt, wrkf_id, cust_id, rview_prd (from ENT_CUST_ACCT_REL_DLY_SNAP; ACCT_RISK_PRFL L1338-1343)
      and explicit TINYINT acct_whitelst_ind (L90-96, mirroring ACCT_RISK_PRFL.ACCT_WL_IND in L1290).
*/

-- [PROD -> Final SELECT (04_ent_wl_acct_summary.sql L88-111)]
-- [PROD] New column added before whitelst_cncld (L90-96):
--        CAST(CASE WHEN prod_hldng_type = 'CASA' AND (bank_init_only_comt IS NOT NULL OR min_actv_comt IS NOT NULL
--                       OR no_txn_comt IS NOT NULL OR cnsty_comt IS NOT NULL) THEN 1 ELSE 0 END AS TINYINT) AS acct_whitelst_ind
--        (Mirrors ACCT_RISK_PRFL.ACCT_WL_IND consumed by CUST_RISK_PRFL.CUST_WHITELST_IND, AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1290.)
SELECT *
    -- [PROD] Renamed to whitelst_cncld (L97-102); uses prod_hldng_type and renamed *_comt columns
    , CASE
         WHEN product_casa_category = 'CASA' AND (consistent_comment is not null OR no_txn_comment is not null OR minimal_activity_comment is not null or bank_initiated_only_comment is not null)
             THEN  CONCAT(product_casa_category, ': Whitelisted' )
         ELSE CONCAT(product_casa_category, ': Not Whitelisted' )
      END AS whitelist_conclusion
    -- [PROD] Bugfix + rename: Replaced trailing-newline CONCAT(...) with clean CONCAT_WS('\n', ...) -> fnl_whitelst_comt (L103-109):
    --        CONCAT_WS('\n', bank_init_only_comt, min_actv_comt, no_txn_comt, cnsty_comt) AS fnl_whitelst_comt
    , CONCAT
        (
            CASE WHEN bank_initiated_only_comment is not null THEN CONCAT(bank_initiated_only_comment, '\n') ELSE '' END
            , CASE WHEN minimal_activity_comment is not null then CONCAT(minimal_activity_comment, '\n') ELSE '' END
            , CASE WHEN no_txn_comment is not null then CONCAT(no_txn_comment, '\n') ELSE '' END
            , CASE WHEN consistent_comment is not null then CONCAT(consistent_comment, '\n') ELSE '' END
        ) as final_whitelist_comment
FROM
(
    -- [PROD -> CTE: wl_joined (04_ent_wl_acct_summary.sql L24-86)]
    -- [PROD] New lineage/key columns projected from acct_base (ENT_CUST_ACCT_REL_DLY_SNAP):
    --        a.cal_dt, a.wrkf_id, a.cust_id, a.rview_prd (AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, ACCT_RISK_PRFL Cols 1-6, L1338-1343).
    SELECT
        a.gcif                                                              -- [PROD] 9-char LPAD STRING carried from ENT_CUST_ACCT_REL_DLY_SNAP (CUST_PRFL_DLY_SNAP L2, L5, L16)
        , a.v_ucif_id                                                       -- [PROD] Renamed to a.ucif (BIGINT)
        , a.active_ind
        , a.review_period_start_dt                                          -- [PROD] Renamed to a.txn_strt_dt (DATE)
        , a.review_period_end_dt                                            -- [PROD] Renamed to a.txn_end_dt  (DATE)
        , a.previous_12months_start_dt                                      -- [PROD] Renamed to a.p12m_strt_dt (DATE)
        , a.previous_12months_end_dt                                        -- [PROD] Renamed to a.p12m_end_dt  (DATE)
        , e.customer_product_holding                                        -- [PROD] Moved onto ENT_CUST_ACCT_REL_DLY_SNAP -> a.cust_prod_hldng (subquery e eliminated)
        , a.acct_clsd_dt
        , a.acct_opnd_dt
        , a.v_regd_party_name                                               -- [PROD] Renamed to a.nm (CUST_PRFL_DLY_SNAP Col 6 L19)
        , a.v_legal_structure
        , a.v_industry_desc
        , a.acct_num
        , a.acct_sts
        , a.acct_type
        , a.acct_sub_type
        , a.prod_desc
        , a.product_casa_category                                           -- [PROD] Renamed to a.prod_hldng_type
        , a.consolidated_ast                                                -- [PROD] Renamed to a.annual_sales_turnover
        , a.consolidated_paidup_capital                                     -- [PROD] Renamed to a.paidup_capital
        , a.incorp_dt_consolidated                                          -- [PROD] Renamed to a.incorp_dt
        , b.acct_bank_initiated_txn_only_ind                                -- [PROD] Null-safe TINYINT: COALESCE(w1.fl_wl1_bnk_init_only, CAST(0 AS TINYINT)) AS fl_wl1_bnk_init_only (L52)
        , b.acct_no_txn_ind                                                 -- [PROD] Null-safe TINYINT: COALESCE(w1.acct_no_txn_ind, CAST(0 AS TINYINT)) AS acct_no_txn_ind (L53)
        -- [PROD] Renamed to bank_init_only_comt (L56-60); condition uses w1.fl_wl1_bnk_init_only = 1 AND w1.acct_no_txn_ind = 0
        , CASE
             WHEN b.`acct_bank_initiated_txn_only_ind` = 1 AND b.`acct_no_txn_ind` = 0
                 THEN '[Low-Risk Behavior] Account shows only bank-initiated activities, with no external transactional activity.'
             ELSE null
         END AS `bank_initiated_only_comment`
        , c.`minimal_activity_ind`                                          -- [PROD] Null-safe TINYINT: COALESCE(w2.fl_wl2_min_actv, CAST(0 AS TINYINT)) AS fl_wl2_min_actv (L54)
        -- [PROD] Bugfix + rename -> min_actv_comt (L61-65):
        --        Hardened `b.acct_no_txn_ind = 0` to `COALESCE(w1.acct_no_txn_ind, 0) = 0` so accounts missing from WL1
        --        are not silently excluded due to NULL comparison.
        , CASE
             WHEN c.`minimal_activity_ind` = 1 AND b.`acct_no_txn_ind` = 0
                 THEN '[Low-Risk Behavior] Account maintains very low activity, with both deposits and withdrawals below RM1,000 per month.'
             ELSE NULL
          END AS `minimal_activity_comment`
        -- [PROD] Renamed to no_txn_comt (L66-70):
        --        WHEN a.prod_hldng_type = 'CASA' AND (w1.fl_wl1_bnk_init_only IS NULL OR w1.acct_no_txn_ind = 1)
        , CASE
             WHEN a.product_casa_category = 'CASA' AND (b.`acct_bank_initiated_txn_only_ind` IS NULL OR `acct_no_txn_ind` = 1)
                 THEN '[Low-Risk Behavior] Account has no transactions.'
             ELSE NULL
          END AS `no_txn_comment`
        , d.consistency_ind                                                 -- [PROD] Null-safe TINYINT: COALESCE(w3.fl_wl3_cnsty, CAST(0 AS TINYINT)) AS fl_wl3_cnsty (L55)
        -- [PROD] Renamed to cnsty_comt (L71-75); checks w3.fl_wl3_cnsty = 1
        , CASE
             WHEN
                 consistency_ind = 1
                     THEN '[Low-Risk Behavior] Domestic and non-domestic transaction patterns remain consistent with past analysis and are assessed as normal.'
             ELSE NULL
          END AS `consistent_comment`

    FROM
    (
        -- [PROD -> CTE: acct_base (04_ent_wl_acct_summary.sql L18-22)]
        -- [PROD] Replaced dev table + year/month/day filter with my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP
        --        WHERE cal_dt = '${business_date_key}' (already includes cust_prod_hldng from eliminated subquery e).
        SELECT *
        FROM dataiku_db.${projectKey}_cust_acct_info_review_entity
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) a
    -- [PROD] Replaced wrapper subquery b with direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL1_BANK_INIT_ACCT w1
    --        ON a.acct_num = w1.acct_num AND w1.cal_dt = '${business_date_key}' (L77-79)
    LEFT JOIN
    (
        SELECT *
        FROM dataiku_db.${projectKey}_bank_intiated_account_level
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) b
    ON a.acct_num = b.acct_number
    -- [PROD] Replaced wrapper subquery c with direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL2_MIN_ACTV_ACCT w2
    --        ON a.acct_num = w2.acct_num AND w2.cal_dt = '${business_date_key}' (L80-82)
    LEFT JOIN
    (
        SELECT *
        FROM dataiku_db.${projectKey}_minimal_activity_ind_acct_level
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) c
    ON a.acct_num = c.acct_number
    -- [PROD] Replaced wrapper subquery d with direct LEFT JOIN my_eprd_tb_fcc_cdd.ENT_WL3_CNSTY_ACCT w3
    --        ON a.acct_num = w3.acct_num AND w3.cal_dt = '${business_date_key}' (L83-85)
    LEFT JOIN
    (
        SELECT *
        FROM dataiku_db.${projectKey}_consistent_txn_ind_acctlevel
        WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) d
    ON a.acct_num = d.acct_number

    -- [PROD] Subquery e eliminated entirely: cust_prod_hldng is pre-joined upstream in ENT_CUST_ACCT_REL_DLY_SNAP,
    --        removing both this table scan and the legacy CAST(a.gcif AS INT) = CAST(e.gcif AS INT) join
    --        (GCIF is standardized 9-char LPAD STRING per AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, CUST_PRFL_DLY_SNAP L2, L5, L16).
    LEFT JOIN
    (
        SELECT *
        FROM dataiku_db.${projectKey}_cust_product_holding_info_review_entity
       WHERE year = '${pipeline_run_year}'
            AND month = '${pipeline_run_month}'
            AND day = '${pipeline_run_day}'
    ) e
    ON CAST(a.gcif as int) = CAST(e.gcif as int)
    -- [PROD] Bugfix: Removed invalid/ambiguous `ORDER BY acct_number` inside subquery (acct_number was ambiguous across b/c/d
    --        and unnecessary inside an un-limited subquery).
    ORDER BY acct_number
) sub_table ;
