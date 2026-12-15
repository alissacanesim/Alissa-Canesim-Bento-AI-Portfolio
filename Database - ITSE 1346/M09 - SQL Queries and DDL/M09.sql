-- ============================================================================
-- Houston City College
-- Course: Database Theory and Design
-- Student: Alissa Canesim Bento
-- Date: December 05, 2026
-- Assignment: Querying and Building Tables in Oracle APEX
-- ============================================================================

-- ============================================================================
-- Part 1: SELECT basics
-- ============================================================================

-- Question 01
SELECT *
FROM locations;

-- Question 02
SELECT job_title,
       min_salary,
       max_salary,
       (min_salary + max_salary) / 2 AS "Mid Point"
FROM jobs;

-- Question 03
SELECT first_name || ' ' || last_name AS employee_name,
       job_id,
       salary * 12 AS annual_salary
FROM employees
WHERE department_id = 60;

-- Question 04
SELECT DISTINCT location_id
FROM departments;

-- ============================================================================
-- Part 2: Filtering rows with WHERE
-- ============================================================================

-- Question 05
SELECT last_name,
       salary
FROM employees
WHERE department_id = 50
  AND salary > 3000;

-- Question 06
SELECT last_name,
       hire_date
FROM employees
WHERE hire_date BETWEEN DATE '1997-01-01' AND DATE '1998-12-31';

-- Question 07
SELECT last_name,
       job_id
FROM employees
WHERE last_name LIKE '%s';

-- Question 08
SELECT last_name,
       salary,
       commission_pct
FROM employees
WHERE commission_pct IS NULL
  AND salary > 10000;

-- Question 09
SELECT last_name,
       job_id,
       salary
FROM employees
WHERE job_id IN ('AC_MGR', 'AD_ASST', 'MK_REP');

-- ============================================================================
-- Part 3: Sorting with ORDER BY
-- ============================================================================

-- Question 10
SELECT last_name,
       department_id,
       hire_date
FROM employees
WHERE department_id IN (20, 80)
ORDER BY hire_date DESC;

-- Question 11
SELECT last_name,
       salary
FROM employees
ORDER BY salary ASC, last_name ASC
FETCH FIRST 3 ROWS ONLY;

-- ============================================================================
-- Part 4: Single-row functions
-- ============================================================================

-- Question 12
SELECT last_name,
       LOWER(email) AS email_lower,
       LENGTH(last_name) AS name_length,
       UPPER(SUBSTR(last_name, 1, 3)) AS code
FROM employees
WHERE department_id = 50;

-- Question 13
SELECT last_name,
       TO_CHAR(hire_date, 'fmMonth DD, YYYY') AS hired,
       TO_CHAR(salary, '$99,999.00') AS pay
FROM employees
WHERE department_id IN (90, 110);

-- Question 14
SELECT last_name,
       commission_pct,
       ROUND(salary * 12 * (1 + NVL(commission_pct, 0))) AS annual_pay,
       CASE
           WHEN commission_pct >= 0.25 THEN 'High commission'
           ELSE 'Standard'
       END AS commission_level
FROM employees
WHERE job_id = 'SA_REP';

-- ============================================================================
-- Part 5: GROUP BY and HAVING
-- ============================================================================

-- Question 15
SELECT job_id,
       COUNT(*) AS employees,
       ROUND(AVG(salary), 2) AS avg_salary
FROM employees
GROUP BY job_id
ORDER BY employees DESC, job_id ASC;

-- Question 16
SELECT department_id,
       COUNT(*) AS employees,
       MIN(salary) AS lowest_salary
FROM employees
WHERE department_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 2
ORDER BY department_id ASC;

-- Question 17
SELECT region_id,
       COUNT(*) AS countries
FROM wf_countries
GROUP BY region_id
HAVING COUNT(*) > 20
ORDER BY countries DESC;

-- ============================================================================
-- Part 6: CREATE TABLE and constraints
-- ============================================================================

-- Question 18
CREATE TABLE training_course (
    course_code   VARCHAR2(10),
    title         VARCHAR2(60) CONSTRAINT tc_title_nn NOT NULL,
    hours         NUMBER(3),
    cost          NUMBER(7, 2) DEFAULT 0,
    department_id NUMBER(4),
    CONSTRAINT tc_code_pk PRIMARY KEY (course_code),
    CONSTRAINT tc_title_uk UNIQUE (title),
    CONSTRAINT tc_hours_ck CHECK (hours BETWEEN 1 AND 200),
    CONSTRAINT tc_cost_ck CHECK (cost >= 0),
    CONSTRAINT tc_dept_id_fk FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
);

-- Question 19
CREATE TABLE training_enrollment (
    enrollment_id NUMBER GENERATED ALWAYS AS IDENTITY,
    course_code   VARCHAR2(10) CONSTRAINT te_course_nn NOT NULL,
    employee_id   NUMBER(6) CONSTRAINT te_emp_nn NOT NULL,
    enroll_date   DATE DEFAULT SYSDATE,
    status        VARCHAR2(10) DEFAULT 'Enrolled',
    CONSTRAINT te_enroll_id_pk PRIMARY KEY (enrollment_id),
    CONSTRAINT te_course_fk FOREIGN KEY (course_code)
        REFERENCES training_course (course_code),
    CONSTRAINT te_emp_fk FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id),
    CONSTRAINT te_status_ck CHECK (status IN ('Enrolled', 'Completed', 'Dropped')),
    CONSTRAINT te_course_emp_uk UNIQUE (course_code, employee_id)
);

-- Question 20 (Table alterations & description)
ALTER TABLE training_course
ADD (instructor_name VARCHAR2(40));

ALTER TABLE training_course
MODIFY (title VARCHAR2(80));

DESC training_course;

-- ============================================================================
-- Part 7: INSERT, UPDATE and DELETE
-- ============================================================================

-- Question 21 (Course inserts)
INSERT INTO training_course (course_code, title, hours, cost, department_id)
VALUES ('SQL101', 'Oracle SQL Basics', 16, 450, 60);

INSERT INTO training_course (course_code, title, hours, cost, department_id)
VALUES ('XLS200', 'Advanced Excel', 8, 200, 110);

INSERT INTO training_course (course_code, title, hours, department_id)
VALUES ('LEAD300', 'Leadership Skills', 12, 90);

-- Question 22 (Enrollment inserts)
INSERT INTO training_enrollment (employee_id, course_code)
VALUES (104, 'SQL101');

INSERT INTO training_enrollment (employee_id, course_code)
VALUES (103, 'SQL101');

INSERT INTO training_enrollment (employee_id, course_code)
VALUES (206, 'XLS200');

INSERT INTO training_enrollment (employee_id, course_code)
VALUES (102, 'LEAD300');

-- Question 23 (Bulk insert for department 50)
INSERT INTO training_enrollment (employee_id, course_code)
SELECT employee_id, 'LEAD300'
FROM employees
WHERE department_id = 50;

-- Question 24 (Verification queries and updates)
SELECT *
FROM training_enrollment
WHERE employee_id = 104
  AND course_code = 'SQL101';

UPDATE training_enrollment
SET status = 'Completed'
WHERE employee_id = 104
  AND course_code = 'SQL101';

SELECT *
FROM training_course
WHERE hours > 10;

UPDATE training_course
SET cost = cost * 1.10
WHERE hours > 10;

-- Question 25 (Deletions & integrity constraint test)
DELETE FROM training_enrollment
WHERE employee_id = 206
  AND course_code = 'XLS200';

-- Expected error ORA-02292: integrity constraint (TE_COURSE_FK) violated - child record found
DELETE FROM training_course
WHERE course_code = 'SQL101';

-- Question 26 (Final verification queries)
SELECT course_code,
       status,
       COUNT(*) AS employees
FROM training_enrollment
GROUP BY course_code, status
ORDER BY course_code ASC, status ASC;

SELECT course_code,
       title,
       hours,
       cost,
       department_id
FROM training_course
ORDER BY course_code ASC;
