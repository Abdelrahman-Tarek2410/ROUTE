create database SubQuery_and_CTE;
use SubQuery_and_CTE;
-------------------------------------
select c.company_name,i.item_name, avg(price) as average_price from items i  inner join company c
on i.company_id=c.company_id group by c.company_name,i.item_name;

select c.company_name,i.item_name, avg(price) as average_price from items i  inner join company c
on i.company_id=c.company_id group by c.company_name,i.item_name having average_price > (select avg(price) from items);

select * from items where price > (select avg(price) from items);

select e.emp_id,concat(e.emp_fname," ",e.emp_lname) as full_name,d.dept_code from employees e  inner join departments d
on e.emp_dept=d.dept_code where d.dept_budget > (select avg(dept_budget) from departments);

with dept_counter as
(
select d.dept_code,d.dept_name,count(e.emp_id) as emp_count from departments d inner join employees e
on e.emp_dept=d.dept_code group by d.dept_code,d.dept_name 
)
SELECT dept_code, dept_name FROM dept_counter WHERE emp_count > (SELECT AVG(emp_count) FROM dept_counter);


select * from items where price < (select avg(price) from items);

select d.dept_name,d.dept_code,count(emp_dept) as number_of_employees from employees e  inner join departments d
on e.emp_dept=d.dept_code group by d.dept_name,d.dept_code having count(emp_dept) > 1;

with average_table as
(
select c.company_name,i.item_name, avg(price) as average_price from items i  inner join company c
on i.company_id=c.company_id group by c.company_name,i.item_name
)
select company_name,item_name,average_price from average_table where average_price = (select min(average_price) from average_table);

select e.emp_id,concat(e.emp_fname," ",e.emp_lname) as full_name,d.dept_code from employees e  inner join departments d
on e.emp_dept=d.dept_code where d.dept_budget < (select avg(dept_budget) from departments);

-----------------------------------------------------------------------------------------------------------------------------------------------

with average_cte as 
(
select item_name,price,avg(price) as average from items group by item_name,price
)
select * from average_cte where price > average;

with item_cte as 
(
select c.company_name,count(c.company_id) as item_count from items i inner join company c on c.company_id=i.company_id group by c.company_name
)
select company_name,item_count from item_cte;

with average_cte2 as 
(
select c.company_name,i.item_name,i.price,avg(i.price) as average_price from items i inner join company c on c.company_id=i.company_id
group by i.item_name,i.price,c.company_name
)
select * from average_cte2 where average_price > 2000;

with emp_info as 
(
select concat(e.emp_fname," ",e.emp_lname) as full_name,d.dept_name from employees e inner join departments d on e.emp_dept=d.dept_code
)
select * from emp_info;

with dept as 
(
select * from departments where dept_budget > (select avg(dept_budget) from departments)
)
select * from dept;

with emp_num as 
(
select d.dept_name,count(e.emp_dept) from employees e inner join departments d on e.emp_dept=d.dept_code group by d.dept_name
)
select dept_name from emp_num;

with average_cte3 as 
(
select c.company_name,i.item_name,i.price,avg(i.price) as average_price from items i inner join company c on c.company_id=i.company_id
group by i.item_name,i.price,c.company_name
)
select company_name from average_cte3 where average_price < (select avg(average_price) from average_cte3);