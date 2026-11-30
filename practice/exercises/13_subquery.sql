-- 13 Subqueries: scalar, IN, EXISTS, correlated, subquery in FROM

-- Write your answer under each exercise. Solutions: ../solutions/13_subquery.sql

-- Exercise 1: How many customers have an account balance above the average balance? (scalar subquery)
-- Expected: 1 row(s), columns: n_above_avg
--   74766




-- Exercise 2: Show the part(s) with the highest retail price.
-- Expected: 1 row(s), columns: p_partkey, p_name, p_retailprice
--   199999 | goldenrod drab brown salmon mint | 2098.99




-- Exercise 3: Count the suppliers located in a nation that belongs to region 'EUROPE'. Use IN with nested subqueries (no joins).
-- Expected: 1 row(s), columns: n_suppliers
--   1987




-- Exercise 4: How many customers have placed at least one '1-URGENT' order? Use EXISTS.
-- Expected: 1 row(s), columns: n_customers
--   92333




-- Exercise 5: Correlated subquery: for each nation, show the customer with the highest account balance.
-- Expected: 25 row(s), columns: n_name, c_name, c_acctbal
--   first row: ALGERIA | Customer#000034047 | 9998.97




-- Exercise 6: Subquery in FROM: what is the average number of orders per customer
-- (only counting customers that have orders)? Round to 2 decimals.
-- Expected: 1 row(s), columns: avg_orders_per_customer
--   15.0




-- Exercise 7: Show the 5 orders with the highest total price together with how much they are above
-- the average order total (scalar subquery in SELECT), rounded to 2 decimals.
-- Expected: 5 row(s), columns: o_orderkey, o_totalprice, above_avg
--   1750466 | 555285.16 | 404065.62
--   4722021 | 544089.09 | 392869.55
--   3043270 | 530604.44 | 379384.9
--   4576548 | 525590.57 | 374371.03
--   2232932 | 522720.61 | 371501.07
