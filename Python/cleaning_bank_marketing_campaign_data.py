# Project: Cleaning Bank Marketing Campaign Data
# Clean, reformat, and split bank marketing data into three structured CSV files

import pandas as pd
import numpy as np

# Load data
df = pd.read_csv("bank_marketing.csv")

# CLIENT
client = df[[
    "client_id",
    "age",
    "job",
    "marital",
    "education",
    "credit_default",
    "mortgage"
]].copy()

client["job"] = client["job"].str.replace(".", "_", regex=False)
client["education"] = (
    client["education"]
    .str.replace(".", "_", regex=False)
    .replace("unknown", np.nan)
)
client["credit_default"] = client["credit_default"].eq("yes")
client["mortgage"] = client["mortgage"].eq("yes")

# CAMPAIGN
campaign = df[[
    "client_id",
    "number_contacts",
    "contact_duration",
    "previous_campaign_contacts",
    "previous_outcome",
    "campaign_outcome",
    "day",
    "month"
]].copy()

campaign["previous_outcome"] = campaign["previous_outcome"].eq("success")
campaign["campaign_outcome"] = campaign["campaign_outcome"].eq("yes")

campaign["last_contact_date"] = pd.to_datetime(
    "2022-" + campaign["month"] + "-" + campaign["day"].astype(str),
    format="%Y-%b-%d"
)

campaign = campaign.drop(columns=["day", "month"])

# ECONOMICS
economics = df[[
    "client_id",
    "cons_price_idx",
    "euribor_three_months"
]].copy()

# SAVE FILES
client.to_csv("client.csv", index=False)
campaign.to_csv("campaign.csv", index=False)
economics.to_csv("economics.csv", index=False)
