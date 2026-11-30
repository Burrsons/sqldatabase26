-- 10 Constraints: PRIMARY KEY, NOT NULL, UNIQUE, CHECK, FOREIGN KEY
-- Uses the practice schema so the real data is never touched.

-- Exercise 1: Create the schema practice if it doesn't exist. Then create practice.departments with:
-- dept_id INTEGER primary key, name VARCHAR that must be unique and not null, budget DECIMAL(12,2) that must be > 0.
CREATE SCHEMA IF NOT EXISTS practice;
DROP TABLE IF EXISTS practice.employees;
DROP TABLE IF EXISTS practice.departments;
CREATE TABLE practice.departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    budget DECIMAL(12, 2) CHECK (budget > 0)
);

-- Exercise 2: Create practice.employees with: emp_id INTEGER primary key, name VARCHAR not null,
-- salary INTEGER between 20000 and 200000 (CHECK), dept_id INTEGER that references practice.departments.
CREATE TABLE practice.employees (
    emp_id INTEGER PRIMARY KEY,
    name VARCHAR NOT NULL,
    salary INTEGER CHECK (salary BETWEEN 20000 AND 200000),
    dept_id INTEGER REFERENCES practice.departments (dept_id)
);

-- Exercise 3: Insert two departments and three employees that satisfy all the constraints.
INSERT INTO practice.departments VALUES (1, 'Sales', 500000), (2, 'IT', 900000);
INSERT INTO practice.employees VALUES
    (1, 'Anna', 45000, 1),
    (2, 'Bert', 52000, 2),
    (3, 'Cecilia', 61000, 2);

-- Exercise 4: Try to insert a department with an id that already exists. What happens?
INSERT INTO practice.departments VALUES (1, 'Marketing', 100000);

-- Exercise 5: Try to insert a department with a budget of 0. What happens?
INSERT INTO practice.departments VALUES (3, 'Marketing', 0);

-- Exercise 6: Try to insert an employee in department 99 (which doesn't exist). What happens?
INSERT INTO practice.employees VALUES (4, 'David', 40000, 99);

-- Exercise 7: Try to insert an employee without a name (NULL). What happens?
INSERT INTO practice.employees VALUES (5, NULL, 40000, 1);

-- Exercise 8: Try to delete the IT department while it still has employees. What happens?
DELETE FROM practice.departments WHERE dept_id = 2;

-- Exercise 9: Look at the constraints DuckDB stores for practice.employees.
-- Hint: the duckdb_constraints() table function.
SELECT constraint_type, constraint_text
FROM duckdb_constraints()
WHERE schema_name = 'practice' AND table_name = 'employees';

-- Exercise 10: Clean up. Which table must be dropped first, and why?
DROP TABLE practice.employees;
DROP TABLE practice.departments;
