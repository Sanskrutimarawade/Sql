-- Problem Statements to be solved using – Basic Select Statements
-- 1.Create a query to display the employee number, first name, last name, phone number and department number (Employees table).
select * from employees;
select employee_id, first_name, last_name, phone_number,department_id
from employees;

-- 2. Create a query to display the first name, last name, hire date, salary, and salary after a raise of 20%. Name the last column (salary after a raise) heading as “ANNUAL_SAL” (Employees table).
select first_name, last_name, hire_date, salary,
salary * 1.20 as annual_Sal
from employees;

-- 3. Create a query to display the last name concatenated with the first name, separated by space, and the telephone number concatenated with the email address, separated by hyphen. Name the column headings “FULL_NAME” and “CONTACT_DETAILS” respectively (Employees tables).

select concat(last_name, ' ', first_name) as full_name,
concat(phone_number,'-', email) as contact_details
from employees;

 -- 4. Create a query to display the unique manager numbers from Employees table.
 select distinct(manager_id) from employees;
 
 -- 5. Create a query to display the last name concatenated with job_id column, separated by space. Name this column heading as “EMPLOYEE_AND_TITLE” (Employees table).
 select concat(last_name, ' ', job_id) as employee_And_title
 from employees;
 
-- 6. Create a query to display the first name, last name, salary, and hire date concatenated with the literal string “HD”, separated by space. Name the column headings “FN”, “LN”, “SAL”, and “HD” respectively (Employees table).

select first_name as FN, last_name AS LN, salary AS SAL,
concat(hire_date, ' ','HD') AS HD
FROM EMPLOYEES;

-- 7. Create a query to display the unique salaries in Employees tables.
SELECT DISTINCT(SALARY)
FROM EMPLOYEES;

-- 8. Create a query to display the unique combination of values in department_id and job_id columns (Employees table)-- 

SELECT DISTINCT DEPARTMENT_ID, JOB_ID
FROM EMPLOYEES;


-- 1. Display the lowest last name alphabetically (Employees table).
select min(last_name) from employees
order by last_name desc;

-- 2. Display the highest last name alphabetically (Employees table).
select max(last_name) from employees;

-- 3. Display the number of rows in Employees table.
select count(*) total_rows from employees;

-- 4. Display the number of values (exclude NULLs) in commission_pct column (Employees table).
select count(commission_pct)
from employees;

-- 5. Display the number of NULL values in commission_pct column (Employees table).

SELECT COUNT(commission_pct) AS null_values
FROM employees;

-- 6. Display the highest, lowest, and average salary.
select max(salary) as highest_Salary,
min(salary) as lowest_salary,
avg(salary) as average_Salary
from employees;

-- Problem Statements to be solved using - GROUP BY and HAVING Clauses
-- 7. Average salary per department a. Display the department number and average salary for each department. b. Modify your query to display the results only for departments 50 or 80.
-- (a)
select department_id, avg(salary)
from employees
group by department_id;

-- (b)
select department_id, avg(salary)
from employees
where department_id = 50 or department_id = 80
group by department_id;

-- 8. Numer of employees per job id
-- a. Display the job id and the number of employees for each job id.
SELECT job_id,COUNT(*) AS employee_count
FROM employees
GROUP BY job_id;

-- b. Modify your query to display the results only for employees whose salary is greater the 10000.
select * from employees
where salary > 10000;

-- c. Modify your query again, this time display the results only for jobs with more than 2 people.
SELECT job_id,COUNT(*) AS employee_count
FROM employees
GROUP BY job_id
HAVING COUNT(*) > 2;

-- 9. Display the department number, job id, and the average salary for each department and job id.

select department_id, job_id, avg(salary)
from employees
group by department_id,job_id;

-- 10. Managers and highest salary a. Display the manager number and the highest salary for each manager number. b. Modify your query to display the results only for employees whose salary is greater than 10000.

select manager_id, max(salary)
from employees
group by manager_id;

-- 11. Display the job id and minimum salary for each job id, for all jobs whose minimum salary is greater than 7000.
select job_id, min(salary)
from employees
group by job_id
having min(salary) > 7000;

-- 12. Display the department number, and the average salary for each department, for all departments whose number is in the range of 20 and 80, and their average salary is greater than 9000

select department_id, avg(salary)
from employees
where department_id between 20 and 80
group by department_id
having avg(salary) > 9000;


-- Problem Statements to be solved using – SQL Sub-Queries

-- 1. Display the first name and salary for all employees who earn more than employee number 103 (Employees table).
select first_name, salary 
from employees
where salary > (
select salary
from employees
where employee_id = 103);

-- 2. Display the department number and department name for all departments whose location number is equal to the location number of department number 90 (Departments table).

SELECT department_id, department_name
FROM departments
WHERE location_id = (
    SELECT location_id
    FROM departments
    WHERE department_id = 90
);
-- 3. Display the last name and hire date for all employees who was hired after employee number 101 (Employees table).
SELECT last_name, hire_date
FROM employees
WHERE hire_date > (
    SELECT hire_date
    FROM employees
    WHERE employee_id = 101
);
-- 4. Display the first name, last name, and department number for all employees who work in Sales department (Employees and Departments table).
SELECT e.first_name, e.last_name, e.department_id
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'Sales';
use hr;
-- 5. Display the department number and department name for all departments located in Toronto (Departments table).
select * from countries;
select * from locations;
select * from departments;
-- ----------------------------------------------------
select d.department_id, d.department_name
from departments d
join locations l
on d.location_id = l.location_id
where l.city = 'Toronto';


-- 6. Display the first name, salary and department number for all employees who work in the department as employee number 124 (Employees table).
SELECT first_name, salary, department_id
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE employee_id = 124
);
-- 7. Display the first name, salary, and department number for all employees who earn more than the average salary (Employees table).
SELECT first_name, salary, department_id
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
-- 8. Display the first name, salary, and department number for all employees whose salary equals one of the salaries in department number 20 (Employees table).
SELECT first_name, salary, department_id
FROM employees
WHERE salary IN (
    SELECT salary
    FROM employees
    WHERE department_id = 20
);
-- 9. Display the first name, salary, and department number for all employees who earn more than maximum salary in department number 50 (Employees table).
SELECT first_name, salary, department_id
FROM employees
WHERE salary > (
    SELECT MAX(salary)
    FROM employees
    WHERE department_id = 50
);
-- 10. Display the first name, salary, and department number for all employees who earn more than the minimum salary in department number 60 (Employees table).
SELECT first_name, salary, department_id
FROM employees
WHERE salary > (
    SELECT MIN(salary)
    FROM employees
    WHERE department_id = 60
);
-- 11. Display the first name, salary, and department number for all employees who earn less than the minimum salary of department number 90 (Employees table).
SELECT first_name, salary, department_id
FROM employees
WHERE salary < (
    SELECT MIN(salary)
    FROM employees
    WHERE department_id = 90
);
-- 12. Display the first name, salary and department number for all employees whose department is located Seattle (Employees, Departments and Locations table).
SELECT e.first_name, e.salary, e.department_id
FROM employees e
JOIN departments d 
    ON e.department_id = d.department_id
JOIN locations l 
    ON d.location_id = l.location_id
WHERE l.city = 'Seattle';

-- 13. Display the first name, salary, and department number for all employees who earn less than the average salary, and also work at the same department as employee whose first name is Kevin
SELECT first_name, salary, department_id
FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees)
  AND department_id IN (
      SELECT department_id
      FROM employees
      WHERE first_name = 'Kevin'
);
