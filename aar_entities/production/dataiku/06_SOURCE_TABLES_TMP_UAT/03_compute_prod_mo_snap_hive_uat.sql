SELECT 
  *
FROM
(
  SELECT DISTINCT
    PROD_ID 
    , HIERY_TYPE 
    , PROD_CD 
    , PROD_DESC
    , PROD_LEVEL5_DESC 
    , PROD_CD_LEVEL5 
    , PROD_LEVEL4_DESC 
    , PROD_CD_LEVEL4 
    , PROD_LEVEL3_DESC 
    , PROD_CD_LEVEL3
    , PROD_LEVEL2_DESC 
    , PROD_CD_LEVEL2 
    , PROD_LEVEL1_DESC 
    , PROD_CD_LEVEL1 
    , PROD_LEVEL0_DESC 
    , PROD_CD_LEVEL0
    , START_TS
    , END_TS
    , START_DATE
    , END_DATE
    , ROW_NUMBER() OVER (PARTITION BY PROD_ID ORDER BY START_DATE DESC, END_DATE DESC) AS RN
  FROM 
    "MY_EPRD2_VR_CDM"."PROD_MO_SNAP"
  WHERE me_dt= '2026-09-30'
) a
WHERE
  RN = 1
  -- AND PRODUCT_HOLDING_CATEGORY IS NOT NULL
-- The prod_id is a unique key, so why are we doing row_num and parititons. This is additional processing overhead for no reason.
