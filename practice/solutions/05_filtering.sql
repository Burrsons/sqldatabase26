-- 05 Filtering: WHERE, AND/OR, BETWEEN, IN, LIKE, NOT

-- Exercise 1: Find customers in the 'BUILDING' segment with an account balance above 9990. Highest balance first.
SELECT c_name, c_mktsegment, c_acctbal
FROM customer
WHERE c_mktsegment = 'BUILDING' AND c_acctbal > 9990
ORDER BY c_acctbal DESC;

-- Exercise 2: How many customers have a negative account balance?
SELECT COUNT(*) AS n_negative FROM customer WHERE c_acctbal < 0;

-- Exercise 3: How many orders were placed during 1995? Use BETWEEN.
SELECT COUNT(*) AS n_orders_1995
FROM orders
WHERE o_orderdate BETWEEN DATE '1995-01-01' AND DATE '1995-12-31';

-- Exercise 4: How many lineitems were shipped by 'AIR' or 'MAIL' with a quantity of 50? Use IN.
SELECT COUNT(*) AS n_items
FROM lineitem
WHERE l_shipmode IN ('AIR', 'MAIL') AND l_quantity = 50;

-- Exercise 5: How many parts have the word 'green' somewhere in their name?
SELECT COUNT(*) AS n_green FROM part WHERE p_name LIKE '%green%';

-- Exercise 6: How many parts have a name that STARTS with 'red'?
SELECT COUNT(*) AS n_red FROM part WHERE p_name LIKE 'red%';

-- Exercise 7: Find orders with a total price above 500 000 whose priority is NOT '1-URGENT' or '2-HIGH'.
-- Show orderkey, priority and total price, highest price first.
SELECT o_orderkey, o_orderpriority, o_totalprice
FROM orders
WHERE o_totalprice > 500000
  AND o_orderpriority NOT IN ('1-URGENT', '2-HIGH')
ORDER BY o_totalprice DESC;

-- Exercise 8: Find suppliers in nation 7 (GERMANY) OR nation 6 (FRANCE) with a balance between 9900 and 10000.
-- Careful with parentheses when mixing AND / OR!
SELECT s_name, s_nationkey, s_acctbal
FROM supplier
WHERE (s_nationkey = 7 OR s_nationkey = 6)
  AND s_acctbal BETWEEN 9900 AND 10000
ORDER BY s_acctbal DESC;
