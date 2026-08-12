-- Project: Analyzing Motorcycle Part Sales
-- Calculate net revenue by product line, month, and warehouse for wholesale orders

SELECT
    product_line,
    TO_CHAR(date, 'Month') AS month,
    warehouse,
    ROUND(SUM(total) - SUM(payment_fee), 2) AS net_revenue
FROM sales
WHERE client_type = 'Wholesale'
GROUP BY
    product_line,
    TO_CHAR(date, 'Month'),
    EXTRACT(MONTH FROM date),
    warehouse
ORDER BY
    product_line,
    EXTRACT(MONTH FROM date),
    net_revenue DESC;
