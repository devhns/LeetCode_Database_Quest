--Q1. Trips and Users
select a.request_at AS DAY, 
ROUND((SUM(CASE WHEN a.status like '%cancelled_by%' THEN 1 ELSE 0 END)/COUNT(a.id)),2) AS "Cancellation Rate" from trips a, users b, users c
where a.client_id = b.users_id and a.driver_id = c.users_id
and b.banned ='No'  and c.banned='No'
and a.request_at between '2013-10-01' and '2013-10-03'
group by a.request_at
having count (id)>=1

--Q2. Rank Scores
select score, DENSE_RANK() OVER (ORDER BY score DESC) AS rank from scores

--Q3. Consecutive Numbers
select distinct num as ConsecutiveNums  from (select num, 
LAG(num, 1) OVER (ORDER BY id) AS önceki_1,
LAG(num, 2) OVER (ORDER BY id) AS önceki_2,
LEAD(num, 1) OVER (ORDER BY id) AS sonraki_1,
LEAD(num, 2) OVER (ORDER BY id) AS sonraki_2 from logs)
where (num = sonraki_1 and num=sonraki_2) OR (num = önceki_1 and num=sonraki_1)
OR (num = önceki_1 and num=önceki_2)