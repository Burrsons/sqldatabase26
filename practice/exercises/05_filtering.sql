-- 05 Filtering: WHERE, AND/OR, BETWEEN, IN, LIKE, NOT

-- Write your answer under each exercise. Solutions: ../solutions/05_filtering.sql

-- Exercise 1: Find customers in the 'BUILDING' segment with an account balance above 9990. Highest balance first.
-- Expected: 40 row(s), columns: c_name, c_mktsegment, c_acctbal
--   first row: Customer#000061453 | BUILDING | 9999.99




-- Exercise 2: How many customers have a negative account balance?
-- Expected: 1 row(s), columns: n_negative
--   13692




-- Exercise 3: How many orders were placed during 1995? Use BETWEEN.
-- Expected: 1 row(s), columns: n_orders_1995
--   228637




-- Exercise 4: How many lineitems were shipped by 'AIR' or 'MAIL' with a quantity of 50? Use IN.
-- Expected: 1 row(s), columns: n_items
--   34459




-- Exercise 5: How many parts have the word 'green' somewhere in their name?
-- Expected: 1 row(s), columns: n_green
--   10664




-- Exercise 6: How many parts have a name that STARTS with 'red'?
-- Expected: 1 row(s), columns: n_red
--   2204




-- Exercise 7: Find orders with a total price above 500 000 whose priority is NOT '1-URGENT' or '2-HIGH'.
-- Show orderkey, priority and total price, highest price first.
-- Expected: 7 row(s), columns: o_orderkey, o_orderpriority, o_totalprice
--   1750466 | 4-NOT SPECIFIED | 555285.16
--   3043270 | 5-LOW | 530604.44
--   4515876 | 4-NOT SPECIFIED | 510061.60
--   972901 | 3-MEDIUM | 508668.52
--   4745607 | 5-LOW | 508047.99
--   1177378 | 4-NOT SPECIFIED | 508010.56
--   631651 | 5-LOW | 504509.06




-- Exercise 8: Find suppliers in nation 7 (GERMANY) OR nation 6 (FRANCE) with a balance between 9900 and 10000.
-- Careful with parentheses when mixing AND / OR!
-- Expected: 5 row(s), columns: s_name, s_nationkey, s_acctbal
--   Supplier#000002302 | 6 | 9967.45
--   Supplier#000009762 | 7 | 9934.44
--   Supplier#000006317 | 7 | 9924.69
--   Supplier#000002324 | 7 | 9923.77
--   Supplier#000003807 | 7 | 9903.42
