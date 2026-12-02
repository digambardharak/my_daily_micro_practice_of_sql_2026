-- 1. Create a database
CREATE DATABASE new_company_db;

-- 2. Select the database
USE new_company_db;

-- 3. Create the new_employees table.
CREATE TABLE new_employees (
	employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
    );
    
-- Check if the table exists
SHOW TABLES LIKE 'new_emploees';

-- Delete the table
DROP TABLE IF EXISTS new_emploees;

-- Verify that it is deleted
SHOW TABLES LIKE 'new_emploees';
SHOW TABLES LIKE 'new_employees';

-- 4. Insert sample data
INSERT INTO new_employees (employee_id, name, department, salary, city)
VALUES
(1, 'Rahul', 'IT', 50000, 'Pune'),
(2, 'Priya', 'HR', 45000, 'Mumbai'),
(3, 'Amit', 'IT', 60000, 'Nashik'),
(4, 'Sneha', 'Finance', 55000, 'Pune'),
(5, 'Rohit', 'Sales', 40000, 'Mumbai');


-- =============================
-- SELECT
-- =============================


-- ==================================================================================
-- Q1. Write a SQL query to select all columns from the employees table.
-- ==================================================================================
 SELECT * FROM new_employees;
 
 -- =================================================================================
 -- Q2. Write a SQL query to select only the name and salary columns from the employees table.
 -- ======================================================================================
 SELECT name, salary FROM new_employees;
 
 
 -- ==============================
 -- FROM
 -- ==============================
 -- ===========================================================================================================================
 -- Write a SQL query to select employee names from the employees table where the table name is specified using the FROM clause.
 -- ============================================================================================================================
SELECT name FROM new_employees;

-- ================================================================================================================================
-- Q3. Write a SQL query to select the department column from the employees table and give the table an alias using the FROM clause.
-- =================================================================================================================================
SELECT ne.department
FROM new_employees as ne;


