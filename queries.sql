USE skincare_shop;

-- 1. CRUD: Insert, Update, Delete
INSERT INTO Customers (first_name, last_name, email, phone_number, skin_type, registration_date, country)
VALUES ('Sara', 'Test', 'sara.test@example.com', '+491700000000', 'Dry', '2025-09-01', 'Germany');

UPDATE Products
SET stock = stock - 2
WHERE product_id = 1;

DELETE FROM Customers
WHERE email = 'sara.test@example.com';

-- 2. Filtering, NULL check, Sorting & CASE
SELECT product_name, price, stock,
CASE
    WHEN price >= 25 THEN 'High'
    WHEN price >= 12 THEN 'Medium'
    ELSE 'Low'
END AS price_category
FROM Products
WHERE target_skin_type IN ('Dry', 'Oily')
ORDER BY price DESC;

SELECT first_name, last_name, email
FROM Customers
WHERE phone_number IS NULL;

-- 3. INNER JOIN + GROUP BY + SUM (Total spent by each customer)
SELECT c.customer_id, c.first_name, c.last_name,
       SUM(od.quantity * od.price_each) AS total_spent
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
INNER JOIN Order_Details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- 4. JOIN + GROUP BY + AVG (Average rating per product)
SELECT p.product_name, b.brand_name, ROUND(AVG(r.rating), 2) AS avg_rating, COUNT(r.review_id) AS review_count
FROM Products p
INNER JOIN Brands b ON p.brand_id = b.brand_id
INNER JOIN Reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, b.brand_name
HAVING AVG(r.rating) >= 4;

-- 5. LEFT JOIN (Find customers with NO orders)
SELECT c.customer_id, c.first_name, c.last_name
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 6. RIGHT JOIN (All orders and payment status, including unpaid orders)
SELECT o.order_id, o.order_date, o.total_amount, o.order_status, t.payment_method
FROM Transactions t
RIGHT JOIN Orders o ON t.order_id = o.order_id;

-- 7. Subquery (Products with stock below average stock)
SELECT product_name, stock
FROM Products
WHERE stock < (SELECT AVG(stock) FROM Products)
ORDER BY stock ASC;

-- 8. Stored Procedure: CheckStock
DELIMITER //
CREATE PROCEDURE CheckStock(IN prod_id INT, OUT stock_status VARCHAR(20))
BEGIN
    DECLARE stock_in INT;
    SELECT stock INTO stock_in FROM Products WHERE product_id = prod_id;
    IF stock_in > 0 THEN
        SET stock_status = 'In Stock';
    ELSE
        SET stock_status = 'Out of Stock';
    END IF;
END //
DELIMITER ;

-- Test the Stored Procedure
SET @status = '';
CALL CheckStock(1, @status);
SELECT @status AS product_1_status;

-- 9. Trigger: Log new orders automatically into Order_Log
DELIMITER //
CREATE TRIGGER log_order_insert
AFTER INSERT ON Orders
FOR EACH ROW
BEGIN
    INSERT INTO Order_Log (order_id, customer_id, order_date, total_amount)
    VALUES (NEW.order_id, NEW.customer_id, NEW.order_date, NEW.total_amount);
END //
DELIMITER ;

-- Test the Trigger
INSERT INTO Orders (customer_id, order_date, total_amount, order_status)
VALUES (1, '2025-09-10', 25.00, 'Pending');

SELECT * FROM Order_Log;
