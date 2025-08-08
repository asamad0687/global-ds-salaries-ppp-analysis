# Project Title

Our repository contains the code and datasets used to answer our research questions related to the datasets. The repository also contains an in-depth analysis report, detailing any key observations we found as a group based off of our work.

## Overview

Using a dataset contianing salaries of data scientists around the world along with the cost of living index by country dataset, we were aiming to answer the following questions:

1. How does work experience level impact employee salary across the top 10 highest paying job titles, when adjusted for cost of living differences across countries?
2. Which countries offer the most competitive salaries for the top 5 highest paying job titles, after adjusting for cost of living differences?

By merging the two datasets, we were able to answer our research questions and create observations from our visualizations such as which work experience or countries were favorable in terms of higher salaries. Exploring factors such as company location and and job title helped us see how salaries for data scientists can span a broad range and reveal areas/job titles are ideal. 


## Repo Structure

In the repository there are two main folders used for completing the project.

The 'Code' folder contains the following two files:
1. data_cleaning.R
    - R file contining the data cleaning and merging of the two datasets in the 'Data' folder. This file was used universally among group members to perform data wrangling. 
2. summary_stats_code.R
    - R file contianing the summary statistics of the adjust salaries such as mean, median, etc.

The 'Data' folder contains the following two files:
1. Cost_of_Living_Index_by_Country_2024.csv
    - Supplementary dataset containing information on data scientists around the world.
2. ds_salaries.csv
    - Main dataset containing the salaries of data scientsits.
3. merged_table_clean.csv
    - Dataset outputted from the 'data_cleaning.R' containing a merged dataset used to create visualizations from.



## Data Sources and Acknowledgements

Be sure to list where you got any data used within the project. Be sure to acknowledge any one whose work or elements you're drawing upon.
- The primary dataset was obtained from Kaggle and is titled 'Data Science Job Salaries'
  - https://www.kaggle.com/datasets/ruchi798/data-science-job-salaries
- The supplementary dataset was obtained from Kaggle and is titled 'Cost of Living Index by Country'
  - https://www.kaggle.com/datasets/myrios/cost-of-living-index-by-country-by-number-2024?resource=download
 

 
## Conclusion
This project explored the global landscape of data science salaries by integrating salary data with cost of living indices. Our analysis focused on how experience levels and geography impact salary outcomes, providing both raw and cost-of-living-adjusted insights.

1. For Research Question 1, we found that experience level has a strong positive relationship with adjusted salaries. Senior and executive-level professionals consistently earned the highest adjusted salaries across job titles, emphasizing the value of experience and advanced skills in the data science job market.

2. For Research Question 2, our results identified specific countries offering the most competitive adjusted salaries for the top five highest-paying data science roles. After accounting for cost of living, certain countries stood out for their attractive compensation relative to living expenses, which can inform job seekers considering international opportunities.
By applying thorough data cleaning, merging techniques, and robust statistical analysis, our project delivered key insights into salary trends that can benefit both data science professionals and employers seeking to understand competitive compensation in a global context.


## Authors

- Diego Merino - dmm7511@psu.edu
- Abdul Samad - afs6958@psu.edu
- Xinrui Li - xql5503@psu.edu
