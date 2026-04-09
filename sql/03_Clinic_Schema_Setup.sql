-- clinics table

create table clinics (
    cid varchar(50) primary key,
    clinic_name varchar(100),
    city varchar(100),
    state varchar(100),
    country varchar(100)
);

-- customer table

create table customer (
    uid varchar(50) primary key,
    name varchar(100),
    mobile varchar(20)
);

-- clinic_sales table

create table clinic_sales (
    oid varchar(50) primary key,
    uid varchar(50),
    cid varchar(50),
    amount decimal(10,2),
    datetime timestamp,
    sales_channel varchar(50),
    foreign key (uid) references customer(uid),
    foreign key (cid) references clinics(cid)
);

-- expenses table
create table expenses (
    eid varchar(50) primary key,
    cid varchar(50),
    description varchar(200),
    amount decimal(10,2),
    datetime timestamp,
    foreign key (cid) references clinics(cid)
);



-- clinics table insertion

insert into clinics values
('c-001', 'apollo clinic', 'mumbai', 'maharashtra', 'india'),
('c-002', 'city care', 'bangalore', 'karnataka', 'india'),
('c-003', 'health plus', 'mumbai', 'maharashtra', 'india'),
('c-004', 'medico clinic', 'delhi', 'delhi', 'india');

-- customer table insertion


insert into customer values
('u-001', 'john doe', '9778954610'),
('u-002', 'alice smith', '9878945612'),
('u-003', 'bob martin', '9912345678'),
('u-004', 'charlie brown', '9674185296');

-- clinic sales insertion

insert into clinic_sales values
('o-001', 'u-001', 'c-001', 20000, '2021-01-15 10:00:00', 'online'),
('o-002', 'u-002', 'c-001', 15000, '2021-01-20 12:00:00', 'offline'),
('o-003', 'u-003', 'c-002', 30000, '2021-02-10 09:30:00', 'online'),
('o-004', 'u-001', 'c-003', 25000, '2021-02-18 14:00:00', 'referral'),
('o-005', 'u-004', 'c-004', 18000, '2021-03-05 11:00:00', 'online'),
('o-006', 'u-002', 'c-002', 22000, '2021-03-15 16:00:00', 'offline'),
('o-007', 'u-003', 'c-003', 27000, '2021-03-20 18:00:00', 'online');


-- expenses insertion 

insert into expenses values
('e-001', 'c-001', 'medical supplies', 5000, '2021-01-31 18:00:00'),
('e-002', 'c-001', 'staff salary', 8000, '2021-01-31 18:00:00'),
('e-003', 'c-002', 'equipment', 10000, '2021-02-28 18:00:00'),
('e-004', 'c-003', 'maintenance', 7000, '2021-02-28 18:00:00'),
('e-005', 'c-004', 'utilities', 6000, '2021-03-31 18:00:00'),
('e-006', 'c-002', 'salary', 9000, '2021-03-31 18:00:00');