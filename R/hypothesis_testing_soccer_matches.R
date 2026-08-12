# Project: Hypothesis Testing with Men's and Women's Soccer Matches
# Question: Are more goals scored in women's international soccer matches than men's?
# H0: Mean goals in women's matches = mean goals in men's matches
# HA: Mean goals in women's matches > mean goals in men's matches
# Significance level: 10%

library(tidyverse)

# Read the data
women_results <- read_csv("women_results.csv", show_col_types = FALSE)
men_results <- read_csv("men_results.csv", show_col_types = FALSE)

# Filter for FIFA World Cup matches after 2002-01-01
women_world_cup <- women_results %>%
  filter(
    date > "2002-01-01",
    tournament == "FIFA World Cup"
  ) %>%
  mutate(goals = home_score + away_score)

men_world_cup <- men_results %>%
  filter(
    date > "2002-01-01",
    tournament == "FIFA World Cup"
  ) %>%
  mutate(goals = home_score + away_score)

# Wilcoxon rank-sum test
test_result <- wilcox.test(
  women_world_cup$goals,
  men_world_cup$goals,
  alternative = "greater"
)

# Store p-value and decision
result_df <- data.frame(
  p_val = test_result$p.value,
  result = ifelse(
    test_result$p.value < 0.10,
    "reject",
    "fail to reject"
  )
)

result_df
