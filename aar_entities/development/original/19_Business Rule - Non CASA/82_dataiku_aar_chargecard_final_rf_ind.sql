/*
Annotations:
file_name: "82_dataiku_aar_chargecard_final_rf_ind.sql"
file_type: "sql"
dataiku_zone: "Business Rule - Non CASA"
inputs:
  - "dataiku_db.cddc_aar_entities_chargecard_txn_limit_info"
outputs:
  - "dataiku_db.cddc_aar_entities_chargecard_final_rf_ind"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/11_ent_non_casa_oos_ases.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
  (Mirrors my_eprd_tb_fcc_cdd.MO_SUSPC_CC_ASES + MO_SUSPC_LN_HP_ASES in
   AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1153-1209).
- Standalone intermediate table dataiku_db.cddc_aar_entities_chargecard_final_rf_ind is retired;
  this query is folded into CTE rf_card_gcifs (11_ent_non_casa_oos_ases.sql L92-103), unified with
  files 77, 78, and 81.
- Key changes:
    * Hardcoded table `dataiku_db`.`cddc_aar_entities_chargecard_txn_limit_info` (missing ${projectKey}
      and using Dataiku run partitions year/month/day) replaced by inline join of CTEs
      card_master, card_stmt_mo, and non_ind_cust (L94-100).
    * i_gcif standardized to 9-char LPAD STRING cm.gcif via LPAD(CAST(i_gcif AS STRING), 9, '0')
      (L72; Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, MO_SUSPC_CC_ASES L1162).
    * GROUP BY cm.gcif, cm.card_cat (L101) keeps Charge Card ('CHARGE') and Credit Card ('CREDIT')
      >= 4 distinct-month evaluations separate before DISTINCT gcif deduplication at L150.
*/

-- [PROD -> CTE: rf_card_gcifs (11_ent_non_casa_oos_ases.sql L92-103)]
SELECT
    i_gcif                                                                        -- [PROD] Standardized to cm.gcif = LPAD(CAST(i_gcif AS STRING), 9, '0') (L72, L93; MO_SUSPC_CC_ASES L1162)
    , count(distinct txn_month) as distinct_rf_hit_month_count                    -- [PROD] Dropped from SELECT list; condition retained in HAVING COUNT(DISTINCT sm.txn_mo) >= 4 (L102)
-- [PROD] Hardcoded Dataiku table & pipeline_run partitions retired; reads directly from
--        card_master INNER JOIN card_stmt_mo INNER JOIN non_ind_cust (L94-100).
FROM `dataiku_db`.`cddc_aar_entities_chargecard_txn_limit_info`
WHERE year = '${pipeline_run_year}'
    AND month = '${pipeline_run_month}'
    AND day = '${pipeline_run_day}'

GROUP BY i_gcif                                                                   -- [PROD] GROUP BY cm.gcif, cm.card_cat (L101)
HAVING count(distinct txn_month)>= 4;                                             -- [PROD] HAVING COUNT(DISTINCT sm.txn_mo) >= 4 (L102)
