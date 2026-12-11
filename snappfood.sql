--snappfood
CREATE DATABASE snappfood
USE snappfood
GO
CREATE table customer
(
    customercode int PRIMARY KEY IDENTITY(100,1),
    fname NVARCHAR(30),
    lname nvarchar(30),
    identifycode nvarchar(11),
    fathername NVARCHAR(30),
    citycode bigint NOT NULL,
    tel varchar(11),
    [address] NVARCHAR(40),
    email VARCHAR(20)

)
CREATE TABLE food
(
    foodcood int PRIMARY KEY IDENTITY(1,1),
    rname NVARCHAR(30),
    fname NVARCHAR(30),
    price DECIMAL(6,2),
    [address] NVARCHAR(40),
    
)
CREATE TABLE city
(
    citycode INT PRIMARY KEY NOT NULL,
    oname NVARCHAR(20) NOT NULL,
    cname NVARCHAR(20) NOT NULL,
    telcode INT NOT NULL
)
create table orders
(
    orderscode int PRIMARY KEY identity(100,1) NOT NULL,
    customercode INT,
    citycode INT,
    foodcood INT,
    orderscount INT

)
ALTER TABLE orders
ADD CONSTRAINT fk_orders_customercode
FOREIGN KEY(customercode) REFERENCES customer(customercode)
--------------------------------------
ALTER table orders
add CONSTRAINT fk_orders_foodcode
FOREIGN KEY(foodcood) REFERENCES food(foodcood)
---------------------------------------
ALTER TABLE orders
add CONSTRAINT fk_orders_citycode
FOREIGN KEY(citycode) REFERENCES city(citycode)
------------------------------------------
ALTER TABLE customer
add CONSTRAINT fk_customer_citycode
FOREIGN KEY(citycode) REFERENCES city(citycode)
------------------------------------------
ALTER table customer
alter COLUMN citycode int NOT NULL
-------------------------------------------
SELECT*FROM customer
SELECT*FROM city
SELECT*FROM food
SELECT*from orders
---------------------------------------------
INSERT into customer
VALUES('ali','rezazade','22334455667','reza','1','02133446789','valiasr','reza@gmail.com'),
('alireza','mohamadzade','22334455634','mohamad','2','02133446789','kargar','mmnn@gmail.com'),
('mohsen','amini','22334455690','mansor','3','02188976543','fatemi','mkkl@gmail.com'),
('alimohamad','','22334455667','manochehr','4','02144567890','iranshaher','yuio@gmail.com'),
('amir','amiri','22334455456','reza','5','02133456789','valiasr','reza@gmail.com'),
('sadegh','rezazade','22334455668','amin','6','02133456789','najafabad','hjkza@gmail.com'),
('bahman','mohamadi','22334455669','amir','7','02133456789','valiasr','reza@gmail.com')
----------------------------------------------
INSERT into city
VALUES(1,'tehran','tehran',021),
(2,'mashhad','khorasan',051),
(3,'esfehan','esfehan',031),
(4,'shiraz','fars',071),
(5,'tabriz','azarbaygan',041),
(6,'ahvaz','khozestan',061),
(7,'rasht','gilan',013)
------------------------------------------------
INSERT INTO food (rname, fname, price, [address])
VALUES
('Pizza House', 'Margherita Pizza', 2850.00, 'Valiasr'),
('Burger Land', 'Cheese Burger', 1950.00, 'Tajrish'),
('Hot Dog City', 'Special Hot Dog', 1650.00, 'Sadeghieh'),
('Kebab House', 'Koobideh Kebab', 2400.00, 'Azadi'),
('Fried Chicken', 'Chicken Bucket', 2200.00, 'Narmak'),
('Pasta Time', 'Chicken Alfredo', 2600.00, 'Jordan'),
('Sandwich Bar', 'Bandari Sandwich', 1450.00, 'Haft Tir');
----------------------------------------------------
INSERT INTO orders (customercode,citycode,foodcood,orderscount)
VALUES
(102,1,3,10),
(105,2,4,10),
(106,3,5,11),
(107,4,6,12),
(108,5,7,6),
(109,6,8,8),
(110,7,9,4)
-------------------------------------------------------------
UPDATE customer
set fname='sahar'
where customercode=102

UPDATE customer
set fname='sara',lname='ghafari',identifycode=0251173704
WHERE customercode=110

UPDATE customer
set fname=
case
    WHEN customercode=107 then 'sara'
    when customercode=104 then 'zahra'
    when customercode=105 then 'erfan'
        end,
    tel=case
    when customercode=108 then '02133445667'
    end
where customercode in (108,104,105,107)

UPDATE food
set rname=
case
        when foodcood=3 then 'shila'
        when foodcood=4 then 'sib360'
        when foodcood=5 then 'sib360'
        else rname
        END,
    fname=case
        when foodcood=6 THEN 'pasta' 
        when foodcood=7 then 'ghorme'
        else fname
        END
WHERE foodcood in (3,4,5,6,7)   

EXEC sp_rename 'food.foodcood','foodcode','column'
select*from food

update food
set rname='hotfood'
WHERE foodcode in (3,4,5)


UPDATE customer
set fname='karim'
where customercode in 
(
    select customercode
    from customer
    WHERE fname='sara'
)


UPDATE customer
set lname='ahmadi'
where customercode in 
(
    select customercode
    from customer
    WHERE fname='sahar'
)

select fname ,COUNT(*) as 'firstname'
from customer
GROUP BY fname 
ORDER BY  fname ASC;

select cname , count(*) as 'cityname'
from city
GROUP BY cname
ORDER BY cname DESC;

select fname , rname,count(*)AS 'count',
sum(price) as 'sum',
AVG(price) as 'avg',
max(price) as 'max',
min(price) as 'min'
from food
GROUP BY fname , rname
ORDER BY fname ASC;

select fname,lname,citycode,count(*)AS 'count',
SUM(citycode) AS 'sum citycode',AVG(citycode) as 'avg citycode',max(citycode) as 'max city code',MIN(citycode) as 'min citycode'
from customer
GROUP BY fname,lname,citycode
ORDER BY fname


SELECT fname,lname,COUNT(fname) as 'firstname',COUNT(lname) AS 'lastname'
from customer
GROUP BY fname,lname
ORDER BY fname
--------------------
select *
from customer as c
INNER JOIN city as City
ON
c.citycode=city.citycode

select c.fname,
        c.fathername,
        c.lname,
        c.identifycode,
        city.cname
from customer as c
INNER JOIN city as City
ON
c.citycode=city.citycode
GROUP BY c.fname ,c.fathername,
        c.lname,
        c.identifycode,
        city.cname
ORDER BY c.fname ASC 

UPDATE customer
SET fname='mojtaba',lname=''
WHERE fathername='manochehr'
----------------------------
SELECT c.fname,
        c.lname,
        c.email,
        ISNULL(o.orderscode ,'wh') as telcode
from customer as c
RIGHT JOIN orders as o
ON
c.customercode=o.orderscode
-------------------------------------
SELECT c.fname,
        c.lname,
        c.email,
        city.cname
FROM customer as C
LEFT JOIN city as City
ON
c.citycode=city.citycode
GROUP BY c.fname,
        c.lname,
        c.email,
        city.cname
ORDER BY c.fname DESC

--self join
SELECT c.fname,
        cu.fathername
from customer as cu
LEFT JOIN customer as c 
ON
cu.customercode=c.customercode
--cross join
select 
        c.fname,
        city.cname
from city as City
CROSS JOIN customer as c
------------------------
SELECT c.fname as firstname,
        c.lname as lastname,
        f.fname as foodname
FROM customer as C
INNER JOIN orders as O
 ON
 c.customercode=o.customercode
INNER JOIN food as f 
ON
f.foodcode=o.foodcode
-------------------------
EXEC sp_rename 'orders.foodcood','foodcode', 'column'
---------------------------------------------------
select fname,lname,tel from customer
where customercode in(
    select customercode
    from orders
)
-------------
select fname,lname,tel from customer c
where EXISTS(
select *
FROM orders O
WHERE o.customercode=c.customercode
)
--------------
SELECT fname ,lname,tel from customer C
where not exists(
    select*
    from orders o
    WHERE c.customercode=o.customercode
)
---------------------------------------












