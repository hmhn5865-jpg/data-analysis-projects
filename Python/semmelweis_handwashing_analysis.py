# Project: Dr. Semmelweis and the Importance of Handwashing
# Reanalyze the data that revealed the impact of handwashing on childbed fever deaths

import pandas as pd
import matplotlib.pyplot as plt

# Load the data
yearly = pd.read_csv("data/yearly_deaths_by_clinic.csv")
monthly = pd.read_csv("data/monthly_deaths.csv")

# Calculate yearly proportion of deaths
yearly["proportion_deaths"] = yearly["deaths"] / yearly["births"]

# Visualize yearly death proportions for each clinic
for clinic in yearly["clinic"].unique():
    clinic_data = yearly[yearly["clinic"] == clinic]
    plt.plot(
        clinic_data["year"],
        clinic_data["proportion_deaths"],
        marker="o",
        label=clinic
    )

plt.xlabel("Year")
plt.ylabel("Proportion of deaths")
plt.title("Yearly Proportion of Deaths by Clinic")
plt.legend()
plt.show()

# Year with highest yearly proportion of deaths
highest_year = int(
    yearly.loc[yearly["proportion_deaths"].idxmax(), "year"]
)

# Calculate monthly proportion of deaths
monthly["date"] = pd.to_datetime(monthly["date"])
monthly["proportion_deaths"] = monthly["deaths"] / monthly["births"]

# Handwashing started on June 1, 1847
monthly["handwashing_started"] = (
    monthly["date"] >= pd.Timestamp("1847-06-01")
)

# Mean proportion before and after handwashing
monthly_summary = (
    monthly
    .groupby("handwashing_started")["proportion_deaths"]
    .mean()
    .reset_index()
)

# Calculate 95% confidence interval for the difference (after - before)
before = monthly.loc[
    ~monthly["handwashing_started"],
    "proportion_deaths"
]

after = monthly.loc[
    monthly["handwashing_started"],
    "proportion_deaths"
]

difference = after.mean() - before.mean()

# Standard error of the difference in means
se = (
    (after.var() / len(after)) +
    (before.var() / len(before))
) ** 0.5

# 95% CI using normal approximation
margin = 1.96 * se
confidence_interval = pd.Series(
    [difference - margin, difference + margin]
)

# Display results
print("Highest year:", highest_year)
print("\nMonthly summary:")
print(monthly_summary)

print("\n95% confidence interval:")
print(confidence_interval)
