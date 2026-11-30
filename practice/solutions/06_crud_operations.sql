-- 06 CRUD: CREATE, INSERT, SELECT, UPDATE, DELETE
-- Work in a separate schema called "practice" so the real data is never touched.

-- Exercise 1: Create a schema called practice (only if it doesn't already exist).
CREATE SCHEMA IF NOT EXISTS practice;

-- Exercise 2: Create the table practice.my_customers with columns
-- id INTEGER, name VARCHAR, city VARCHAR, balance DECIMAL(10, 2). (Replace it if it already exists.)
CREATE OR REPLACE TABLE practice.my_customers (
    id INTEGER,
    name VARCHAR,
    city VARCHAR,
    balance DECIMAL(10, 2)
);

-- Exercise 3: Insert three customers of your own into practice.my_customers in ONE insert statement.
INSERT INTO practice.my_customers VALUES
    (1, 'Anna', 'Stockholm', 1200.50),
    (2, 'Bert', 'Göteborg', -300.00),
    (3, 'Cecilia', 'Malmö', 50.00);

-- Exercise 4: Copy the 5 customers with the lowest c_custkey from nation 7 into practice.my_customers.
-- Use 'Berlin' as city. Hint: INSERT INTO ... SELECT ...
INSERT INTO practice.my_customers
SELECT c_custkey, c_name, 'Berlin', c_acctbal
FROM customer
WHERE c_nationkey = 7
ORDER BY c_custkey
LIMIT 5;

-- Exercise 5: Give everyone in Stockholm a 10 % higher balance.
UPDATE practice.my_customers SET balance = balance * 1.10 WHERE city = 'Stockholm';

-- Exercise 6: Delete all customers with a negative balance.
DELETE FROM practice.my_customers WHERE balance < 0;

-- Exercise 7: Show what is left in the table, ordered by id.
SELECT * FROM practice.my_customers ORDER BY id;

-- Exercise 8: Add a column email VARCHAR to the table and set it to lower(name) || '@example.com' for everyone.
ALTER TABLE practice.my_customers ADD COLUMN email VARCHAR;
UPDATE practice.my_customers SET email = lower(name) || '@example.com';
SELECT id, name, email FROM practice.my_customers ORDER BY id;

-- Exercise 9: Clean up: drop the table.
DROP TABLE practice.my_customers;
