# us-housing-data-analysis
Empirical analysis of US housing prices using  R (Kaggle Dataset)
# US Housing Market – Data Analysis in R

## Project Overview
**Context:** Data Analysis and Software course, M1 BDEEM, December 2025 – January 2026 · Individual academic project

Empirical analysis of housing prices in the US using Kaggle data.

Tools: R (tidyverse)  
Methods: Descriptive statistics, visualization, linear regression  
Key insight: Housing prices are highly heterogeneous and cannot be explained by size, crime rate, or school quality alone.


## Data
Source: Kaggle – USA Housing Dataset (ArnavGupta)  
https://www.kaggle.com/datasets/arnavgupta1205/usa-housing-dataset

Main variables:
- Price (dependent variable)
- SquareFeet
- Bedrooms, Bathrooms
- YearBuilt
- CrimeRate
- SchoolRating
- ZipCode


## Methodology
Workflow 
- Data import and inspection
- Missing values check on key variables
- Exploratory Data Analysis (EDA)
- Data visualization
- Simple Linear Regression
- Multiple Linear Regression
- Interpretation of statistical results 


## Results
- Housing prices range from 112k to 999k USD  
- No statistically significant relationship between prices and:
  - property size
  - crime rate
  - school quality  
- Multivariate regression explains almost none of the price variation (R² = 0.0043, p = 0.937)
- The analysis suggests that important explanatory variables are missing from the dataset (e.g., household income, precise location, and mortgage conditions), limiting the explanatory power of the regression models.  
-Household income directly determines purchasing power and willingness to pay, precise location influences access to city centers and amenities, and mortgage availability shapes demand through borrowing capacity. Including these variables would better explain housing price variation beyond basic property characteristics.

## Files
- `housing_analysis.R` → R script  
- `US_Housing_Analysis_Report.pdf` → Full academic-style report  


## Key Takeaway
This project demonstrates the limits of linear regression when key economic drivers
are missing from the dataset.

# Skills Demonstrated 

- Data Import
- Data Cleaning
- Exploratory Data Analysis
- Data visualization
- Linear Regression
- Statistical Interpretation
- R Programming
- tidyverse
- ggplot2
