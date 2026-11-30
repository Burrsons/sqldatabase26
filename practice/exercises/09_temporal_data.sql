-- 09 Temporal data: dates, date parts, date_diff, date_trunc, intervals

-- Write your answer under each exercise. Solutions: ../solutions/09_temporal_data.sql

-- Exercise 1: What are the earliest and the latest order dates?
-- Expected: 1 row(s), columns: first_order, last_order
--   1992-01-01 | 1998-08-02




-- Exercise 2: Count the orders per month during 1997 (one row per month). Hint: date_trunc or month().
-- Expected: 12 row(s), columns: order_month, n_orders
--   1997-01-01 00:00:00 | 19148
--   1997-02-01 00:00:00 | 17584
--   1997-03-01 00:00:00 | 19052
--   1997-04-01 00:00:00 | 18864
--   1997-05-01 00:00:00 | 19519
--   1997-06-01 00:00:00 | 18951
--   1997-07-01 00:00:00 | 19431
--   1997-08-01 00:00:00 | 19330
--   1997-09-01 00:00:00 | 18598
--   1997-10-01 00:00:00 | 19337
--   1997-11-01 00:00:00 | 18519
--   1997-12-01 00:00:00 | 19450




-- Exercise 3: On average, how many days does it take from ship date to receipt date? Round to 2 decimals.
-- Expected: 1 row(s), columns: avg_days_in_transit
--   15.5




-- Exercise 4: A lineitem is late if it was received after its commit date.
-- How many lineitems were late, and what percentage of all lineitems is that (1 decimal)?
-- Expected: 1 row(s), columns: n_late, pct_late
--   3793296 | 63.2




-- Exercise 5: How many orders were placed on a Saturday or Sunday? Hint: dayname() or isodow().
-- Expected: 1 row(s), columns: n_weekend_orders
--   428628




-- Exercise 6: Count orders per weekday name, ordered Monday -> Sunday.
-- Expected: 7 row(s), columns: weekday, n_orders
--   Monday | 214096
--   Tuesday | 213782
--   Wednesday | 214715
--   Thursday | 213973
--   Friday | 214806
--   Saturday | 214696
--   Sunday | 213932




-- Exercise 7: For the 5 most recent orders, show the order date, the date + 30 days (as a due date)
-- and the order date formatted as 'DD/MM/YYYY'. Hint: INTERVAL and strftime.
-- Expected: 5 row(s), columns: o_orderkey, o_orderdate, due_date, formatted
--   4678 | 1998-08-02 | 1998-09-01 | 02/08/1998
--   7969 | 1998-08-02 | 1998-09-01 | 02/08/1998
--   12324 | 1998-08-02 | 1998-09-01 | 02/08/1998
--   12384 | 1998-08-02 | 1998-09-01 | 02/08/1998
--   20195 | 1998-08-02 | 1998-09-01 | 02/08/1998




-- Exercise 8: How many days are there between the first and the last order date?
-- Expected: 1 row(s), columns: days_span
--   2405
