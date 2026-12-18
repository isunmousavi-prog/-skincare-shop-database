USE skincare_shop;

INSERT INTO Brands (brand_name, country) VALUES
('The Ordinary', 'Canada'),
('CeraVe', 'USA'),
('La Roche-Posay', 'France'),
('COSRX', 'South Korea'),
('Paula''s Choice', 'USA');

INSERT INTO Categories (category_name, description) VALUES
('Cleanser', 'Facial washes and makeup removers to clean the skin'),
('Serum', 'Concentrated treatments targeting specific skin concerns'),
('Moisturizer', 'Creams and lotions to hydrate and protect the skin barrier'),
('Sunscreen', 'Broad-spectrum UV protection for daily use'),
('Exfoliant', 'Chemical exfoliants like AHA and BHA for smoother skin');

INSERT INTO Customers (first_name, last_name, email, phone_number, skin_type, registration_date, country) VALUES
('Anna', 'Mueller', 'anna.m@example.com', '+491701112233', 'Dry', '2025-01-10', 'Germany'),
('Sara', 'Rezai', 'sara.r@example.com', '+491702223344', 'Oily', '2025-02-14', 'Germany'),
('Lukas', 'Weber', 'lukas.w@example.com', '+491703334455', 'Combination', '2025-03-05', 'Austria'),
('Mina', 'Karimi', 'mina.k@example.com', '+36201234567', 'Sensitive', '2025-04-20', 'Hungary'),
('Emma', 'Schmidt', 'emma.s@example.com', NULL, 'Normal', '2025-05-12', 'Germany'),
('David', 'Kovacs', 'david.k@example.com', '+36209876543', 'Oily', '2025-06-01', 'Hungary');

INSERT INTO Products (product_name, brand_id, category_id, price, stock, target_skin_type, key_ingredient) VALUES
('Niacinamide 10% + Zinc 1%', 1, 2, 6.50, 50, 'Oily', 'Niacinamide'),
('Retinol 0.5% in Squalane', 1, 2, 9.20, 30, 'All', 'Retinol'),
('AHA 30% + BHA 2% Peeling Solution', 1, 5, 9.80, 15, 'Combination', 'Glycolic Acid'),
('Hydrating Facial Cleanser', 2, 1, 13.50, 40, 'Dry', 'Ceramides'),
('Moisturizing Cream', 2, 3, 15.90, 35, 'Dry', 'Hyaluronic Acid'),
('Anthelios UV Mune 400 SPF50+', 3, 4, 21.00, 25, 'Sensitive', 'Mexoryl 400'),
('Cicaplast Baume B5+', 3, 3, 12.40, 20, 'Sensitive', 'Panthenol'),
('Snail 96 Mucin Power Essence', 4, 2, 22.50, 18, 'Dry', 'Snail Mucin'),
('Low pH Good Morning Gel Cleanser', 4, 1, 11.90, 45, 'Oily', 'Tea Tree Oil'),
('2% BHA Liquid Exfoliant', 5, 5, 39.00, 8, 'Oily', 'Salicylic Acid');

INSERT INTO Orders (customer_id, order_date, total_amount, order_status) VALUES
(1, '2025-07-01', 29.40, 'Delivered'),
(2, '2025-07-05', 50.90, 'Delivered'),
(3, '2025-07-10', 19.00, 'Shipped'),
(4, '2025-07-12', 33.40, 'Delivered'),
(1, '2025-08-01', 22.50, 'Pending'),
(2, '2025-08-03', 11.90, 'Canceled');

INSERT INTO Order_Details (order_id, product_id, quantity, price_each) VALUES
(1, 4, 1, 13.50),
(1, 5, 1, 15.90),
(2, 10, 1, 39.00),
(2, 9, 1, 11.90),
(3, 2, 1, 9.20),
(3, 3, 1, 9.80),
(4, 6, 1, 21.00),
(4, 7, 1, 12.40),
(5, 8, 1, 22.50),
(6, 9, 1, 11.90);

INSERT INTO Transactions (order_id, transaction_date, payment_method, amount) VALUES
(1, '2025-07-01', 'Credit Card', 29.40),
(2, '2025-07-05', 'PayPal', 50.90),
(3, '2025-07-10', 'Credit Card', 19.00),
(4, '2025-07-12', 'Apple Pay', 33.40);

INSERT INTO Reviews (customer_id, product_id, rating, comment, review_date) VALUES
(1, 4, 5, 'Very gentle and hydrating for dry skin.', '2025-07-10'),
(1, 5, 4, 'Great moisturizer for winter.', '2025-07-11'),
(2, 10, 5, 'Cleared my pores in two weeks!', '2025-07-15'),
(3, 2, 4, 'Effective retinol, start slowly.', '2025-07-20'),
(4, 6, 5, 'Best sunscreen, no white cast.', '2025-07-22');
