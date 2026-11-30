-- 14 Views

-- Exercise 1: Create (or replace) the view practice.v_customer_geo with customer key, customer name,
-- account balance, nation name and region name. (Create the schema practice first if needed.)
CREATE SCHEMA IF NOT EXISTS practice;
CREATE OR REPLACE VIEW practice.v_customer_geo AS
SELECT c.c_custkey, c.c_name, c.c_acctbal, n.n_name AS nation, r.r_name AS region
FROM customer c
JOIN nation n ON n.n_nationkey = c.c_nationkey
JOIN region r ON r.r_regionkey = n.n_regionkey;

-- Exercise 2: Use the view to show the average balance per region (rounded to 2 decimals).
SELECT region, ROUND(AVG(c_acctbal), 2) AS avg_balance
FROM practice.v_customer_geo
GROUP BY region
ORDER BY avg_balance DESC;

-- Exercise 3: Create the view practice.v_yearly_sales with year, number of orders and total order value.
CREATE OR REPLACE VIEW practice.v_yearly_sales AS
SELECT year(o_orderdate) AS order_year, COUNT(*) AS n_orders, SUM(o_totalprice) AS total_value
FROM orders
GROUP BY order_year;

-- Exercise 4: Query the yearly sales view: which year had the highest total value?
SELECT order_year, total_value FROM practice.v_yearly_sales ORDER BY total_value DESC LIMIT 1;

-- Exercise 5: Create a TEMPORARY view v_big_orders with orders above 450 000 and count its rows.
-- What is the difference between a temporary view and a normal view?
CREATE OR REPLACE TEMP VIEW v_big_orders AS
SELECT * FROM orders WHERE o_totalprice > 450000;
SELECT COUNT(*) AS n_big_orders FROM v_big_orders;

-- Exercise 6: List the views in the practice schema. Hint: duckdb_views() or information_schema.views.
SELECT view_name FROM duckdb_views() WHERE schema_name = 'practice' ORDER BY view_name;

-- Exercise 7: Clean up: drop the views you created.
DROP VIEW practice.v_customer_geo;
DROP VIEW practice.v_yearly_sales;
DROP VIEW v_big_orders;
