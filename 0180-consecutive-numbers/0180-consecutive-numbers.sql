# Write your MySQL query statement below

select distinct num AS ConsecutiveNums
from (select num,LAG(num,1) OVER(ORDER BY id) AS prev1,
LAG(num,2) OVER(ORDER BY id) AS prev2
from Logs) AS temp
where num = prev1 AND num = prev2
