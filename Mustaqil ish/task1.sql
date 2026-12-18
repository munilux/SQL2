CREATE Orders;

use Orders;

CREATE TABLE orders(
    ->     id INT PRIMARY KEY AUTO_INCREMENT,
    ->     product VARCHAR(50),
    ->     order_year INT,
    ->     price INT
    -> );

INSERT INTO orders(product, order_year, price) VALUES
("Laptop", 2023, 1200),
("Laptop", 2023, 950),
("Laptop", 2024, 1500),
("Phone", 2023, 800),
("Phone", 2024, 900),
("Tablet", 2024, 600);

select order_year, count(product) from orders group by order_year;

select product, avg(price) as narx from orders group by product;

select * from orders where order_year = 2023;

select product, sum(price) as price from orders  group by product having price > 2000;

select product,order_year,sum(price) from orders group by product,order_year order by order_year;

