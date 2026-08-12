# Project: Data-Driven Product Management - Conducting a Market Analysis
# Analyze Google Trends fitness keyword data to gauge demand for digital fitness classes

import pandas as pd

# Load datasets
workout = pd.read_csv("data/workout.csv")
three_keywords = pd.read_csv("data/three_keywords.csv")
workout_geo = pd.read_csv("data/workout_geo.csv")
three_keywords_geo = pd.read_csv("data/three_keywords_geo.csv")

# Standardize column names
workout.columns = workout.columns.str.strip().str.lower()
three_keywords.columns = three_keywords.columns.str.strip().str.lower()
workout_geo.columns = workout_geo.columns.str.strip().str.lower()
three_keywords_geo.columns = three_keywords_geo.columns.str.strip().str.lower()

# Convert month columns to datetime
workout["month"] = pd.to_datetime(workout["month"])
three_keywords["month"] = pd.to_datetime(three_keywords["month"])

# 1. Year of peak global interest in "workout"
year_str = str(workout.loc[workout["workout_worldwide"].idxmax(), "month"].year)

# 2. Most popular keyword during the COVID pandemic (2020)
covid = three_keywords[three_keywords["month"].dt.year == 2020]
peak_covid = covid.drop(columns="month").mean().idxmax()

# 3. Most popular keyword currently (latest month)
current = three_keywords.drop(columns="month").iloc[-1].idxmax()

# 4. Country with highest workout interest
top_country = (
    workout_geo[workout_geo["country"].isin(["United States", "Australia", "Japan"])]
    .sort_values("workout_2018_2023", ascending=False)
    .iloc[0]["country"]
)

# 5. Philippines vs Malaysia: highest home workout interest
home_workout_geo = (
    three_keywords_geo[
        three_keywords_geo["country"].isin(["Philippines", "Malaysia"])
    ]
    .sort_values("home_workout_2018_2023", ascending=False)
    .iloc[0]["country"]
)

# Display answers
print(year_str)
print(peak_covid)
print(current)
print(top_country)
print(home_workout_geo)
