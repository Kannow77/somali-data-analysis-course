-- 1. Inspect the table
SELECT * FROM sales LIMIT 10;

-- 2. Revenue and profit by transaction
SELECT
    transaction_id,
    sale_date,
    city,
    product,
    quantity * unit_price_usd AS revenue,
    quantity * (unit_price_usd - unit_cost_usd) AS profit
FROM sales;

-- 3. City performance
SELECT
    city,
    ROUND(SUM(quantity * unit_price_usd), 2) AS revenue,
    ROUND(SUM(quantity * (unit_price_usd - unit_cost_usd)), 2) AS profit,
    COUNT(DISTINCT transaction_id) AS transactions
FROM sales
WHERE returned = FALSE
GROUP BY city
ORDER BY revenue DESC;

-- 4. Rank products by revenue inside each category
WITH product_sales AS (
    SELECT
        category,
        product,
        SUM(quantity * unit_price_usd) AS revenue
    FROM sales
    WHERE returned = FALSE
    GROUP BY category, product
)
SELECT
    category,
    product,
    revenue,
    DENSE_RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS revenue_rank
FROM product_sales
ORDER BY category, revenue_rank;

-- STUDENT CHALLENGES
-- A. Calculate return rate by branch.
-- B. Compare Cash and Mobile Money revenue.
-- C. Calculate month-over-month revenue growth.
-- D. Find low-margin products and recommend an action.

