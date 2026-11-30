-- 03 SQL introduction
-- Get to know the wholesales database (TPC-H data: customers, orders, lineitems, parts, suppliers).

-- Write your answer under each exercise. Solutions: ../solutions/03_sql_introduction.sql

-- Exercise 1: List all tables in the database.
-- Expected: 8 row(s), columns: name
--   customer
--   lineitem
--   nation
--   orders
--   part
--   partsupp
--   region
--   supplier




-- Exercise 2: Show the column names and data types of the customer table.
-- Expected: 8 row(s), columns: column_name, column_type, null, key, default, extra
--   c_custkey | BIGINT | NO | NULL | NULL | NULL
--   c_name | VARCHAR | NO | NULL | NULL | NULL
--   c_address | VARCHAR | NO | NULL | NULL | NULL
--   c_nationkey | INTEGER | NO | NULL | NULL | NULL
--   c_phone | VARCHAR | NO | NULL | NULL | NULL
--   c_acctbal | DECIMAL(15,2) | NO | NULL | NULL | NULL
--   c_mktsegment | VARCHAR | NO | NULL | NULL | NULL
--   c_comment | VARCHAR | NO | NULL | NULL | NULL




-- Exercise 3: How many rows does the lineitem table have?
-- Expected: 1 row(s), columns: n_rows
--   6001215




-- Exercise 4: Show every row and column of the region table.
-- Expected: 5 row(s), columns: r_regionkey, r_name, r_comment
--   0 | AFRICA | lar deposits. blithely final packages cajole. regular waters are final requests. regular accounts are according to 
--   1 | AMERICA | hs use ironic, even requests. s
--   2 | ASIA | ges. thinly even pinto beans ca
--   3 | EUROPE | ly final courts cajole furiously final excuse
--   4 | MIDDLE EAST | uickly special accounts cajole carefully blithely close requests. carefully final asymptotes haggle furiousl




-- Exercise 5: Get a quick statistical profile (min, max, nulls, ...) of every column in the orders table.
-- Hint: DuckDB has a single keyword for this.
-- Expected: 9 row(s), columns: column_name, column_type, min, max, approx_unique, avg, std, q25, q50, q75, count, null_percentage
