# Load dplyr to perform data wrangling operations
library(dplyr)

# Obtain dataset from your directory 
merged_data <- read.csv("C:/Users/revex/Downloads/merged_table_clean.csv")
# If you guys would like to run this, change the directory accordingly

# Calculate desired summary statistics
summary_stats_table <- merged_data %>%
  group_by(experience_level) %>%
  summarise(
    count = n(),
    min = min(adj_salary),
    q1 = quantile(adj_salary, 0.25),
    median = median(adj_salary),
    mean = mean(adj_salary),
    q3 = quantile(adj_salary, 0.75),
    max = max(adj_salary),
    mad = mad(adj_salary),
    sd = sd(adj_salary)
  )

# Output summary statistics table
# View(summary_stats_table)


