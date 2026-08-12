# Project: Analyzing Crime in Los Angeles
# Support the LAPD by analyzing crime data to identify patterns

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

crimes = pd.read_csv("crimes.csv", dtype={"TIME OCC": str})
crimes.head()

# 1. Find the hour with the highest frequency of crimes
crimes["Hour"] = crimes["TIME OCC"].str[:2].astype(int)
peak_crime_hour = crimes["Hour"].value_counts().idxmax()

# 2. Find the area with the largest frequency of night crimes
# Night crimes: between 10 PM and 3:59 AM (22:00 - 03:59)
night_crimes = crimes[(crimes["Hour"] >= 22) | (crimes["Hour"] < 4)]
peak_night_crime_location = night_crimes["AREA NAME"].value_counts().idxmax()

# 3. Create victim age groups and count crimes
age_bins = [0, 17, 25, 34, 44, 54, 64, np.inf]
age_labels = ["0-17", "18-25", "26-34", "35-44", "45-54", "55-64", "65+"]

crimes["Vict Age Group"] = pd.cut(
    crimes["Vict Age"],
    bins=age_bins,
    labels=age_labels
)

victim_ages = crimes["Vict Age Group"].value_counts().reindex(age_labels)

# Display results
print(peak_crime_hour)
print(peak_night_crime_location)
print(victim_ages)
