-- 03 SQL introduction
-- Get to know the wholesales database (TPC-H data: customers, orders, lineitems, parts, suppliers).

-- Exercise 1: List all tables in the database.
SHOW TABLES;

-- Exercise 2: Show the column names and data types of the customer table.
DESCRIBE customer;

-- Exercise 3: How many rows does the lineitem table have?
SELECT COUNT(*) AS n_rows FROM lineitem;

-- Exercise 4: Show every row and column of the region table.
SELECT * FROM region;

-- Exercise 5: Get a quick statistical profile (min, max, nulls, ...) of every column in the orders table.
-- Hint: DuckDB has a single keyword for this.
SUMMARIZE orders;
