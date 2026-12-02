use company_db;

select * from employees2;

-- 1. Salary Analysis: Find all employees whose salary is greater than ₹50,000.
SELECT emp_name
FROM employees2
WHERE salary > 50000;

-- 2. Department Filtering: Find all employees who work in the HR department.
SELECT emp_name
FROM employees2
where department = "HR";

-- 3. Location Analysis: Find all employees who live in Pune.
SELECT emp_name
FROM employees2
WHERE city = "pune";

-- 4. Employee Search: Find the complete details of the employee whose emp_id is 104.
SELECT *
FROM employees2
where emp_id = 104;

-- 5. Combined Filtering: Find employees who live in Pune and earn a salary greater than ₹50,000.
SELECT emp_name
FROM employees2
WHERE city = "pune" AND salary > 50000;