# Write your MySQL query statement below
select P.product_id,P.product_name
from Product P JOIN Sales S ON P.product_id = S.product_id
-- where S.sale_date BETWEEN '2019-01-01' AND '2019-03-31'
group by P.product_id,P.product_name
having MIN(S.sale_date) >= '2019-01-01' AND MAX(S.sale_date)<='2019-03-31'

