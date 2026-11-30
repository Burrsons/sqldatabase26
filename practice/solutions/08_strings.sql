-- 08 Strings: upper/lower, length, concatenation, split_part, replace, LIKE, regexp

-- Exercise 1: Show 5 customer names in lowercase together with the length of the name.
SELECT lower(c_name) AS name_lower, length(c_name) AS name_length FROM customer LIMIT 5;

-- Exercise 2: Customer names look like 'Customer#000000001'. Extract the number after '#' as an INTEGER.
-- Show the original name and the number for 5 customers.
SELECT c_name, CAST(split_part(c_name, '#', 2) AS INTEGER) AS customer_number FROM customer LIMIT 5;

-- Exercise 3: Build one text column like 'Customer#000000001 (BUILDING)' for 5 customers.
SELECT c_name || ' (' || c_mktsegment || ')' AS label FROM customer LIMIT 5;

-- Exercise 4: p_type looks like 'PROMO BURNISHED COPPER'. The last word is the material.
-- Count the number of parts per material.
SELECT split_part(p_type, ' ', 3) AS material, COUNT(*) AS n_parts
FROM part
GROUP BY material
ORDER BY n_parts DESC;

-- Exercise 5: The first two characters of a phone number are the country code.
-- Count the customers per country code and show the 5 largest.
SELECT left(c_phone, 2) AS country_code, COUNT(*) AS n_customers
FROM customer
GROUP BY country_code
ORDER BY n_customers DESC, country_code
LIMIT 5;

-- Exercise 6: Show 5 part names where the spaces are replaced by dashes, in UPPERCASE.
SELECT upper(replace(p_name, ' ', '-')) AS slug FROM part LIMIT 5;

-- Exercise 7: How many parts have a name that starts with either 'red' or 'blue' followed by a space?
-- Hint: regexp_matches(text, pattern)
SELECT COUNT(*) AS n_parts FROM part WHERE regexp_matches(p_name, '^(red|blue) ');

-- Exercise 8: Remove the surrounding spaces from '   hello sql   ' and show the length before and after.
SELECT length('   hello sql   ') AS before, length(trim('   hello sql   ')) AS after;
