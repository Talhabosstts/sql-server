use talhadb


CREATE TABLE employee (
    employee_id INT,
    name VARCHAR(30),
    department VARCHAR(30),
    salary DECIMAL(10, 2),
    city VARCHAR(30)
);

INSERT INTO employee (employee_id, name, department, salary, city) VALUES
(101, 'Alice Johnson', 'HR', 65000.00, 'New York'),
(102, 'Bob Smith', 'Engineering', 92000.50, 'San Francisco'),
(103, 'Charlie Brown', 'Marketing', 58000.00, 'Chicago'),
(104, 'Diana Prince', 'Engineering', 98000.00, 'Los Angeles'),
(105, 'Evan Wright', 'Finance', 75000.00, 'Houston'),
(106, 'Fiona Gallagher', 'HR', 62000.00, 'Boston');


select * from employee

select sum(salary)as totalsalary from employee

select department, sum (salary) as total_salary from employee group by department

select count(salary) as totalsalary from employee


select department, count (salary) as total_salary from employee group by department

select avg(salary) as avgsalary from employee

select department, sum (Salary) as avgsalary from employee where
(salary)>65000 group by  department
having avg (salary)>67000 
order by avgsalary desc

select * from employee where id  


-- if else conditions


declare @marks int = 60

if @marks>= 90 
begin
print 'GRAD A-one'
end

else if  @marks>= 80 
begin
print 'GRAD A'
end 

else if @marks>= 70 
begin
print 'GRAD B'
end 
else if @marks>= 60 
begin
print 'GRAD C'
end 
else
begin
print 'FAIL'
end



use talhadb


CREATE TABLE employee1 (
    employee_id INT,
    name VARCHAR(30),
    department VARCHAR(30),
    salary DECIMAL(10, 2),
    city VARCHAR(30)
);

INSERT INTO employee1 (employee_id, name, department, salary, city) VALUES
(101, 'Alice Johnson', 'HR', 65000.00, 'New York'),
(102, 'Bob Smith', 'Engineering', 92000.50, 'San Francisco'),
(103, 'Charlie Brown', 'Marketing', 58000.00, 'Chicago'),
(104, 'Diana Prince', 'Engineering', 98000.00, 'Los Angeles'),
(105, 'Evan Wright', 'Finance', 75000.00, 'Houston'),
(106, 'Fiona Gallagher', 'HR', 62000.00, 'Boston'),
(107, 'Fiona Gallagher', 'HR', 62000.00, 'Boston');


select * from employee1

create login code_papa
with password ='codepapa123'

create user code_papa
for login code_papa 

grant select,
insert on employee1 to code_papa


deny select on employee1                                     
to code_papa
go

--JIONSA IN SQL SERVER

drop table employees2;

create table employees2(emp_id int,emp_name varchar(25),dep_name varchar(25),dep_id int,)

insert into employees2 values(101,'usama','sro',1);
insert into employees2 values(102,'usman','faculty',2);
insert into employees2 values(103,'uzma','sro',4);


create table department2(depid int,depname varchar(25))

insert into department2 values(1,'sro')
insert into department2 values(2,'faculty')
insert into department2 values(3,'orm')
insert into department2 values(4,'sro')


select employees2.dep_id,
       employees2.dep_name,
       department2.depid,
       department2.depname
from employees2
right join department2 on employees2.dep_id=department2.depid


								declare @age int = 18

								if @age >= 20
								begin 
								print 'you are eligible to drive a monster truck'
								end
 
								else if @age >= 18
								begin
								print 'your can drive a regular vehichle'
								end

								else 
								begin
								print 'first you need to grow '
								end


create table employee4(employee_id int primary key ,employee_name varchar(25),joining_date int)

INSERT INTO Students
VALUES
(1, 'Ali', 18, 'Karachi', '2026-07-15'),
(2, 'Ahmed', 19, 'Lahore', '2026-07-10'),
(3, 'Sara', 20, 'Islamabad', '2026-06-25'),
(4, 'Ayesha', 18, 'Hyderabad', '2026-05-20');




create table department4(department_id int primary key,department_name varchar(25),designation varchar(25),dep_id int)

INSERT INTO department4
(department_id, department_name, designation, dep_id)
VALUES
(1, 'IT', 'Software Developer', 101),
(2, 'HR', 'HR Manager', 102),
(3, 'Finance', 'Accountant', 103),
(4, 'Marketing', 'Marketing Executive', 104),
(5, 'Sales', 'Sales Officer', 105);


CREATE TABLE salary4
(
    salary_id INT PRIMARY KEY,
    dep_name VARCHAR(25),
    salary DECIMAL(10,2),
    sal_id INT
);


INSERT INTO salary4
(salary_id, dep_name, salary, sal_id)
VALUES
(1, 'IT', 85000.00, 10101),
(2, 'HR', 60000.00, 10202),
(3, 'Finance', 75000.00, 10303),
(4, 'HR', 55000.00, 10404),
(5, 'Sales', 50000.00, 10505);



CREATE TABLE faculty1 (
    F_id INT PRIMARY KEY,
    department VARCHAR(25),
    hiringdate DATE,
    salary DECIMAL(10, 2)
);


INSERT INTO faculty1 (F_id, department, hiringdate, salary) 
VALUES
    (1, 'dev', '2026-04-12', 90000.00),
    (2, 'it', '2026-06-01', 85000.00),
    (3, 'sro', '2026-08-02', 75000.00),
    (4, 'teacher', '2026-12-26', 95000.00);

	create function codepapa
	(
	@Fac_id int
	)
	returns decimal(10,2)
	as 
	begin

	declare @salary decimal(10,2),@total decimal(10,2)
	select @salary =salary from faculty1 where F_id=@Fac_id 
	SET @total=@salary+(@salary*0.10)
	return @total
	end
	
	select dbo.codepapa(3) as total_salary_with_bonus;  


	create procedure codepapa1
	as
	begin
	select *from faculty1
	
	end

	exec codepapa1
	drop table faculty2




CREATE TABLE faculty2 (
    F_id INT PRIMARY KEY IDENTITY,
    department VARCHAR(25),
    hiringdate DATE,
    salary DECIMAL(10, 2)
);


INSERT INTO faculty2 (department, hiringdate, salary) 
VALUES
    ('dev', '2026-04-12', 90000.00),
    ('it', '2026-06-01', 85000.00),
    ('sro', '2026-08-02', 75000.00),
    ('teacher', '2026-12-26', 95000.00);


CREATE PROCEDURE codepapa3
    @minsalary DECIMAL(10,2)
AS 
BEGIN
    SELECT F_id, department, hiringdate, salary
    FROM faculty2
    WHERE salary >= @minsalary
    ORDER BY salary DESC;
END;
go



EXEC codepapa3 @minsalary = 75000;



-- 1. Main Employee Table
CREATE TABLE Employee7 (
    EmpID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- 2. Log Table (Jahan inserted data ka record jayega)
CREATE TABLE Employee_Log (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    EmpID INT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    ActionPerformed VARCHAR(50),
    LogDate DATETIME DEFAULT GETDATE()
);


CREATE TRIGGER trg_AfterInsert_Employee
ON Employee7
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Inserted table se data utha kar Log table mein insert kar rahe hain
    INSERT INTO Employee_Log (EmpID, Name, Department, Salary, ActionPerformed)
    SELECT 
        EmpID, 
        Name, 
        Department, 
        Salary, 
        'NEW EMPLOYEE INSERTED'
    FROM Inserted;
END; 


-- Employee Table mein record insert karein
INSERT INTO Employee7 (Name, Department, Salary)
VALUES ('Ali Khan', 'IT', 75000.00),
       ('Sara Ahmed', 'HR', 65000.00);


	   -- Employee Table Ka Data
SELECT * FROM Employee7;

-- Log Table Ka Data (Yahan trigger ke zariye updated log dikhega)
SELECT * FROM Employee_Log;



create database hh






--trigger--
--trigger is a special type of  store procedure that automatically run which event is occure---
----employee table---

CREATE TABLE employee58(
    empid INT IDENTITY(1,1) PRIMARY KEY,
    empname VARCHAR(30),
    salary DECIMAL(10,2),
    department VARCHAR(30),
    joiningdate DATETIME DEFAULT GETDATE()
);


CREATE TABLE empployeeelog2(
    logid INT IDENTITY(1,1) PRIMARY KEY,
    empid INT,
    empname VARCHAR(30),
    actiondate DATETIME DEFAULT GETDATE()
);
ALTER TABLE empployeeelog2 ADD action VARCHAR(30);
GO


CREATE TRIGGER trg_employee58_insert
ON employee58
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    
    INSERT INTO empployeeelog2 (empid, empname, action, actiondate)
    SELECT empid, empname, 'employee inserted', GETDATE() 
    FROM INSERTED;
END;
GO

INSERT INTO employee58 (empname, salary, department) 
VALUES ('John Doe', 5500.25, 'IT');
GO


SELECT * FROM employee58;
SELECT * FROM empployeeelog2;