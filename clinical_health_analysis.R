




data<-read.csv("dataset1_clinical_health.csv")

#Q1
mean(data$SystolicBP)
median(data$SystolicBP)
sd(data$SystolicBP)
mean(data$BMI)
median(data$BMI)
sd(data$BMI)
library("psych")
describe(data$SystolicBP)
describe(data$BMI)
#q1b
str(data)
data$SmokingStatus<-as.factor(data$SmokingStatus)
data$ExerciseLevel<-as.factor(data$ExerciseLevel)
str(data)
cont_table<-table(data$SmokingStatus,data$ExerciseLevel)
freq_table1<-table(data$SmokingStatus)
freq_table2<-table(data$ExerciseLevel)
print(cont_table)
print(freq_table1)
print(freq_table2)
#q1c
Cholesterol_levels<-data$Cholesterol
hist(Cholesterol_levels,col = "pink")
str(data)
#q1d
boxplot(HbA1c~Diabetes,data = data)
plot(density(data$Age))
plot(density(data$SystolicBP))
#Q2A
cor(data$Age,data$SystolicBP,method = "pearson")
cor.test(data$Age,data$SystolicBP,method = "pearson")
hist(data$BMI)
hist(data$HbA1c)
cor(data$HbA1c,data$BMI,method = "spearman")
cor.test(data$HbA1c,data$BMI,method = "spearman")
cor(data$HbA1c,data$BMI,method = "pearson")
cor.test(data$HbA1c,data$BMI,method = "pearson")


plot(density(data$DiastolicBP))
plot(density(data$Cholesterol))
cor(data$Cholesterol,data$DiastolicBP,method = "kendall")
cor.test(data$Cholesterol,data$DiastolicBP,method = "kendall")
library(ggplot2)
ggplot(data,aes(x="Age",y="SystolicBP"))+geom_abline()+geom_smooth(method = "lm")

#Q31
model<-lm(SystolicBP~Age,data = data)
summary(model)
#Q3b
model2<-lm(SystolicBP~Age+BMI+Cholesterol,data = data)
summary(model2)
plot(model)
plot(model2)
#Q3d

model3<-glm(Diabetes~Age,data = data,family = "binomial")
summary(model3)
model4<-glm(Diabetes~BMI,data = data,family = "binomial")
summary(model4)
exp(coef(model4))
library(BSDA)
library(tidyverse)
select(SystolicBP,Gender)


library(tidyr)
format_long<-pivot_longer(data,cols = c(Gender,SystolicBP),names_to = "sex",values_to = "BP")

test2<-z.test(x=data$SystolicBP,mu=120,sigma.x = 15,alternative = "two.sided")
print(test2)
table(data$Gender)
test4<-t.test(x=data$SystolicBP,alternative = "two.sided",conf.level = 0.95)
print(test4)

# ── Install packages if needed ──────────────────────────
install.packages(c("ggplot2", "ggridges", "patchwork",
                   "viridis", "ggExtra", "scales"))

# ── Load libraries ───────────────────────────────────────
library(ggplot2)
library(ggridges)
library(patchwork)
library(viridis)
library(ggExtra)
library(scales)

# ── Simulate exemplary population (n = 300) ──────────────
set.seed(42)
n <- 300

data <- data.frame(
  Age          = round(rnorm(n, 50, 12)),
  SystolicBP   = round(rnorm(n, 127, 18)),
  DiastolicBP  = round(rnorm(n, 82,  11)),
  Cholesterol  = round(rnorm(n, 200, 35)),
  BMI          = round(rnorm(n, 26,  4), 1)
)

# ── BP risk category (for color encoding) ────────────────
data$BP_Category <- cut(
  data$SystolicBP,
  breaks = c(-Inf, 120, 130, 140, Inf),
  labels = c("Normal", "Elevated",
             "Stage 1 HTN", "Stage 2 HTN")
)

# ── Shared minimal theme ─────────────────────────────────
theme_clean <- theme_minimal(base_size = 13) +
  theme(
    plot.title      = element_text(size = 13, face = "bold",
                                   color = "#2C2C2A"),
    plot.subtitle   = element_text(size = 10, color = "#5F5E5A"),
    axis.title      = element_text(size = 10, color = "#5F5E5A"),
    axis.text       = element_text(size = 9,  color = "#888780"),
    panel.grid.major= element_line(color = "#F1EFE8", linewidth = 0.4),
    panel.grid.minor= element_blank(),
    legend.position = "bottom",
    legend.title    = element_text(size = 9),
    legend.text     = element_text(size = 8),
    plot.background = element_rect(fill = "#FAFAF9", color = NA),
    panel.background= element_rect(fill = "#FAFAF9", color = NA)
  )

bp_colors <- c("Normal"     = "#1D9E75",
               "Elevated"   = "#EF9F27",
               "Stage 1 HTN"= "#D85A30",
               "Stage 2 HTN"= "#A32D2D")





# Load required package
library(ggplot2)

# Reproducibility
set.seed(42)

# Sample size
n <- 300

# Generate synthetic health data
data <- data.frame(
  Age         = pmax(18, round(rnorm(n, mean = 50, sd = 12))),
  SystolicBP  = pmax(80, round(rnorm(n, mean = 127, sd = 18))),
  DiastolicBP = pmax(50, round(rnorm(n, mean = 82, sd = 11))),
  Cholesterol = pmax(100, round(rnorm(n, mean = 200, sd = 35))),
  BMI         = round(pmax(15, rnorm(n, mean = 26, sd = 4)), 1)
)

# Blood Pressure Categories
data$BP_Category <- cut(
  data$SystolicBP,
  breaks = c(-Inf, 120, 130, 140, Inf),
  labels = c(
    "Normal",
    "Elevated",
    "Stage 1 HTN",
    "Stage 2 HTN"
  ),
  right = FALSE
)

# Custom color palette
bp_colors <- c(
  "Normal"      = "#1D9E75",
  "Elevated"    = "#EF9F27",
  "Stage 1 HTN" = "#D85A30",
  "Stage 2 HTN" = "#A32D2D"
)

# Shared clean theme
theme_clean <- theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      size = 13,
      face = "bold",
      color = "#2C2C2A"
    ),
    plot.subtitle = element_text(
      size = 10,
      color = "#5F5E5A"
    ),
    axis.title = element_text(
      size = 10,
      color = "#5F5E5A"
    ),
    axis.text = element_text(
      size = 9,
      color = "#888780"
    ),
    panel.grid.major = element_line(
      color = "#F1EFE8",
      linewidth = 0.4
    ),
    panel.grid.minor = element_blank(),
    legend.position = "bottom",
    legend.title = element_text(size = 9),
    legend.text = element_text(size = 8),
    plot.background = element_rect(
      fill = "#FAFAF9",
      color = NA
    ),
    panel.background = element_rect(
      fill = "#FAFAF9",
      color = NA
    )
  )

# Example visualization
ggplot(data, aes(x = Age, y = SystolicBP, color = BP_Category)) +
  geom_point(size = 2.5, alpha = 0.8) +
  scale_color_manual(values = bp_colors) +
  labs(
    title = "Age vs Systolic Blood Pressure",
    subtitle = "Synthetic health dataset (n = 300)",
    x = "Age (years)",
    y = "Systolic Blood Pressure (mmHg)",
    color = "BP Category"
  ) +
  theme_clean



# ── Install packages ────────────────────────────────────
install.packages(c("ggplot2", "dplyr", "patchwork",
                   "ggtext", "scales", "forcats"))

# ── Load libraries ──────────────────────────────────────
library(ggplot2)
library(dplyr)
library(patchwork)
library(ggtext)
library(scales)
library(forcats)

# ── Dataset: Health metrics across 10 cities ────────────
set.seed(99)

cities <- c("Karachi", "Lahore", "Islamabad", "Peshawar",
            "Quetta", "Multan", "Faisalabad", "Hyderabad",
            "Rawalpindi", "Sialkot")

df <- data.frame(
  City         = cities,
  Avg_SystolicBP  = round(rnorm(10, 128, 10), 1),
  Avg_Cholesterol = round(rnorm(10, 198, 22), 1),
  Avg_BMI         = round(rnorm(10,  26,  3), 1),
  Obesity_Rate    = round(runif(10,  18, 48), 1),
  PhysicalActivity= round(runif(10,  20, 70), 1)
)

# Diverging score: deviation from national BP mean
df <- df %>%
  mutate(
    BP_Deviation = round(Avg_SystolicBP - mean(Avg_SystolicBP), 1),
    BP_Flag      = ifelse(BP_Deviation >= 0, "Above avg", "Below avg")
  )

# ── Shared theme ─────────────────────────────────────────
theme_lollipop <- theme_minimal(base_size = 13) +
  theme(
    plot.title       = element_markdown(size = 14, face = "bold",
                                        color = "#2C2C2A",
                                        margin = margin(b = 4)),
    plot.subtitle    = element_markdown(size = 10, color = "#5F5E5A",
                                        margin = margin(b = 10)),
    plot.caption     = element_text(size = 8, color = "#888780",
                                    hjust = 1),
    axis.title       = element_text(size = 10, color = "#5F5E5A"),
    axis.text        = element_text(size = 9.5, color = "#444441"),
    axis.text.y      = element_text(face = "bold"),
    panel.grid.major.x = element_line(color = "#EEEDE8", linewidth = 0.4),
    panel.grid.major.y = element_blank(),
    panel.grid.minor   = element_blank(),
    plot.background    = element_rect(fill = "#FAFAF8", color = NA),
    panel.background   = element_rect(fill = "#FAFAF8", color = NA),
    legend.position    = "top",
    legend.title       = element_blank(),
    legend.text        = element_text(size = 9)
  )



































ggplot(df,
       aes(
         x = reorder(City, Avg_SystolicBP),
         y = Avg_SystolicBP,
         color = BP_Flag
       )) +
  geom_segment(
    aes(
      x = City,
      xend = City,
      y = min(Avg_SystolicBP) - 5,
      yend = Avg_SystolicBP
    ),
    linewidth = 1.2
  ) +
  geom_point(size = 5) +
  coord_flip() +
  scale_color_manual(
    values = c(
      "Above avg" = "#D85A30",
      "Below avg" = "#1D9E75"
    )
  ) +
  labs(
    title = "Average Systolic Blood Pressure by City",
    subtitle = "Cities above and below the national average",
    x = NULL,
    y = "Average Systolic BP (mmHg)"
  ) +
  theme_lollipop
































































install.packages("ggmosaic")




library(ggplot2)
library(ggmosaic)
library(dplyr)

set.seed(42)

health <- data.frame(
  City = sample(
    c("Karachi", "Lahore", "Islamabad",
      "Faisalabad", "Multan"),
    500,
    replace = TRUE,
    prob = c(0.30, 0.25, 0.15, 0.15, 0.15)
  ),
  
  BP_Category = sample(
    c("Normal",
      "Elevated",
      "Stage 1 HTN",
      "Stage 2 HTN"),
    500,
    replace = TRUE,
    prob = c(0.35, 0.25, 0.25, 0.15)
  )
)

# Elegant palette
bp_colors <- c(
  "Normal"      = "#2A9D8F",
  "Elevated"    = "#E9C46A",
  "Stage 1 HTN" = "#F4A261",
  "Stage 2 HTN" = "#E76F51"
)

ggplot(
  data = health
) +
  geom_mosaic(
    aes(
      x = product(City),
      fill = BP_Category
    ),
    color = "white",
    linewidth = 0.8
  ) +
  scale_fill_manual(values = bp_colors) +
  labs(
    title = "Hypertension Distribution Across Pakistani Cities",
    subtitle = "Marimekko chart showing city population share and BP composition",
    x = NULL,
    y = "Proportion",
    fill = NULL
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#2C2C2A"
    ),
    plot.subtitle = element_text(
      color = "#666666"
    ),
    panel.grid = element_blank(),
    axis.text.x = element_text(
      face = "bold",
      color = "#444444"
    ),
    legend.position = "top",
    plot.background = element_rect(
      fill = "#FAFAF8",
      color = NA
    ),
    panel.background = element_rect(
      fill = "#FAFAF8",
      color = NA
    )
  )




















































library(ggplot2)
library(dplyr)

set.seed(42)

# Example data
df <- data.frame(
  City = c("Karachi","Lahore","Islamabad","Faisalabad","Multan"),
  Population = c(35, 28, 12, 15, 10),  # determines width
  Normal = c(40, 35, 50, 45, 42),
  Elevated = c(25, 30, 20, 25, 28),
  Stage1 = c(20, 22, 18, 20, 18),
  Stage2 = c(15, 13, 12, 10, 12)
)

# Calculate x positions
df <- df %>%
  mutate(
    xmin = c(0, head(cumsum(Population), -1)),
    xmax = cumsum(Population)
  )

# Create plotting data
mekko <- bind_rows(
  df %>% transmute(
    City, xmin, xmax,
    ymin = 0,
    ymax = Normal,
    Category = "Normal"
  ),
  df %>% transmute(
    City, xmin, xmax,
    ymin = Normal,
    ymax = Normal + Elevated,
    Category = "Elevated"
  ),
  df %>% transmute(
    City, xmin, xmax,
    ymin = Normal + Elevated,
    ymax = Normal + Elevated + Stage1,
    Category = "Stage 1 HTN"
  ),
  df %>% transmute(
    City, xmin, xmax,
    ymin = Normal + Elevated + Stage1,
    ymax = 100,
    Category = "Stage 2 HTN"
  )
)

# Colors
bp_colors <- c(
  "Normal" = "#2A9D8F",
  "Elevated" = "#E9C46A",
  "Stage 1 HTN" = "#F4A261",
  "Stage 2 HTN" = "#E76F51"
)

# Plot
ggplot(mekko) +
  geom_rect(
    aes(
      xmin = xmin,
      xmax = xmax,
      ymin = ymin,
      ymax = ymax,
      fill = Category
    ),
    color = "white",
    linewidth = 1
  ) +
  scale_fill_manual(values = bp_colors) +
  scale_x_continuous(
    breaks = (df$xmin + df$xmax)/2,
    labels = df$City
  ) +
  labs(
    title = "Hypertension Composition by City",
    subtitle = "Marimekko chart: Width = Population Share, Height = BP Category %",
    x = NULL,
    y = "Percentage (%)",
    fill = NULL
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16
    ),
    plot.subtitle = element_text(
      color = "grey40"
    ),
    panel.grid = element_blank(),
    axis.text.x = element_text(
      face = "bold",
      size = 10
    ),
    legend.position = "top",
    plot.background = element_rect(
      fill = "#FAFAF8",
      color = NA
    ),
    panel.background = element_rect(
      fill = "#FAFAF8",
      color = NA
    )
  )


install.packages("umap")



















































































library(ggplot2)
library(umap)
library(dplyr)

set.seed(42)

# Simulated health data
n <- 500

health <- data.frame(
  Age = rnorm(n,50,12),
  BMI = rnorm(n,26,4),
  Cholesterol = rnorm(n,200,35),
  SystolicBP = rnorm(n,128,18),
  DiabetesRisk = sample(
    c("Low","Moderate","High"),
    n,
    replace = TRUE
  )
)

# UMAP
umap_result <- umap(
  health[,1:4]
)

umap_df <- data.frame(
  UMAP1 = umap_result$layout[,1],
  UMAP2 = umap_result$layout[,2],
  Risk = health$DiabetesRisk
)

ggplot(
  umap_df,
  aes(
    UMAP1,
    UMAP2,
    color = Risk
  )
) +
  geom_point(
    size = 3,
    alpha = 0.85
  ) +
  scale_color_manual(
    values = c(
      "Low" = "#2A9D8F",
      "Moderate" = "#E9C46A",
      "High" = "#E76F51"
    )
  ) +
  labs(
    title = "UMAP Projection of Patient Profiles",
    subtitle = "Dimensionality reduction of health metrics",
    x = NULL,
    y = NULL
  ) +
  theme_minimal(base_size = 14) +
  theme(
    panel.grid = element_blank(),
    legend.position = "top",
    plot.background = element_rect(
      fill = "#FAFAF8",
      color = NA
    ),
    panel.background = element_rect(
      fill = "#FAFAF8",
      color = NA
    ),
    plot.title = element_text(
      face = "bold",
      size = 16
    )
  )









install.packages(c(
  "gganimate",
  "gifski",
  "transformr"
))





























































library(ggplot2)
library(gganimate)

set.seed(42)

df <- data.frame(
  Month = 1:24,
  Cholesterol =
    cumsum(rnorm(24,0.5,3)) + 180
)

p <- ggplot(
  df,
  aes(
    Month,
    Cholesterol
  )
) +
  geom_line(
    linewidth = 1.4,
    color = "#2A9D8F"
  ) +
  geom_point(
    size = 4,
    color = "#E76F51"
  ) +
  labs(
    title = "Average Cholesterol Trend",
    subtitle = "Month: {closest_state}",
    x = "Month",
    y = "Cholesterol (mg/dL)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.background =
      element_rect(
        fill="#FAFAF8",
        color=NA
      ),
    panel.background =
      element_rect(
        fill="#FAFAF8",
        color=NA
      )
  ) +
  transition_reveal(Month)

animate(
  p,
  width = 900,
  height = 550,
  fps = 15,
  duration = 8
)


























































library(ggplot2)
library(gganimate)

set.seed(42)

years <- 2015:2024

data <- expand.grid(
  Year = years,
  City = c(
    "Karachi",
    "Lahore",
    "Islamabad",
    "Faisalabad"
  )
)

data$BMI <- runif(
  nrow(data),
  22,
  32
)

data$BP <- runif(
  nrow(data),
  110,
  150
)

data$Population <- runif(
  nrow(data),
  1,
  15
)

ggplot(
  data,
  aes(
    BMI,
    BP,
    size = Population,
    label = City
  )
) +
  geom_point(
    alpha = 0.8
  ) +
  geom_text(
    size = 3,
    vjust = -1
  ) +
  labs(
    title = "Health Indicators Across Cities",
    subtitle = "Year: {closest_state}"
  ) +
  theme_minimal() +
  transition_states(
    Year,
    transition_length = 2,
    state_length = 1
  ) +
  ease_aes("cubic-in-out")







