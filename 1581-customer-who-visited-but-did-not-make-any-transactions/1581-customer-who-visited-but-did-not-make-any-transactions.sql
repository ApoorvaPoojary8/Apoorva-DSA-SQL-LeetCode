# Write your MySQL query statement below

Select V.customer_id,count(*) AS count_no_trans
from Visits V LEFT JOIN Transactions T ON V.visit_id = T.visit_id
where T.Transaction_id IS NULL
group by V.customer_id

