-- 16 Window functions: ROW_NUMBER, RANK, DENSE_RANK, LAG/LEAD, running totals, moving averages, NTILE

-- Exercise 1: The top 3 customers by account balance within EACH market segment.
-- Hint: ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...) and QUALIFY (or a subquery).
SELECT c_mktsegment, c_name, c_acctbal,
       ROW_NUMBER() OVER (PARTITION BY c_mktsegment ORDER BY c_acctbal DESC, c_custkey) AS rn
FROM customer
QUALIFY rn <= 3
ORDER BY c_mktsegment, rn;

-- Exercise 2: Show the difference between ROW_NUMBER, RANK and DENSE_RANK on the 10 most expensive parts.
SELECT p_partkey, p_retailprice,
       ROW_NUMBER() OVER (ORDER BY p_retailprice DESC, p_partkey) AS row_num,
       RANK()       OVER (ORDER BY p_retailprice DESC) AS rnk,
       DENSE_RANK() OVER (ORDER BY p_retailprice DESC) AS dense_rnk
FROM part
ORDER BY p_retailprice DESC, p_partkey
LIMIT 10;

-- Exercise 3: For customer 1, list their orders by date with the previous order date (LAG)
-- and the number of days since the previous order.
SELECT o_orderkey, o_orderdate,
       LAG(o_orderdate) OVER (ORDER BY o_orderdate) AS prev_order_date,
       date_diff('day', LAG(o_orderdate) OVER (ORDER BY o_orderdate), o_orderdate) AS days_since_prev
FROM orders
WHERE o_custkey = 1
ORDER BY o_orderdate;

-- Exercise 4: Number of orders per month in 1995 plus a running total over the year.
SELECT date_trunc('month', o_orderdate) AS order_month,
       COUNT(*) AS n_orders,
       SUM(COUNT(*)) OVER (ORDER BY date_trunc('month', o_orderdate)) AS running_total
FROM orders
WHERE year(o_orderdate) = 1995
GROUP BY order_month
ORDER BY order_month;

-- Exercise 5: Each region's share (in %) of the total order value, rounded to 2 decimals.
-- Hint: SUM(...) OVER () gives the grand total.
SELECT r.r_name,
       SUM(o.o_totalprice) AS region_value,
       ROUND(100 * SUM(o.o_totalprice) / SUM(SUM(o.o_totalprice)) OVER (), 2) AS pct_of_total
FROM orders o
JOIN customer c ON c.c_custkey = o.o_custkey
JOIN nation n   ON n.n_nationkey = c.c_nationkey
JOIN region r   ON r.r_regionkey = n.n_regionkey
GROUP BY r.r_name
ORDER BY pct_of_total DESC;

-- Exercise 6: 3-month moving average of the number of orders per month in 1996 (current + 2 previous months), rounded to 1 decimal.
WITH monthly AS (
    SELECT date_trunc('month', o_orderdate) AS order_month, COUNT(*) AS n_orders
    FROM orders
    WHERE year(o_orderdate) = 1996
    GROUP BY order_month
)
SELECT order_month, n_orders,
       ROUND(AVG(n_orders) OVER (ORDER BY order_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 1) AS moving_avg_3m
FROM monthly
ORDER BY order_month;

-- Exercise 7: Divide customers into 4 quartiles by account balance (NTILE) and show, per quartile,
-- the number of customers and the min and max balance.
WITH q AS (
    SELECT c_acctbal, NTILE(4) OVER (ORDER BY c_acctbal) AS quartile
    FROM customer
)
SELECT quartile, COUNT(*) AS n_customers, MIN(c_acctbal) AS min_bal, MAX(c_acctbal) AS max_bal
FROM q
GROUP BY quartile
ORDER BY quartile;

-- Exercise 8: For each customer's FIRST order (by date), count how many such first orders happened per year.
SELECT year(o_orderdate) AS first_order_year, COUNT(*) AS n_new_customers
FROM (
    SELECT o_custkey, o_orderdate,
           ROW_NUMBER() OVER (PARTITION BY o_custkey ORDER BY o_orderdate, o_orderkey) AS rn
    FROM orders
)
WHERE rn = 1
GROUP BY first_order_year
ORDER BY first_order_year;
