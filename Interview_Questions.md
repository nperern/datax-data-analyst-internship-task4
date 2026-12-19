# Task 4 — SQL Interview Questions & Answers

## 1. Difference between WHERE and HAVING
`WHERE` filters individual rows **before** grouping and aggregation; `HAVING` filters grouped results **after** `GROUP BY` and aggregate functions (`SUM`, `COUNT`, `AVG`).

## 2. Different types of joins
* **INNER JOIN:** Returns matching rows from both tables.
* **LEFT JOIN:** Returns all rows from the left table plus matches from the right (`NULL` if unmatched).
* **RIGHT JOIN:** Returns all rows from the right table plus matches from the left (`NULL` if unmatched).
* **FULL JOIN / CROSS JOIN:** Full outer match or Cartesian product (support varies by RDBMS).

## 3. How to calculate average revenue per user (ARPU) in SQL
Divide total revenue by total distinct users (handling zero/NULL safely):
`SUM(COALESCE(amount_paid, 0)) * 1.0 / NULLIF(COUNT(DISTINCT user_id), 0)`.

## 4. What are subqueries?
A query nested inside another SQL query (in `SELECT`, `FROM`, or `WHERE`) to compute intermediate values, filter membership (`IN`/`EXISTS`), or stage derived tables.

## 5. How do you optimize a SQL query?
Add composite indexes on selective filter/join columns, avoid `SELECT *`, filter early, rewrite correlated subqueries as joins/CTEs when appropriate, and inspect execution plans (`EXPLAIN` / `EXPLAIN QUERY PLAN`).

## 6. What is a view in SQL?
A saved virtual table defined by a `SELECT` query that standardizes business logic, simplifies downstream reporting, and restricts column exposure.

## 7. How do you handle NULL values in SQL?
Use `COALESCE()` to supply defaults, `IS NULL` / `IS NOT NULL` for filtering, `NULLIF()` to prevent division-by-zero, and keep in mind aggregates ignore `NULL`s except `COUNT(*)`.
