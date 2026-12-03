/* 5 Real-World SQL GROUP BY Questions
(Difficulty: Beginner to Intermediate)
Q1. Department-wise Employee Count
Business scenario: HR wants to know how many employees work in each department.

Task: Display each department and its total number of employees.

Expected columns:
- department
- total_employees
Q2. Department-wise Salary Analysis
Business scenario: The finance department wants to compare the average salary offered by each department.

Task: Calculate the average salary for each department.

Expected columns:
- department
- average_salary
Q3. City-wise Employee Distribution
Business scenario: Management wants to understand employee distribution across different cities.

Task: Find the total number of employees in each city.

Expected columns:
- city
- total_employees
Q4. Department-wise Maximum and Minimum Salary
Business scenario: Management wants to identify the highest and lowest salary in each department.

Task: Calculate the maximum and minimum salary for every department.

Expected columns:
- department
- maximum_salary
- minimum_salary
Q5. Department-wise Total Salary Expense
Business scenario: The finance team wants to calculate how much money the company spends on employee salaries in each department.

Task: Calculate the total salary expense for each department.

Expected columns:
- department
- total_salary_expense */

-- For this questions i use  company_db database 
USE company_db;

-- now i can start my question practice

/* 
Q1. Department-wise Employee Count
Business scenario: HR wants to know how many employees work in each department.
*/
SELECT department, count(emp_id) AS total_employees
FROM employees2
group by department;

/*Q2. Department-wise Salary Analysis
Business scenario: The finance department wants to compare the average salary offered by each department.
*/
SELECT department, avg(salary) AS avg_salary
FROM employees2
GROUP BY department;
/*
Q3. City-wise Employee Distribution
Business scenario: Management wants to understand employee distribution across different cities.
*/

SELECT city, count(emp_id) AS total_emp_in_city
FROM employees2
GROUP BY city;

/*Q4. Department-wise Maximum and Minimum Salary
Business scenario: Management wants to identify the highest and lowest salary in each department.
*/

SELECT department, MAX(salary) AS max_sal, MIN(salary) AS min_sal
FROM employees2
GROUP BY department;

/*
Q5. Department-wise Total Salary Expense
Business scenario: The finance team wants to calculate how much money the company spends on employee salaries in each department.
*/
SELECT department, SUM(salary) AS total_salary
FROM employees2
GROUP BY department;

SELECT *
FROM employees2;
