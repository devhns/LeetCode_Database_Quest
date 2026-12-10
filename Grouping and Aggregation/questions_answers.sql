--Q1. Students and Examinations
SELECT 
    a.student_id, 
    a.student_name, 
    b.subject_name,
    (
        SELECT COUNT(*) 
        FROM examinations c 
        WHERE c.student_id = a.student_id 
          AND c.subject_name = b.subject_name
    ) AS attended_exams
FROM students a, subjects b
ORDER BY a.student_id, b.subject_name;

--Q2. Customers Who Bought All Products
select customer_id from Customer
group by customer_id
having COUNT(DISTINCT product_key) = (
    select COUNT(product_key) from Product)
    
--Q3. Tree Node
select id, (
CASE WHEN p_id is null THEN 'Root'
WHEN p_id is not null and id in (select p_id from tree where p_id is not null) THEN 'Inner'
WHEN p_id is not null and id not in (select p_id from tree where p_id is not null) THEN 'Leaf' END) as type
from tree

--Q4. Movie Rating
select name as results from (select a.user_id, a.name, count(b.movie_id) from users a, movierating b
where a.user_id = b.user_id
group by a.user_id, a.name
ORDER BY count(b.movie_id) DESC,name asc) where rownum=1
UNION ALL 
select title as results from (select a.title,avg(b.rating) from movies a, movierating b 
where a.movie_id = b.movie_id and  b.created_at between '2020-02-01' and '2020-02-29'
group by a.movie_id, a.title order by avg(b.rating) desc, a.title asc) 
where rownum=1 