# Write your MySQL query statement below
select P.project_id,ROUND(AVG(E.experience_years),2) as average_years 
from Project P JOIN Employee E ON P.employee_id = E.employee_id
group by P.project_id