use company_db;
create table employee(
employee_id int primary key,
employee_name varchar(100) not null,
salary decimal(10,2) check(salary>0),
age int check(age>=18),
department char(100) default "not assigned",
city varchar(100),
joining_date date
);
insert into employee (employee_id,employee_name,salary,age,city,joining_date) values (1,"sanjay",40000,24,"chennai","2024-08-12");
insert into employee (employee_id, employee_name, salary, age, city, joining_date) values
(2, "Priya", 35000.00, 23, "Bangalore", "2024-09-15"),
(3, "Arun", 45000.00, 26, "Coimbatore", "2023-06-10"),
(4, "Divya", 30000.00, 22, "Chennai", "2025-01-20"),
(5, "Karthik", 50000.00, 28, "Madurai", "2023-11-05");

updaTE employee set department="it" where employee_id=2;
updaTE employee set department="marketing" where employee_id=3;
updaTE employee set department="it" where employee_id=4;
updaTE employee set department="hr" where employee_id=5;

select *from employee;

update employee set salary=900000 where employee_id=5;
delete from employee where employee_id=1;
select *from employee where salary>30000;
select *from employee where city='chennai' and department='it';
select *from employee order by salary desc;
select count(department) from employee;

select  avg(salary) from employees ;
 select  min(salary) from employees;
 select  max(salary) from employees;


SELECT department,salary FROM employee where salary > 35000;
SELECT * FROM Employee ORDER BY Salary DESC;

