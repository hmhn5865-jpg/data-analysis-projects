# Project: Exploring NYC Public School Test Result Scores
# Answer key questions about NYC public school SAT performance

import pandas as pd

# Read the data
schools = pd.read_csv("schools.csv")

# 1. Best math schools (average math score >= 640)
best_math_schools = (
    schools[schools["average_math"] >= 640]
    [["school_name", "average_math"]]
    .sort_values("average_math", ascending=False)
)

# 2. Calculate total SAT score
schools["total_SAT"] = (
    schools["average_math"]
    + schools["average_reading"]
    + schools["average_writing"]
)

# Top 10 schools by total SAT score
top_10_schools = (
    schools[["school_name", "total_SAT"]]
    .sort_values("total_SAT", ascending=False)
    .head(10)
)

# 3. Borough with the largest standard deviation in total SAT score
borough_stats = (
    schools.groupby("borough")["total_SAT"]
    .agg(["count", "mean", "std"])
    .reset_index()
)

largest_std_dev = (
    borough_stats.loc[borough_stats["std"].idxmax()]
    .to_frame()
    .T
    .rename(columns={
        "count": "num_schools",
        "mean": "average_SAT",
        "std": "std_SAT"
    })
)

largest_std_dev[["num_schools", "average_SAT", "std_SAT"]] = (
    largest_std_dev[["num_schools", "average_SAT", "std_SAT"]]
    .astype(float)
    .round(2)
)

# Display results
print("Best Math Schools:")
display(best_math_schools)

print("Top 10 Schools:")
display(top_10_schools)

print("Largest Standard Deviation:")
display(largest_std_dev)
