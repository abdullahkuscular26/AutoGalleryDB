
USE AutoGalleryDB;

-- ============================================================================
-- 1. BASIC SELECT QUERIES
-- ============================================================================

-- 1_a List all cars
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.model_year,
    c.fuel_type,
    c.transmission,
    c.body_type,
    c.mileage,
    c.purchase_price,
    c.purchase_date,
    c.asking_price,
    c.status
FROM Cars AS c
ORDER BY c.car_id ASC;

-- 1_b List all customers
SELECT
    cu.customer_id,
    cu.full_name,
    cu.phone,
    cu.email
FROM Customers AS cu
ORDER BY cu.customer_id ASC;

-- 1_c List all sales
SELECT
    s.sale_id,
    s.car_id,
    s.customer_id,
    s.sale_date,
    s.sale_price
FROM Sales AS s
ORDER BY s.sale_id ASC;


-- ============================================================================
-- 2. SEARCH AND FILTERING
-- ============================================================================

-- 2_a Find cars by brand
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.model_year,
    c.asking_price,
    c.status
FROM Cars AS c
WHERE c.brand = 'BMW'
ORDER BY c.car_id ASC;

-- 2_b Find cars by model using LIKE
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.model_year,
    c.asking_price,
    c.status
FROM Cars AS c
WHERE c.model LIKE '%Golf%'
ORDER BY c.car_id ASC;

-- 2_c Find available cars
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.model_year,
    c.asking_price,
    c.status
FROM Cars AS c
WHERE c.status = 'Available'
ORDER BY c.car_id ASC;


-- ============================================================================
-- 3. SORTING AND PAGINATION
-- ============================================================================

-- 3_a List cars by price (lowest first)
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
ORDER BY c.asking_price ASC, c.car_id ASC;

-- 3_b List cars by mileage (highest first)
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.mileage
FROM Cars AS c
ORDER BY c.mileage DESC, c.car_id ASC;

-- 3_c Pagination Page 1
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
ORDER BY c.car_id ASC
LIMIT 3 OFFSET 0;

-- 3_d Pagination Page 2
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
ORDER BY c.car_id ASC
LIMIT 3 OFFSET 3;


-- ============================================================================
-- 4. INSERT
-- ============================================================================

-- 4_a Add a test customer
INSERT INTO Customers (full_name, phone, email)
VALUES (
    'Test Customer',
    '+46 70 000 0000',
    'test.customer@example.test'
);

-- Save the automatically generated customer ID.
-- This variable is used in section 6.
SET @test_customer_id = LAST_INSERT_ID();

-- Verify the new customer
SELECT
    cu.customer_id,
    cu.full_name,
    cu.phone,
    cu.email
FROM Customers AS cu
WHERE cu.customer_id = @test_customer_id;


-- ============================================================================
-- 5. UPDATE
-- ============================================================================

-- 5_a Preview the car before UPDATE
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
WHERE c.car_id = 1;

-- Update the asking price
UPDATE Cars
SET asking_price = 150000
WHERE car_id = 1;

-- Verify the updated asking price
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
WHERE c.car_id = 1;


-- ============================================================================
-- 6. DELETE
-- ============================================================================

-- 6_a Delete the test customer added in section 4.
-- Uses the ID saved by LAST_INSERT_ID().
-- Execute sections 4 and 6 in the same database session.

DELETE FROM Customers
WHERE customer_id = @test_customer_id;

-- Verify that the test customer was deleted
SELECT
    cu.customer_id,
    cu.full_name,
    cu.phone,
    cu.email
FROM Customers AS cu
WHERE cu.customer_id = @test_customer_id;

-- 6_b Test ON DELETE RESTRICT
-- This query is expected to fail because customer 1 has sales records.
-- Execute this query separately.

DELETE FROM Customers
WHERE customer_id = 1;


-- ============================================================================
-- 7. JOIN QUERIES
-- ============================================================================

-- 7_a Show sales with car and customer details
SELECT
    s.sale_id,
    c.brand,
    c.model,
    cu.full_name,
    s.sale_date,
    s.sale_price
FROM Sales AS s
INNER JOIN Cars AS c
    ON s.car_id = c.car_id
INNER JOIN Customers AS cu
    ON s.customer_id = cu.customer_id
ORDER BY s.sale_date ASC, s.sale_id ASC;

-- 7_b Show all cars and their extra features
-- LEFT JOIN also keeps cars without extras.
SELECT
    c.car_id,
    c.brand,
    c.model,
    e.extra_name
FROM Cars AS c
LEFT JOIN CarExtras AS ce
    ON ce.car_id = c.car_id
LEFT JOIN Extras AS e
    ON e.extra_id = ce.extra_id
ORDER BY c.car_id ASC, e.extra_id ASC;

-- 7_c Find customers who have not purchased any car
SELECT
    cu.customer_id,
    cu.full_name,
    cu.email
FROM Customers AS cu
LEFT JOIN Sales AS s
    ON s.customer_id = cu.customer_id
WHERE s.sale_id IS NULL
ORDER BY cu.customer_id ASC;


-- ============================================================================
-- 8. AGGREGATE REPORTS WITH GROUP BY
-- ============================================================================

-- 8_a Count cars by brand
SELECT
    c.brand,
    COUNT(*) AS total_cars
FROM Cars AS c
GROUP BY c.brand
ORDER BY total_cars DESC, c.brand ASC;

-- 8_b Show total sales and spending by customer
SELECT
    cu.customer_id,
    cu.full_name,
    COUNT(s.sale_id) AS total_sales,
    COALESCE(SUM(s.sale_price), 0.00) AS total_spent
FROM Customers AS cu
LEFT JOIN Sales AS s
    ON cu.customer_id = s.customer_id
GROUP BY cu.customer_id, cu.full_name
ORDER BY total_spent DESC, cu.customer_id ASC;

-- 8_c Fuel types with more than one available car
-- WHERE filters rows before grouping.
-- HAVING filters groups after grouping.
SELECT
    c.fuel_type,
    COUNT(*) AS total_cars
FROM Cars AS c
WHERE c.status = 'Available'
GROUP BY c.fuel_type
HAVING COUNT(*) > 1
ORDER BY total_cars DESC, c.fuel_type ASC;


-- ============================================================================
-- 9. VIEW
-- ============================================================================

-- 9_a Show the customer sales report
SELECT
    v.customer_id,
    v.full_name,
    v.total_sales,
    v.total_spent
FROM v_CustomerSalesReport AS v
ORDER BY v.total_spent DESC, v.customer_id ASC;


-- ============================================================================
-- 10. INDEXING AND EXPLAIN ANALYZE
-- ============================================================================

-- 10_a Check the execution plan WITHOUT the index.
-- The index must exist before running this statement.

DROP INDEX idx_cars_status_brand ON Cars;

EXPLAIN ANALYZE
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
WHERE c.status = 'Available'
  AND c.brand = 'BMW';

-- 10_b Create the index again
CREATE INDEX idx_cars_status_brand
ON Cars (status, brand);

-- Update table statistics
ANALYZE TABLE Cars;

-- 10_c Check the execution plan WITH the index
EXPLAIN ANALYZE
SELECT
    c.car_id,
    c.brand,
    c.model,
    c.asking_price
FROM Cars AS c
WHERE c.status = 'Available'
  AND c.brand = 'BMW';
