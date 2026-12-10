--Q1. Customer Placing the Largest Number of Orders
select * from (select customer_number from orders
group by customer_number
ORDER BY count(order_number) DESC)
where rownum = 1

--Q2. Classes With at Least 5 Students
select class from courses
group by class
having count(student) >= 5

--Q3. Monthly Transactions I
select 
TO_CHAR(trans_date,'YYYY-MM') as month,
 country, 
 count(id) as trans_count, 
 count (case when  state = 'approved' THEN 1 END) as approved_count, 
sum (amount) as trans_total_amount,
sum (case when state = 'approved' THEN amount else 0 END)as approved_total_amount
from transactions 
group by TO_CHAR(trans_date,'YYYY-MM'), country

--Q4. User Activity for the Past 30 Days I
select TO_CHAR(activity_date, 'YYYY-MM-DD') as day,
count(distinct user_id) as active_users from activity
where 
activity_date between TO_DATE('2019-07-27')-29 and  '2019-07-27'
and activity_type is not null
group by TO_CHAR(activity_date, 'YYYY-MM-DD')