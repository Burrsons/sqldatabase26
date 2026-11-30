-- 11 Set operations: UNION, UNION ALL, INTERSECT, EXCEPT

-- Write your answer under each exercise. Solutions: ../solutions/11_set_operations.sql

-- Exercise 1: Make one list of all customer names AND supplier names in nation 7 (GERMANY),
-- with an extra column type = 'customer' / 'supplier'. How many rows?
-- Expected: 6304 row(s), columns: name, type




-- Exercise 2: Which customers (c_custkey) have never placed an order? Use EXCEPT and count them.
-- Expected: 1 row(s), columns: n_without_orders
--   50004




-- Exercise 3: Which nation keys have both customers with a balance above 9999 AND suppliers with a balance above 9990?
-- Expected: 3 row(s), columns: nationkey
--   14
--   16
--   19




-- Exercise 4: Show the difference between UNION and UNION ALL:
-- combine the market segments of customers in nation 1 and nation 2. Count rows for both variants.
-- Expected: 1 row(s), columns: n_union, n_union_all
--   5 | 11974




-- Exercise 5: Which ship modes were used in 1992 but never with the ship instruction 'TAKE BACK RETURN' in 1992?
-- (Expected: none! Try to explain why the result is empty.)
-- Expected: 0 row(s), columns: l_shipmode




-- Exercise 6: Create a list of all order priorities plus an extra row 'ALL' using UNION. Sort it.
-- Expected: 6 row(s), columns: priority
--   1-URGENT
--   2-HIGH
--   3-MEDIUM
--   4-NOT SPECIFIED
--   5-LOW
--   ALL
