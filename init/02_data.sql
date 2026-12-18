-- 02_data.sql
-- Synthetic test data for AutoGalleryDB

USE AutoGalleryDB;

-- 1. Cars (8 cars: 5 Available, 3 Sold)
INSERT INTO Cars (car_id, brand, model, model_year, fuel_type, transmission, body_type, mileage, purchase_price, purchase_date, asking_price, status) VALUES
(1, 'BMW', '520', 2010, 'Petrol', 'Automatic', 'Sedan', 180000, 115000, '2026-09-10', 145000, 'Available'),
(2, 'Volvo', 'XC60', 2019, 'Diesel', 'Automatic', 'SUV', 95000, 240000, '2026-09-15', 289000, 'Sold'),
(3, 'Volkswagen', 'Golf', 2018, 'Petrol', 'Manual', 'Hatchback', 72000, 125000, '2026-10-02', 152000, 'Sold'),
(4, 'Audi', 'A4', 2020, 'Diesel', 'Automatic', 'Sedan', 64000, 220000, '2026-10-18', 265000, 'Available'),
(5, 'Tesla', 'Model 3', 2021, 'Electric', 'Automatic', 'Sedan', 41000, 275000, '2026-11-01', 320000, 'Sold'),
(6, 'Toyota', 'Corolla', 2017, 'Hybrid', 'Automatic', 'Hatchback', 110000, 118000, '2026-11-12', 142000, 'Available'),
(7, 'Mercedes-Benz', 'C200', 2016, 'Diesel', 'Automatic', 'Sedan', 135000, 160000, '2026-11-20', 195000, 'Available'),
(8, 'Ford', 'Focus', 2015, 'Petrol', 'Manual', 'Hatchback', 148000, 72000, '2026-12-01', 94000, 'Available');

-- 2. Customers (5 customers; customers 4 & 5 have no purchases yet)
INSERT INTO Customers (customer_id, full_name, phone, email) VALUES
(1, 'Liam Anderson', '+46 70 111 2233', 'liam.anderson@example.test'),
(2, 'Emma Lindqvist', '+46 70 222 3344', 'emma.lindqvist@example.test'),
(3, 'Noah Bergstrom', '+46 70 333 4455', 'noah.bergstrom@example.test'),
(4, 'Olivia Holm', '+46 70 444 5566', 'olivia.holm@example.test'),
(5, 'Lucas Nystrom', '+46 70 555 6677', 'lucas.nystrom@example.test');

-- 3. Sales (3 sales; Liam bought 2 cars, Emma bought 1 car)
INSERT INTO Sales (sale_id, car_id, customer_id, sale_date, sale_price) VALUES
(1, 2, 1, '2026-10-12', 280000),
(2, 3, 2, '2026-11-05', 148000),
(3, 5, 1, '2026-11-28', 312000);

-- 4. Extras (8 catalog features; feature 8 'Towbar' is unassigned)
INSERT INTO Extras (extra_id, extra_name) VALUES
(1, 'Sunroof'),
(2, 'Navigation'),
(3, 'Leather Seats'),
(4, 'Heated Seats'),
(5, 'Parking Camera'),
(6, 'Adaptive Cruise Control'),
(7, 'LED Headlights'),
(8, 'Towbar');

-- 5. CarExtras (Car 8 'Ford Focus' intentionally has no extras)
INSERT INTO CarExtras (car_id, extra_id) VALUES
(1, 1), (1, 2), (1, 3),
(2, 1), (2, 3), (2, 4), (2, 5),
(3, 4), (3, 5),
(4, 2), (4, 6), (4, 7),
(5, 1), (5, 2), (5, 5), (5, 6),
(6, 5), (6, 7),
(7, 3), (7, 4);