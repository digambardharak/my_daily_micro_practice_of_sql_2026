


USE company_db;

/*

LIMIT – 5 basic questions
Purpose: Restrict the number of rows returned.
No.	Practice question
Q1	Display only the first employee record.
Q2	Display the first two employee records.
Q3	Display the first three employee names.
Q4	Display the first two employees after sorting salary in descending order.
Q5	Display the first three employees after sorting age in ascending order.

*/

-- Q1	Display only the first employee record.
SELECT *
FROM employees2
LIMIT 1;

-- Q2	Display the first two employee records.
SELECT *
FROM employees2
LIMIT 2;

-- Q3	Display the first three employee names.
SELECT emp_name
FROM employees2
LIMIT 3;

-- Q4	Display the first two employees after sorting salary in descending order.
SELECT emp_name, salary
FROM employees2
ORDER BY salary DESC
LIMIT 2;

-- Q5	Display the first three employees after sorting age in ascending order.
SELECT emp_name,age
FROM employees2
ORDER BY age ASC
LIMIT 3;

/*

DISTINCT – 5 basic questions
Purpose: Retrieve unique values and eliminate duplicate results.
No.	Practice question
Q1	Display all unique department names.
Q2	Display all unique city names.
Q3	Display all unique employee ages.
Q4	Display all unique salary values.
Q5	Display unique combinations of department and city.

*/

-- Q1	Display all unique department names.
SELECT DISTINCT department
FROM employees2;

-- Q2	Display all unique city names.
SELECT DISTINCT city
FROM employees2;

--  Q3	Display all unique employee ages.
SELECT DISTINCT age
FROM employees2;

-- Q4	Display all unique salary values.
SELECT DISTINCT salary
FROM employees2;

-- Q5	Display unique combinations of department and city.
SELECT DISTINCT department, city
FROM employees2;

