# Supply Chain Performance Analysis

## Project Overview

This project analyzes supply chain performance using order, delivery, product, supplier, revenue, profit, and shipping cost data. The analysis focuses on identifying delivery delays, shipping cost inefficiencies, regional delivery risks, product category performance, and operational bottlenecks.

The goal of this project is to help the business understand which regions, shipping modes, and product categories require operational improvement, while also identifying key revenue drivers and logistics cost risks.

## Business Problem

The company needs to monitor supply chain performance more effectively, especially in terms of delivery delays, shipping cost, and product category profitability. Without a clear dashboard and structured analysis, it is difficult to identify which areas create the highest operational risk and which products contribute the most to business performance.

## Project Objectives

* Analyze overall supply chain performance.
* Identify late delivery patterns by region and shipping mode.
* Analyze revenue, profit, and shipping cost by product category.
* Identify top revenue-generating products.
* Build an interactive Power BI dashboard for business monitoring.
* Provide insights and recommendations based on SQL analysis.

## Tools Used

* MySQL
* Power BI
* Excel / CSV
* GitHub

## Dataset

The dataset used in this project is a synthetic supply chain dataset created for portfolio and learning purposes. It contains order, delivery, customer, supplier, product, revenue, shipping cost, and profit information.

The cleaned dataset contains 1,723 supply chain orders.

## Repository Structure

```text
supply-chain-performance-analysis/
├── data/
│   ├── raw/
│   │   └── supply_chain_raw.csv
│   └── cleaned/
│       └── supply_chain_cleaned.csv
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_data_cleaning.sql
│   └── 03_analysis_queries.sql
├── dashboard/
│   ├── supply_chain_dashboard.pbix
│   └── dashboard_screenshot.png
├── docs/
│   ├── dataset_overview.md
│   └── insights_and_recommendations.md
└── README.md
```

## Data Cleaning Process

The raw dataset was cleaned using MySQL. The cleaning process included:

* Removing duplicate order records
* Trimming unnecessary spaces
* Converting date columns into proper date format
* Converting numeric columns into proper numeric format
* Standardizing country names
* Standardizing product category names
* Standardizing delivery status values
* Handling missing supplier IDs
* Handling invalid shipping cost values
* Removing invalid quantity records
* Creating a cleaned table for analysis

The final cleaned table used for analysis is:

```sql
supply_chain_cleaned
```

## Dashboard Preview

![Dashboard Preview](dashboard/dashboard_screenshot.png)

## Key Metrics

| Metric                |   Value |
| --------------------- | ------: |
| Total Orders          |   1,723 |
| Total Revenue         |   1.83M |
| Total Profit          | 434.32K |
| Total Shipping Cost   | 116.92K |
| Late Delivery Rate    |  22.34% |
| Average Delivery Days |    6.89 |

## Key Insights

* The business generated total revenue of 1.83M and total profit of 434.32K from 1,723 cleaned orders.
* The overall late delivery rate is 22.34%, showing that delivery delay is still a major operational issue.
* Technology is the strongest revenue-generating category, but it also has the highest total shipping cost.
* North America has the highest late delivery rate compared to other regions.
* Economy shipping has the highest late delivery rate and the longest average delivery time.
* Top revenue products are dominated by Technology products such as Business Laptop, Smartphone X1, Smartphone Pro 5G, and Mini PC.

## Recommendations

* Investigate delivery delays in North America by reviewing warehouse performance, carrier reliability, supplier issues, and delivery routes.
* Improve Economy shipping performance because it has the highest late delivery rate and longest average delivery time.
* Review Technology category logistics cost because it generates the highest revenue but also creates the highest shipping cost.
* Monitor Same Day delivery fulfillment more closely to ensure that fast delivery promises are supported by warehouse readiness and realistic delivery targets.
* Protect top-performing Technology products by maintaining stable stock availability, reliable suppliers, and efficient shipping processes.

## Detailed Documentation

For more details, see:

* [Dataset Overview](docs/dataset_overview.md)
* [Insights and Recommendations](docs/insights_and_recommendations.md)

## How to Use This Project

1. Run `sql/01_create_database.sql` to create the database and raw table.
2. Import `data/raw/supply_chain_raw.csv` into the `supply_chain_raw` table.
3. Run `sql/02_data_cleaning.sql` to clean the raw data and create `supply_chain_cleaned`.
4. Run `sql/03_analysis_queries.sql` to perform business analysis.
5. Open `dashboard/supply_chain_dashboard.pbix` in Power BI to view the dashboard.

## Project Status

Completed.
