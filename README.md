# ola-sales-analysis-sql-powerbi

A comprehensive data analytics project analyzing Ola sales data using SQL, Power BI, Excel, and MS Word.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Tools & Technologies](#tools--technologies)
- [Screenshots](#screenshots)
- [Business Problem](#business-problem)
- [Project Structure](#project-structure)
- [Dataset](#dataset)
- [Author & Contact](#author--contact)
- [Future Work](#future-work)

---

## Overview

This project demonstrates analytical skills by simulating and analyzing Ola sales data. Key steps include:

- Generating a dataset with 100,000+ rows and 20 columns using AI.
- Data cleaning and organization in Excel.
- Uploading data to a PostgreSQL database.
- Performing business-driven analysis using SQL queries.
- Connecting the database to Power BI for interactive dashboards.
- Summarizing insights in a MS Word report.
- Managing the project in a GitHub repository.

---

## Features

- Interactive Power BI dashboards with filters and drill-downs.
- Data cleaning and transformation using SQL.
- Creation of SQL views and functions.
- Identification of key performance indicators (KPIs) such as sales growth and revenue trends.
- End-to-end reporting workflow from PostgreSQL to Power BI.
- Final report summarizing analytical insights.

---

## Installation

1. Install and configure PostgreSQL.
2. Run `sql/create_upload_table.sql` in your SQL tool (e.g., pgAdmin) to load data.
3. Install Power BI Desktop ([download here](https://powerbi.microsoft.com/desktop/)).
4. Open `report/ola_sales_data_analysis_dashboard.pbix` in Power BI.
5. Update database connection settings in Power BI to connect to your PostgreSQL server.

---

## Usage

- Run `sql/analysis_for_real_world_question.sql` to generate summary tables for analysis.
- Use dashboard filters in Power BI to explore sales volume, vehicle data, ratings, and revenue.
- Review the MS Word report for summarized findings.

---

## Tools & Technologies

- Power BI
- SQL (PostgreSQL)
- pgAdmin
- Excel
- Analytical and visualization skills
- ChatGPT (for data generation)
- MS Word

---

## Screenshots

![SQL Query Screenshot](screenshot/sql.png)
![Dashboard Page 1 Screenshot](screenshot/dashboard1.png)
![Dashboard Last Page Screenshot](screenshot/dashboard.png)

---

## Business Problem

Key business questions addressed:

- What is the total revenue this month?
- Which vehicle generates the most revenue?
- What is the biggest reason for ride cancellations?
- Which city generates the most revenue?
- What time of day has the most rides?
- Which day of the week has the most rides?
- What is the average driver rating?
- What is the average distance per vehicle?
- Which vehicle covers the most distance?
- Top 5 drivers with highest revenue.
- Revenue and ride trends over the year.
- Online payment vs. cash payment revenue.
- Locations and vehicles with most cancellations.
- Top customer by ride count and revenue.

---

## Project Structure

```
ola-sales-analysis-sql-powerbi/
│   README.md
│   .gitignore
├── data/
│   ├── Bookings-100000-Rows-July.csv
│   └── driver_ids1.csv
├── report/
│   ├── ola_sales_data_analysis_report.docx
│   └── ola_sales_data_analysis_dashboard.pbix
├── sql/
│   ├── analysis_for_real_world_question.sql
│   └── create_upload_table.sql
└── screenshot/
    ├── sql.png
    ├── dashboard1.png
    └── dashboard.png
```
---
## Dataset

The dataset used for this project includes:

1. **Bookings Data**: A CSV file containing 100,000+ rows of ride booking data, including features such as:
- Date
- Time
- Booking_ID
- Booking_Status
- Customer_ID
- Vehicle_Type
- Pickup_Location
- Drop_Location
- V_TAT
- C_TAT
- Cancelled_Rides_by_Customer
- Cancelled_Rides_by_Driver
- Incomplete_Rides
- Incomplete_Rides_Reason
- Booking_Value
- Payment_Method
- Ride_Distance
- Driver_Ratings
- Customer_Rating

2. **Driver IDs**: A CSV file which contains driver id which i forgot to add in the main dataset during generation using AI. This file includes:

- Driver ID

---
## Author & Contact
- **Author**: Prince Kushwaha
- **Contact**: [www.linkedin.com/in/prince-kushwaha-86bb11372](www.linkedin.com/in/prince-kushwaha-86bb11372)

---

## Future Work
- Perform EDA using pandas and matplotlib/seaborn in Python.
- Enhance data visualization in Power BI.
- Implement machine learning models for predictive analytics.
- Expand dataset with additional features (e.g., weather data, traffic conditions).
- Automate data pipeline from PostgreSQL to Power BI.