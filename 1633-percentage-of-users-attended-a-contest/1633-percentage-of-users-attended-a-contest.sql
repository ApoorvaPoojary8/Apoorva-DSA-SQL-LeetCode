# Write your MySQL query statement below
select R.contest_id,
ROUND(count(distinct U.user_id) * 100/ (select count(*) from Users),2) AS percentage
from Users U JOIN Register R ON U.user_id = R.user_id
group by R.contest_id
order by percentage desc,R.contest_id ASC

