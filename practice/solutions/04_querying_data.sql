-- 04 Querying data: SELECT, aliases, ORDER BY, LIMIT, DISTINCT, calculated columns

-- Exercise 1: Show name, phone and account balance of 10 customers.
SELECT c_name, c_phone, c_acctbal FROM customer LIMIT 10;

-- Exercise 2: Same as above, but rename the columns to customer_name, phone and balance.
SELECT c_name AS customer_name, c_phone AS phone, c_acctbal AS balance FROM customer LIMIT 10;

-- Exercise 3: Show the 10 most expensive parts (name and retail price), most expensive first.
SELECT p_name, p_retailprice FROM part ORDER BY p_retailprice DESC LIMIT 10;

-- Exercise 4: Which different market segments exist for customers? Sort them alphabetically.
SELECT DISTINCT c_mktsegment FROM customer ORDER BY c_mktsegment;

-- Exercise 5: How many different ship modes are used in lineitem?
SELECT COUNT(DISTINCT l_shipmode) AS n_shipmodes FROM lineitem;

-- Exercise 6: For the 10 lineitems with the highest extended price, show orderkey, extended price, discount
-- and a calculated column net_price = extendedprice * (1 - discount), rounded to 2 decimals.
SELECT
    l_orderkey,
    l_extendedprice,
    l_discount,
    ROUND(l_extendedprice * (1 - l_discount), 2) AS net_price
FROM lineitem
ORDER BY l_extendedprice DESC
LIMIT 10;

-- Exercise 7: Sort customers by market segment (A-Z) and then by account balance (highest first). Show the first 15.
SELECT c_name, c_mktsegment, c_acctbal FROM customer ORDER BY c_mktsegment, c_acctbal DESC LIMIT 15;
