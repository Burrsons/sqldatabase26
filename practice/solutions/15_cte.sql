-- 15 CTEs: WITH, multiple CTEs, recursive CTEs

-- Exercise 1: Use a CTE customer_totals (total order value per customer) and compute
-- the average and the maximum total over all customers (rounded to 2 decimals).
WITH customer_totals AS (
    SELECT o_custkey, SUM(o_totalprice) AS total
    FROM orders
    GROUP BY o_custkey
)
SELECT ROUND(AVG(total), 2) AS avg_total, MAX(total) AS max_total
FROM customer_totals;

-- Exercise 2: Two CTEs: first revenue per nation (from orders + customer), then pick the top 5 nations.
-- Show nation name and revenue.
WITH nation_revenue AS (
    SELECT c.c_nationkey, SUM(o.o_totalprice) AS revenue
    FROM orders o
    JOIN customer c ON c.c_custkey = o.o_custkey
    GROUP BY c.c_nationkey
),
top_nations AS (
    SELECT * FROM nation_revenue ORDER BY revenue DESC LIMIT 5
)
SELECT n.n_name, t.revenue
FROM top_nations t
JOIN nation n ON n.n_nationkey = t.c_nationkey
ORDER BY t.revenue DESC;

-- Exercise 3: How many customers spent more than the average customer in their OWN nation?
WITH customer_totals AS (
    SELECT c.c_custkey, c.c_nationkey, SUM(o.o_totalprice) AS total
    FROM orders o
    JOIN customer c ON c.c_custkey = o.o_custkey
    GROUP BY c.c_custkey, c.c_nationkey
),
nation_avg AS (
    SELECT c_nationkey, AVG(total) AS avg_total
    FROM customer_totals
    GROUP BY c_nationkey
)
SELECT COUNT(*) AS n_customers
FROM customer_totals ct
JOIN nation_avg na ON na.c_nationkey = ct.c_nationkey
WHERE ct.total > na.avg_total;

-- Exercise 4: Recursive CTE: generate the numbers 1 to 10.
WITH RECURSIVE numbers(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 10
)
SELECT n FROM numbers;

-- Exercise 5: Recursive CTE: generate the first day of every month in 1995, and count the orders in each month
-- (months with no orders should still appear with 0).
WITH RECURSIVE months(month_start) AS (
    SELECT DATE '1995-01-01'
    UNION ALL
    SELECT CAST(month_start + INTERVAL 1 MONTH AS DATE) FROM months WHERE month_start < DATE '1995-12-01'
),
monthly_orders AS (
    SELECT date_trunc('month', o_orderdate) AS month_start, COUNT(*) AS n_orders
    FROM orders
    WHERE year(o_orderdate) = 1995
    GROUP BY 1
)
SELECT m.month_start, COALESCE(mo.n_orders, 0) AS n_orders
FROM months m
LEFT JOIN monthly_orders mo ON mo.month_start = m.month_start
ORDER BY m.month_start;
