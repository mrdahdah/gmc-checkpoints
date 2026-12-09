-- Checkpoint 1 (DQL) - schema and sample data
-- Relational model:
--   Customer (#Customer_id, customer_Name, customer_Tel)
--   Product  (#Product_id, product_name, category, Price)
--   Orders   (#Customer_id, #Product_id, OrderDate, quantity, total_amount)
-- Dialect: MySQL 8 (also loads on MariaDB).

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Customer;

CREATE TABLE Customer (
    Customer_id   INT          PRIMARY KEY,
    customer_Name VARCHAR(100) NOT NULL,
    customer_Tel  VARCHAR(20)
);

CREATE TABLE Product (
    Product_id   INT           PRIMARY KEY,
    product_name VARCHAR(100)  NOT NULL,
    category     VARCHAR(50),
    Price        DECIMAL(10,2) NOT NULL
);

CREATE TABLE Orders (
    Customer_id  INT           NOT NULL,
    Product_id   INT           NOT NULL,
    OrderDate    DATE          NOT NULL,
    quantity     INT           NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (Customer_id, Product_id, OrderDate),
    FOREIGN KEY (Customer_id) REFERENCES Customer (Customer_id),
    FOREIGN KEY (Product_id)  REFERENCES Product (Product_id)
);

INSERT INTO Customer (Customer_id, customer_Name, customer_Tel) VALUES
(1, 'Amine Trabelsi', '20111222'),
(2, 'Sara Ben Ali',   '21333444'),
(3, 'Youssef Gharbi', '22555666'),
(4, 'Leila Mansour',  '23777888'),
(5, 'Karim Jlassi',   '24999000'),   -- never orders
(6, 'Nour Hamdi',     '25123123');   -- never orders

INSERT INTO Product (Product_id, product_name, category, Price) VALUES
(101, 'Laptop Pro 15',   'Computers',   9500.00),
(102, 'Smartphone X',    'Phones',      6200.00),
(103, 'Wireless Mouse',  'Accessories',   80.00),
(104, 'Gaming Desktop',  'Computers',  12500.00),
(105, 'Tablet Air',      'Tablets',     5000.00),
(106, 'Monitor 27"',     'Accessories', 1800.00),
(107, 'Office Chair',    'Furniture',   7300.00);

INSERT INTO Orders (Customer_id, Product_id, OrderDate, quantity, total_amount) VALUES
-- 2020 orders
(1, 101, '2020-01-15', 1,  9500.00),
(1, 103, '2020-01-20', 2,   160.00),
(1, 106, '2020-03-05', 1,  1800.00),
(2, 102, '2020-02-10', 1,  6200.00),
(2, 104, '2020-03-18', 1, 12500.00),
(3, 105, '2020-03-25', 2, 10000.00),
(3, 107, '2020-07-04', 1,  7300.00),
(4, 101, '2020-12-30', 1,  9500.00),
-- 2021 order (must be excluded from the "2020" monthly count)
(2, 103, '2021-01-12', 3,   240.00),
-- relative dates so that "three months ago" always returns rows
(3, 106, DATE_SUB(CURDATE(), INTERVAL 3 MONTH), 2, 3600.00),
(4, 103, DATE_SUB(CURDATE(), INTERVAL 3 MONTH), 1,   80.00),
(1, 102, DATE_SUB(CURDATE(), INTERVAL 1 MONTH), 1, 6200.00);
