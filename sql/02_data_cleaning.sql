USE supply_chain_analytics;

-- =====================================================
-- 1. Preview raw data
-- =====================================================

SELECT *
FROM supply_chain_raw
LIMIT 10;


-- =====================================================
-- 2. Check total rows
-- =====================================================

SELECT COUNT(*) AS total_rows
FROM supply_chain_raw;


-- =====================================================
-- 3. Check table columns
-- =====================================================

SHOW COLUMNS FROM supply_chain_raw;


-- =====================================================
-- 4. Check missing values
-- =====================================================

SELECT 
    SUM(CASE WHEN order_id IS NULL OR order_id = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN order_date IS NULL OR order_date = '' THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN ship_date IS NULL OR ship_date = '' THEN 1 ELSE 0 END) AS missing_ship_date,
    SUM(CASE WHEN planned_delivery_date IS NULL OR planned_delivery_date = '' THEN 1 ELSE 0 END) AS missing_planned_delivery_date,
    SUM(CASE WHEN actual_delivery_date IS NULL OR actual_delivery_date = '' THEN 1 ELSE 0 END) AS missing_actual_delivery_date,
    SUM(CASE WHEN supplier_id IS NULL OR supplier_id = '' THEN 1 ELSE 0 END) AS missing_supplier_id,
    SUM(CASE WHEN shipping_cost IS NULL OR shipping_cost = '' THEN 1 ELSE 0 END) AS missing_shipping_cost
FROM supply_chain_raw;


-- =====================================================
-- 5. Check duplicate order_id
-- =====================================================

SELECT 
    order_id,
    COUNT(*) AS total_count
FROM supply_chain_raw
GROUP BY order_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 6. Check unique values for important text columns
-- =====================================================

SELECT DISTINCT delivery_status
FROM supply_chain_raw
ORDER BY delivery_status;

SELECT DISTINCT country
FROM supply_chain_raw
ORDER BY country;

SELECT DISTINCT region
FROM supply_chain_raw
ORDER BY region;

SELECT DISTINCT shipping_mode
FROM supply_chain_raw
ORDER BY shipping_mode;

SELECT DISTINCT category
FROM supply_chain_raw
ORDER BY category;


-- =====================================================
-- 7. Check possible invalid numeric values
-- =====================================================

SELECT *
FROM supply_chain_raw
WHERE CAST(quantity AS SIGNED) <= 0;

SELECT *
FROM supply_chain_raw
WHERE CAST(shipping_cost AS DECIMAL(10,2)) < 0;


-- =====================================================
-- 8. Check invalid delivery date chronology
-- actual_delivery_date should not be before order_date
-- =====================================================

SELECT *
FROM supply_chain_raw
WHERE actual_delivery_date <> ''
  AND actual_delivery_date < order_date;