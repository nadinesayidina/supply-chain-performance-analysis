# Dataset Overview

## Dataset Description

This project uses a synthetic supply chain dataset created for a data analyst portfolio project. The dataset contains order, delivery, customer, supplier, product, revenue, shipping cost, and profit information.

The purpose of this dataset is to analyze supply chain performance, especially delivery delays, shipping cost efficiency, regional performance, product category performance, and operational bottlenecks.

## Dataset Source

Synthetic dataset created for portfolio and learning purposes.

## Data Scope

The dataset includes supply chain order records from multiple regions, product categories, shipping modes, suppliers, and customer segments.

## Main Columns

* `order_id`: Unique order identifier
* `order_date`: Date when the order was placed
* `ship_date`: Date when the order was shipped
* `planned_delivery_date`: Expected delivery date
* `actual_delivery_date`: Actual delivery date
* `delivery_status`: Delivery condition, such as On Time, Early, Late, or Returned
* `late_days`: Number of late delivery days
* `customer_id`: Unique customer identifier
* `customer_segment`: Customer type or segment
* `country`: Country where the order was delivered
* `region`: Delivery region
* `city`: Delivery city
* `warehouse_id`: Warehouse identifier
* `supplier_id`: Supplier identifier
* `shipping_mode`: Shipping method used
* `order_priority`: Order priority level
* `product_id`: Product identifier
* `category`: Product category
* `sub_category`: Product sub-category
* `product_name`: Product name
* `quantity`: Number of units ordered
* `unit_price`: Selling price per unit
* `unit_cost`: Product cost per unit
* `discount`: Discount applied
* `revenue`: Total revenue from the order
* `shipping_cost`: Shipping cost for the order
* `profit`: Profit generated from the order
* `payment_method`: Payment method used by the customer

## Data Cleaning Summary

The raw data was cleaned using MySQL. The cleaning process included:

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
* Flagging data quality issues

## Data Quality Issues Found

The cleaned dataset contains the following data quality flags:

| Data Quality Flag     | Total Rows |
| --------------------- | ---------: |
| Valid                 |      1,671 |
| Invalid Delivery Date |         25 |
| Missing Supplier      |         17 |
| Invalid Shipping Cost |         10 |

## Cleaned Dataset Size

After the cleaning process, the final cleaned table contains:

* Total cleaned orders: 1,723
* Total valid rows: 1,671
* Total rows with data quality flags: 52

## Final Cleaned Table

The final cleaned table used for analysis is:

`supply_chain_cleaned`
