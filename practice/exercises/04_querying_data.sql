-- 04 Querying data: SELECT, aliases, ORDER BY, LIMIT, DISTINCT, calculated columns

-- Write your answer under each exercise. Solutions: ../solutions/04_querying_data.sql

-- Exercise 1: Show name, phone and account balance of 10 customers.
-- Expected: 10 row(s), columns: c_name, c_phone, c_acctbal




-- Exercise 2: Same as above, but rename the columns to customer_name, phone and balance.
-- Expected: 10 row(s), columns: customer_name, phone, balance




-- Exercise 3: Show the 10 most expensive parts (name and retail price), most expensive first.
-- Expected: 10 row(s), columns: p_name, p_retailprice
--   goldenrod drab brown salmon mint | 2098.99
--   forest azure almond antique violet | 2097.99
--   pink wheat powder burlywood snow | 2097.99
--   cornflower almond powder forest slate | 2096.99
--   thistle lavender linen azure sandy | 2096.99
--   peru maroon snow grey chartreuse | 2096.99
--   wheat olive antique pale aquamarine | 2095.99
--   frosted chiffon lawn cornsilk rosy | 2095.99
--   deep mint violet almond dodger | 2095.99
--   cream navajo saddle dodger navy | 2095.99




-- Exercise 4: Which different market segments exist for customers? Sort them alphabetically.
-- Expected: 5 row(s), columns: c_mktsegment
--   AUTOMOBILE
--   BUILDING
--   FURNITURE
--   HOUSEHOLD
--   MACHINERY




-- Exercise 5: How many different ship modes are used in lineitem?
-- Expected: 1 row(s), columns: n_shipmodes
--   7




-- Exercise 6: For the 10 lineitems with the highest extended price, show orderkey, extended price, discount
-- and a calculated column net_price = extendedprice * (1 - discount), rounded to 2 decimals.
-- Expected: 10 row(s), columns: l_orderkey, l_extendedprice, l_discount, net_price
--   2513090 | 104949.50 | 0.02 | 102850.51
--   644100 | 104899.50 | 0.05 | 99654.53
--   3811460 | 104899.50 | 0.05 | 99654.53
--   82823 | 104899.50 | 0.04 | 100703.52
--   2077184 | 104849.50 | 0.06 | 98558.53
--   2354691 | 104749.50 | 0.07 | 97417.04
--   4926503 | 104749.50 | 0.03 | 101607.02
--   1900932 | 104699.50 | 0.04 | 100511.52
--   5218211 | 104699.50 | 0.10 | 94229.55
--   5249703 | 104649.50 | 0.00 | 104649.50




-- Exercise 7: Sort customers by market segment (A-Z) and then by account balance (highest first). Show the first 15.
-- Expected: 15 row(s), columns: c_name, c_mktsegment, c_acctbal
--   first row: Customer#000069321 | AUTOMOBILE | 9999.96
