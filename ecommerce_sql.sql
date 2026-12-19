-- ==========================================
-- A. SELECT, WHERE, GROUP BY, ORDER BY
-- ==========================================
SELECT
    COALESCE(c.country, 'Unknown') AS country,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    SUM(oi.quantity * p.unit_price * (1 - COALESCE(oi.discount_pct, 0))) AS gross_item_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY COALESCE(c.country, 'Unknown')
ORDER BY gross_item_value DESC;


-- ==========================================
-- B. JOINS: INNER, LEFT, and RIGHT
-- ==========================================
-- INNER + LEFT JOIN
SELECT
    o.order_id,
    c.full_name,
    o.status,
    p.amount_paid,
    p.payment_method
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
ORDER BY o.order_id;

-- RIGHT JOIN (native in PostgreSQL)
SELECT
    p.payment_id,
    o.order_id,
    c.full_name,
    p.amount_paid
FROM orders o
RIGHT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN customers c ON o.customer_id = c.customer_id
ORDER BY p.payment_id;


-- ==========================================
-- C. SUBQUERY: Above-average completed spenders
-- ==========================================
WITH customer_spend AS (
    SELECT
        o.customer_id,
        SUM(COALESCE(p.amount_paid, 0)) AS total_spent
    FROM orders o
    LEFT JOIN payments p ON o.order_id = p.order_id
    WHERE o.status = 'Completed'
    GROUP BY o.customer_id
)
SELECT
    cs.customer_id,
    c.full_name,
    cs.total_spent
FROM customer_spend cs
JOIN customers c ON cs.customer_id = c.customer_id
WHERE cs.total_spent > (
    SELECT AVG(total_spent) FROM customer_spend
)
ORDER BY cs.total_spent DESC;


-- ==========================================
-- D. AGGREGATES (SUM, AVG) & ARPU
-- ==========================================
SELECT
    COUNT(DISTINCT c.customer_id) AS total_users,
    COALESCE(SUM(p.amount_paid), 0) AS total_revenue,
    COALESCE(AVG(p.amount_paid), 0) AS avg_payment_amount,
    COALESCE(SUM(p.amount_paid), 0) / NULLIF(COUNT(DISTINCT c.customer_id), 0) AS arpu
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
   AND o.status = 'Completed'
LEFT JOIN payments p
    ON o.order_id = p.order_id;


-- ==========================================
-- E. VIEW: Repeatable customer revenue summary
-- ==========================================
DROP VIEW IF EXISTS vw_customer_revenue;

CREATE VIEW vw_customer_revenue AS
SELECT
    c.customer_id,
    c.full_name,
    COALESCE(c.country, 'Unknown') AS country,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    COALESCE(SUM(p.amount_paid), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
   AND o.status = 'Completed'
LEFT JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    c.customer_id,
    c.full_name,
    COALESCE(c.country, 'Unknown');

SELECT *
FROM vw_customer_revenue
ORDER BY total_revenue DESC;


-- ==========================================
-- F. OPTIMIZATION: Indexes + EXPLAIN ANALYZE
-- ==========================================
CREATE INDEX IF NOT EXISTS idx_orders_customer_status
    ON orders (customer_id, status);

CREATE INDEX IF NOT EXISTS idx_payments_order_id
    ON payments (order_id);

EXPLAIN ANALYZE
SELECT
    o.customer_id,
    COALESCE(SUM(p.amount_paid), 0) AS total_paid
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE o.status = 'Completed'
GROUP BY o.customer_id;