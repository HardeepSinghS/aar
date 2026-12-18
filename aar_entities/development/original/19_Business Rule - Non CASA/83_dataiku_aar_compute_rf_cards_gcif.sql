/*
Annotations:
file_name: "83_dataiku_aar_compute_rf_cards_gcif.sql"
file_type: "sql"
dataiku_zone: "Business Rule - Non CASA"
inputs:
  - "dataiku_db.cddc_aar_entities_creditcard_final_rf_ind"
  - "dataiku_db.cddc_aar_entities_chargecard_final_rf_ind"
outputs:
  - "dataiku_db.cddc_aar_entities_rf_cards_gcif"
*/

/*
[PROD REFACTOR OVERVIEW -> development/cte/business_rules_and_comments/11_ent_non_casa_oos_ases.sql]
- Target table: my_eprd_tb_fcc_cdd.ENT_NON_CASA_OOS_ASES
  (Mirrors my_eprd_tb_fcc_cdd.MO_SUSPC_CC_ASES + MO_SUSPC_LN_HP_ASES in
   AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L1153-1209).
- Standalone intermediate table dataiku_db.cddc_aar_entities_rf_cards_gcif is retired;
  this query is folded into 11_ent_non_casa_oos_ases.sql:
    * Subquery a (UNION ALL of creditcard_final_rf_ind + chargecard_final_rf_ind) ->
      Replaced by unified CTE rf_card_gcifs (L92-103, grouped by cm.gcif, cm.card_cat).
    * Outer SELECT DISTINCT i_gcif -> Inline subquery in Final SELECT (L150-151):
      LEFT JOIN (SELECT DISTINCT gcif FROM rf_card_gcifs) rc ON a.gcif = rc.gcif,
      emitting TINYINT flag fl_oos_suspc_cc (L140-146; mirrors MO_SUSPC_CC_ASES Col 5
      FL_OOS_SUSPC_CC, AAR_INDIVIDUAL_FULL_2.0-reviewed.csv L1183).
- Key standardization:
    * i_gcif standardized to 9-char LPAD STRING gcif via LPAD(CAST(i_gcif AS STRING), 9, '0')
      (L72; Source: AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, MO_SUSPC_CC_ASES L1162),
      eliminating the downstream CAST(gcif AS INT) = CAST(i_gcif AS INT) join in file 84.
*/

-- [PROD -> Inline subquery in Final SELECT (11_ent_non_casa_oos_ases.sql L150-151):
--          LEFT JOIN (SELECT DISTINCT gcif FROM rf_card_gcifs) rc ON a.gcif = rc.gcif,
--          driving TINYINT flag fl_oos_suspc_cc (L140-146)]
SELECT distinct i_gcif                                                            -- [PROD] Standardized to 9-char LPAD STRING gcif (L72, L150; MO_SUSPC_CC_ASES L1162)
FROM
(
    -- [PROD] UNION ALL of two materialized Dataiku tables & pipeline_run partitions retired;
    --        replaced by single unified CTE rf_card_gcifs (L92-103) scanning si640012_d_cpdstmt
    --        and si640006_d_cpdcrd once for both 'CREDIT' and 'CHARGE' card categories.
    SELECT *
    FROM dataiku_db.${projectKey}_creditcard_final_rf_ind
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
UNION ALL
    SELECT *
    FROM dataiku_db.${projectKey}_chargecard_final_rf_ind
    WHERE year = '${pipeline_run_year}'
        AND month = '${pipeline_run_month}'
        AND day = '${pipeline_run_day}'
) a
;
