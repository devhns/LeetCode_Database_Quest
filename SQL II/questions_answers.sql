--Q1. Investments in 2016
SELECT ROUND(SUM(tiv_2016), 2) AS tiv_2016
FROM (SELECT tiv_2016, COUNT(*) OVER (PARTITION BY tiv_2015) AS tiv_count, 
COUNT(*) OVER (PARTITION BY lat, lon) AS loc_count FROM insurance
)
WHERE tiv_count > 1 AND loc_count = 1;
  
--Q2. Department Highest Salary
select department, employee, salary from (select b.name as department, 
a.name as employee, a.salary, RANK() OVER(PARTITION BY b.name ORDER BY a.salary desc) as rank from employee a, department b
where a.departmentid = b.id) where rank = 1

--Q3. Product Sales Analysis III
select product_id,first_year,  quantity, price from 
(select  product_id,  year, 
FIRST_VALUE(year) OVER (PARTITION BY product_id ORDER BY YEAR) as first_year,  quantity, price from sales)
where year = first_year

--Q4. Human Traffic of Stadium
SELECT 
    id, 
    TO_CHAR(visit_date, 'YYYY-MM-DD') AS visit_date, 
    people
FROM (SELECT id, visit_date, people, LAG(people, 2) OVER (ORDER BY id) AS onceki_2, LAG(people, 1) OVER (ORDER BY id) AS onceki_1,
LEAD(people, 1) OVER (ORDER BY id) AS sonraki_1, LEAD(people, 2) OVER (ORDER BY id) AS sonraki_2
    FROM Stadium)
WHERE people >= 100 
  AND ((onceki_2 >= 100 AND onceki_1 >= 100) OR (onceki_1 >= 100 AND sonraki_1 >= 100) OR (sonraki_1 >= 100 AND sonraki_2 >= 100))
ORDER BY visit_date;