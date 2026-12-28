# Write your MySQL query statement below

select U.name,COALESCE(SUM(R.distance),0) AS travelled_distance
from Users U left JOIN Rides R ON U.id = R.user_id
group by U.name,U.id
order by travelled_distance desc,U.name ASC
