-- 12 Joins: INNER, LEFT, multi-table, self join
-- Keys: customer.c_nationkey -> nation.n_nationkey -> region (n_regionkey -> r_regionkey)
--       orders.o_custkey -> customer.c_custkey, lineitem.l_orderkey -> orders.o_orderkey
--       lineitem.l_partkey -> part, lineitem.l_suppkey -> supplier

-- Write your answer under each exercise. Solutions: ../solutions/12_joins.sql

-- Exercise 1: Show the 10 customers with the lowest c_custkey together with the name of their nation.
-- Expected: 10 row(s), columns: c_custkey, c_name, n_name
--   1 | Customer#000000001 | MOROCCO
--   2 | Customer#000000002 | JORDAN
--   3 | Customer#000000003 | ARGENTINA
--   4 | Customer#000000004 | EGYPT
--   5 | Customer#000000005 | CANADA
--   6 | Customer#000000006 | SAUDI ARABIA
--   7 | Customer#000000007 | CHINA
--   8 | Customer#000000008 | PERU
--   9 | Customer#000000009 | INDIA
--   10 | Customer#000000010 | ETHIOPIA




-- Exercise 2: Count the customers per region name.
-- Expected: 5 row(s), columns: r_name, n_customers
--   EUROPE | 30197
--   ASIA | 30183
--   AMERICA | 29952
--   MIDDLE EAST | 29904
--   AFRICA | 29764




-- Exercise 3: Top 10 customers by total order value: show customer name, nation name and total.
-- Expected: 10 row(s), columns: c_name, n_name, total_spent
--   Customer#000143500 | IRAN | 7012696.48
--   Customer#000095257 | BRAZIL | 6563511.23
--   Customer#000087115 | KENYA | 6457526.26
--   Customer#000131113 | ETHIOPIA | 6311428.86
--   Customer#000103834 | IRAQ | 6306524.23
--   Customer#000134380 | ALGERIA | 6291610.15
--   Customer#000069682 | MOZAMBIQUE | 6287149.42
--   Customer#000102022 | INDONESIA | 6273788.41
--   Customer#000098587 | CHINA | 6265089.35
--   Customer#000085102 | MOROCCO | 6135483.63




-- Exercise 4: Use a LEFT JOIN to count the customers that have no orders.
-- (Compare with exercise 2 in 11_set_operations.)
-- Expected: 1 row(s), columns: n_without_orders
--   50004




-- Exercise 5: Self join: list all pairs of nations that are in the same region (each pair only once).
-- Expected: 50 row(s), columns: r_name, nation_1, nation_2
--   first row: AFRICA | ALGERIA | ETHIOPIA




-- Exercise 6: For each part, count how many suppliers offer it (partsupp), and show the 5 cheapest parts
-- with their name, retail price and number of suppliers.
-- Expected: 5 row(s), columns: p_name, p_retailprice, n_suppliers
--   goldenrod lavender spring chocolate lace | 901.00 | 4
--   wheat frosted chiffon aquamarine saddle | 901.00 | 4
--   blush thistle blue yellow saddle | 902.00 | 4
--   plum ivory wheat thistle salmon | 902.00 | 4
--   wheat blush green puff tan | 902.00 | 4




-- Exercise 7 (challenge): Revenue per nation in region 'ASIA' for orders placed in 1994,
-- where the customer and the supplier are in the SAME nation.
-- Revenue = SUM(l_extendedprice * (1 - l_discount)). Highest revenue first.
-- Expected: 5 row(s), columns: n_name, revenue
--   INDONESIA | 55502041.17
--   VIETNAM | 55295087.00
--   CHINA | 53724494.26
--   INDIA | 52035512.00
--   JAPAN | 45410175.70
