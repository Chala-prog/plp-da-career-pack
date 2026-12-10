-- sql_examples.sql  |  runnable examples for the interview answers
-- Part A and B run on their own in any SQLite (e.g. https://sqliteonline.com or `sqlite3 :memory:`).
-- Part C needs the capstone database data/processed/retail.db (built by `python run_all.py` in the capstone repo).

-- ============================= PART A: LEFT JOIN vs INNER JOIN =============================
CREATE TABLE customers(customer_id INT, name TEXT);
CREATE TABLE orders(order_id INT, customer_id INT, amount REAL);
INSERT INTO customers VALUES (1,'Amina'),(2,'Brian'),(3,'Chidi');
INSERT INTO orders    VALUES (10,1,50),(11,1,70),(12,2,30);

-- A1. INNER JOIN: only customers that have orders (Chidi disappears)
SELECT c.name, o.order_id, o.amount
FROM customers c INNER JOIN orders o ON o.customer_id = c.customer_id;

-- A2. LEFT JOIN: ALL customers; Chidi appears with NULLs
SELECT c.name, o.order_id, o.amount
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id;

-- A3. LEFT JOIN + aggregate: count orders per customer, 0 for no orders (COUNT(column) ignores NULLs; COALESCE fixes SUM)
SELECT c.name, COUNT(o.order_id) AS n_orders, COALESCE(SUM(o.amount),0) AS total
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.name;

-- A4. Anti-join: customers who never ordered
SELECT c.name
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- A5. GOTCHA: a WHERE filter on the right-hand table turns the LEFT JOIN into an INNER JOIN (Chidi vanishes)
SELECT c.name, o.amount
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.amount > 40;
-- Fix: put the condition in the ON clause to keep all customers
SELECT c.name, o.amount
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id AND o.amount > 40;

-- ============================= PART B: missing-data checks =============================
-- B1. How much is missing? (COUNT(*) counts rows; COUNT(col) counts non-NULLs)
SELECT COUNT(*) AS rows_total, COUNT(customer_id) AS rows_with_id,
       ROUND(100.0 * (COUNT(*) - COUNT(customer_id)) / COUNT(*), 1) AS pct_missing
FROM orders;
-- B2. Handle explicitly, never silently: flag, do not overwrite
SELECT order_id, amount, CASE WHEN customer_id IS NULL THEN 'guest' ELSE 'registered' END AS buyer_type FROM orders;

-- ============================= PART C: "sales dropped 69%" - check before you panic (capstone DB) =============================
-- C1. Month-on-month change (window function LAG)
WITH m AS (SELECT year_month, SUM(line_total) AS net FROM lines_all GROUP BY year_month)
SELECT year_month, ROUND(net) AS net,
       ROUND(100.0 * (net - LAG(net) OVER (ORDER BY year_month)) / LAG(net) OVER (ORDER BY year_month), 1) AS mom_pct
FROM m WHERE year_month >= '2011-10';
-- C2. Normalise by trading days: is the "drop" real or just a partial month?
SELECT year_month, ROUND(SUM(line_total)) AS net, COUNT(DISTINCT invoice_date) AS trading_days,
       ROUND(SUM(line_total) / COUNT(DISTINCT invoice_date)) AS revenue_per_trading_day
FROM lines_all WHERE year_month BETWEEN '2011-09' AND '2011-12' GROUP BY year_month;
-- C3. Decompose a change by a dimension (which product family explains Nov-2011 vs Nov-2010?)
SELECT product_family,
       ROUND(SUM(CASE WHEN year_month = '2010-11' THEN line_total END)) AS nov_2010,
       ROUND(SUM(CASE WHEN year_month = '2011-11' THEN line_total END)) AS nov_2011,
       ROUND(SUM(CASE WHEN year_month = '2011-11' THEN line_total END) - SUM(CASE WHEN year_month = '2010-11' THEN line_total END)) AS change
FROM lines_all WHERE year_month IN ('2010-11','2011-11') GROUP BY product_family ORDER BY change;
