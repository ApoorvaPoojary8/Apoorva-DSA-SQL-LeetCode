# Write your MySQL query statement below

select P.product_name,SUM(O.unit) as unit
from Products P JOIN Orders O on P.product_id = O.product_id
where O.order_date BETWEEN '2020-02-01' AND '2020-02-29'
group by P.product_name
having SUM(O.unit) >=100
order by P.product_name

