-- 07 Grouping: aggregate functions, GROUP BY, HAVING

-- Exercise 1: Count the customers per market segment, largest segment first.
SELECT c_mktsegment, COUNT(*) AS n_customers
FROM customer
GROUP BY c_mktsegment
ORDER BY n_customers DESC;

-- Exercise 2: Per market segment: average, min and max account balance (average rounded to 2 decimals).
SELECT
    c_mktsegment,
    ROUND(AVG(c_acctbal), 2) AS avg_balance,
    MIN(c_acctbal) AS min_balance,
    MAX(c_acctbal) AS max_balance
FROM customer
GROUP BY c_mktsegment
ORDER BY c_mktsegment;

-- Exercise 3: Number of orders and total order value per year. Hint: year(o_orderdate).
SELECT
    year(o_orderdate) AS order_year,
    COUNT(*) AS n_orders,
    SUM(o_totalprice) AS total_value
FROM orders
GROUP BY order_year
ORDER BY order_year;

-- Exercise 4: Number of orders per order priority in 1996.
SELECT o_orderpriority, COUNT(*) AS n_orders
FROM orders
WHERE year(o_orderdate) = 1996
GROUP BY o_orderpriority
ORDER BY o_orderpriority;

-- Exercise 5: Which nations (c_nationkey) have more than 6050 customers? Use HAVING.
SELECT c_nationkey, COUNT(*) AS n_customers
FROM customer
GROUP BY c_nationkey
HAVING COUNT(*) > 6050
ORDER BY n_customers DESC;

-- Exercise 6: Pricing summary per return flag and line status (a classic report):
-- sum of quantity, sum of extended price, sum of net price (extendedprice * (1 - discount)),
-- average discount and number of rows. Only lineitems shipped on or before 1998-09-02.
SELECT
    l_returnflag,
    l_linestatus,
    SUM(l_quantity) AS sum_qty,
    SUM(l_extendedprice) AS sum_base_price,
    ROUND(SUM(l_extendedprice * (1 - l_discount)), 2) AS sum_net_price,
    ROUND(AVG(l_discount), 4) AS avg_discount,
    COUNT(*) AS n_items
FROM lineitem
WHERE l_shipdate <= DATE '1998-09-02'
GROUP BY l_returnflag, l_linestatus
ORDER BY l_returnflag, l_linestatus;

-- Exercise 7: Which ship modes have an average quantity above 25.52? Show the average rounded to 3 decimals.
SELECT l_shipmode, ROUND(AVG(l_quantity), 3) AS avg_qty
FROM lineitem
GROUP BY l_shipmode
HAVING AVG(l_quantity) > 25.52
ORDER BY avg_qty DESC;
