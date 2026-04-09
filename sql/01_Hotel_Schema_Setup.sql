-- user table

create table users (
    user_id varchar(50) primary key,
    name varchar(100),
    phone_number varchar(20),
    mail_id varchar(100),
    billing_address varchar(200)
);

-- Bookinga Table
create table bookings (
    booking_id varchar(50) primary key,
    booking_date timestamp,
    room_no varchar(50),
    user_id varchar(50),
    foreign key (user_id) references users(user_id)
);

-- Items Table
create table items (
    item_id varchar(50) primary key,
    item_name varchar(100),
    item_rate decimal(10,2)
);

-- Booking_commercials table
create table booking_commercials (
    id varchar(50) primary key,
    booking_id varchar(50),
    bill_id varchar(50),
    bill_date timestamp,
    item_id varchar(50),
    item_quantity decimal(10,2),
    foreign key (booking_id) references bookings(booking_id),
    foreign key (item_id) references items(item_id)
);


-- users data insertion

insert into users values
('21wrcxuy-67erfn', 'john doe', '9745697123', 'john.doe@example.com', 'xx, street y, abc city'),
('22abcdxy-88ghjk', 'alice smith', '9878123654', 'alice@example.com', 'yy, street z, def city'),
('23pqrsxy-77lmno', 'bob martin', '9978874554', 'bob@example.com', 'zz, street a, ghi city'),
('24uvwxxy-55qrst', 'charlie brown', '9612345678', 'charlie@example.com', 'aa, street b, jkl city');


-- booking data insertion 

insert into bookings values
('bk-001', '2021-09-10 10:00:00', 'rm-101', '21wrcxuy-67erfn'),
('bk-002', '2021-09-15 12:30:00', 'rm-102', '22abcdxy-88ghjk'),
('bk-003', '2021-10-05 09:15:00', 'rm-103', '23pqrsxy-77lmno'),
('bk-004', '2021-10-20 18:45:00', 'rm-104', '24uvwxxy-55qrst'),
('bk-005', '2021-11-02 14:20:00', 'rm-105', '21wrcxuy-67erfn'),
('bk-006', '2021-11-18 20:10:00', 'rm-106', '22abcdxy-88ghjk'),
('bk-007', '2021-12-01 11:00:00', 'rm-107', '23pqrsxy-77lmno');


-- items data insertion 

insert into items values
('itm-001', 'tawa paratha', 20),
('itm-002', 'mix veg', 90),
('itm-003', 'paneer butter masala', 150),
('itm-004', 'dal fry', 120),
('itm-005', 'jeera rice', 80),
('itm-006', 'butter naan', 25);

-- booking_commercial data insertion 


insert into booking_commercials values
('bc-001', 'bk-001', 'bill-001', '2021-09-10 13:00:00', 'itm-001', 3),
('bc-002', 'bk-001', 'bill-001', '2021-09-10 13:00:00', 'itm-002', 1),

('bc-003', 'bk-002', 'bill-002', '2021-09-15 14:00:00', 'itm-003', 2),
('bc-004', 'bk-002', 'bill-002', '2021-09-15 14:00:00', 'itm-006', 4),

('bc-005', 'bk-003', 'bill-003', '2021-10-05 12:00:00', 'itm-004', 3),
('bc-006', 'bk-003', 'bill-003', '2021-10-05 12:00:00', 'itm-005', 2),

('bc-007', 'bk-004', 'bill-004', '2021-10-20 20:00:00', 'itm-003', 5),
('bc-008', 'bk-004', 'bill-004', '2021-10-20 20:00:00', 'itm-006', 6),

('bc-009', 'bk-005', 'bill-005', '2021-11-02 16:00:00', 'itm-001', 4),
('bc-010', 'bk-005', 'bill-005', '2021-11-02 16:00:00', 'itm-003', 2),

('bc-011', 'bk-006', 'bill-006', '2021-11-18 21:00:00', 'itm-002', 3),
('bc-012', 'bk-006', 'bill-006', '2021-11-18 21:00:00', 'itm-004', 2),

('bc-013', 'bk-007', 'bill-007', '2021-12-01 13:30:00', 'itm-005', 5),
('bc-014', 'bk-007', 'bill-007', '2021-12-01 13:30:00', 'itm-006', 8);