USE supply_chain_analytics;

-- =====================================================
-- Analysis queries will be written after the cleaned table is created.
-- Current target table later: supply_chain_cleaned
-- =====================================================


-- 1. Total orders
-- SELECT COUNT(DISTINCT order_id) AS total_orders
-- FROM supply_chain_cleaned;


-- 2. Total revenue
-- SELECT SUM(revenue) AS total_revenue
-- FROM supply_chain_cleaned;


-- 3. Total shipping cost
-- SELECT SUM(shipping_cost) AS total_shipping_cost
-- FROM supply_chain_cleaned;


-- 4. Total profit
-- SELECT SUM(profit) AS total_profit
-- FROM supply_chain_cleaned;


-- 5. Late delivery rate
-- SELECT 
--     COUNT(*) AS total_orders,
--     SUM(CASE WHEN delivery_status = 'Late' THEN 1 ELSE 0 END) AS late_orders,
--     ROUND(SUM(CASE WHEN delivery_status = 'Late' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS late_delivery_rate
-- FROM supply_chain_cleaned;