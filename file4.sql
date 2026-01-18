-- Problem Statements to be solved using – Inner JOIN
-- 1. Employees and departments (Employees & Departments tables)
-- a. For each employee, display the first name, last name, department number and department name.
SELECT e.first_name, 
       e.last_name, 
       e.department_id, 
       d.department_name
FROM employees e
JOIN departments d 
  ON e.department_id = d.department_id;
  
-- b. Display the first name, last name, department number and department name, for all employees in departments 50 or 90.
SELECT e.first_name, 
       e.last_name, 
       e.department_id, 
       d.department_name
FROM employees e
JOIN departments d 
  ON e.department_id = d.department_id
WHERE e.department_id IN (50, 90);

-- 2. Departments and locations (Departments, Employees & Locations tables)
-- a. For each department, display the department name, city, and state province.
SELECT d.department_name, 
       l.city, 
       l.state_province
FROM departments d
JOIN locations l 
  ON d.location_id = l.location_id;
-- b. For each employee, display the full name, department name, city, and state province.
SELECT CONCAT(e.first_name, ' ', e.last_name) AS full_name,
       d.department_name,
       l.city,
       l.state_province
FROM employees e
JOIN departments d 
    ON e.department_id = d.department_id
JOIN locations l 
    ON d.location_id = l.location_id;
    
-- c. Display the full name, department name, city, and state province, for all employees whose last name contains the letter a.
SELECT CONCAT(e.first_name, ' ', e.last_name) AS full_name,
       d.department_name,
       l.city,
       l.state_province
FROM employees e
JOIN departments d 
    ON e.department_id = d.department_id
JOIN locations l 
    ON d.location_id = l.location_id
WHERE e.last_name LIKE '%a%';


-- Problem Statements to be solved using – Outer JOIN
-- 4. Employees & departments
-- a. Display the first name, last name, department number and department name, for all employees including those without any department.
SELECT e.first_name,
       e.last_name,
       e.department_id,
       d.department_name
FROM employees e
LEFT JOIN departments d 
    ON e.department_id = d.department_id;
    
-- b. Modify your query to display all departments including departments without any employees.
SELECT d.department_id,
       d.department_name,
       e.first_name,
       e.last_name
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id;


-- Problem Statements to be solved using – Self JOIN
-- 5. Employees and managers (Employees table)
-- a. For each employee, display the last name, and the manager’s last name.
SELECT e.last_name AS employee_last_name,
       m.last_name AS manager_last_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
-- b. Modify your query to display all employees including those without any manager.
SELECT e.last_name AS employee_last_name,
       m.last_name AS manager_last_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
    
    
-- 6. Display the first name, last name, and department number for all employees who work in the same department as employee whose last name is “King”.
SELECT first_name, last_name, department_id
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE last_name = 'King'
    LIMIT 1
);


-- 7. Display the last name and salary for all employees who earn less than employee number 103
SELECT last_name, salary
FROM employees
WHERE salary < (
    SELECT salary
    FROM employees
    WHERE employee_id = 103
);