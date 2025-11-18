create database online_shoping;
use online_shoping;

               -- customer
               
create table customer( customer_id int primary key auto_increment,c_name varchar(100),email varchar(150) unique,phone varchar(20),address varchar(255),
city varchar(100),country varchar(100));   
insert into customer(c_name,email,phone,address,city,country)values
("praveen","praveen@gmail.com","8734671250","abc,road","salem","india"),
("suresh","sureshkrishna2023@gmail.com","7539945993","290,anna nagar","erode","india"),  
("seeni","seeni@gmail.com","9472815323","rrr nagar","Erode","India"),
("ravi","ravi@gmail.com", "9876501234","kk,street", "London", "UK"), 
("John","john@gmail.com", "9876543210","abc,rod","New York", "USA"),
("mugunthan","mugunthan@gmail.com",8390452198,"b nager","salem","india"); 

select * from customer;

                -- product
                
create table Products (product_id int primary key auto_increment,product_name varchar(150) not null,price decimal(10,2) not null,
stock_quantity int);                
insert into Products(product_name,price,stock_quantity)values
("Laptop",75000.00, 10),
("Smartphone",65000.00, 15),
("Headphones",20000.00, 25);

select * from Products;

             -- orders
             
create table Orders (order_id int primary key auto_increment,customer_id int,order_date datetime default current_timestamp,
total_amount decimal(10,2),foreign key (customer_id) references customer(customer_id));
insert into Orders (customer_id,total_amount)values
(1, 95000.00),
(2, 65000.00),
(4, 20000.00);
select * from Orders;

            -- orderdetails
            
create table OrderDetails (order_detail_id int primary key auto_increment,order_id int,product_id int,quantity int not null,price decimal(10,2) not null,
foreign key  (order_id) references Orders(order_id),foreign key (product_id) references Products(product_id)); 
          
insert into OrderDetails(order_id,product_id,quantity,price)values
(1, 1, 1, 75000.00),
(1, 3, 1, 20000.00),
(2, 2, 1, 65000.00);
select * from OrderDetails;

             -- payments
             
create table Payments (payment_id int primary key auto_increment,order_id int,payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,payment_method varchar(50),
payment_status varchar(50) default 'Completed',amount decimal(10,2),foreign key (order_id) references Orders(order_id));   
   
INSERT INTO Payments (order_id, payment_method, payment_status, amount)
VALUES
(1, "Credit Card", "Completed", 95000.00),
(2, "PayPal", "Pending", 65000.00);
select * from Payments;

insert into Products values(4,"mobile",20000.00,20);
select * from customer where c_name like 's%';           --  like
select count(*) from customer;                           -- count
select max(price) from Products;                         -- max
select min(price) from Products;                          -- min
select sum(price) from Products;                          -- sum
select avg(total_amount) from Orders;                     --  avg
select * from customer order by c_name asc;
select * from Products order by price desc;
select * from Products where price<=20000;
alter table customer                                             -- rename
rename column c_name TO customer_name;
select distinct customer_name
from customer;
select * from Products
where price between 20000 and 65000;                          -- between
select ucase(customer_name)customer_name
from customer;                                                   -- ucase

                                      -- inner join
                                      
select customer.customer_id,customer.customer_name, Orders.order_id,Orders.total_amount
from customer
inner join Orders
on Orders.order_id=customer.customer_id
order by customer.customer_id;

select Products.product_id,Products.product_name,OrderDetails.order_detail_id,OrderDetails.price
from Products
inner join OrderDetails
on Products.product_id=OrderDetails.order_detail_id
order by Products.product_id;

select Orders.order_id,Payments.payment_id,Payments.payment_status
from Payments
inner join Orders
on Orders.order_id=Payments.payment_id
order by Orders.order_id;

           -- left join
           
select Products.product_id,Products.product_name,Products.price,Products.stock_quantity,OrderDetails.order_detail_id
from OrderDetails
left join Products
on Products.product_id=OrderDetails.order_detail_id
order by OrderDetails.order_detail_id;

           -- right join
           
select Orders.order_id,Payments.payment_id,Payments.payment_status,Payments.payment_date,Payments.payment_method,Payments.payment_status,Payments.amount
from Orders
right join Payments
on Orders.order_id=Payments.payment_id
order by Payments.payment_id;

			-- cross join
select customer.customer_id,customer.customer_name,customer.phone,Orders.order_id
from customer
cross join Orders;