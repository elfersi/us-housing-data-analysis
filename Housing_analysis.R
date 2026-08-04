###########################################################
# Project : US Housing Market - Data Analysis in R
# Author : Aya El Fersi
# Language : R
# Purpose : Exploratory data analysis and linear regression
# Dataset : USA Housing Dataset (Kaggle - ArnavGupta)
###########################################################

# Load  the tidyverse package
library(tidyverse)

# Import the dataset
housing <- read_csv("usa_housing_kaggle.csv")

# Dataset structure
glimpse(housing)

# Overall statistical summary
summary(housing)

# Key variables enabling answers to the research question
housing_key <- housing %>%
  select(Price, Bedrooms, Bathrooms, SquareFeet, YearBuilt, GarageSpaces, LotSize, CrimeRate, SchoolRating)

# Descriptive statistics
housing_key %>%
  summarise(Avg_Price=mean(Price), Median_Price=median(Price), Avg_SquareFeet=mean(SquareFeet), Avg_Bedrooms=mean(Bedrooms), Avg_Bathrooms=mean(Bathrooms), Avg_CrimeRate=mean(CrimeRate), Avg_SchoolRating=mean(SchoolRating))

# Check for missing values
colSums(is.na(housing_key))

# Observe the housing that has the highest price 
housing_key %>%
  slice_max(Price, n=1)

housing_key %>%
  slice_max(Price, n=1) %>%
  select(CrimeRate, SchoolRating)

# Price dispersion
summary(housing_key$Price)

# Housing size 
summary(housing_key$SquareFeet)

# Observe the housing that has the highest size
housing_key %>%
  slice_max(SquareFeet, n=1)

housing_key %>%
  slice_max(SquareFeet, n=1) %>%
  select(CrimeRate, SchoolRating)

# Housing bedrooms and housing bathrooms
summary(housing_key$Bedrooms)

housing_key %>%
  slice_max(Bedrooms)

housing_key %>%
  slice_min(Bedrooms)

summary(housing_key$Bathrooms)

housing_key %>%
  slice_max(Bathrooms)

housing_key %>%
  slice_min(Bathrooms)

# Crime Rate 
summary(housing_key$CrimeRate)

housing_key %>%
  slice_max(CrimeRate) %>%
  select(CrimeRate)

housing_key %>%
  slice_min(CrimeRate) %>%
  select(CrimeRate)

housing_key %>%
  slice_max(CrimeRate)

housing_key %>%
  slice_max(CrimeRate)%>%
  select(CrimeRate, SchoolRating)

# School Rating
summary(housing_key$SchoolRating)

# Spatial inequalities 
summary(housing_key[, c("Price", "CrimeRate", "SchoolRating")])

# First graph: relationship between housing price and housing size
ggplot(housing_key, aes(x=SquareFeet, y=Price))+
  geom_point(color="blue", alpha=0.6)+
  labs(title = "Relationship between housing prices and size",
       x="Size (sq ft)",
       y="Housing Price (USD)")+
  theme_minimal()

# Second graph: relationship between housing price and neighborhood crime rate
ggplot(housing_key, aes(x=CrimeRate,  y=Price))+
  geom_point(color="red", alpha=0.6)+
  labs(title = "Relationship between Housing Prices and Crime Rate",
       x="Crime Rate (%)",
       y="housing Price (USD)")+
  theme_minimal()

# Third graph: relationship between price and neighborhood school rating
ggplot(housing_key, aes(x=SchoolRating, y=Price))+
  geom_point(color="green", alpha=0.6)+
  labs(title = "Relationship between Housing Prices and School Rating",
       x="School Rating (1-9)",
       y="housing Price (USD)")+
  theme_minimal()

# Simple Regression 1: housing price and size
reg_size <- lm(Price ~ SquareFeet, data = housing_key)

summary(reg_size)

# Simple Regression 2: housing price and crime rate
reg_crimerate <- lm(Price ~ CrimeRate, data=housing_key)

summary(reg_crimerate)

# Simple Regression 3: housing price and School Rating
reg_schoolrating <- lm(Price ~ SchoolRating, data=housing_key)

summary(reg_schoolrating)

# Multiple Regression
reg_full <- lm(Price ~ SquareFeet+Bedrooms+Bathrooms+CrimeRate+SchoolRating, data = housing_key)

summary(reg_full)
