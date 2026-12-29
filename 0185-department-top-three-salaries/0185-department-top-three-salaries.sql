# Write your MySQL query statement below

select Department,Employee,Salary
from (
    select D.name as Department,
           E.name as Employee,
           E.salary as Salary,
           DENSE_RANK() OVER (
            PARTITION BY E.departmentId
            order by E.salary DESC
           ) As rnk
    from Employee E JOIN Department D ON E.departmentId = D.id
) AS T
where rnk <=3



