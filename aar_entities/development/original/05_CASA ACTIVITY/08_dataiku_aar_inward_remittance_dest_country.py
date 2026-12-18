"""
Annotations:
file_name: "08_dataiku_aar_inward_remittance_dest_country.py"
file_type: "py"
dataiku_zone: "CASA ACTIVITY"
inputs:
  - "dataiku_db.cddc_aar_entities_inward_remittance_filtered"
  - "country_list (This is an uploaded file and need to understand from SDM how it will be ingested. For now assume MAPS TO my_edev_vr_cddc.v_tx_country_list)"
outputs:
  - "dataiku_db.cddc_aar_entities_inward_remittance_dest_country"
"""

# [PROD REFACTOR OVERVIEW -> development/cte/base_data/04_ent_remt_txn_dtl.sql]
# - Target table: my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL
#   (Mirrors my_eprd_tb_fcc_cdd.REMT_TXN_DTL in AAR_INDIVIDUAL_FULL_2.0-reviewed.csv, L746-770).
# - RETIRED (Python -> Pure SQL rewrite): Entire Dataiku Python/Pandas recipe and its intermediate
#   output table dataiku_db.cddc_aar_entities_inward_remittance_dest_country are eliminated and
#   rewritten as SQL CTEs inside 04_ent_remt_txn_dtl.sql:
#     1. Country reference load + NAMIBIA->'NA' fix (L36-37, L271-273, L280)
#          -> CTE country_iso_ref (04_ent_remt_txn_dtl.sql L40-49), reading
#             my_eprd_tb_si.si943014_ref_fcc_country_list (C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv, L118-122).
#     2. Address cleaning odrcusadd_cleaned (L42)
#          -> CTE iwtt_base (04_ent_remt_txn_dtl.sql L69-78) as addr_cleaned.
#     3. Keyword lists + US rule + trailing ISO-2 fallback (L241-259, L282-306, L317-348, L395-397)
#          -> CTE iwtt_country_resolved (04_ent_remt_txn_dtl.sql L86-108) as ctry_cd.
# - Major dev bugs fixed by the SQL rewrite:
#     * L193-194: Missing comma between "UNITEDKINGDOM" and "GERMANY" caused implicit string concatenation.
#     * L284 & L294: str.replace(r'[^A-Z\s]', '') is literal replace (not re.sub), so regex stripping never ran.
#     * L395-396: .str.replace('[^A-Za-z]', '') stripped spaces from multi-word country names (e.g.
#       'UNITED ARAB EMIRATES' -> 'UNITEDARABEMIRATES') before merging back to country_iso.country_name
#       (which retained spaces), silently failing ISO-2 lookup for multi-word countries.
#     * L403-406: write_with_schema() was accidentally called twice back-to-back.

import re

import dataiku
import numpy as np
import pandas as pd
from dataiku import pandasutils as pdu


# [PROD] Dataiku custom variables & Dataset reads retired; 04_ent_remt_txn_dtl.sql is parameterized
#        via '${business_date_key}', '${min_previous_12months_start_dt}', and '${max_review_period_end_dt}'.
#        (Note: partition_formatted on L26 was unused even in dev.)
vars = dataiku.get_custom_variables()
pipeline_run_year = vars.get("pipeline_run_year")
pipeline_run_month = vars.get("pipeline_run_month")
pipeline_run_day = vars.get("pipeline_run_day")

partition_formatted = '|'.join([pipeline_run_year, pipeline_run_month, pipeline_run_day])


# [PROD -> CTE: iwtt_base (04_ent_remt_txn_dtl.sql L51-84)]
# [PROD] Intermediate dataset inward_remittance_filtered retired; prod reads my_eprd_tb_si.si115004_remt_iwttext
#        directly INNER JOINed to CTE elig_casa_accts (my_eprd_tb_fcc_cdd.ENT_CUST_ACCT_REL_DLY_SNAP).
inward_remittance_filtered = dataiku.Dataset("inward_remittance_filtered")

inward_remittance_filtered_df = inward_remittance_filtered.get_dataframe()

print(f'Inward remittance filtered table: {inward_remittance_filtered_df.shape}')
print("Input partitions:", inward_remittance_filtered.read_partitions)

# [PROD -> CTE: country_iso_ref (04_ent_remt_txn_dtl.sql L40-49)]
# [PROD] Replaced uploaded dev file country_list (assumption my_edev_vr_cddc.v_tx_country_list) with
#        my_eprd_tb_si.si943014_ref_fcc_country_list (columns: COUNTRY, COUNTRY_ISO2; city/admin/iso3 unused).
#        Source: C6_FCC_AAR - Programmer Spec_AAR_Entities_V4.csv (L118-122, SI943014_REF_FCC_COUNTRY_LIST).
country_list_df = dataiku.Dataset("country_list").get_dataframe()
country_list_df = country_list_df[['city_ascii', 'country', 'admin_name','iso2', 'iso3' ]]


# [PROD] Diagnostic column add_ASCII_safe dropped (unused downstream).
inward_remittance_filtered_df['add_ASCII_safe'] = inward_remittance_filtered_df['odrcusadd'].str.match(r"^[A-Za-z0-9\s.,\-/'():;\"!#?@&+_]+$", na=True)

# [PROD -> CTE: iwtt_base (04_ent_remt_txn_dtl.sql L69-78)]
# [PROD] Rewritten inline in SQL as:
#        UPPER(REGEXP_REPLACE(CONCAT_WS(' ', NULLIF(TRIM(i.odrcusadd1), ''), NULLIF(TRIM(i.odrcusadd2), ''), NULLIF(TRIM(i.odrcusadd3), '')), '[^A-Za-z0-9\s]', ' ')) AS addr_cleaned
inward_remittance_filtered_df['odrcusadd_cleaned'] = inward_remittance_filtered_df['odrcusadd'].astype(str).str.replace(r'[^A-Za-z0-9\s]', ' ', regex=True).str.upper()


# [PROD] unicode_to_ascii transliteration map dropped (admin_name / state matching retired in prod SQL).
unicode_to_ascii = {
'Á': 'A',
'Å': 'A',
'Ç': 'C',
'É': 'E',
'Í': 'I',
'Î': 'I',
'Ñ': 'N',
'Ó': 'O',
'Ö': 'O',
'Ú': 'U',
'à': 'a',
'á': 'a',
'â': 'a',
'ã': 'a',
'ä': 'a',
'å': 'a',
'æ': 'ae',
'ç': 'c',
'è': 'e',
'é': 'e',
'ê': 'e',
'ë': 'e',
'ì': 'i',
'í': 'i',
'î': 'i',
'ï': 'i',
'ð': 'd',
'ñ': 'n',
'ò': 'o',
'ó': 'o',
'ô': 'o',
'õ': 'o',
'ö': 'o',
'ø': 'o',
'ú': 'u',
'ü': 'u',
'ý': 'y',
'þ': 'th',
'Ā': 'A',
'ā': 'a',
'ă': 'a',
'ą': 'a',
'Ć': 'C',
'ć': 'c',
'ċ': 'c',
'Č': 'C',
'č': 'c',
'Đ': 'D',
'đ': 'd',
'ē': 'e',
'ė': 'e',
'ę': 'e',
'ğ': 'g',
'Ġ': 'G',
'ġ': 'g',
'Ħ': 'H',
'ħ': 'h',
'ĩ': 'i',
'Ī': 'I',
'ī': 'i',
'ĭ': 'i',
'İ': 'I',
'ı': 'i',
'Ķ': 'K',
'ļ': 'l',
'Ł': 'L',
'ł': 'l',
'ń': 'n',
'ň': 'n',
'Ō': 'O',
'ō': 'o',
'ŏ': 'o',
'ő': 'o',
'ř': 'r',
'Ś': 'S',
'ś': 's',
'Ş': 'S',
'ş': 's',
'Š': 'S',
'š': 's',
'Ţ': 'T',
'ţ': 't',
'ũ': 'u',
'ū': 'u',
'ŭ': 'u',
'ų': 'u',
'Ż': 'Z',
'ż': 'z',
'Ž': 'Z',
'ž': 'z',
'ơ': 'o',
'ư': 'u',
'ǁ': '|',
'ə': 'e',
'ḍ': 'd',
'Ḑ': 'D',
'ḑ': 'd',
'Ḩ': 'H',
'ḩ': 'h',
'ṇ': 'n',
'ṟ': 'r',
'ẕ': 'z',
'ạ': 'a',
'ả': 'a',
'ầ': 'a',
'ậ': 'a',
'ắ': 'a',
'ằ': 'a',
'ẵ': 'a',
'ế': 'e',
'ề': 'e',
'ệ': 'e',
'ị': 'i',
'ọ': 'o',
'ồ': 'o',
'ộ': 'o',
'ớ': 'o',
'ừ': 'u'
}

# [PROD] priority_dict dropped (full country_unique / country_state prioritized scan replaced by ordered SQL CASE/RLIKE).
priority_dict = {
    'INDONESIA' : 1,
    'THAILAND' : 2,
    'PHILIPPINES' : 3,
    'TAIWAN': 4,
    'HONG KONG': 5,
    'CHINA' : 6,
    'JAPAN' : 7,
    'KOREA SOUTH' : 8,
    'AUSTRALIA' : 9,
    'NEW ZEALAND' : 10,
    'NETHERLANDS' : 11,
    'CANADA': 12,
    'UNITED KINGDOM' : 13,
    'UNITED STATES': 14,
    'UNITED ARAB EMIRATES' : 15
}

# [PROD] foreign_transacted_countries filter list dropped (state-name matching retired in prod SQL).
# [PROD] Note dev bugs eliminated: missing comma after "UNITEDKINGDOM" (concatenated with "GERMANY") and duplicate "UNITED ARAB EMIRATES".
foreign_transacted_countries = [
    "CHINA",
    "SINGAPORE",
    "UNITED STATES", "UNITEDSTATES",
    "JAPAN",
    "THAILAND",
    "INDONESIA",
    "INDIA",
    "AUSTRALIA",
    "UNITED KINGDOM", "UNITEDKINGDOM"
    "GERMANY",
    "KOREASOUTH", "KOREA SOUTH",
    "NETHERLANDS",
    "VIETNAM",
    "TAIWAN",
    "HONGKONG", "HONG KONG",
    "FRANCE",
    "SAUDI ARABIA", "SAUDIARABIA",
    "UNITED ARAB EMIRATES", "UNITED ARAB EMIRATES",
    "CANADA",
    "ITALY",
    "PHILIPPINES",
    "SWITZERLAND",
    "BRAZIL",
    "SPAIN",
    "SWEDEN",
    "TURKEY",
    "BELGIUM",
    "NORWAY",
    "RUSSIA",
    "PAKISTAN",
    "QATAR",
    "NEW ZEALAND", "NEWZEALAND",
    "MEXICO",
    "POLAND",
    "DENMARK",
    "AUSTRIA",
    "SOUTHAFRICA", "SOUTH AFRICA",
    "CZECHREPUBLIC", "CZECH REPUBLIC",
    "FINLAND",
    "IRAN",
    "PORTUGAL",
    "EGYPT",
    "GREECE",
    "IRELAND",
    "HUNGARY",
    "ARGENTINA",
    "MALDIVES",
    "MOROCCO",
    "OMAN",
    "VIRGINISLANDSBRITISH",
    "VIRGIN ISLANDS BRITISH",
    "BRUNEI",
    "MACAU",
    "MALAYSIA"
]

# [PROD -> CTE: iwtt_country_resolved (04_ent_remt_txn_dtl.sql L89-97)]
# [PROD] Keyword lists refactored into ordered SQL RLIKE word-boundary (\b...\b) CASE branches
#        returning ISO-2 codes directly (MY, SG, CN, TR, KR, AE, ID, TH):
#        * MY (L90): drops spaceless variants (KOTAKINABALU, SHAHALAM, KUALALUMPUR, NEGERISEMBILAN, PETALINGJAYA) and bare 'SEMBILAN'.
#        * SG (L91): matches SINGAPORE|MARINA BAY|MARINABAY -> 'SG'.
#        * CN (L92): adds 'SHENZHEN' alongside 'SHENZEN' -> 'CN' (evaluated before TR, matching find_country_name order).
#        * TR (L93): matches TURKIYE|TURKEY -> 'TR'.
#        * KR (L94): adds 'KOREA SOUTH' alongside SOUTH KOREA|SOUTHKOREA -> 'KR'.
#        * AE (L95): drops spaceless 'UNITEDARABEMIRATES'/'UNITED ARABEMIRATES' -> 'AE'.
#        * ID (L96): matches INDONESIA|INDONES -> 'ID'.
#        * TH (L97): matches THAILAND|BANGKOK -> 'TH'.
malaysia_list = ['MALAYSIA', 'PENANG', 'KUALA LUMPUR', 'PULAU PINANG', 'SELANGOR', 'PERAK', 'PAHANG', 'KEDAH', 'JOHOR',
                 'KELANTAN', 'MELAKA', 'SABAH', 'NEGERI SEMBILAN', 'SARAWAK', 'TERENGGANU', 'LABUAN', 'PUTRAJAYA', 'PERLIS',
                 'IPOH', 'PETALING JAYA', 'DAMANSARA', 'KOTA KINABALU', 'SHAH ALAM', 'KOTAKINABALU',  'SHAHALAM',
                 'KUALALUMPUR', 'NEGERISEMBILAN', 'PETALINGJAYA', 'PORT KLANG', 'KUCHING', 'AMPANG', 'SUNGAI NIBONG',
                 'SUNGAI PETANI', 'SEMBILAN', 'TAIPING', 'KLUANG']

singapore_list = ['SINGAPORE', 'MARINA BAY', 'MARINABAY']

turkey_list = ['TURKIYE', 'TURKEY']

korea_list = ['SOUTH KOREA', 'SOUTHKOREA']

uae_list = ['UNITED ARAB EMIRATES', 'UAE', 'DUBAI', 'UNITEDARABEMIRATES', 'UNITED ARABEMIRATES', 'ABU DHABI']

china_list = ['BEIJING', "GUANGZHOU", "SHANGHAI", "SHENZEN", "CHINA"]

indonesia_list = ['INDONESIA', 'INDONES']

thailand_list = ['BANGKOK', 'THAILAND']


# [PROD] transliterate() and admin_ascii/state_name/priority derivations dropped (state matching retired).
def transliterate(text):
    if pd.isna(text):
        return text
    for char, replacement in unicode_to_ascii.items():
        text = text.replace(char, replacement)
    return text

country_list_df['admin_ascii'] = country_list_df['admin_name'].apply(transliterate)

# [PROD -> CTE: country_iso_ref (04_ent_remt_txn_dtl.sql L40-49)]
# [PROD] Preserved in SQL on my_eprd_tb_si.si943014_ref_fcc_country_list (C6_FCC_AAR Spec L118-122):
#        * UPPER(REGEXP_REPLACE(country, '[^A-Za-z0-9\s]', '')) AS country_name (L42)
#        * CASE WHEN UPPER(TRIM(country)) = 'NAMIBIA' THEN 'NA' ELSE UPPER(TRIM(country_iso2)) END AS iso2 (L43-46)
#        * SELECT DISTINCT ... WHERE country_iso2 IS NOT NULL (replaces country_iso dedup on L280 below).
country_list_df['country_name'] = country_list_df['country'].astype(str).str.replace(r'[^A-Za-z0-9\s]', '', regex=True).str.upper()

country_list_df['iso2'] = np.where(country_list_df['country_name'] == 'NAMIBIA', 'NA', country_list_df['iso2'])

country_list_df['state_name'] = country_list_df['admin_ascii'].astype(str).str.replace(r'[^A-Za-z0-9\s]', '', regex=True).str.upper()

country_list_df['priority'] = country_list_df['country_name'].map(priority_dict).fillna(float('inf'))


country_iso = country_list_df[['iso2', 'country_name']].drop_duplicates().dropna().reset_index().drop(columns=['index'])

# [PROD -> CTE: iwtt_country_resolved (04_ent_remt_txn_dtl.sql L86-108)]
# [PROD] Rewritten in SQL:
#        * Bugfix: Python str.replace(r'[^A-Z\s]', '') below was a literal string replace (not regex), so it was a no-op.
#        * US rule (x[-6:-2] == ' US ') generalized to: WHEN b.addr_cleaned LIKE '% US %' THEN 'US' (L98).
#        * get_country_code() trailing ' XX' lookup -> LEFT JOIN country_iso_ref iso_end ON LENGTH(TRIM(b.addr_cleaned)) >= 3
#          AND SUBSTR(TRIM(b.addr_cleaned), -3, 1) = ' ' AND SUBSTR(TRIM(b.addr_cleaned), -2) = iso_end.iso2 (L102-105).
#        * find_l2d() trailing 2-char lookup -> LEFT JOIN country_iso_ref iso_l2 ON SUBSTR(TRIM(b.addr_cleaned), -2) = iso_l2.iso2 (L106-107).
#        * Precedence change: prod evaluates RLIKE keyword rules + US check FIRST, using COALESCE(iso_end.iso2, iso_l2.iso2) as ELSE fallback (L99).
def get_country_code(x):
    if isinstance(x, str) and x != 'NAN':
        x = x.replace(r'[^A-Z\s]','')
        if len(x) >= 3 and x[-3] == ' ':
            if x[-6:-2] == ' US ':
                return 'US'
            else:
                return x[-2:]
    return np.nan

def find_l2d(x):
    if isinstance(x, str) and x!= 'NAN':
        x = x.replace(r'[^A-Z\s]','')
        return x[-2:]
    return np.nan

inward_remittance_filtered_df['country_code'] = inward_remittance_filtered_df['odrcusadd_cleaned'].apply(lambda x: get_country_code(x))
inward_remittance_join = pd.merge(inward_remittance_filtered_df, country_iso, how='left', left_on='country_code', right_on='iso2')
inward_remittance_join = inward_remittance_join.rename(columns={'country_name' : 'matched_country_code'})

inward_remittance_join['closest_l2d'] = inward_remittance_join['odrcusadd_cleaned'].apply(lambda x: find_l2d(x))
inward_remittance_join = pd.merge(inward_remittance_join, country_iso, how='left', left_on='closest_l2d', right_on='iso2')
inward_remittance_join = inward_remittance_join.drop(columns=['iso2_y', 'closest_l2d'])
inward_remittance_join = inward_remittance_join.rename(columns={'country_name' : 'matched_l2d'})


# [PROD] country_unique full-list scan (note redundant self-concat no-op on L311-313) & find_country_name()
#        replaced by SQL RLIKE CASE branches in CTE iwtt_country_resolved (04_ent_remt_txn_dtl.sql L89-98).
country_list_df['country_name_length'] = country_list_df['country_name'].str.len()
country_unique = country_list_df[['country_name', 'priority', 'country_name_length']].drop_duplicates()
country_list_df = country_list_df.drop(columns='country_name_length')
country_unique_copy = country_unique.copy()

country_unique = pd.concat([country_unique, country_unique_copy]).drop_duplicates()
country_unique = country_unique.sort_values(by=['priority', 'country_name_length', 'country_name'], ascending=[True, False, True]).reset_index().drop(columns=['index'])


def find_country_name(address, names):
    if isinstance(address, str):
        for name in malaysia_list:
            if name in address:
                return 'MALAYSIA'
        for name in singapore_list:
            if name in address:
                return 'SINGAPORE'
        for name in china_list:
            if name in address:
                return 'CHINA'
        for name in turkey_list:
            if name in address:
                return 'TURKEY'
        for name in korea_list:
            if name in address:
                return 'KOREA SOUTH'
        for name in uae_list:
            if name in address:
                return 'UNITED ARAB EMIRATES'
        for name in indonesia_list:
            if name in address:
                return 'INDONESIA'
        for name in thailand_list:
            if name in address:
                return 'THAILAND'
        for name in names:
            if name in address:
                return name
    return np.nan

inward_remittance_join['matched_country'] = inward_remittance_join['odrcusadd_cleaned'].apply(lambda x: find_country_name(x, country_unique['country_name']))


# [PROD] find_state_name() and country_state lookup (note redundant self-concat no-op on L386-388)
#        retired in prod; SQL CTE iwtt_country_resolved relies on RLIKE country/city keywords + ISO-2 suffix joins.
def find_state_name(address, state_names, country_names):
    if isinstance(address, str):
        for name in malaysia_list:
            if name in address:
                return 'MALAYSIA'
        for name in singapore_list:
            if name in address:
                return 'SINGAPORE'
        for name in china_list:
            if name in address:
                return 'CHINA'
        for name in turkey_list:
            if name in address:
                return 'TURKEY'
        for name in korea_list:
            if name in address:
                return 'KOREA SOUTH'
        for name in uae_list:
            if name in address:
                return 'UNITED ARAB EMIRATES'
        for name in indonesia_list:
            if name in address:
                return 'INDONESIA'
        for name in thailand_list:
            if name in address:
                return 'THAILAND'
        for name in state_names:
            if name in address:
                index = state_names.index(name)
                return country_names[index]
        return np.nan

country_list_df['state_name_length'] = country_list_df['state_name'].str.len()
country_state = country_list_df[['country_name', 'state_name', 'priority', 'state_name_length']].drop_duplicates()
country_list_df = country_list_df.drop(columns='state_name_length')
country_state_copy = country_state.copy()

country_state = pd.concat([country_state, country_state_copy]).drop_duplicates()
country_state = country_state[(country_state['country_name'].isin(foreign_transacted_countries)) & (country_state['state_name_length'] >= 6)]
country_state = country_state.sort_values(by=['priority', 'state_name_length', 'state_name'], ascending=[True, False, True]).reset_index().drop(columns=['index'])

inward_remittance_join['matched_state'] = inward_remittance_join['odrcusadd_cleaned'].apply(lambda x: find_state_name(x, country_state['state_name'].tolist(), country_state['country_name'].tolist()))


# [PROD -> CTE: iwtt_country_resolved (04_ent_remt_txn_dtl.sql L89-100)]
# [PROD] Bugfix: dev stripped spaces via .str.replace('[^A-Za-z]', '') before merging back to country_iso.country_name
#        (which kept spaces), breaking ISO-2 lookup for multi-word countries (e.g. UNITED ARAB EMIRATES, KOREA SOUTH).
#        Prod directly emits ISO-2 codes as ctry_cd without a round-trip country-name join.
inward_remittance_join['closest_matched_country'] = inward_remittance_join['matched_country_code'].fillna(inward_remittance_join['matched_country']).fillna(inward_remittance_join['matched_state']).fillna(inward_remittance_join['matched_l2d']).str.replace('[^A-Za-z]', '')
inward_remittance_join = pd.merge(inward_remittance_join, country_iso, how='left', left_on = 'closest_matched_country', right_on ='country_name')
inward_remittance_join.rename(columns={'iso2' : 'closest_matched_country_code'}, inplace=True)


# [PROD] Diagnostic columns (crdesc, odrcusadd, odrcusadd_cleaned, country_code, matched_*) dropped;
#        only ctry_cd + core transaction/account columns flow into CTE combined_remt (04_ent_remt_txn_dtl.sql L136-150).
inward_remittance_join = inward_remittance_join[['src_beneacc', 'payref', 'exec_date', 'pymtamt1myr', 'crdesc',  'odrcusadd', 'odrcusadd_cleaned', 'pymtccy', 'country_code', 'matched_country_code', 'matched_l2d', 'matched_country', 'matched_state', 'closest_matched_country', 'closest_matched_country_code']]


# [PROD] Output dataset inward_remittance_dest_country retired (consolidated into my_eprd_tb_fcc_cdd.ENT_REMT_TXN_DTL).
# [PROD] Bugfix: removes accidental duplicate write_with_schema() call below (written twice in dev).
inward_remittance_dest_country = dataiku.Dataset("inward_remittance_dest_country")
inward_remittance_dest_country.write_with_schema(inward_remittance_join)
inward_remittance_dest_country = dataiku.Dataset("inward_remittance_dest_country")
inward_remittance_dest_country.write_with_schema(inward_remittance_join)
