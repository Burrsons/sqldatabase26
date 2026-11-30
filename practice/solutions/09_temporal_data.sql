-- 09 Temporal data: dates, date parts, date_diff, date_trunc, intervals

-- Exercise 1: What are the earliest and the latest order dates?
SELECT MIN(o_orderdate) AS first_order, MAX(o_orderdate) AS last_order FROM orders;

-- Exercise 2: Count the orders per month during 1997 (one row per month). Hint: date_trunc or month().
SELECT date_trunc('month', o_orderdate) AS order_month, COUNT(*) AS n_orders
FROM orders
WHERE year(o_orderdate) = 1997
GROUP BY order_month
ORDER BY order_month;

-- Exercise 3: On average, how many days does it take from ship date to receipt date? Round to 2 decimals.
SELECT ROUND(AVG(date_diff('day', l_shipdate, l_receiptdate)), 2) AS avg_days_in_transit FROM lineitem;

-- Exercise 4: A lineitem is late if it was received after its commit date.
-- How many lineitems were late, and what percentage of all lineitems is that (1 decimal)?
SELECT
    COUNT(*) FILTER (WHERE l_receiptdate > l_commitdate) AS n_late,
    ROUND(100.0 * COUNT(*) FILTER (WHERE l_receiptdate > l_commitdate) / COUNT(*), 1) AS pct_late
FROM lineitem;

-- Exercise 5: How many orders were placed on a Saturday or Sunday? Hint: dayname() or isodow().
SELECT COUNT(*) AS n_weekend_orders FROM orders WHERE isodow(o_orderdate) IN (6, 7);

-- Exercise 6: Count orders per weekday name, ordered Monday -> Sunday.
SELECT dayname(o_orderdate) AS weekday, COUNT(*) AS n_orders
FROM orders
GROUP BY weekday, isodow(o_orderdate)
ORDER BY isodow(o_orderdate);

-- Exercise 7: For the 5 most recent orders, show the order date, the date + 30 days (as a due date)
-- and the order date formatted as 'DD/MM/YYYY'. Hint: INTERVAL and strftime.
SELECT
    o_orderkey,
    o_orderdate,
    CAST(o_orderdate + INTERVAL 30 DAY AS DATE) AS due_date,
    strftime(o_orderdate, '%d/%m/%Y') AS formatted
FROM orders
ORDER BY o_orderdate DESC, o_orderkey
LIMIT 5;

-- Exercise 8: How many days are there between the first and the last order date?
SELECT date_diff('day', MIN(o_orderdate), MAX(o_orderdate)) AS days_span FROM orders;
