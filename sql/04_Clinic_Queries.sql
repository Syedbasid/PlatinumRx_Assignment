-- 1. Find the revenue we got from each sales channel in a given year

select sales_channel,sum(amount) as revenue from clinic_sales where extract(year from datetime) = 2021
group by sales_channel;

-- 2. Find top 10 the most valuable customers for a given year

select uid,sum(amount) as total_spent from clinic_sales where extract(year from datetime) = 2021
group by uid order by total_spent desc limit 10;

-- 3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year

with revenue as (
    select extract(month from datetime) as month,
    sum(amount) as total_revenue from clinic_sales
    where extract(year from datetime) = 2021 group by extract(month from datetime)
),
expenses_data as (
    select extract(month from datetime) as month,
    sum(amount) as total_expense from expenses
    where extract(year from datetime) = 2021 group by extract(month from datetime)
)
select 
    r.month, r.total_revenue, coalesce(e.total_expense, 0) as total_expense,
    (r.total_revenue - coalesce(e.total_expense, 0)) as profit,
    case 
        when (r.total_revenue - coalesce(e.total_expense, 0)) > 0 then 'profitable'
        else 'not-profitable'
    end as status
from revenue r left join expenses_data e on r.month = e.month order by r.month;

-- 4. For each city find the most profitable clinic for a given month


with clinic_profit as (
    select c.city,c.cid,
    sum(cs.amount) - coalesce(sum(e.amount), 0) as profit
    from clinics c join clinic_sales cs on c.cid = cs.cid left join expenses e on c.cid = e.cid
    where extract(month from cs.datetime) = 3 and extract(year from cs.datetime) = 2021
    group by c.city, c.cid
),
ranked as (
    select *,
        rank() over (partition by city order by profit desc) as rnk from clinic_profit
)
select * from ranked
where rnk = 1;


-- 5.For each state find the second least profitable clinic for a given month


with clinic_profit as (
    select c.state,c.cid,
    sum(cs.amount) - coalesce(sum(e.amount), 0) as profit from clinics c
    join clinic_sales cs on c.cid = cs.cid left join expenses e on c.cid = e.cid
    where extract(month from cs.datetime) = 3 and extract(year from cs.datetime) = 2021
    group by c.state, c.cid
),
ranked as (
    select *,
        dense_rank() over (partition by state order by profit asc) as rnk from clinic_profit
)
select * from ranked
where rnk = 2;