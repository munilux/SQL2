CREATE TABLE city_sales(
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(50),
    product VARCHAR(50),
    amount INT
);

INSERT INTO city_sales(city, product, amount) VALUES
("Tashkent", "TV", 400),
("Tashkent", "TV", 700),
("Tashkent", "Phone", 500),
("Samarkand", "Phone", 600),
("Samarkand", "Laptop", 1500),
("Bukhara", "TV", 300);

 select city, sum(amount) from city_sales group by city;

 select * from city_sales where product = 'TV';

 select city, sum(amount) from city_sales group by city having  sum(amount)> 1000;

 select count(*) from city_sales where product = 'TV';

 select city, count(product) from city_sales group by city having count(product) >1;
 