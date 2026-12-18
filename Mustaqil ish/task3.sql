CREATE TABLE income_stats(
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO income_stats(employee, department, salary) VALUES
("Ali", "IT", 1200),
("Vali", "IT", 1500),
("Ulugbek", "IT", 1100),
("Madina", "HR", 800),
("Gulnoza", "HR", 900),
("Sardor", "Finance", 1600);

select department,max(salary) from income_stats group by department;

select department,avg(salary) as ortacha from income_stats group by department having ortacha > 1000;

select * from income_stats where department = 'IT';

select department,count(employee) from income_stats group by department;

select sum(salary) from income_stats where department = 'HR';