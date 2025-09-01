

select employee_id, first_name, last_name, email from Employees 

-- Lab Task 2 

-- 1. Display hire_date, and first_name from employees table, name it as Joining Date And Name respectively.

select hire_date as 'hire_date' , first_name from Employees

select first_name as 'De Haan' , employee_id from Employees

-- 2. Write a query to display the total salary, average salary, and the total number of unique departments.

select sum(salary) as total_salary, AVG(salary) as average_salary from Employees

select distinct employee_id, first_name, email from Employees;


-- 3 List all Employees who have an ‘M’ in their first names. 

select first_name as 'M' from Employees where first_name like'%M%';

-- 4. Display the department and manager ID for all employees and round the commission up to 2 decimals.

select manager_id, department_id, round(commission_pct, 2) as 'commission' from Employees
where commission_pct is not null	

-- 5. Write a query to find all the records whose minimum salary is greater than 8000 and less than 17,000 and whose job id should contain ‘MGR’. 

select * from Employees where job_id like '%MGR%' and salary between 8000 and 17000;
select * from Employees where job_id like '%PROG%' and salary between 590 and 17000
select * from Employees where hire_date like '%1990-01-03%' and salary between 400 and 18000

-- 6. Write a query to find total salary (Total salary formula = salary + (commission_pct * 
--salary)) as “Total Salary”, commission_pct as “Commission” where commission_pct is not equal to null. 

select commission_pct as 'commission', salary + (commission_pct * salary) as "total_salary"
from Employees where commission_pct is not null

--7. List all employees having annual salary is between 20,000 and 31,000.

select * from Employees having salary between 20000 and 31000;

select * from Employees where salary > 20000 and salary < 31000;

select  employee_id, first_name, salary * 12 as "Anual_salary" from Employees
where salary * 12 between 20000 and 31000;

--8. List employee_id and first_name of employees from department #60 to department 

select employee_id , first_name from Employees where department_id >= 60 and department_id <= 100;

--9. List all employees in ascending order of their hire dates.
 
 select * from Employees hire_date order by hire_date asc;

 select * from Departments department_id order by department_id asc;

 -- 10. Display the employee id, first name, and salary before and after a 15% increment in 
--the yearly salary. Name the calculated new salary as “Incremented Salary”. Do 
--calculate the difference between before and after salaries &amp; name this amount as “Incremented Amount” 

select employee_id, first_name, salary as 'original salary', ROUND(salary * 12 * 1.15, 2) 'Increment Salary',
ROUND((salary * 12 * 1.15 ) - (salary * 12) , 2) as 'increment Amount' from Employees 

select employee_id, first_name, salary as "Original Salary" ,salary * 1.15 as "Increment Salary", 
(salary * 0.15) as "Incremented Amount " from Employees 

select * from Employees

select  employee_id , first_name, salary as 'Original Salary', round(salary * 12 * 1.15, 2) 'increment Salary',
round((salary * 12 * 1.15)- (salary * 12), 2)  as 'Increment Amount' from Employees;

select employee_id, first_name, salary as 'Orignal Salary',
salary * 1.15 as 'increment Salary', (salary * 0.15) as 'Increment Amount' from Employees;
