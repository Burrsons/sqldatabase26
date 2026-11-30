-- 10 Constraints: PRIMARY KEY, NOT NULL, UNIQUE, CHECK, FOREIGN KEY
-- Uses the practice schema so the real data is never touched.

-- Write your answer under each exercise. Solutions: ../solutions/10_enforce_constraints.sql

-- Exercise 1: Create the schema practice if it doesn't exist. Then create practice.departments with:
-- dept_id INTEGER primary key, name VARCHAR that must be unique and not null, budget DECIMAL(12,2) that must be > 0.
-- Expected: runs without output




-- Exercise 2: Create practice.employees with: emp_id INTEGER primary key, name VARCHAR not null,
-- salary INTEGER between 20000 and 200000 (CHECK), dept_id INTEGER that references practice.departments.
-- Expected: runs without output




-- Exercise 3: Insert two departments and three employees that satisfy all the constraints.
-- Expected: 3 row(s) affected




-- Exercise 4: Try to insert a department with an id that already exists. What happens?
-- Expected: an ERROR -> ConstraintException: Constraint Error: Duplicate key "dept_id: 1" violates primary key constraint.




-- Exercise 5: Try to insert a department with a budget of 0. What happens?
-- Expected: an ERROR -> ConstraintException: Constraint Error: CHECK constraint failed on table "departments" with expression CHECK((budget > 0))




-- Exercise 6: Try to insert an employee in department 99 (which doesn't exist). What happens?
-- Expected: an ERROR -> ConstraintException: Constraint Error: Violates foreign key constraint because key "dept_id: 99" does not exist in the referenced table




-- Exercise 7: Try to insert an employee without a name (NULL). What happens?
-- Expected: an ERROR -> ConstraintException: Constraint Error: NOT NULL constraint failed: employees."name"




-- Exercise 8: Try to delete the IT department while it still has employees. What happens?
-- Expected: an ERROR -> ConstraintException: Constraint Error: Violates foreign key constraint because key "dept_id: 2" is still referenced by a foreign key in a different table. If this is an unexpected constraint violation, please refer to our foreign key limitations in the documentation




-- Exercise 9: Look at the constraints DuckDB stores for practice.employees.
-- Hint: the duckdb_constraints() table function.
-- Expected: 5 row(s), columns: constraint_type, constraint_text
--   PRIMARY KEY | PRIMARY KEY(emp_id)
--   NOT NULL | NOT NULL
--   CHECK | CHECK((salary BETWEEN 20000 AND 200000))
--   FOREIGN KEY | FOREIGN KEY (dept_id) REFERENCES practice.departments(dept_id)
--   NOT NULL | NOT NULL




-- Exercise 10: Clean up. Which table must be dropped first, and why?
-- Expected: runs without output
