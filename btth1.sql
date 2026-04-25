create database mini_mart_db;
use mini_mart_db;

create table customers (
	customer_id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(10) not null unique,
    address varchar(100) not null,
    customer_type enum ('normal', 'vuyp')
);

create table products (
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(100) not null, 
    price decimal(10,2) not null check (price >= 0),
    stock int check (stock >= 0)
);

create table orders (
	order_id int primary key auto_increment,
    customer_id int,
    foreign key (customer_id) references customers(customer_id),
    order_date date,
    status enum('completed', 'cancelled')
);

create table order_details (
	id_order_details int primary key auto_increment,
    order_id int,
    foreign key (order_id) references orders (order_id),
    product_id int,
    foreign key (product_id) references products(product_id),
    quantity int check (quantity >= 0),
    total_price decimal(10,2) not null
);

insert into customers (full_name, phone, address, customer_type)
values
	('Nguyen Van A', '0123456789', 'Ha Noi', null),
	('Tran Van B', '0123456799', 'HCM', 'normal'),
	('Nguyen Thi C', '0123453789', 'Da Nang', 'normal'),
	('Hoang Van D', '0123676789', 'Hai Phong', null),
	('Duong Thi E', '0123376789', 'Lang Son', 'vuyp'),
	('Tran Anh F', '0123456598', 'Phu Tho', 'vuyp'),
	('Tran Thi G', '0123456018', 'Ha Noi', 'normal');
    
insert into products (product_name, category, price, stock)
values 
	('iphone 15prm', 'Dien tu', 23000000, 50),
	('dep di trong nha', 'Do dung', 56000, 70),
	('dong ho deo tay', 'Trang suc', 4000000, 30),
	('nhan doi', 'Trang suc', 6000000, 15),
	('iphone 14 pr', 'Dien tu', 14000000, 42),
	('ban trai danh rang', 'Do dung', 17000, 95),
	('laptop loq 2024', 'Dien tu', 23000000, 0),
	('samsung galaxy s23ultra', 'Dien tu', 22000000, 32),
	('may say toc', 'Do dung', 150000, 64),
	('vong co', 'Trang suc', 2000000, 8);
    
insert into orders (customer_id, order_date, status)
values
	(3, '2025-12-06', 'cancelled'),
	(1, '2026-02-11', 'completed'),
	(7, '2025-08-17', 'completed'),	
	(2, '2026-04-28', 'cancelled'),
	(1, '2025-05-23', 'completed');
	
insert into order_details (order_id, product_id, quantity, total_price)
values
(1, 2, 2, 112000),  
(1, 6, 3, 51000),     
(2, 1, 1, 23000000),  
(2, 3, 1, 4000000),    
(2, 6, 2, 34000),        
(3, 4, 1, 6000000),   
(3, 10, 1, 2000000),     
(4, 5, 1, 14000000),     
(4, 8, 1, 22000000),      
(4, 9, 2, 300000),       
(5, 2, 1, 56000),         
(5, 3, 1, 4000000);  

select * from products;
select * from orders;
select * from customers;
select * from order_details;
    
update products
set stock = stock - 5
where product_id = 1;