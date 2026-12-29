# simple SQL CTE (Common Table Expression) practice questions for beginners.
#first we need to use a database for doing our tasks
USE company_db;
SELECT *
FROM employees2;

/*
Q1. CTE – Filter Employees
Task: Create a CTE named high_salary that:
- Selects employees whose salary is greater than 45000.
- Display their emp_name, department, and salary.
Expected output: 3 employees? Check the data carefully before writing your query.
Q2. CTE – Department Filtering
*/


WITH high_salary AS (
    SELECT emp_name, department, salary
    FROM employees2
    WHERE salary > 45000
)
SELECT emp_name, department, salary
FROM high_salary
ORDER BY salary DESC;

/*
Q2. CTE – Department Filtering
Task: Create a CTE named it_employees that:
- Selects only employees from the IT department.
- Display employee name and salary.
Expected output:
emp_name	salary
Amit	50000
Rahul	60000
*/

WITH it_employees AS (
    SELECT emp_name, salary
    FROM employees2
    WHERE department = 'IT'
)
SELECT emp_name, salary
FROM it_employees;

/* 
Q3. CTE – Average Salary
Task: Create a CTE named department_salary that:
- Calculates the average salary of each department.
- Display department and average salary.
- Sort the result by average salary in descending order.
Expected output:
department	avg_salary
IT	55000
HR	47500
Sales	45000
*/

WITH department_salary AS (
    SELECT
        department,
        AVG(salary) AS avg_salary
    FROM employees2
    GROUP BY department
)
SELECT department, avg_salary
FROM department_salary
ORDER BY avg_salary DESC;