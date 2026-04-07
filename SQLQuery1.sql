--1
Create database online_store;
--2
use online_store;
--3 and 4
CREATE TABLE users (
	    id INT PRIMARY KEY,
		Name VARCHAR(255) NOT NULL,
		Email VARCHAR(255) NOT NULL UNIQUE,	
);
--5 and 6
CREATE TABLE products (
		id INT PRIMARY KEY,
		Name VARCHAR(255) NOT NULL,
		Description TEXT,
		Price DECIMAL(10, 2) NOT NULL
		FOREIGN KEY (id) REFERENCES users(id) 
);

Alter table products
 ADD  dataofProudect date not null;
  
--7 and 8 
CREATE TABLE orders (
--9
     ordersData date not null default getdate(),
	 id INT PRIMARY KEY,
	 user_id INT,
);

--10 skip--

--11
create table categories(
	id int primary key,
	name varchar(255) not null,
	Product_id int,
	FOREIGN KEY (Product_id) REFERENCES products(id)
);	

--12

create table employees(
	id int primary key,
	name varchar(255) not null,
	email varchar(255) not null unique,
	manger varchar(255) not null
);

--13

Alter table employees 
add phone int not null;

--12 and 13 
Alter table employees
drop column phone;

--14
alter table employees
alter column name varchar(300) not null;

--15
create table Customers (
	id int primary key,
	name varchar(255)  not null,
	email varchar(255) not null unique,
	phone int not null
);

--16
create table payments  (
      id int primary key,
	  productPayments int ,
	  foreign key (productPayments)  REFERENCES products(id)
);

--17

create table Students (
	id int  primary key ,
	name varchar(255) unique,
	);

--18

Create table Course(
id int primary key , 
title varchar(255) 
)

--19

create table StudentsCourse(
IdStudents int ,
IdCourse  int , 
foreign key (IdStudents) references Students(id),
foreign key (IdCourse) references Course(id)
);

--20

create table Stores(
   id int primary key,
   logs varchar(255) not null,
   time timestamp not null default getdate()
);

--21

Truncate table Stores;

--22

delete  Stores;

--23

drop table Stores;

--24

create table yousef(
id int primary key identity(1,1),
)

--25

create table yousef2(
id int  not null  , -- required = not null
name varchar (255),
)

--26
create table book(
id int primary key identity(1,1),
title varchar(255) not null,
price decimal(10,2) default 0.00,
dates date default getdate()
);

--27

create table authors(
id int primary key identity(1,1),
name varchar(255) not null,
);

create table bookAuthors(
idbook int primary key identity(1,1),
idAuthor int,
foreign key (idbook) references book(id),
foreign key (idAuthor) references authors(id)
);

--28

create table StoresId(
id int primary key ,
)

--29

create table empCompany(
id int primary key identity(1,1),
name varchar(255) not null,
email varchar(255) not null unique,
salary decimal(10,2) default 0.00,
dateHir date  default getdate()
);

alter table empCompany
add names text not null;
--30

create table forUpdate(
id int primary key identity(1,1),
name varchar(255) not null,
);

alter table forUpdate
add unique(name);











