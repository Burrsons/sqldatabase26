-- 16 Window functions: ROW_NUMBER, RANK, DENSE_RANK, LAG/LEAD, running totals, moving averages, NTILE

-- Write your answer under each exercise. Solutions: ../solutions/16_window_functions.sql

-- Exercise 1: The top 3 customers by account balance within EACH market segment.
-- Hint: ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...) and QUALIFY (or a subquery).
-- Expected: 15 row(s), columns: c_mktsegment, c_name, c_acctbal, rn
--   first row: AUTOMOBILE | Customer#000069321 | 9999.96 | 1




-- Exercise 2: Show the difference between ROW_NUMBER, RANK and DENSE_RANK on the 10 most expensive parts.
-- Expected: 10 row(s), columns: p_partkey, p_retailprice, row_num, rnk, dense_rnk
--   199999 | 2098.99 | 1 | 1 | 1
--   198999 | 2097.99 | 2 | 2 | 2
--   199998 | 2097.99 | 3 | 2 | 2
--   197999 | 2096.99 | 4 | 4 | 3
--   198998 | 2096.99 | 5 | 4 | 3
--   199997 | 2096.99 | 6 | 4 | 3
--   196999 | 2095.99 | 7 | 7 | 4
--   197998 | 2095.99 | 8 | 7 | 4
--   198997 | 2095.99 | 9 | 7 | 4
--   199996 | 2095.99 | 10 | 7 | 4




-- Exercise 3: For customer 1, list their orders by date with the previous order date (LAG)
-- and the number of days since the previous order.
-- Expected: 6 row(s), columns: o_orderkey, o_orderdate, prev_order_date, days_since_prev
--   454791 | 1992-04-19 | NULL | NULL
--   3868359 | 1992-08-22 | 1992-04-19 | 125
--   4808192 | 1996-06-29 | 1992-08-22 | 1407
--   5133509 | 1996-07-01 | 1996-06-29 | 2
--   579908 | 1996-12-09 | 1996-07-01 | 161
--   4273923 | 1997-03-23 | 1996-12-09 | 104




-- Exercise 4: Number of orders per month in 1995 plus a running total over the year.
-- Expected: 12 row(s), columns: order_month, n_orders, running_total
--   1995-01-01 00:00:00 | 19472 | 19472
--   1995-02-01 00:00:00 | 17721 | 37193
--   1995-03-01 00:00:00 | 19313 | 56506
--   1995-04-01 00:00:00 | 18901 | 75407
--   1995-05-01 00:00:00 | 19342 | 94749
--   1995-06-01 00:00:00 | 18874 | 113623
--   1995-07-01 00:00:00 | 19471 | 133094
--   1995-08-01 00:00:00 | 19460 | 152554
--   1995-09-01 00:00:00 | 18746 | 171300
--   1995-10-01 00:00:00 | 19502 | 190802
--   1995-11-01 00:00:00 | 18619 | 209421
--   1995-12-01 00:00:00 | 19216 | 228637




-- Exercise 5: Each region's share (in %) of the total order value, rounded to 2 decimals.
-- Hint: SUM(...) OVER () gives the grand total.
-- Expected: 5 row(s), columns: r_name, region_value, pct_of_total
--   EUROPE | 45793265459.71 | 20.19
--   ASIA | 45613415042.56 | 20.11
--   AMERICA | 45306943255.21 | 19.97
--   AFRICA | 45230223902.22 | 19.94
--   MIDDLE EAST | 44885458787.76 | 19.79




-- Exercise 6: 3-month moving average of the number of orders per month in 1996 (current + 2 previous months), rounded to 1 decimal.
-- Expected: 12 row(s), columns: order_month, n_orders, moving_avg_3m
--   1996-01-01 00:00:00 | 19217 | 19217.0
--   1996-02-01 00:00:00 | 18249 | 18733.0
--   1996-03-01 00:00:00 | 19102 | 18856.0
--   1996-04-01 00:00:00 | 18701 | 18684.0
--   1996-05-01 00:00:00 | 19162 | 18988.3
--   1996-06-01 00:00:00 | 18912 | 18925.0
--   1996-07-01 00:00:00 | 19196 | 19090.0
--   1996-08-01 00:00:00 | 19724 | 19277.3
--   1996-09-01 00:00:00 | 18848 | 19256.0
--   1996-10-01 00:00:00 | 19308 | 19293.3
--   1996-11-01 00:00:00 | 18923 | 19026.3
--   1996-12-01 00:00:00 | 19284 | 19171.7




-- Exercise 7: Divide customers into 4 quartiles by account balance (NTILE) and show, per quartile,
-- the number of customers and the min and max balance.
-- Expected: 4 row(s), columns: quartile, n_customers, min_bal, max_bal
--   1 | 37500 | -999.99 | 1757.59
--   2 | 37500 | 1757.63 | 4477.17
--   3 | 37500 | 4477.43 | 7246.31
--   4 | 37500 | 7246.33 | 9999.99




-- Exercise 8: For each customer's FIRST order (by date), count how many such first orders happened per year.
-- Expected: 7 row(s), columns: first_order_year, n_new_customers
--   1992 | 86577
--   1993 | 10870
--   1994 | 2009
--   1995 | 414
--   1996 | 100
--   1997 | 22
--   1998 | 4
