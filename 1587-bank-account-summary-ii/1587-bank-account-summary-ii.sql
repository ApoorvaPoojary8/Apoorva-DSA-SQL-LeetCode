# Write your MySQL query statement below
select U.name,SUM(T.amount) as balance
from Users U JOIN Transactions T ON U.account = T.account
group by U.name,U.account
having balance >10000

