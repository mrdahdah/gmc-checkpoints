-- Checkpoint 1 (DQL) - queries
-- Tables: Customer, Product, Orders (see schema.sql). Dialect: MySQL 8.

-- 1. Display all the data of customers
SELECT *
FROM Customer;

-- 2. Display the product_name and category of products whose price
--    is between 5000 and 10000
SELECT product_name, category
FROM Product
WHERE Price BETWEEN 5000 AND 10000;

-- 3. Display all the data of products sorted in descending order of price
SELECT *
FROM Product
ORDER BY Price DESC;

-- 4a. Display the total number of orders, the average amount,
--     the highest total amount and the lowest total amount
SELECT COUNT(*)          AS total_orders,
       AVG(total_amount) AS average_amount,
       MAX(total_amount) AS highest_total_amount,
       MIN(total_amount) AS lowest_total_amount
FROM Orders;

-- 4b. For each product_id, display the number of orders
SELECT Product_id, COUNT(*) AS number_of_orders
FROM Orders
GROUP BY Product_id;

-- 5. Display the Customer_id which has more than 2 orders
SELECT Customer_id, COUNT(*) AS number_of_orders
FROM Orders
GROUP BY Customer_id
HAVING COUNT(*) > 2;

-- 6. For each month of the year 2020, display the number of orders
SELECT MONTH(OrderDate) AS order_month, COUNT(*) AS number_of_orders
FROM Orders
WHERE YEAR(OrderDate) = 2020
GROUP BY MONTH(OrderDate)
ORDER BY order_month;

-- 7. For each order, display the product_name, the customer_name
--    and the date of the order
SELECT p.product_name, c.customer_Name, o.OrderDate
FROM Orders o
JOIN Product  p ON p.Product_id  = o.Product_id
JOIN Customer c ON c.Customer_id = o.Customer_id;

-- 8. Display all the orders made three months ago
--    (orders placed during the calendar month that was three months ago)
SELECT *
FROM Orders
WHERE YEAR(OrderDate)  = YEAR(DATE_SUB(CURDATE(), INTERVAL 3 MONTH))
  AND MONTH(OrderDate) = MONTH(DATE_SUB(CURDATE(), INTERVAL 3 MONTH));
-- Alternative reading ("during the last three months"):
-- SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH);

-- 9. Display the customers (Customer_id) who have never ordered a product
SELECT c.Customer_id
FROM Customer c
LEFT JOIN Orders o ON o.Customer_id = c.Customer_id
WHERE o.Customer_id IS NULL;
