CREATE TABLE transactions(
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(50),
    category VARCHAR(50),
    amount INT
);

INSERT INTO transactions(user_name, category, amount) VALUES
("Aziz", "Food", 50),
("Aziz", "Food", 30),
("Aziz", "Tech", 400),
("Dilshod", "Food", 20),
("Dilshod", "Travel", 200),
("Shoxrux", "Tech", 900);

select user_name, sum(amount) from transactions group by user_name;

select * from transactions where  category = 'Tech';

select user_name,max(amount) from transactions group by user_name;

select user_name,sum(amount) from transactions group by user_name having sum(amount) > 300;

select user_name,count(DISTINCT category) from transactions group by user_name having count(DISTINCT category) > 1;