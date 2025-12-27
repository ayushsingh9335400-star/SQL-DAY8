-- UPLOAD CSV FILES IN SQL--
CREATE TABLE employee4(
    employee_id INT PRIMARY KEY,
	first_name VARCHAR(20) NOT NULL,
	last_name VARCHAR(20) not null,
	email VARCHAR(20) NOT NULL,
	department VARCHAR(20),
	salary numeric(10,2),
	joining_date DATE,
	age INT
);
	
SELECT * FROM employee3;


--using operators--
1.--show thr first_name, salary, and calculate 10 percent bouns --
SELECT first_name, salary,
(salary*0.10) AS bouns
FROM employee3;

2.--salary increment by 5% and monthly new salary--
SELECT first_name, last_name, salary,
(salary*12) AS annual_salary,
(salary*0.05) AS increment_salary,
(salary + salary*0.05) as new_salary
FROM employee3;

3.--check age--
SELECT first_name, age FROM employee3
WHERE age=30;

4.--salary greater than 25000
SELECT first_name,salary FROM employee3
WHERE salary<=25000;

--logical operators--
1.--using AND operator--
SELECT * FROM employee3
WHERE age >= 30 AND salary>=25000;

2.--using or operater--
SELECT * FROM employee3
WHERE age >= 22 OR salary <= 230;

3.--using not--
SELECT * FROM employee3
WHERE NOT (dept_name='it');

--between and like operator--
1.--using between opertaor--
SELECT FIRST_NAME, last_name, salary
FROM employee3
WHERE salary BETWEEN 25000 AND 45000;

2.--using like--
SELECT first_name, last_name, email
FROM employee3
WHERE email LIKE '@gmail.com';

3.--using in--
SELECT first_name, last_name, dept_name
FROM employee3
WHERE dept_name IN ('data scinece','hr');





