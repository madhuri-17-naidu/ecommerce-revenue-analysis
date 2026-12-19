-- 1. Top countries by customers
SELECT country, COUNT(*) AS customers
FROM ecommerce_customers
GROUP BY country
ORDER BY customers DESC;

-- 2. Money made by customer segment
SELECT customer_segment, ROUND(SUM(total_spent_usd), 2) AS total_revenue
FROM ecommerce_customers
GROUP BY customer_segment
ORDER BY total_revenue DESC;

-- 3. Churn risk count
SELECT churn_risk_category, COUNT(*) AS customers
FROM ecommerce_customers
GROUP BY churn_risk_category
ORDER BY customers DESC;

-- 4. Best shopping channel
SELECT shopping_channel, COUNT(*) AS customers
FROM ecommerce_customers
GROUP BY shopping_channel
ORDER BY customers DESC;