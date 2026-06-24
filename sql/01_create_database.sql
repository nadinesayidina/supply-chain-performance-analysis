-- =====================================================
-- 01_create_database.sql
-- Supply Chain Performance Analysis Project
-- Create database and raw/staging table
-- =====================================================

-- Delete old database if it already exists
DROP DATABASE IF EXISTS supply_chain_analytics;

-- Create new database
CREATE DATABASE supply_chain_analytics;

-- Use the database
USE supply_chain_analytics;

-- Create raw table for importing CSV data
CREATE TABLE supply_chain_raw (
    order_id TEXT,
    order_date TEXT,
    ship_date TEXT,
    planned_delivery_date TEXT,
    actual_delivery_date TEXT,
    delivery_status TEXT,
    late_days TEXT,
    customer_id TEXT,
    customer_segment TEXT,
    country TEXT,
    region TEXT,
    city TEXT,
    warehouse_id TEXT,
    supplier_id TEXT,
    shipping_mode TEXT,
    order_priority TEXT,
    product_id TEXT,
    category TEXT,
    sub_category TEXT,
    product_name TEXT,
    quantity TEXT,
    unit_price TEXT,
    unit_cost TEXT,
    discount TEXT,
    revenue TEXT,
    shipping_cost TEXT,
    profit TEXT,
    payment_method TEXT
);