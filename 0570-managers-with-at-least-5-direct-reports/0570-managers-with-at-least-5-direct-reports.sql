# Write your MySQL query statement below
select e2.name
from Employee e1 JOIN Employee e2 ON e1.managerId = e2.id
group by e1.managerId
having count(*) >= 5

