# -*- coding: utf-8 -*-
import dataiku
import pandas as pd, numpy as np
from dataiku import pandasutils as pdu

# Read recipe inputs
review_acct_uat = dataiku.Dataset("review_acct_uat")
review_acct_uat_df = review_acct_uat.get_dataframe()





# Write recipe outputs
review_acct_uat_teradata = dataiku.Dataset("review_acct_uat_teradata")
review_acct_uat_teradata.write_with_schema(review_acct_uat_df)
