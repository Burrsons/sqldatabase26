-- 07 Grouping: aggregate functions, GROUP BY, HAVING

-- Write your answer under each exercise. Solutions: ../solutions/07_grouping_data.sql

-- Exercise 1: Count the customers per market segment, largest segment first.
-- Expected: 5 row(s), columns: c_mktsegment, n_customers
--   HOUSEHOLD | 30189
--   BUILDING | 30142
--   FURNITURE | 29968
--   MACHINERY | 29949
--   AUTOMOBILE | 29752




-- Exercise 2: Per market segment: average, min and max account balance (average rounded to 2 decimals).
-- Expected: 5 row(s), columns: c_mktsegment, avg_balance, min_balance, max_balance
--   AUTOMOBILE | 4499.42 | -999.98 | 9999.96
--   BUILDING | 4508.28 | -999.76 | 9999.99
--   FURNITURE | 4480.08 | -999.99 | 9999.74
--   HOUSEHOLD | 4500.76 | -999.42 | 9999.23
--   MACHINERY | 4488.93 | -999.95 | 9999.64




-- Exercise 3: Number of orders and total order value per year. Hint: year(o_orderdate).
-- Expected: 7 row(s), columns: order_year, n_orders, total_value
--   1992 | 227089 | 34330674052.43
--   1993 | 226645 | 34340410079.03
--   1994 | 227597 | 34416369052.97
--   1995 | 228637 | 34546133183.60
--   1996 | 228626 | 34609364760.86
--   1997 | 227783 | 34373633413.04
--   1998 | 133623 | 20212721905.53




-- Exercise 4: Number of orders per order priority in 1996.
-- Expected: 5 row(s), columns: o_orderpriority, n_orders
--   1-URGENT | 46014
--   2-HIGH | 45540
--   3-MEDIUM | 45657
--   4-NOT SPECIFIED | 45776
--   5-LOW | 45639




-- Exercise 5: Which nations (c_nationkey) have more than 6050 customers? Use HAVING.
-- Expected: 4 row(s), columns: c_nationkey, n_customers
--   9 | 6161
--   6 | 6100
--   19 | 6100
--   22 | 6078




-- Exercise 6: Pricing summary per return flag and line status (a classic report):
-- sum of quantity, sum of extended price, sum of net price (extendedprice * (1 - discount)),
-- average discount and number of rows. Only lineitems shipped on or before 1998-09-02.
-- Expected: 4 row(s), columns: l_returnflag, l_linestatus, sum_qty, sum_base_price, sum_net_price, avg_discount, n_items
--   A | F | 37734107.00 | 56586554400.73 | 53758257134.87 | 0.05 | 1478493
--   N | F | 991417.00 | 1487504710.38 | 1413082168.05 | 0.0501 | 38854
--   N | O | 74476040.00 | 111701729697.74 | 106118230307.61 | 0.05 | 2920374
--   R | F | 37719753.00 | 56568041380.90 | 53741292684.60 | 0.05 | 1478870




-- Exercise 7: Which ship modes have an average quantity above 25.52? Show the average rounded to 3 decimals.
-- Expected: 1 row(s), columns: l_shipmode, avg_qty
--   AIR | 25.535
