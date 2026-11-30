-- 21 Macros: scalar macros, default parameters, table macros
-- TEMP macros disappear when you close the connection, so nothing is saved in the database file.

-- Write your answer under each exercise. Solutions: ../solutions/21_macros.sql

-- Exercise 1: Create a scalar macro net_price(price, discount) that returns price * (1 - discount).
-- Use it to show the net price of 5 lineitems.
-- Expected: 5 row(s), columns: l_orderkey, l_extendedprice, l_discount, net




-- Exercise 2: Create a macro gross_price(price, discount, tax) that reuses net_price and adds the tax:
-- net_price(price, discount) * (1 + tax). Use it to compute the total gross revenue of 1998, rounded to 2 decimals.
-- Expected: 1 row(s), columns: gross_revenue_1998
--   25928045600.57




-- Exercise 3: Create a macro with a default parameter: price_category(price, limit_value := 1500)
-- that returns 'expensive' when price > limit_value, otherwise 'cheap'.
-- Count parts per category with the default limit, and then with limit_value := 1900.
-- Expected: 2 row(s), columns: category, n_parts
--   cheap | 180100
--   expensive | 19900




-- Exercise 4: Create a TABLE macro orders_in_year(y) that returns all orders of year y.
-- Use it to count the orders in 1993.
-- Expected: 1 row(s), columns: n_orders
--   226645




-- Exercise 5: Create a TABLE macro top_customers(n) returning the n customers with the highest account balance
-- (name and balance). Call it with n = 3.
-- Expected: 3 row(s), columns: c_name, c_acctbal
--   Customer#000061453 | 9999.99
--   Customer#000069321 | 9999.96
--   Customer#000144232 | 9999.74




-- Exercise 6: List the macros you have created. Hint: duckdb_functions() where function_type is 'macro' or 'table_macro'.
-- Expected: 5 row(s), columns: function_name, function_type
--   gross_price | macro
--   net_price | macro
--   orders_in_year | table_macro
--   price_category | macro
--   top_customers | table_macro
