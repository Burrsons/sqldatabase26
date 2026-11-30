-- 08 Strings: upper/lower, length, concatenation, split_part, replace, LIKE, regexp

-- Write your answer under each exercise. Solutions: ../solutions/08_strings.sql

-- Exercise 1: Show 5 customer names in lowercase together with the length of the name.
-- Expected: 5 row(s), columns: name_lower, name_length




-- Exercise 2: Customer names look like 'Customer#000000001'. Extract the number after '#' as an INTEGER.
-- Show the original name and the number for 5 customers.
-- Expected: 5 row(s), columns: c_name, customer_number




-- Exercise 3: Build one text column like 'Customer#000000001 (BUILDING)' for 5 customers.
-- Expected: 5 row(s), columns: label




-- Exercise 4: p_type looks like 'PROMO BURNISHED COPPER'. The last word is the material.
-- Count the number of parts per material.
-- Expected: 5 row(s), columns: material, n_parts
--   TIN | 40171
--   BRASS | 40058
--   NICKEL | 40048
--   COPPER | 40040
--   STEEL | 39683




-- Exercise 5: The first two characters of a phone number are the country code.
-- Count the customers per country code and show the 5 largest.
-- Expected: 5 row(s), columns: country_code, n_customers
--   19 | 6161
--   16 | 6100
--   29 | 6100
--   32 | 6078
--   18 | 6042




-- Exercise 6: Show 5 part names where the spaces are replaced by dashes, in UPPERCASE.
-- Expected: 5 row(s), columns: slug




-- Exercise 7: How many parts have a name that starts with either 'red' or 'blue' followed by a space?
-- Hint: regexp_matches(text, pattern)
-- Expected: 1 row(s), columns: n_parts
--   4427




-- Exercise 8: Remove the surrounding spaces from '   hello sql   ' and show the length before and after.
-- Expected: 1 row(s), columns: before, after
--   15 | 9
