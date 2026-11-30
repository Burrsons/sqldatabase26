-- 14 Views

-- Write your answer under each exercise. Solutions: ../solutions/14_views.sql

-- Exercise 1: Create (or replace) the view practice.v_customer_geo with customer key, customer name,
-- account balance, nation name and region name. (Create the schema practice first if needed.)
-- Expected: runs without output




-- Exercise 2: Use the view to show the average balance per region (rounded to 2 decimals).
-- Expected: 5 row(s), columns: region, avg_balance
--   ASIA | 4504.02
--   AFRICA | 4501.0
--   EUROPE | 4493.34
--   AMERICA | 4491.1
--   MIDDLE EAST | 4488.07




-- Exercise 3: Create the view practice.v_yearly_sales with year, number of orders and total order value.
-- Expected: runs without output




-- Exercise 4: Query the yearly sales view: which year had the highest total value?
-- Expected: 1 row(s), columns: order_year, total_value
--   1996 | 34609364760.86




-- Exercise 5: Create a TEMPORARY view v_big_orders with orders above 450 000 and count its rows.
-- What is the difference between a temporary view and a normal view?
-- Expected: 1 row(s), columns: n_big_orders
--   328




-- Exercise 6: List the views in the practice schema. Hint: duckdb_views() or information_schema.views.
-- Expected: 2 row(s), columns: view_name
--   v_customer_geo
--   v_yearly_sales




-- Exercise 7: Clean up: drop the views you created.
-- Expected: runs without output
