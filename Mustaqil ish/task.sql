CREATE DATABASE Maxsulot;

use maxsulot

create table sales_basic(
    -> id int primary key auto_increment,
    -> product varchar(50),
    -> quantity int,
    -> price int
    -> );

INSERT INTO sales_basic(product, quantity, price) VALUES
    -> ("Apple", 5, 3000),
    -> ("Apple", 2, 3000),
    -> ("Banana", 10, 2000),
    -> ("Banana", 3, 2000),
    -> ("Orange", 7, 2500),
    -> ("Orange", 4, 2500);

SELECT product, sum(quantity) FROM sales_basic GROUP BY product;

SELECT product, count(quantity) FROM sales_basic GROUP BY product;

SELECT product, AVG(price) FROM sales_basic GROUP BY product;

SELECT product, quantity FROM sales_basic having quantity >5;

SELECT product, sum(quantity) as quantity FROM sales_basic GROUP BY product having quantity >6;

