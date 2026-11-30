-- 15 CTEs: WITH, multiple CTEs, recursive CTEs

-- Write your answer under each exercise. Solutions: ../solutions/15_cte.sql

-- Exercise 1: Use a CTE customer_totals (total order value per customer) and compute
-- the average and the maximum total over all customers (rounded to 2 decimals).
-- Expected: 1 row(s), columns: avg_total, max_total
--   2268383.8 | 7012696.48




-- Exercise 2: Two CTEs: first revenue per nation (from orders + customer), then pick the top 5 nations.
-- Show nation name and revenue.
-- Expected: 5 row(s), columns: n_name, revenue
--   FRANCE | 9318715232.78
--   INDONESIA | 9300830039.29
--   RUSSIA | 9282323186.28
--   MOZAMBIQUE | 9249114609.66
--   JORDAN | 9229296044.98




-- Exercise 3: How many customers spent more than the average customer in their OWN nation?
-- Expected: 1 row(s), columns: n_customers
--   46268




-- Exercise 4: Recursive CTE: generate the numbers 1 to 10.
-- Expected: 10 row(s), columns: n
--   1
--   2
--   3
--   4
--   5
--   6
--   7
--   8
--   9
--   10




-- Exercise 5: Recursive CTE: generate the first day of every month in 1995, and count the orders in each month
-- (months with no orders should still appear with 0).
-- Expected: 12 row(s), columns: month_start, n_orders
--   1995-01-01 | 19472
--   1995-02-01 | 17721
--   1995-03-01 | 19313
--   1995-04-01 | 18901
--   1995-05-01 | 19342
--   1995-06-01 | 18874
--   1995-07-01 | 19471
--   1995-08-01 | 19460
--   1995-09-01 | 18746
--   1995-10-01 | 19502
--   1995-11-01 | 18619
--   1995-12-01 | 19216
