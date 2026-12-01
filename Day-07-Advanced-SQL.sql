
-- =====================================================
-- DAY 07 - 100 DAYS OF DATA SCIENCE
-- Topic: Advanced SQL for Data Analytics
-- Database: MySQL 8.0+
-- =====================================================

CREATE DATABASE IF NOT EXISTS day7_analytics;

USE day7_analytics;

DROP TABLE IF EXISTS employees;

-- 1. CREATE EMPLOYEE TABLE

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

-- 2. INSERT SAMPLE DATA

INSERT INTO employees VALUES
(101, 'Amit', 'IT', 60000, '2022-01-10'),
(102, 'Rahul', 'IT', 50000, '2023-03-15'),
(103, 'Priya', 'IT', 50000, '2022-06-20'),
(104, 'Sneha', 'HR', 45000, '2021-02-10'),
(105, 'Vikas', 'HR', 55000, '2020-08-12'),
(106, 'Neha', 'Finance', 65000, '2019-04-25'),
(107, 'Rohit', 'Finance', 60000, '2021-09-18'),
(108, 'Pooja', 'Finance', 50000, '2023-01-05'),
(109, 'Karan', 'IT', 70000, '2018-11-11'),
(110, 'Snehal', 'HR', 45000, '2022-07-30');

-- Display all records

SELECT * FROM employees;


-- =====================================================
-- 3. ROW_NUMBER()
-- =====================================================

SELECT
    employee_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_number_value
FROM employees;


-- ROW NUMBER WITH PARTITION BY

SELECT
    employee_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        PARTITION BY department
        ORDER BY salary DESC, employee_id
    ) AS department_row_number
FROM employees;


-- =====================================================
-- 4. RANK()
-- =====================================================

SELECT
    employee_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;


-- RANK WITHIN EACH DEPARTMENT

SELECT
    employee_name,
    department,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;


-- =====================================================
-- 5. DENSE_RANK()
-- =====================================================

SELECT
    employee_name,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS dense_salary_rank
FROM employees;


-- =====================================================
-- 6. TOP 2 EMPLOYEES IN EACH DEPARTMENT
-- =====================================================

WITH ranked_employees AS (
    SELECT
        employee_name,
        department,
        salary,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY salary DESC, employee_id
        ) AS employee_rank
    FROM employees
)

SELECT *
FROM ranked_employees
WHERE employee_rank <= 2;


-- =====================================================
-- 7. LAG()
-- =====================================================

-- Compare an employee's salary with the previous
-- employee in salary order.

SELECT
    employee_name,
    salary,
    LAG(salary) OVER (
        ORDER BY salary DESC, employee_id
    ) AS previous_salary
FROM employees;


-- =====================================================
-- 8. LEAD()
-- =====================================================

-- Show the next employee's salary in salary order.

SELECT
    employee_name,
    salary,
    LEAD(salary) OVER (
        ORDER BY salary DESC, employee_id
    ) AS next_salary
FROM employees;


-- =====================================================
-- 9. SALARY DIFFERENCE
-- =====================================================

SELECT
    employee_name,
    department,
    salary,
    LAG(salary) OVER (
        PARTITION BY department
        ORDER BY salary DESC, employee_id
    ) AS previous_salary,
    salary - LAG(salary) OVER (
        PARTITION BY department
        ORDER BY salary DESC, employee_id
    ) AS salary_difference
FROM employees;


-- =====================================================
-- 10. RUNNING TOTAL
-- =====================================================

SELECT
    employee_name,
    salary,
    SUM(salary) OVER (
        ORDER BY employee_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_salary_total
FROM employees;


-- =====================================================
-- 11. DEPARTMENT-WISE AVERAGE
-- =====================================================

SELECT
    employee_name,
    department,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_average_salary
FROM employees;


-- =====================================================
-- 12. EMPLOYEES EARNING ABOVE DEPARTMENT AVERAGE
-- =====================================================

WITH department_salary AS (
    SELECT
        employee_name,
        department,
        salary,
        AVG(salary) OVER (
            PARTITION BY department
        ) AS average_salary
    FROM employees
)

SELECT *
FROM department_salary
WHERE salary > average_salary;


-- =====================================================
-- 13. COMMON TABLE EXPRESSION (CTE)
-- =====================================================

WITH high_salary_employees AS (
    SELECT *
    FROM employees
    WHERE salary >= 55000
)

SELECT *
FROM high_salary_employees;


-- =====================================================
-- 14. MULTIPLE CTEs
-- =====================================================

WITH department_summary AS (
    SELECT
        department,
        COUNT(*) AS total_employees,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
),

high_salary_departments AS (
    SELECT *
    FROM department_summary
    WHERE average_salary > 50000
)

SELECT *
FROM high_salary_departments;


-- =====================================================
-- 15. SUBQUERY
-- =====================================================

-- Employees earning more than company average

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- =====================================================
-- 16. CASE STATEMENT
-- =====================================================

SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 60000 THEN 'High Salary'
        WHEN salary >= 50000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees;


-- =====================================================
-- 17. DEPARTMENT-WISE EMPLOYEE COUNT
-- =====================================================

SELECT
    department,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department
ORDER BY total_employees DESC;


-- =====================================================
-- 18. DEPARTMENT-WISE HIGHEST SALARY
-- =====================================================

SELECT
    department,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department;


-- =====================================================
-- 19. EMPLOYEE EXPERIENCE ORDER
-- =====================================================

SELECT
    employee_name,
    department,
    joining_date,
    DATEDIFF(CURDATE(), joining_date) AS days_worked
FROM employees
ORDER BY days_worked DESC;


-- =====================================================
-- 20. FINAL BUSINESS ANALYSIS
-- =====================================================

-- Q1: Highest-paid employee

SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1;


-- Q2: Second-highest distinct salary

SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;


-- Q3: Employees with the same salary

SELECT
    salary,
    COUNT(*) AS employee_count
FROM employees
GROUP BY salary
HAVING COUNT(*) > 1;


-- Q4: Top-paid employee in every department

WITH department_ranking AS (
    SELECT
        employee_name,
        department,
        salary,
        RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)

SELECT *
FROM department_ranking
WHERE salary_rank = 1;


-- Q5: Total salary expense by department

SELECT
    department,
    SUM(salary) AS total_salary_expense
FROM employees
GROUP BY department;


-- =====================================================
-- DAY 07 COMPLETED
-- =====================================================

SELECT 'Day 07 - Advanced SQL Completed!' AS message;
