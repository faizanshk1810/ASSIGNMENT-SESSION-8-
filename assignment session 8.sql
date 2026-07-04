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
