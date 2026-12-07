-- for doing todays practice i use employees2 table, and this table is present in to company_db database.

USE company_db;

/*
Q1. COUNT() – Total Employees

Management wants to know how many employees are registered in the company.

Task: Count all employees.

Expected output: 5
*/

SELECT count(emp_id) AS Total_Employees
FROM employees2;

/*
Q2. SUM() – Total Salary Expense

Management wants to calculate the company's total monthly salary expense.

Task: Calculate the sum of all employee salaries.

Expected output: 250000
*/

SELECT sum(salary) AS Totaly_salary_expence
FROM employees2; 


/*
Q3. AVG() – Average Salary

Management wants to know the average salary of all employees.

Task: Calculate the average employee salary.

Expected output: 50000
*/

SELECT avg(salary) AS Average_salary
FROM employees2;

/*
Q4. MAX() – Highest Salary

HR wants to identify the highest-paid employee's salary.

Task: Find the maximum salary.

Expected output: 60000
*/

SELECT max(salary) AS Highest_salary
FROM employees2;

/*
Q5. MIN() – Lowest Salary

Management wants to identify the lowest salary paid to an employee.

Task: Find the minimum salary.

Expected output: 40000
*/

SELECT min(salary) AS Lowest_salary
FROM employees2;

