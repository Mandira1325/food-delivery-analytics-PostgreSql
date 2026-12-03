# food-delivery-analytics-PostgreSql
Designed a PostgreSQL-based data warehouse for food delivery analytics using Star Schema modelling. Performed data cleaning, validation, dimensional modelling, and fact table creation to enable efficient analysis of restaurant performance, ratings, cuisine trends, and sales insights.

# Food Delivery Data Warehouse & Analytics Using PostgreSQL
Project Overview -
This project demonstrates the design and implementation of a PostgreSQL-based Data Warehouse for food delivery analytics. The solution transforms raw transactional data into a structured analytical model using dimensional modelling principles and 
a Star Schema architecture.
The project focuses on data cleaning, validation, data modelling, and SQL-based analytical reporting to generate meaningful business insights from restaurant and food delivery data.

# Business Problem
Raw food delivery datasets often contain redundant information and are not optimized for analytical reporting. 
The objective of this project is to:
Clean and validate source data
Identify and handle missing values
Design a scalable Star Schema
Build Fact and Dimension tables
Improve query performance and reporting efficiency
Generate business insights using SQL
# Dataset Information
The source dataset contains information related to:
State
City
Location
Order Date
Restaurant Name
Category/Cuisine
Dish Name
Price (INR)
Rating
Rating Count

# Data Quality Checks
The following validations were performed:
Null Value Analysis
Checked for missing values in all columns. 
Consistency checks across dimensions
# Data Warehouse Architecture
# Star Schema Design
The analytical model consists of one fact table and multiple dimension tables.

Dimension Tables
dim_date
Attributes:
Date
Year
Month
Quarter
Week

dim_location
Attributes:
State
City
Location

dim_restaurant
Attributes:
Restaurant Name
dim_category
Attributes:

Category/Cuisine
dim_dish
Attributes:

Dish Name
Fact Table
fact_swiggy_orders
Measures:

Price_INR
Rating
Rating_Count
Foreign Keys:

Date Key
Location Key
Restaurant Key
Category Key
Dish Key
Project Workflow
Import raw dataset into PostgreSQL
Perform data cleaning and validation
Create dimension tables
Generate surrogate keys
Populate dimensions with distinct values
Build fact table
Establish relationships between dimensions and fact table
Perform analytical queries for reporting
Analytics Performed
Sales Analysis
Total sales
Average order value
Sales by city
Sales by state
Restaurant Performance Analysis
Top-performing restaurants
Highest-rated restaurants
Most-reviewed restaurants

Cuisine Analysis
Popular food categories
Revenue contribution by category

Location Analysis
Regional performance comparison
City-level sales trends

Rating Analysis
Average ratings by restaurant
Category-wise rating comparison

# Technologies Used
PostgreSQL
SQL
Data Cleaning
Data Validation
Dimensional Modelling
Star Schema Design
Data Warehousing
Business Analytics

# Key Learnings
Data Warehouse Design
Dimensional Modelling
Star Schema Implementation
Fact and Dimension Table Creation
SQL Query Optimization
Data Quality Management
Analytical Reporting

#Repository Structure
food-delivery-data-warehouse-postgresql/
│
├── dataset/
│   └── raw_data.csv
│
├── sql/
│   ├── data_cleaning.sql
│   ├── create_dimensions.sql
│   ├── create_fact_table.sql
│   ├── data_loading.sql
│   └── analytics_queries.sql
│
├── screenshots/
│   └── schema_diagram.png
│
└── README.md
# Outcomes
Successfully transformed raw food delivery data into a structured PostgreSQL Data Warehouse using Star Schema modelling, enabling efficient reporting and analytical insights on restaurant performance, customer ratings, cuisine trends, sales metrics, and regional business performance.
