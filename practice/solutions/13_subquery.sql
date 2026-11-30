-- 13 Subqueries: scalar, IN, EXISTS, correlated, subquery in FROM

-- Exercise 1: How many customers have an account balance above the average balance? (scalar subquery)
SELECT COUNT(*) AS n_above_avg
FROM customer
WHERE c_acctbal > (SELECT AVG(c_acctbal) FROM customer);

-- Exercise 2: Show the part(s) with the highest retail price.
SELECT p_partkey, p_name, p_retailprice
FROM part
WHERE p_retailprice = (SELECT MAX(p_retailprice) FROM part);

-- Exercise 3: Count the suppliers located in a nation that belongs to region 'EUROPE'. Use IN with nested subqueries (no joins).
SELECT COUNT(*) AS n_suppliers
FROM supplier
WHERE s_nationkey IN (
    SELECT n_nationkey FROM nation
    WHERE n_regionkey = (SELECT r_regionkey FROM region WHERE r_name = 'EUROPE')
);

-- Exercise 4: How many customers have placed at least one '1-URGENT' order? Use EXISTS.
SELECT COUNT(*) AS n_customers
FROM customer c
WHERE EXISTS (
    SELECT 1 FROM orders o
    WHERE o.o_custkey = c.c_custkey AND o.o_orderpriority = '1-URGENT'
);

-- Exercise 5: Correlated subquery: for each nation, show the customer with the highest account balance.
SELECT n.n_name, c.c_name, c.c_acctbal
FROM customer c
JOIN nation n ON n.n_nationkey = c.c_nationkey
WHERE c.c_acctbal = (
    SELECT MAX(c2.c_acctbal) FROM customer c2 WHERE c2.c_nationkey = c.c_nationkey
)
ORDER BY n.n_name;

-- Exercise 6: Subquery in FROM: what is the average number of orders per customer
-- (only counting customers that have orders)? Round to 2 decimals.
SELECT ROUND(AVG(n_orders), 2) AS avg_orders_per_customer
FROM (
    SELECT o_custkey, COUNT(*) AS n_orders
    FROM orders
    GROUP BY o_custkey
);

-- Exercise 7: Show the 5 orders with the highest total price together with how much they are above
-- the average order total (scalar subquery in SELECT), rounded to 2 decimals.
SELECT
    o_orderkey,
    o_totalprice,
    ROUND(o_totalprice - (SELECT AVG(o_totalprice) FROM orders), 2) AS above_avg
FROM orders
ORDER BY o_totalprice DESC
LIMIT 5;
