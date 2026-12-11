USE company_db;

# Q1. Filter by salary
# Display employees whose salary is greater than ₹45,000.
SELECT
	emp_name
FROM employees2
WHERE salary > 45000;

/* Q2. Filter by department

Display the names and salaries of employees working in the IT department.
*/
SELECT 
	emp_name,
    salary
FROM employees2
WHERE department = "IT";

/* Q3. Sort by salary (ascending)

Display all employees sorted by salary from lowest to highest.
*/
SELECT 
	emp_name,
    salary
FROM employees2
ORDER BY salary ASC;

/* Q4. Sort by age (descending)

Display employee names and ages, starting with the oldest employee.
*/

SELECT 
	DISTINCT age,
    emp_name
FROM employees2
ORDER BY age DESC;


/* Q5. Combine filtering and sorting

Display employees from Pune whose salary is greater than ₹45,000. Sort the results by salary from highest to lowest.
*/
SELECT
	emp_name,
    city,
    salary
FROM employees2
WHERE city = "Pune" AND salary > 45000
ORDER BY salary DESC;
    