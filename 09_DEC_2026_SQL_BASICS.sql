# first i use database for our practice. there is two options 1. we can build new database means create a new database
# then create a differn tables which we need , and inter the data in to this tables. 2nd is we direct use privious database

USE company_db;

SELECT * 
FROM employees2;

/*

SELECT – 5 basic questions
Purpose: Specify which columns you want to retrieve.
No.	Practice question	Expected columns
Q1	Display all columns from the employee table.	All columns
Q2	Display only employee names.	emp_name
Q3	Display employee names and salaries.	emp_name, salary
Q4	Display employee IDs and department names.	emp_id, department
Q5	Display employee names, ages, and cities.	emp_name, age, city

*/

-- Q1	Display all columns from the employee table.	All columns
SELECT *
FROM employees2;

-- Q2	Display only employee names.	emp_name
SELECT emp_name
FROM employees2;

-- Q3	Display employee names and salaries.	emp_name, salary
SELECT emp_name, salary
FROM employees2;

-- Q4	Display employee IDs and department names.	emp_id, department
SELECT emp_id, department
FROM employees2;

-- Q5	Display employee names, ages, and cities.	emp_name, age, city
SELECT emp_name, age, city
FROM employees2;

/*

FROM – 5 basic questions
Purpose: Specify which table contains the data.
No.	Practice question
Q1	Retrieve all records from employees2.
Q2	Retrieve employee names from employees2.
Q3	Retrieve employee IDs and salaries from employees2.
Q4	Retrieve department and city information from employees2.
Q5	Retrieve employee names and ages from employees2.

Learning point: Practise identifying the table after FROM and the columns after SELECT.

*/

-- Q1	Retrieve all records from employees2.
SELECT *
FROM employees2;

-- Q2	Retrieve employee names from employees2.
SELECT emp_name
FROM employees2;

-- Q3	Retrieve employee IDs and salaries from employees2.
SELECT emp_id, salary
FROM employees2;

-- Q4	Retrieve department and city information from employees2.
SELECT department, city
FROM employees2;

-- Q5	Retrieve employee names and ages from employees2.
SELECT emp_name, age
FROM employees2;

/*

WHERE – 5 basic questions
Purpose: Filter records based on a condition.
No.	Practice question	Condition
Q1	Find employees whose salary is greater than 50000.	>
Q2	Find employees working in the IT department.	=
Q3	Find employees living in Pune.	=
Q4	Find employees whose age is less than 28.	<
Q5	Find employees whose salary is exactly 40000.	=

*/
-- Q1	Find employees whose salary is greater than 50000.	>
SELECT emp_name
FROM employees2
WHERE salary > 50000;

-- Q2	Find employees working in the IT department.	=
SELECT emp_name
FROM employees2
where department = "IT";

-- Q3	Find employees living in Pune.	=
SELECT emp_name
FROM employees2
where city = "Pune";

-- Q4	Find employees whose age is less than 28.	<
SELECT emp_name
FROM employees2
WHERE age < 28;

-- Q5	Find employees whose salary is exactly 40000.	=
SELECT emp_name
FROM employees2
WHERE salary = 40000;

/*

ORDER BY – 5 basic questions
Purpose: Sort query results in ascending or descending order.
No.	Practice question	Sorting
Q1	Display employees according to salary from lowest to highest.	ASC
Q2	Display employees according to salary from highest to lowest.	DESC
Q3	Display employees alphabetically by name.	ASC
Q4	Display employees according to age from highest to lowest.	DESC
Q5	Display employees according to employee ID from lowest to highest.	ASC

*/

-- Q1	Display employees according to salary from lowest to highest.	ASC
SELECT emp_name, salary
FROM employees2
ORDER BY salary ASC;

-- Q2	Display employees according to salary from highest to lowest.	DESC
SELECT emp_name, salary
FROM employees2
ORDER BY salary DESC;

-- Q3	Display employees alphabetically by name.	ASC
SELECT emp_name
FROM employees2
ORDER BY emp_name ASC;

-- Q4	Display employees according to age from highest to lowest.	DESC
SELECT emp_name, age
FROM employees2
ORDER BY age DESC;

-- Q5	Display employees according to employee ID from lowest to highest.	ASC
SELECT emp_name, emp_id
FROM employees2
ORDER BY emp_id ASC;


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

