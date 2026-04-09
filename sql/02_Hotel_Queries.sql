-- 1. For every user in the system, get the user_id and last booked room_no

select b.user_id,b.room_no from bookings b join (
select user_id,max(booking_date) as max_date from bookings group by user_id 
)t on b.user_id=t.user_id and b.booking_date=t.max_date;

-- 2.Get booking_id and total billing amount of every booking created in November, 2021

select b.booking_id,sum(bc.item_quantity * i.item_rate) as total_amount from bookings b
join booking_commercials bc  on b.booking_id = bc.booking_id
join items i on bc.item_id = i.item_id
where extract(year from bc.bill_date) = 2021 and extract(month from bc.bill_date) = 11
group by b.booking_id;

--3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000

select bc.bill_id,sum(bc.item_quantity * i.item_rate) as bill_amount from booking_commercials bc
join items i on bc.item_id = i.item_id
where extract(year from bc.bill_date) = 2021 and extract(month from bc.bill_date) = 10
group by bc.bill_id having sum(bc.item_quantity * i.item_rate) > 1000;


--4. Determine the most ordered and least ordered item of each month of year 2021

with item_data as (
    select extract(month from bc.bill_date) as month, bc.item_id,
    sum(bc.item_quantity) as total_qty
    from booking_commercials bc
    where extract(year from bc.bill_date) = 2021 group by month, bc.item_id
),
ranked as ( select *,
        rank() over (partition by month order by total_qty desc) as rnk_desc,
        rank() over (partition by month order by total_qty asc) as rnk_asc
from item_data
) select * from ranked where rnk_desc = 1 or rnk_asc = 1;


--5. Find the customers with the second highest bill value of each month of year 2021

with bill_data as (
    select extract(month from bc.bill_date) as month, bc.bill_id,
    sum(bc.item_quantity * i.item_rate) as bill_amount
    from booking_commercials bc
    join items i on bc.item_id = i.item_id
    where extract(year from bc.bill_date) = 2021
    group by month, bc.bill_id
),
ranked as (
    select *,
    dense_rank() over (partition by month order by bill_amount desc) as rnk from bill_data
)
select * from ranked where rnk = 2;

