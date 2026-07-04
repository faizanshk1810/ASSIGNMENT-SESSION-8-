# TASK 1 
-- Create Users Table
CREATE TABLE S8_USERS (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    city VARCHAR(50)
);

-- Insert Users
INSERT INTO S8_USERS VALUES
(101, 'Faizan', 'Ahmedabad'),
(102, 'Ayan', 'Surat'),
(103, 'Ali', 'Vadodara'),
(104, 'Rahul', 'Rajkot');

-- Create Orders Table
CREATE TABLE S8_ORDERS (
    order_id INT PRIMARY KEY,
    user_id INT,
    product VARCHAR(50),
    amount DECIMAL(10,2)
);

-- Insert Orders
INSERT INTO S8_ORDERS VALUES
(1, 101, 'Burger', 250.00),
(2, 101, 'Pizza', 500.00),
(3, 102, 'Biryani', 350.00),
(4, 103, 'Cold Drink', 100.00),
(5, 105, 'Sandwich', 200.00);

#TASK 2
SELECT U.username, O.product
FROM S8_USERS AS U
INNER JOIN S8_ORDERS AS O
ON U.user_id = O.user_id;
#TASK 3
SELECT U.username, O.product
FROM S8_USERS AS U
LEFT JOIN S8_ORDERS AS O
ON U.user_id = O.user_id;
# TASK 4 
SELECT U.username, O.product
FROM S8_USERS AS U
RIGHT JOIN S8_ORDERS AS O
ON U.user_id = O.user_id;
# TASK 5
CREATE TABLE S8_CUSTOMER_SEGMENTS (
    segment_id INT PRIMARY KEY,
    segment_name VARCHAR(50)
);
INSERT INTO S8_CUSTOMER_SEGMENTS VALUES
(1,'Gold'),
(2,'Silver'),
(3,'Bronze');
ALTER TABLE S8_USERS
ADD segment_id INT;
UPDATE S8_USERS SET segment_id = 1 WHERE user_id = 101;
UPDATE S8_USERS SET segment_id = 2 WHERE user_id = 102;
UPDATE S8_USERS SET segment_id = 3 WHERE user_id = 103;
UPDATE S8_USERS SET segment_id = 2 WHERE user_id = 104;
SELECT
    U.username,
    C.segment_name,
    SUM(O.amount) AS total_order_amount
FROM S8_USERS U
LEFT JOIN S8_CUSTOMER_SEGMENTS C
ON U.segment_id = C.segment_id
LEFT JOIN S8_ORDERS O
ON U.user_id = O.user_id
GROUP BY U.username, C.segment_name;
