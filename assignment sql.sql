use my_database
create table passengers (
passenger_id int primary key auto_increment,
names varchar(20),
train varchar(10)
);

create table train (
train_id int primary key ,
passenger_id int ,
sources varchar (10),
destination varchar(20),
stops varchar(20),
foreign key (passenger_id) references passengers (passenger_id)

);
create table booking(
passenger_id int ,
train_id int ,
status varchar(20),
foreign key (passenger_id) references passengers (passenger_id),
foreign key (train_id) references train(train_id)

);

create table stops(
passenger_id int,
train_id int ,
stops varchar(20)
);

insert into passengers(names,train)
values 
('aarav','vande_bht'),
('mohit','india_xprs'),
('rohot','vande_bht'),
('ram','danube'),
('virat','india_xprs');

insert into train (passenger_id,train_id,sources, destination,stops)
values
(1,3,'delhi','goa','mp'),
(2,1,'chandigarh','delhi','gurgoan'),
(3,1,'goa','chandiagrh','delhi'),
(4,2,'shimala','kerala','delhi'),
(5,1,'delhi','kerla','goa');

insert into booking(passenger_id,train_id,status)
values 
(1,1,'booked'),
(3,1,'booked'),
(null,4,'no_bookings'),
(3,1,'booked'),
(null,2,'no_booking');

insert into stops(passenger_id,train_id,stopss)
values 
(1,2,'delhi'),
(2,2,'gurgoan'),
(2,1,'delhi');

-- query 1
select p names ,t source,t destination 
from passengers p
 join train
 on p.passenger_id = t.passenger_id;
 -- query 2
 select p train ,b booking
 from passengers
 join booking 
 on p.passengeer_id = b.booking_id;
 
 -- query 4
 
 select p train ,b booking
 from passengers
 join booking 
 on p.passengeer_id = b.booking_id
 where status =' no_booking';
 
 -- query 5
 
 
 
 
 







