# Write your MySQL query statement below


-- SELECT MONTH('trans_date') as month,
--        country,
--        count(*) as trans_count,
--        SUM(state = 'approved') as approved_count,
--        sum(amount) as trans_total_amount
-- FROM Transactions
-- group by month
-- order by trans_total_amount desc
-- use date_format for formating

SELECT DATE_FORMAT(trans_date,'%Y-%m') as month,
       country,
       count(*) as trans_count,
       SUM(state = 'approved') as approved_count,
       SUM(amount) as trans_total_amount,
       SUM(CASE 
                when state = 'approved' then amount
                else 0 
            end
        ) as approved_total_amount
            
FROM Transactions
group by month,country
-- order by trans_total_amount desc