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

mysql> use company_db
Database changed
mysql> select * from employees2
    ->
    -> ^C
mysql> select * from employees2;
+--------+----------+------------+----------+------+--------+
| emp_id | emp_name | department | salary   | age  | city   |
+--------+----------+------------+----------+------+--------+
|    101 | Amit     | IT         | 50000.00 |   25 | Pune   |
|    102 | Neha     | HR         | 40000.00 |   28 | Mumbai |
|    103 | Rahul    | IT         | 60000.00 |   30 | Pune   |
|    104 | Priya    | Sales      | 45000.00 |   26 | Nashik |
|    105 | Sneha    | HR         | 55000.00 |   29 | Pune   |
+--------+----------+------------+----------+------+--------+
5 rows in set (0.00 sec)

mysql> -- 1. Salary Analysis: Find all employees whose salary is greater than ₹50,000.
mysql> SELECT emp_name
    -> FROM employees2
    -> WHERE salary > 50000;
+----------+
| emp_name |
+----------+
| Rahul    |
| Sneha    |
+----------+
2 rows in set (0.01 sec)

mysql> SELECT emp_name
    -> FROM employees2
    -> WHERE department = "HR";
+----------+
| emp_name |
+----------+
| Neha     |
| Sneha    |
+----------+
2 rows in set (0.00 sec)

mysql> -- 3. Location Analysis: Find all employees who live in Pune.
mysql> SELECT emp_name
    -> FROM employees2
    -> WHERE city = "pune";
+----------+
| emp_name |
+----------+
| Amit     |
| Rahul    |
| Sneha    |
+----------+
3 rows in set (0.00 sec)

mysql> -- 4. Employee Search: Find the complete details of the employee whose emp_id is 104.
mysql> SELECT *
    -> FROM employees2
    -> WHERE emp_id = 104;
+--------+----------+------------+----------+------+--------+
| emp_id | emp_name | department | salary   | age  | city   |
+--------+----------+------------+----------+------+--------+
|    104 | Priya    | Sales      | 45000.00 |   26 | Nashik |
+--------+----------+------------+----------+------+--------+
1 row in set (0.01 sec)

mysql> -- 5. Combined Filtering: Find employees who live in Pune and earn a salary greater than ₹50,000.
mysql> SELECT emp_name
    -> FROM employees2
    -> WHERE city = "pune" AND salary > 50000;
+----------+
| emp_name |
+----------+
| Rahul    |
| Sneha    |
+----------+
2 rows in set (0.00 sec)

mysql>