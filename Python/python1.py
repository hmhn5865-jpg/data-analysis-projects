# Import Required Packages
import pandas as pd
from sklearn.preprocessing import StandardScaler
from sklearn.cluster import KMeans

# Load dataset
penguins_df = pd.read_csv("penguins.csv")

# Remove missing values
penguins_df = penguins_df.dropna()

# Convert sex to numeric
penguins_df["sex"] = penguins_df["sex"].map({"MALE": 0, "FEMALE": 1})

# Features for clustering
X = penguins_df.copy()

# Scale the data
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# Fit KMeans (3 penguin species expected)
kmeans = KMeans(n_clusters=3, random_state=42, n_init=10)
penguins_df["cluster"] = kmeans.fit_predict(X_scaled)

# Mean of original numeric variables by cluster
stat_penguins = (
    penguins_df
    .groupby("cluster")
    .mean(numeric_only=True)
    .drop(columns="cluster", errors="ignore")
)

print(stat_penguins)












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