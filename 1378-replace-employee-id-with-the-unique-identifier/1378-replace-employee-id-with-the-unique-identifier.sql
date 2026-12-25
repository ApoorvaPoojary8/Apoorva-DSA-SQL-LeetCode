# Write your MySQL query statement below
select UNI.unique_id,E.name
from Employees E LEFT JOIN EmployeeUNI UNI ON E.id = UNI.id

