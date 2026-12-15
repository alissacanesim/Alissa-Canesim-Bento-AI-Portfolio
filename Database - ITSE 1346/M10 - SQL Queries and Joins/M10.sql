-- ============================================================================
-- Houston City College
-- Course: ITSE 1346 - Database Theory and Design
-- Student: Alissa Canesim Bento
-- Assignment 10: Querying Data with SELECT, Filters, Groups and Joins
-- ============================================================================

-- Part 1: Basic SELECT, DISTINCT and expressions

-- Q1
SELECT department_name, department_id, location_id
FROM departments;

-- Q2
SELECT DISTINCT job_id
FROM employees;

-- Q3
SELECT job_title,
       max_salary - min_salary AS "Salary Range",
       max_salary * 1.05 AS "New Maximum"
FROM jobs;

-- Q4
SELECT last_name || ', ' || first_name AS "Employee",
       salary,
       (salary + 100) * 12 AS "New Annual Salary"
FROM employees;

-- Part 2: WHERE and logical conditions

-- Q5
SELECT last_name, salary, commission_pct
FROM employees
WHERE department_id = 80
  AND salary >= 10000;

-- Q6
SELECT last_name, job_id, salary
FROM employees
WHERE job_id = 'ST_CLERK'
   OR salary > 15000;

-- Q7
SELECT last_name, department_id, salary
FROM employees
WHERE department_id <> 50
  AND salary < 7000;

-- Q8 (A)
SELECT last_name, job_id, salary
FROM employees
WHERE job_id = 'SA_REP'
   OR job_id = 'IT_PROG'
  AND salary > 8000;

-- Q8 (B)
SELECT last_name, job_id, salary
FROM employees
WHERE (job_id = 'SA_REP' OR job_id = 'IT_PROG')
  AND salary > 8000;

-- Part 3: BETWEEN, IN, LIKE and NULL

-- Q9
SELECT last_name, salary
FROM employees
WHERE salary BETWEEN 6000 AND 9000;

-- Q10
SELECT last_name, manager_id, department_id
FROM employees
WHERE manager_id IN (100, 101);

-- Q11
SELECT first_name, last_name
FROM employees
WHERE last_name LIKE '_a%';

-- Q12
SELECT last_name, job_id
FROM employees
WHERE job_id LIKE '%MAN';

-- Q13 (1)
SELECT department_id, department_name
FROM departments
WHERE manager_id IS NULL;

-- Q13 (2)
SELECT last_name,
       salary,
       commission_pct,
       salary * commission_pct AS MONTHLY_COMMISSION
FROM employees
WHERE commission_pct IS NOT NULL;

-- Part 4: Sorting and row limiting

-- Q14
SELECT department_id, last_name, salary
FROM employees
WHERE department_id IN (50, 60)
ORDER BY department_id ASC, salary DESC;

-- Q15
SELECT last_name, salary * 12 AS ANNUAL_SALARY
FROM employees
ORDER BY ANNUAL_SALARY DESC, last_name ASC
FETCH FIRST 5 ROWS ONLY;

-- Q16
SELECT last_name, hire_date
FROM employees
ORDER BY hire_date ASC, last_name ASC
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;

-- Part 5: Aggregate functions

-- Q17
SELECT COUNT(*) AS EMPLOYEES,
       MIN(salary) AS LOWEST,
       MAX(salary) AS HIGHEST,
       SUM(salary) AS TOTAL_PAYROLL,
       ROUND(AVG(salary), 2) AS AVERAGE
FROM employees;

-- Q18
SELECT COUNT(*) AS ALL_ROWS,
       COUNT(commission_pct) AS WITH_COMMISSION,
       COUNT(DISTINCT department_id) AS DEPARTMENTS
FROM employees;

-- Q19
SELECT AVG(commission_pct) AS AVG_IGNORE_NULLS,
       AVG(NVL(commission_pct, 0)) AS AVG_ALL_EMPLOYEES
FROM employees;

-- Part 6: GROUP BY and HAVING

-- Q20
SELECT department_id,
       COUNT(*) AS EMPLOYEES,
       SUM(salary) AS TOTAL_SALARY
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- Q21
SELECT department_id,
       job_id,
       COUNT(*) AS EMPLOYEES,
       ROUND(AVG(salary)) AS AVG_SALARY
FROM employees
WHERE department_id IN (50, 80)
GROUP BY department_id, job_id
ORDER BY department_id, job_id;

-- Q22
SELECT job_id,
       MAX(salary) AS TOP_SALARY
FROM employees
WHERE job_id <> 'AD_PRES'
GROUP BY job_id
HAVING MAX(salary) > 10000
ORDER BY TOP_SALARY DESC;

-- Part 7: Joining tables

-- Q23
SELECT e.last_name,
       e.department_id,
       d.department_name
FROM employees e
JOIN departments d
  ON e.department_id = d.department_id
ORDER BY e.last_name;

-- Q24
SELECT e.last_name,
       d.department_name,
       l.city
FROM employees e
JOIN departments d
  ON e.department_id = d.department_id
JOIN locations l
  ON d.location_id = l.location_id
WHERE l.city = 'Seattle'
ORDER BY d.department_name, e.last_name;

-- Q25
SELECT d.department_name,
       COUNT(e.employee_id) AS EMPLOYEES,
       ROUND(AVG(e.salary)) AS AVG_SALARY
FROM departments d
JOIN employees e
  ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) > 2
ORDER BY EMPLOYEES DESC, d.department_name ASC;

-- Q26
SELECT d.department_name,
       COUNT(e.employee_id) AS EMPLOYEES
FROM departments d
LEFT JOIN employees e
  ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY EMPLOYEES ASC, d.department_name ASC;

-- Q27
SELECT e.last_name AS EMPLOYEE,
       m.last_name AS MANAGER
FROM employees e
JOIN employees m
  ON e.manager_id = m.employee_id
WHERE e.department_id IN (60, 90)
ORDER BY MANAGER, EMPLOYEE;
