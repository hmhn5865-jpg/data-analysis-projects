# Project: Investigating Netflix Movies
# Explore Netflix data to understand movies from the 1990s

import pandas as pd
import matplotlib.pyplot as plt

# Load data
netflix_df = pd.read_csv("netflix_data.csv")

# Filter 1990s movies
netflix_90s = netflix_df[(netflix_df["release_year"] >= 1990) & (netflix_df["release_year"] < 2000)]

# Most frequent movie duration (mode)
duration = int(netflix_90s["duration"].mode()[0])

# Short action movies (< 90 min)
short_movie_count = netflix_90s[
    (netflix_90s["type"] == "Movie") &
    (netflix_90s["genre"] == "Action") &
    (netflix_90s["duration"] < 90)
].shape[0]

# Print results
print(duration)
print(short_movie_count)

# Visualization: distribution of durations
plt.hist(netflix_90s["duration"], bins=20)
plt.title("Movie Duration Distribution (1990s)")
plt.xlabel("Duration (minutes)")
plt.ylabel("Number of Movies")
plt.show()
