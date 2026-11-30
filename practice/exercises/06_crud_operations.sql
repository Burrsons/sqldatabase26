-- 06 CRUD: CREATE, INSERT, SELECT, UPDATE, DELETE
-- Work in a separate schema called "practice" so the real data is never touched.

-- Write your answer under each exercise. Solutions: ../solutions/06_crud_operations.sql

-- Exercise 1: Create a schema called practice (only if it doesn't already exist).
-- Expected: runs without output




-- Exercise 2: Create the table practice.my_customers with columns
-- id INTEGER, name VARCHAR, city VARCHAR, balance DECIMAL(10, 2). (Replace it if it already exists.)
-- Expected: runs without output




-- Exercise 3: Insert three customers of your own into practice.my_customers in ONE insert statement.
-- Expected: 3 row(s) affected




-- Exercise 4: Copy the 5 customers with the lowest c_custkey from nation 7 into practice.my_customers.
-- Use 'Berlin' as city. Hint: INSERT INTO ... SELECT ...
-- Expected: 5 row(s) affected




-- Exercise 5: Give everyone in Stockholm a 10 % higher balance.
-- Expected: 1 row(s) affected




-- Exercise 6: Delete all customers with a negative balance.
-- Expected: 2 row(s) affected




-- Exercise 7: Show what is left in the table, ordered by id.
-- Expected: 6 row(s), columns: id, name, city, balance
--   1 | Anna | Stockholm | 1320.55
--   3 | Cecilia | Malmö | 50.00
--   62 | Customer#000000062 | Berlin | 595.61
--   93 | Customer#000000093 | Berlin | 2182.52
--   119 | Customer#000000119 | Berlin | 3930.35
--   129 | Customer#000000129 | Berlin | 9127.27




-- Exercise 8: Add a column email VARCHAR to the table and set it to lower(name) || '@example.com' for everyone.
-- Expected: 6 row(s), columns: id, name, email
--   1 | Anna | anna@example.com
--   3 | Cecilia | cecilia@example.com
--   62 | Customer#000000062 | customer#000000062@example.com
--   93 | Customer#000000093 | customer#000000093@example.com
--   119 | Customer#000000119 | customer#000000119@example.com
--   129 | Customer#000000129 | customer#000000129@example.com




-- Exercise 9: Clean up: drop the table.
-- Expected: runs without output
