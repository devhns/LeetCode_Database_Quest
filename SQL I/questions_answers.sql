--Q1. Combine Two Tables
select  a.firstName, a.lastName, b.city, b.state   from person a, address b
where a.personId = b.personId (+)

--Q2. Employees Earning More Than Their Managers
SELECT e.name AS Employee
FROM employee e, employee m 
WHERE  e.managerId = m.id and e.salary > m.salary;

--Q3. Not Boring Movies
select * from cinema
where MOD(id,2) <> 0 and description <> 'boring' 
order by rating desc
--plsql'da MOD var MSSQL %

--Q4. Find Customer Referee
select name from customer
where referee_id <> 2 or referee_id is null 

