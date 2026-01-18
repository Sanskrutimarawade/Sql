-- 1. Display the first name in lower case and last name in upper case, for all employees whose employee number is in the range between 80 and 150.

select lower(first_name),upper(last_name)
from employees
where employee_id between 80 and 150;
 
-- 2. Display the first name and last name for all employees whose family name is King, perform this exercise with a case-insensitive search (regardless of the capitalization used for the values within last name column).

select first_name, last_name 
from employees
where last_name = "King";
select * from employees;
-- 3. Generating new email address
-- a. For each employee, display the first name, last name, and email address. The email address will be composed from the first letter of first name, concatenated with the three first letters of last name, concatenated with @oracle.com.

select first_name , last_name , concat(left(first_name,1) , left(last_name,3) , "@oracle.com")email
from employees; 

-- b. For each employee, display the first name, last name, and email address. The email address will be composed from the first letter of first name, concatenated with the three last letters of last name, concatenated with @oracle.com.

select first_name , last_name , concat(left(first_name,1) , right(last_name,3) , "@oracle.com")email
from employees; 
-- 4. Using the CONCAT function
-- a. For each employee, use the CONCAT function to display the first name concatenated with the last name.
select concat(first_name, ' ',last_name) as full_name
from employees;

-- b. For each employee, use the CONCAT function to display the first name concatenated with the last name, concatenated with hire date.
select  concat (first_name,' ', last_name,' , ', hire_date)
from employees;

-- 5. Display the last name for all employees where last name’s length is greater than 8 characters.
select last_name 
from employees
where length(last_name) > 8;

-- 6. Phone numbers:
-- a. For each employee, display the first name, last name, phone number and a new phone number using the REPLACE function. in the new phone number replace all occurrences of 515 with 815.
select first_name , last_name , phone_number , replace(phone_number , 515, 815)AS new_phone_number
from employees;

-- b. For each employee, display the first name, last name, phone number and a new phone number using the REPLACE function. in the new phone number replace all prefixes of 515 with 815.
select first_name , last_name , phone_number , replace(phone_number , 515, 815)AS new_phone_number
from employees
where phone_number like '515%';

-- 7. For each employee, display :
-- a. first name
select first_name from employees;
-- b. salary
select salary from employees;
-- c. salary after a raise of 12%
SELECT first_name,
       last_name,
       salary,
       salary * 1.12 AS new_salary
FROM employees;
-- d. salary after a raise of 12%, expressed as a whole number (ROUND).
SELECT first_name,
       last_name,
       salary,
       ROUND(salary * 1.12, 0) AS new_salary
FROM employees;
-- e. salary after a raise of 12%, round down to the nearest whole number.
SELECT first_name,
       last_name,
       salary,
       FLOOR(salary * 1.12) AS new_salary
FROM employees;
-- 8. For each employee, display the first name, hire date, hire date minus 10 days, hire date plus one month, and the day difference between current date and hire date.

select first_name, last_name ,hire_date, subdate(hire_date , interval 10 day) AS new_date,
adddate(hire_date , interval 1 month) AS new_date1 ,datediff(current_date(),hire_date) AS new_date2
From employees;

-- 9. For each employee, display the first name, last name, hire date, number of months he works in the company, and number of years he works in the company.
SELECT first_name,
       last_name,
       hire_date,
       TIMESTAMPDIFF(MONTH, hire_date, CURDATE()) AS months_worked,
       TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_worked
FROM employees;

-- 10. For each employee, display the first name, hire date, and hire date plus one year.
select first_name,
       hire_date,
       adddate(hire_date, interval 1 year) AS new_hire_date
From employees;

-- ----------------------------------------
-- 11. For each employee, display the first name, hire date, hire date rounded up to the nearest year, and hire date rounded up to the nearest month.
SELECT first_name,
       last_name,
       hire_date,
       DATE_ADD(MAKEDATE(YEAR(hire_date), 1), INTERVAL 1 YEAR) AS hire_date_next_year
FROM employees;

SELECT first_name,
       last_name,
       hire_date,
       DATE_ADD(DATE_FORMAT(hire_date, '%Y-%m-01'), INTERVAL 1 MONTH) AS hire_date_next_month
FROM employees;

-- 12. For each employee, display the first name, the day of his hire date, and the year of his hire date.
select first_name,
       extract(day from hire_date)AS hire_day,
       extract(year from hire_date)AS hire_year
From employees;

-- 13. Display the last name in upper case, the salary in format model : ‘9,999.999’, and hire date in format model: ‘DD/MM/YYYY’, for all employees whose last name begins with the letter D or K.
SELECT UPPER(last_name) AS last_name_upper,
       FORMAT(salary, 3) AS salary_formatted,
       DATE_FORMAT(hire_date, '%d/%m/%Y') AS hire_date_formatted
FROM employees
WHERE last_name LIKE 'D%' OR last_name LIKE 'K%';

-- 14. Commission Percentage
-- a. For each employee, display the first name, last name, salary and commission percentage. If an employee doesn’t earn a commission, display 0 instead of NULL.
SELECT first_name,
       last_name,
       salary,
       IFNULL(commission_pct, 0) AS commission_pct
FROM employees;


-- b. For each employee, display the first name, last name, salary and commission percentage. If an employee doesn’t earn a commission, display “No Commission” instead of -- -- NULL.
SELECT first_name,
       last_name,
       salary,
       IFNULL(commission_pct, 'No Commission') AS commission_pct
FROM employees;

-- 15. For each employee, display the first name, last name, salary, and a salary grade based on these conditions :
-- a. if the salary is between 0 and 5000 – salary grade level is A
-- b. if the salary is between 5001 and 15000 – salary grade level is B
-- c. if the salary is between 15001 and 20000 – salary grade level is C
-- d. for any other range – salary grade level is D

SELECT first_name,
       last_name,
       salary,
       CASE
           WHEN salary BETWEEN 0 AND 5000 THEN 'A'
           WHEN salary BETWEEN 5001 AND 15000 THEN 'B'
           WHEN salary BETWEEN 15001 AND 20000 THEN 'C'
           ELSE 'D'
       END AS salary_grade
FROM employees;

use hr;
 