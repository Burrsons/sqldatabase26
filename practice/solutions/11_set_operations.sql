-- 11 Set operations: UNION, UNION ALL, INTERSECT, EXCEPT

-- Exercise 1: Make one list of all customer names AND supplier names in nation 7 (GERMANY),
-- with an extra column type = 'customer' / 'supplier'. How many rows?
SELECT c_name AS name, 'customer' AS type FROM customer WHERE c_nationkey = 7
UNION ALL
SELECT s_name, 'supplier' FROM supplier WHERE s_nationkey = 7;

-- Exercise 2: Which customers (c_custkey) have never placed an order? Use EXCEPT and count them.
SELECT COUNT(*) AS n_without_orders FROM (
    SELECT c_custkey FROM customer
    EXCEPT
    SELECT o_custkey FROM orders
);

-- Exercise 3: Which nation keys have both customers with a balance above 9999 AND suppliers with a balance above 9990?
SELECT c_nationkey AS nationkey FROM customer WHERE c_acctbal > 9999
INTERSECT
SELECT s_nationkey FROM supplier WHERE s_acctbal > 9990
ORDER BY nationkey;

-- Exercise 4: Show the difference between UNION and UNION ALL:
-- combine the market segments of customers in nation 1 and nation 2. Count rows for both variants.
SELECT
    (SELECT COUNT(*) FROM (
        SELECT c_mktsegment FROM customer WHERE c_nationkey = 1
        UNION
        SELECT c_mktsegment FROM customer WHERE c_nationkey = 2)) AS n_union,
    (SELECT COUNT(*) FROM (
        SELECT c_mktsegment FROM customer WHERE c_nationkey = 1
        UNION ALL
        SELECT c_mktsegment FROM customer WHERE c_nationkey = 2)) AS n_union_all;

-- Exercise 5: Which ship modes were used in 1992 but never with the ship instruction 'TAKE BACK RETURN' in 1992?
-- (Expected: none! Try to explain why the result is empty.)
SELECT l_shipmode FROM lineitem WHERE year(l_shipdate) = 1992
EXCEPT
SELECT l_shipmode FROM lineitem WHERE year(l_shipdate) = 1992 AND l_shipinstruct = 'TAKE BACK RETURN';

-- Exercise 6: Create a list of all order priorities plus an extra row 'ALL' using UNION. Sort it.
SELECT DISTINCT o_orderpriority AS priority FROM orders
UNION
SELECT 'ALL'
ORDER BY priority;
