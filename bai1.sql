DROP DATABASE bai1_db;

CREATE DATABASE bai1_db;

USE bai1_db;

CREATE TABLE Bookings(
	revenue_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100),
    total_price DECIMAL(12,2),
    status VARCHAR(100)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Đà Nẵng', 2000000000, 'completed'),
('Đà Nẵng', 3000000000, 'completed'),
('Đà Nẵng', 500000000, 'cancelled'),

('Nha Trang', 1000000000, 'completed'),
('Nha Trang', 2000000000, 'completed'),

('Hà Nội', 4000000000, 'completed'),
('Hà Nội', 1000000000, 'pending'),

('TP.HCM', 3500000000, 'completed'),
('TP.HCM', 1500000000, 'completed'),
('TP.HCM', 500000000, 'cancelled');

SELECT city, SUM(total_price) AS revenue FROM Bookings
WHERE status = 'completed' 
GROUP BY city
HAVING SUM(total_price) > 0;
