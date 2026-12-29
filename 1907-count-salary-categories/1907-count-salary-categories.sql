# Write your MySQL query statement below
-- select 
--     case 
--         when income < '20000' THEN 'Low Salary'
--         when income BETWEEN '20000' AND '50000' THEN 'Average Salary'
--         else 'High Salary'
--     END AS category,ROUND(count(*),0) AS accounts_count
-- from Accounts
-- group by category

select 'Low Salary' AS category,
    COUNT(CASE WHEN income < 20000 THEN 1 END) AS accounts_count
From Accounts

union all


select 'Average Salary' AS category,
    COUNT(CASE WHEN income between 20000 and 50000 THEN 1 END) AS accounts_count
From Accounts

union all


select 'High Salary' AS category,
    COUNT(CASE WHEN income > 50000 THEN 1 END) AS accounts_count
From Accounts

order by field(category,'High Salary ','Low Salary','Average Salary');


