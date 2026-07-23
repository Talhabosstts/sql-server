use codepapa_db


create table employee5(employee_id int primary key ,employee_name varchar(25),joining_date date)

INSERT INTO employee5
VALUES
(1, 'Ali',  '2026-07-15'),
(2, 'Ahmed',  '2026-07-10'),
(3, 'Sara',  '2026-06-25'),
(4, 'Ayesha', '2026-05-20');


drop table department5



create table department5(department_id int primary key,department_name varchar(25),designation varchar(25))

INSERT INTO department5
(department_id, department_name, designation)
VALUES
(1, 'IT', 'Software Developer'),
(2, 'HR', 'HR Manager'),
(3, 'Finance', 'Accountant'),
(4, 'Marketing', 'Marketing Executive'),
(5, 'Sales', 'Sales Officer');


CREATE TABLE salary5
(
    salary_id INT PRIMARY KEY,
    dep_name VARCHAR(25),
    salary DECIMAL(10,2),
    dep_id INT,
	emp_id int
);


INSERT INTO salary5
(salary_id, dep_name, salary, dep_id,emp_id)
VALUES
(1, 'IT', 85000.00, 10101,001),
(2, 'HR', 60000.00, 10202,002),
(3, 'Finance', 75000.00, 10303,004),
(4, 'HR', 55000.00, 10404,005),
(5, 'Sales', 50000.00, 10505,006);



SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    d.designation,
    e.joining_date,
    s.salary
FROM employee5 e
INNER JOIN salary5 s
    ON e.employee_id = s.emp_id
INNER JOIN department5 d
    ON s.dep_id = d.department_id;
