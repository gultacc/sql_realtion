create table country (
id int primary key identity (1,1),
[name] nvarchar(20) not null );


create table city (
id int primary key identity (1,1),
[name] nvarchar(20) not null,
countryid int foreign key references country(id)
);

create table customer(
id int primary key identity (1,1),
[name] nvarchar(20) not null,
email varchar(20) unique ,
phone varchar (10),
cityid int foreign key references city(id)
);

create table orders (
id int primary key identity (1,1),
orderdate datetime not null,
status int ,
customerid int foreign key references customer(id) 

);


create table categories (
id int primary key identity (1,1),
name varchar (20) ,
description varchar (20));

create table products (
id int primary key identity (1,1),
[name] nvarchar(20) not null ,
[description] varchar (10) ,
price decimal not null ,
categoriesid int foreign key references Categories(id)
);


create table orderitems (
id int primary key identity (1,1),
quantity int not null ,
unitprice int ,
ordersid int foreign key references orders(id),
productid int foreign key references products(id)
);

create table suppliers (
id int primary key identity (1,1),
name varchar (20) not null ,
contactinfo varchar(20) );

create table productsuppliers (
id int primary key identity (1,1),
productsid int foreign key references products(id),
suppliersid int foreign key references suppliers(id)

);
