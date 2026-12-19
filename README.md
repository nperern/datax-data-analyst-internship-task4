# datax-data-analyst-internship-task4
# Task 4: SQL for Data Analysis (E-Commerce)

End-to-end SQL analysis covering filtering, joins, subqueries, ARPU, analytical views, index optimization, and NULL handling.

## Repository Contents
* `schema_and_seed.sql` — Schema and sample e-commerce data
* `analysis_queries.sql` — Analytical queries, view, indexes, and query plan check
* `Interview_Questions.md` — Answers to all 7 SQL interview questions
* `screenshots/` — Query results, view output, and index plan screenshots

## Key Takeaways
* Combining `LEFT JOIN` with `COALESCE` prevents silent revenue drops from unpaid or pending orders.
* Indexing `(customer_id, status)` on `orders` and `order_id` on `payments` speeds up customer-level rollups.
* Exposing `vw_customer_revenue` gives analysts one consistent ARPU and revenue definition.
