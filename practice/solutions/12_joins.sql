-- 12 Joins: INNER, LEFT, multi-table, self join
-- Keys: customer.c_nationkey -> nation.n_nationkey -> region (n_regionkey -> r_regionkey)
--       orders.o_custkey -> customer.c_custkey, lineitem.l_orderkey -> orders.o_orderkey
--       lineitem.l_partkey -> part, lineitem.l_suppkey -> supplier

-- Exercise 1: Show the 10 customers with the lowest c_custkey together with the name of their nation.
SELECT c.c_custkey, c.c_name, n.n_name
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
ORDER BY c.c_custkey
LIMIT 10;

-- Exercise 2: Count the customers per region name.
SELECT r.r_name, COUNT(*) AS n_customers
FROM customer c
JOIN nation n ON c.c_nationkey = n.n_nationkey
JOIN region r ON n.n_regionkey = r.r_regionkey
GROUP BY r.r_name
ORDER BY n_customers DESC;

-- Exercise 3: Top 10 customers by total order value: show customer name, nation name and total.
SELECT c.c_name, n.n_name, SUM(o.o_totalprice) AS total_spent
FROM orders o
JOIN customer c ON o.o_custkey = c.c_custkey
JOIN nation n ON c.c_nationkey = n.n_nationkey
GROUP BY c.c_name, n.n_name
ORDER BY total_spent DESC
LIMIT 10;

-- Exercise 4: Use a LEFT JOIN to count the customers that have no orders.
-- (Compare with exercise 2 in 11_set_operations.)
SELECT COUNT(*) AS n_without_orders
FROM customer c
LEFT JOIN orders o ON o.o_custkey = c.c_custkey
WHERE o.o_orderkey IS NULL;

-- Exercise 5: Self join: list all pairs of nations that are in the same region (each pair only once).
SELECT r.r_name, n1.n_name AS nation_1, n2.n_name AS nation_2
FROM nation n1
JOIN nation n2 ON n1.n_regionkey = n2.n_regionkey AND n1.n_nationkey < n2.n_nationkey
JOIN region r ON r.r_regionkey = n1.n_regionkey
ORDER BY r.r_name, nation_1, nation_2;

-- Exercise 6: For each part, count how many suppliers offer it (partsupp), and show the 5 cheapest parts
-- with their name, retail price and number of suppliers.
SELECT p.p_name, p.p_retailprice, COUNT(ps.ps_suppkey) AS n_suppliers
FROM part p
JOIN partsupp ps ON ps.ps_partkey = p.p_partkey
GROUP BY p.p_partkey, p.p_name, p.p_retailprice
ORDER BY p.p_retailprice, p.p_partkey
LIMIT 5;

-- Exercise 7 (challenge): Revenue per nation in region 'ASIA' for orders placed in 1994,
-- where the customer and the supplier are in the SAME nation.
-- Revenue = SUM(l_extendedprice * (1 - l_discount)). Highest revenue first.
SELECT n.n_name, ROUND(SUM(l.l_extendedprice * (1 - l.l_discount)), 2) AS revenue
FROM customer c
JOIN orders o   ON o.o_custkey = c.c_custkey
JOIN lineitem l ON l.l_orderkey = o.o_orderkey
JOIN supplier s ON s.s_suppkey = l.l_suppkey AND s.s_nationkey = c.c_nationkey
JOIN nation n   ON n.n_nationkey = s.s_nationkey
JOIN region r   ON r.r_regionkey = n.n_regionkey
WHERE r.r_name = 'ASIA'
  AND o.o_orderdate >= DATE '1994-01-01' AND o.o_orderdate < DATE '1995-01-01'
GROUP BY n.n_name
ORDER BY revenue DESC;
