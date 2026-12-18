create database transport_routes_db;

use transport_routes_db;

CREATE TABLE routes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    route_number VARCHAR(20) NOT NULL,
    start_point VARCHAR(100) NOT NULL,
    end_point VARCHAR(100) NOT NULL,
    duration_min INT NOT NULL,
    distance_km DECIMAL(6, 2) NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL,
    bus_type VARCHAR(50) NOT NULL
);

INSERT INTO routes (route_number, start_point, end_point, duration_min, distance_km, ticket_price, bus_type) VALUES
('101', 'Toshkent', 'Samarqand', 240, 300.50, 65000.00, 'Yutong'),
('102', 'Toshkent', 'Buxoro', 420, 560.00, 110000.00, 'MAN'),
('103', 'Buxoro', 'Xiva', 360, 440.00, 95000.00, 'Yutong'),
('104', 'Samarqand', 'Qarshi', 150, 140.20, 40000.00, 'Isuzu'),
('105', 'Toshkent', 'Farg''ona', 270, 320.00, 75000.00, 'MAN'),
('106', 'Toshkent', 'Andijon', 300, 360.00, 80000.00, 'Yutong'),
('107', 'Navoiy', 'Buxoro', 90, 95.50, 25000.00, 'Isuzu'),
('108', 'Toshkent', 'Termiz', 540, 680.00, 130000.00, 'MAN'),
('109', 'Nukus', 'Urganch', 180, 165.00, 45000.00, 'Isuzu'),
('110', 'Samarqand', 'Jizzax', 95, 100.00, 30000.00, 'Isuzu'),
('111', 'Toshkent', 'Namangan', 260, 305.00, 70000.00, 'Yutong'),
('112', 'Buxoro', 'Qarshi', 160, 175.00, 45000.00, 'MAN');

select * from routes order by ticket_price;

select * from routes order by distance_km desc limit 3;

select * from routes where bus_type = 'MAN' and duration_min > 30;

SELECT bus_type, avg(ticket_price) AS count FROM routes GROUP BY bus_type;

