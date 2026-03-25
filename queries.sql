-- SQL Queries for Customer-Product-Orders Schema

-- 1. Display all customers
SELECT * FROM Customer;

-- 2. Products with price between 5000 and 10000
SELECT product_name, category 
FROM Product
WHERE Price BETWEEN 5000 AND 10000;

-- 3. Products sorted by price descending
SELECT * FROM Product ORDER BY Price DESC;

-- 4. Aggregate orders
SELECT COUNT(*) AS total_orders,
       AVG(total_amount) AS average_amount,
       MAX(total_amount) AS highest_amount,
       MIN(total_amount) AS lowest_amount
FROM Orders;

-- 5. Orders per product
SELECT Product_id, COUNT(*) AS number_of_orders
FROM Orders
GROUP BY Product_id;

-- 6. Customers with more than 2 orders
SELECT Customer_id
FROM Orders
GROUP BY Customer_id
HAVING COUNT(*) > 2;

-- 7. Monthly orders for 2020
SELECT MONTH(OrderDate) AS month,
       COUNT(*) AS number_of_orders
FROM Orders
WHERE YEAR(OrderDate) = 2020
GROUP BY MONTH(OrderDate)
ORDER BY month;

-- 8. Orders with product and customer info
SELECT p.product_name, c.customer_Name, o.OrderDate
FROM Orders o
JOIN Product p ON o.Product_id = p.Product_id
JOIN Customer c ON o.Customer_id = c.Customer_id;

-- 9. Orders made three months ago
SELECT * 
FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH);
