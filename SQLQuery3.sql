CREATE DATABASE food_delivery;
USE food_delivery;
GO

CREATE TABLE customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(30),
    is_pro BIT -- 0 normal 1 pro
    );

CREATE TABLE restaurants (
    restaurant_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50),
    cuisine VARCHAR(30),
    city VARCHAR(30),
    is_open BIT  -- 0 closed 1 open
);


CREATE TABLE riders (
    rider_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(30),
    status VARCHAR(15),
    rating DECIMAL(2,1)
);

CREATE TABLE orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES customers(customer_id),
    restaurant_id INT FOREIGN KEY REFERENCES restaurants(restaurant_id),
    rider_id INT FOREIGN KEY REFERENCES riders(rider_id),
    order_time DATETIME DEFAULT GETDATE(),
    delivery_time DATETIME NULL,
    amount INT,
    delivery_fee INT,
    status VARCHAR(15) 
);
GO

SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM riders;
SELECT * FROM orders;

INSERT INTO customers (name, city, is_pro) VALUES
('Aarav', 'Bengaluru', 1),
('Diya', 'Bengaluru', 0),
('Rohan', 'Mumbai', 1),
('Sneha', 'Bengaluru', 0);

INSERT INTO restaurants (name, cuisine, city, is_open) VALUES
('Meghanas Biryani', 'Biryani', 'Bengaluru', 1),
('Truffles', 'Burgers', 'Bengaluru', 1),
('Brick Oven', 'Italian', 'Bengaluru', 1),
('Wok', 'Chinese', 'Mumbai', 1),
('Glens', 'Italian', 'Bengaluru', 0);

INSERT INTO riders (name, city, status, rating) VALUES
('Vikram', 'Bengaluru', 'FREE', 4.9),
('Karthik', 'Bengaluru', 'FREE', 4.6),
('Suresh', 'Bengaluru', 'BUSY', 4.8),
('Imran', 'Mumbai', 'FREE', 4.7);

INSERT INTO orders (customer_id, restaurant_id, rider_id, order_time, delivery_time, amount, delivery_fee, status) VALUES
(1, 1, 1, '2026-12-01 13:00:00', '2026-12-01 13:30:00', 350, 0,  'DELIVERED'), 
(2, 1, 2, '2026-12-01 20:00:00', '2026-12-01 20:55:00', 400, 40, 'DELIVERED'),
(4, 2, 1, '2026-12-02 19:15:00', '2026-12-02 19:45:00', 280, 40, 'DELIVERED'),
(1, 3, 2, '2026-12-02 20:10:00', '2026-12-02 20:50:00', 500, 0,  'DELIVERED'),
(3, 4, 4, '2026-12-02 21:00:00', '2026-12-02 21:35:00', 300, 0,  'DELIVERED');
GO

SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM riders;
SELECT * FROM orders;

--available rider

SELECT rider_id, name, city, rating
FROM riders
WHERE city = 'Bengaluru' 
  AND status = 'FREE'
ORDER BY rating DESC;

--top delivery agent (group by + having)

 SELECT 
    rd.name AS rider_name,
    rd.city,
    rd.rating,
    COUNT(o.order_id) AS completed_orders
FROM riders rd
JOIN orders o ON rd.rider_id = o.rider_id
WHERE o.status = 'DELIVERED'
GROUP BY rd.name, rd.city, rd.rating
HAVING COUNT(o.order_id) >= 2;

