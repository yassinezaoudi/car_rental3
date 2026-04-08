-- Пользователи (10+)
INSERT INTO users (login, first_name, last_name, email, password_hash) VALUES
('john_doe', 'John', 'Doe', 'john@example.com', 'hash1'),
('jane_smith', 'Jane', 'Smith', 'jane@example.com', 'hash2'),
('bob_johnson', 'Bob', 'Johnson', 'bob@example.com', 'hash3'),
('alice_williams', 'Alice', 'Williams', 'alice@example.com', 'hash4'),
('charlie_brown', 'Charlie', 'Brown', 'charlie@example.com', 'hash5'),
('diana_prince', 'Diana', 'Prince', 'diana@example.com', 'hash6'),
('edward_norton', 'Edward', 'Norton', 'edward@example.com', 'hash7'),
('fiona_green', 'Fiona', 'Green', 'fiona@example.com', 'hash8'),
('george_king', 'George', 'King', 'george@example.com', 'hash9'),
('helen_clark', 'Helen', 'Clark', 'helen@example.com', 'hash10');

-- Автомобили (10+)
INSERT INTO cars (brand, model, year, class, license_plate, daily_rate, status) VALUES
('Toyota', 'Camry', 2022, 'Midsize', 'ABC123', 45.00, 'available'),
('Honda', 'Civic', 2023, 'Compact', 'DEF456', 40.00, 'available'),
('Ford', 'Mustang', 2021, 'Sports', 'GHI789', 90.00, 'rented'),
('Chevrolet', 'Malibu', 2020, 'Midsize', 'JKL012', 48.00, 'maintenance'),
('Nissan', 'Altima', 2022, 'Midsize', 'MNO345', 47.00, 'available'),
('Tesla', 'Model 3', 2023, 'Electric', 'PQR678', 120.00, 'available'),
('BMW', 'X5', 2022, 'SUV', 'STU901', 150.00, 'available'),
('Mercedes', 'C-Class', 2021, 'Luxury', 'VWX234', 130.00, 'rented'),
('Audi', 'A4', 2022, 'Luxury', 'YZA567', 125.00, 'available'),
('Hyundai', 'Elantra', 2023, 'Compact', 'BCD890', 38.00, 'available');

-- Аренды (10+)
INSERT INTO rentals (user_id, car_id, start_date, end_date, total_cost, status) VALUES
(1, 1, '2025-04-01 10:00:00+00', '2025-04-05 10:00:00+00', 180.00, 'completed'),
(2, 3, '2025-04-10 09:00:00+00', NULL, NULL, 'active'),
(3, 2, '2025-03-20 08:00:00+00', '2025-03-22 08:00:00+00', 80.00, 'completed'),
(4, 8, '2025-04-12 14:00:00+00', NULL, NULL, 'active'),
(5, 5, '2025-04-05 12:00:00+00', '2025-04-07 12:00:00+00', 94.00, 'completed'),
(1, 7, '2025-04-15 09:30:00+00', NULL, NULL, 'active'),
(6, 10, '2025-04-02 11:00:00+00', '2025-04-04 11:00:00+00', 76.00, 'completed'),
(7, 6, '2025-04-18 10:00:00+00', NULL, NULL, 'active'),
(8, 4, '2025-03-25 13:00:00+00', '2025-03-27 13:00:00+00', 96.00, 'completed'),
(9, 9, '2025-04-20 08:00:00+00', NULL, NULL, 'active');