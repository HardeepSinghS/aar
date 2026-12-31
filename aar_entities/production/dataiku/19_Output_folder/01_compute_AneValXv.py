# -*- coding: utf-8 -*-
import dataiku
import pandas as pd, numpy as np
import csv
from dataiku import pandasutils as pdu
from datetime import datetime

# Read recipe inputs
file_name_prefix_cust_rev = "AAR_CUST_REVIEW_SUMMARY"
file_name_prefix_acct_actv = "ENT_MO_ACCT_ACTV_SUM"
file_name_prefix_ent_cust = "AAR_ENT_CUST_PROFILE"

file_ext = ".dat"
file_name_date = datetime.today().strftime('%Y%m%d')

full_file_name_cust_rev = f"{file_name_date}/{file_name_prefix_cust_rev}_{file_name_date}{file_ext}"
full_file_name_acct_actv = f"{file_name_date}/{file_name_prefix_acct_actv}_{file_name_date}{file_ext}"
full_file_name_indiv_cust = f"{file_name_date}/{file_name_prefix_ent_cust}_{file_name_date}{file_ext}"

# Read recipe inputs
# Dataset AAR_CUST_REVIEW_SUMMARY renamed to AAR_CUST_REVIEW_SUMMARY_UPDATED by 00159664 on 2026-12-04 02:22:55
AAR_CUST_REVIEW_SUMMARY = dataiku.Dataset("AAR_CUST_REVIEW_SUMMARY")
df_cust_rev = AAR_CUST_REVIEW_SUMMARY.get_dataframe()

# Dataset AAR_ACCT_ACTV_MO_SNAP renamed to AAR_ACCT_ACTV_MO_SNAP_UPDATED by 00159664 on 2026-12-04 02:22:55
ENT_MO_ACCT_ACTV_SUM = dataiku.Dataset("ENT_MO_ACCT_ACTV_SUM")
df_acct_actv = ENT_MO_ACCT_ACTV_SUM.get_dataframe()

# Dataset AAR_INDIV_CUST_PROFILE renamed to AAR_INDIV_CUST_PROFILE_UPDATED by 00159664 on 2026-12-04 02:22:55
AAR_ENT_CUST_PROFILE = dataiku.Dataset("AAR_ENT_CUST_PROFILE")
df_ent_cust = AAR_ENT_CUST_PROFILE.get_dataframe()

# Write recipe outputs
COMMENT_EXPORT = dataiku.Folder("AneValXv")

COMMENT_EXPORT.upload_stream(full_file_name_cust_rev , df_cust_rev.to_csv(index=False,
                                                        sep="§",
                                                        quoting=csv.QUOTE_ALL,
                                                        quotechar='"',
                                                        encoding="utf-8"
                                                       )
                            )

COMMENT_EXPORT.upload_stream(full_file_name_acct_actv , df_acct_actv.to_csv(index=False,
                                                        sep="§",
                                                        encoding="utf-8"
                                                       )
                            )

COMMENT_EXPORT.upload_stream(full_file_name_indiv_cust , df_ent_cust.to_csv(index=False,
                                                        sep="§",
                                                        encoding="utf-8"
                                                       )
                            )

COMMENT_EXPORT_info = COMMENT_EXPORT.get_info()
