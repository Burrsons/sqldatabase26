-- 21 Macros: scalar macros, default parameters, table macros
-- TEMP macros disappear when you close the connection, so nothing is saved in the database file.

-- Exercise 1: Create a scalar macro net_price(price, discount) that returns price * (1 - discount).
-- Use it to show the net price of 5 lineitems.
CREATE OR REPLACE TEMP MACRO net_price(price, discount) AS price * (1 - discount);
SELECT l_orderkey, l_extendedprice, l_discount, net_price(l_extendedprice, l_discount) AS net
FROM lineitem
LIMIT 5;

-- Exercise 2: Create a macro gross_price(price, discount, tax) that reuses net_price and adds the tax:
-- net_price(price, discount) * (1 + tax). Use it to compute the total gross revenue of 1998, rounded to 2 decimals.
CREATE OR REPLACE TEMP MACRO gross_price(price, discount, tax) AS net_price(price, discount) * (1 + tax);
SELECT ROUND(SUM(gross_price(l_extendedprice, l_discount, l_tax)), 2) AS gross_revenue_1998
FROM lineitem
WHERE year(l_shipdate) = 1998;

-- Exercise 3: Create a macro with a default parameter: price_category(price, limit_value := 1500)
-- that returns 'expensive' when price > limit_value, otherwise 'cheap'.
-- Count parts per category with the default limit, and then with limit_value := 1900.
CREATE OR REPLACE TEMP MACRO price_category(price, limit_value := 1500) AS
    CASE WHEN price > limit_value THEN 'expensive' ELSE 'cheap' END;
SELECT price_category(p_retailprice) AS category, COUNT(*) AS n_parts FROM part GROUP BY ALL ORDER BY category;
SELECT price_category(p_retailprice, limit_value := 1900) AS category, COUNT(*) AS n_parts FROM part GROUP BY ALL ORDER BY category;

-- Exercise 4: Create a TABLE macro orders_in_year(y) that returns all orders of year y.
-- Use it to count the orders in 1993.
CREATE OR REPLACE TEMP MACRO orders_in_year(y) AS TABLE
    SELECT * FROM orders WHERE year(o_orderdate) = y;
SELECT COUNT(*) AS n_orders FROM orders_in_year(1993);

-- Exercise 5: Create a TABLE macro top_customers(n) returning the n customers with the highest account balance
-- (name and balance). Call it with n = 3.
CREATE OR REPLACE TEMP MACRO top_customers(n) AS TABLE
    SELECT c_name, c_acctbal FROM customer ORDER BY c_acctbal DESC, c_custkey LIMIT n;
SELECT * FROM top_customers(3);

-- Exercise 6: List the macros you have created. Hint: duckdb_functions() where function_type is 'macro' or 'table_macro'.
SELECT function_name, function_type
FROM duckdb_functions()
WHERE function_name IN ('net_price', 'gross_price', 'price_category', 'orders_in_year', 'top_customers')
ORDER BY function_name;
