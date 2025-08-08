# Load dplyr to perform data wrangling operations and readr to obtain the csv files 
library(dplyr)
library(readr)

# Obtain ds_salaries dataset from your directory 
ds_salaries <- read_csv("C:/Users/revex/Downloads/ds_salaries.csv")
# If you guys would like to run this, change the directory accordingly

# Obtain supplementary dataset from your directory 
supplementary_data <- read_csv("C:/Users/revex/Downloads/Cost_of_Living_Index_by_Country_2024.csv")
# If you guys would like to run this, change the directory accordingly

# Clean data and select necessary columns from the main dataset
main_clean <- ds_salaries %>%
  select(
    experience_level,   
    job_title,          
    salary_in_usd,
    company_location
  ) %>%
  filter(                                           # Remove missing values in rows
    !is.na(experience_level),   
    !is.na(job_title),        
    !is.na(salary_in_usd),
    !is.na(company_location)  
  ) %>%
  distinct() %>%                                    # Remove duplicate rows
  mutate(                                           # Rename experience levels for clarity
    experience_level = recode(experience_level,     
                              "EN" = "EN (Entry-level)",
                              "MI" = "MI (Mid-level)",
                              "SE" = "SE (Senior-level)",
                              "EX" = "EX (Executive-level)")
  )

# Clean data and select necessary columns from the supplementary dataset
supplementary_clean <- supplementary_data %>%
  select(
    Country, 
    `Cost of Living Plus Rent Index`
  ) %>% 
  filter(                                           # Remove missing values in rows
    !is.na(Country), 
    !is.na(`Cost of Living Plus Rent Index`)
  ) %>%
  distinct() %>%                                    # Remove duplicate rows
  rename(company_location = Country,
         cost_of_living_index = `Cost of Living Plus Rent Index`)


# unique(main_clean$company_location)
# ^ Running this gave me all the countries from the cleaned ds_salaries dataset 
# Then manually wrote the full names for the corresponding country in a data frame since our supplementary dataset only had full names for the country
corresponding_country <- data.frame(
  company_location = c("DE", "JP", "GB", "HN", "US", "HU", "NZ", "FR", "IN", "PK", 
                       "CN", "GR", "AE", "NL", "MX", "CA", "AT", "NG", "ES", "PT", 
                       "DK", "IT", "HR", "LU", "PL", "SG", "RO", "IQ", "BR", "BE", 
                       "UA", "IL", "RU", "MT", "CL", "IR", "CO", "MD", "KE", "SI", 
                       "CH", "VN", "AS", "TR", "CZ", "DZ", "EE", "MY", "AU", "IE"),
  
  country_full_name = c("Germany", "Japan", "United Kingdom", "Honduras", "United States", "Hungary", 
                   "New Zealand", "France", "India", "Pakistan", "China", "Greece", 
                   "United Arab Emirates", "Netherlands", "Mexico", "Canada", "Austria", 
                   "Nigeria", "Spain", "Portugal", "Denmark", "Italy", "Croatia", 
                   "Luxembourg", "Poland", "Singapore", "Romania", "Iraq", "Brazil", 
                   "Belgium", "Ukraine", "Israel", "Russia", "Malta", "Chile", "Iran", 
                   "Colombia", "Moldova", "Kenya", "Slovenia", "Switzerland", "Vietnam", 
                   "American Samoa", "Turkey", "Czech Republic", "Algeria", "Estonia", 
                   "Malaysia", "Australia", "Ireland")
)

# Matched the company_location from our main dataset with the country_full_name from our supplementary dataset with the newly 
# created dataframe so the country names are now the full country names rather than abbreviations
main_clean_full_country_names <- main_clean %>%
  left_join(
    corresponding_country, 
    by = "company_location"
  ) %>%
  mutate(
    company_location = country_full_name
  ) %>%
  select(
    -country_full_name
  )

# Merge the datasets and calculate adjusted salary 
merged_table <- main_clean_full_country_names %>%
  left_join(
    supplementary_clean, 
    by = "company_location"
  ) %>%
  mutate(
    adj_salary = (salary_in_usd / cost_of_living_index) * 100
  ) %>%
  filter(                                           # Remove missing values in our new columns since the 
                                                    # main and supplementary dataset did not share the same countries for some
    !is.na(cost_of_living_index),
    !is.na(adj_salary)
  )

# Output our merged dataset to see if it is working
# View(merged_table)

# Save the final cleaned dataset
write_csv(
  merged_table,
  file = "C:/Users/revex/Downloads/merged_table_clean.csv"  # Change path accordingly
)
