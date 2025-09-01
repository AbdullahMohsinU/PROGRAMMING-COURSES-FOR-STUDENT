select * from Employees

select manager_id, department_id, round(commission_pct, 2) as 'commission' from Employees

where commission_pct is not null 

select first_name , salary from Employees where salary <= 3400;
