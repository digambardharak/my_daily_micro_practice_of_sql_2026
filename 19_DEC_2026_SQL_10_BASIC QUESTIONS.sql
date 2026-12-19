
USE company_db;
/*
Q1. WHERE + AND
Display employees whose department is IT and salary is greater than 50000.
*/
SELECT emp_name
FROM employees2
WHERE department = "IT" AND salary >50000;

/*
Q2. WHERE + OR
Display employees who belong to either HR or Sales.
*/
SELECT emp_name, department
FROM employees2
where department IN("IT", "Sales");


