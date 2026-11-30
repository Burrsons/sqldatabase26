-- a1 DuckDB tricks: EXCLUDE, REPLACE, COLUMNS, GROUP BY ALL, FROM-first, PIVOT, arg_max, lists, COPY

-- Write your answer under each exercise. Solutions: ../solutions/a1_duckdb_tricks.sql

-- Exercise 1: Select every column from customer EXCEPT c_comment and c_address (5 rows).
-- Expected: 5 row(s), columns: c_custkey, c_name, c_nationkey, c_phone, c_acctbal, c_mktsegment




-- Exercise 2: Select every column from nation, but show n_name in lowercase (keep the column name n_name).
-- Expected: 5 row(s), columns: n_nationkey, n_name, n_regionkey, n_comment
--   0 | algeria | 0 |  haggle. carefully final deposits detect slyly agai
--   1 | argentina | 1 | al foxes promise slyly according to the regular accounts. bold requests alon
--   2 | brazil | 1 | y alongside of the pending deposits. carefully special packages are about the ironic forges. slyly special 
--   3 | canada | 1 | eas hang ironic, silent packages. slyly regular packages are furiously over the tithes. fluffily bold
--   4 | egypt | 4 | y above the carefully unusual theodolites. final dugouts are quickly across the furiously regular d




-- Exercise 3: Get the earliest value of every date column in lineitem in one short query.
-- Hint: COLUMNS with a regular expression.
-- Expected: 1 row(s), columns: l_shipdate, l_commitdate, l_receiptdate
--   1992-01-02 | 1992-01-31 | 1992-01-04




-- Exercise 4: Count orders per status and priority without repeating the columns in GROUP BY or ORDER BY.
-- Expected: 15 row(s), columns: o_orderstatus, o_orderpriority, n_orders
--   first row: F | 1-URGENT | 146143




-- Exercise 5: Write a query that starts with FROM: names of the nations in region 3.
-- Expected: 5 row(s), columns: n_name
--   FRANCE
--   GERMANY
--   ROMANIA
--   RUSSIA
--   UNITED KINGDOM




-- Exercise 6: PIVOT: number of orders per year (rows) and per order priority (columns).
-- Expected: 7 row(s), columns: order_year, 1-URGENT, 2-HIGH, 3-MEDIUM, 4-NOT SPECIFIED, 5-LOW
--   1992 | 45330 | 45422 | 45437 | 45777 | 45123
--   1993 | 45363 | 45300 | 45095 | 45239 | 45648
--   1994 | 45877 | 45554 | 45026 | 45499 | 45641
--   1995 | 45445 | 46050 | 45567 | 45627 | 45948
--   1996 | 46014 | 45540 | 45657 | 45776 | 45639
--   1997 | 45662 | 45689 | 45098 | 45754 | 45580
--   1998 | 26652 | 26536 | 26843 | 26582 | 27010




-- Exercise 7: For each market segment, the NAME of the customer with the highest balance — without window functions.
-- Hint: arg_max(value_to_return, value_to_maximize)
-- Expected: 5 row(s), columns: c_mktsegment, richest_customer, max_balance
--   AUTOMOBILE | Customer#000069321 | 9999.96
--   BUILDING | Customer#000061453 | 9999.99
--   FURNITURE | Customer#000144232 | 9999.74
--   HOUSEHOLD | Customer#000148504 | 9999.23
--   MACHINERY | Customer#000023828 | 9999.64




-- Exercise 8: For each region, make a sorted LIST of its nation names, and the number of nations (len of the list).
-- Expected: 5 row(s), columns: r_name, nations, n_nations
--   AFRICA | [ALGERIA, ETHIOPIA, KENYA, MOROCCO, MOZAMBIQUE] | 5
--   AMERICA | [ARGENTINA, BRAZIL, CANADA, PERU, UNITED STATES] | 5
--   ASIA | [CHINA, INDIA, INDONESIA, JAPAN, VIETNAM] | 5
--   EUROPE | [FRANCE, GERMANY, ROMANIA, RUSSIA, UNITED KINGDOM] | 5
--   MIDDLE EAST | [EGYPT, IRAN, IRAQ, JORDAN, SAUDI ARABIA] | 5




-- Exercise 9: Export the nation table to the Parquet file 'nation_export.parquet' and read it back,
-- counting the rows straight from the file.
-- Expected: 1 row(s), columns: n_rows
--   25




-- Exercise 10: Use a sample: compute the average lineitem quantity on a 1 % random sample. (Result varies a little each time!)
-- Expected: 1 row(s), columns: approx_avg_qty
--   (random sample: the value changes a little every run)
