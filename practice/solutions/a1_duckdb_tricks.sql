-- a1 DuckDB tricks: EXCLUDE, REPLACE, COLUMNS, GROUP BY ALL, FROM-first, PIVOT, arg_max, lists, COPY

-- Exercise 1: Select every column from customer EXCEPT c_comment and c_address (5 rows).
SELECT * EXCLUDE (c_comment, c_address) FROM customer LIMIT 5;

-- Exercise 2: Select every column from nation, but show n_name in lowercase (keep the column name n_name).
SELECT * REPLACE (lower(n_name) AS n_name) FROM nation ORDER BY n_nationkey LIMIT 5;

-- Exercise 3: Get the earliest value of every date column in lineitem in one short query.
-- Hint: COLUMNS with a regular expression.
SELECT MIN(COLUMNS('l_.*date')) FROM lineitem;

-- Exercise 4: Count orders per status and priority without repeating the columns in GROUP BY or ORDER BY.
SELECT o_orderstatus, o_orderpriority, COUNT(*) AS n_orders
FROM orders
GROUP BY ALL
ORDER BY ALL;

-- Exercise 5: Write a query that starts with FROM: names of the nations in region 3.
FROM nation SELECT n_name WHERE n_regionkey = 3 ORDER BY n_name;

-- Exercise 6: PIVOT: number of orders per year (rows) and per order priority (columns).
PIVOT (SELECT year(o_orderdate) AS order_year, o_orderpriority FROM orders)
ON o_orderpriority
USING COUNT(*)
GROUP BY order_year
ORDER BY order_year;

-- Exercise 7: For each market segment, the NAME of the customer with the highest balance — without window functions.
-- Hint: arg_max(value_to_return, value_to_maximize)
SELECT c_mktsegment, arg_max(c_name, c_acctbal) AS richest_customer, MAX(c_acctbal) AS max_balance
FROM customer
GROUP BY ALL
ORDER BY ALL;

-- Exercise 8: For each region, make a sorted LIST of its nation names, and the number of nations (len of the list).
SELECT r.r_name, list(n.n_name ORDER BY n.n_name) AS nations, len(list(n.n_name)) AS n_nations
FROM region r
JOIN nation n ON n.n_regionkey = r.r_regionkey
GROUP BY ALL
ORDER BY ALL;

-- Exercise 9: Export the nation table to the Parquet file 'nation_export.parquet' and read it back,
-- counting the rows straight from the file.
COPY nation TO 'nation_export.parquet' (FORMAT parquet);
SELECT COUNT(*) AS n_rows FROM 'nation_export.parquet';

-- Exercise 10: Use a sample: compute the average lineitem quantity on a 1 % random sample. (Result varies a little each time!)
SELECT ROUND(AVG(l_quantity), 1) AS approx_avg_qty FROM lineitem USING SAMPLE 1%;
