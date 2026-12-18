USE AutoGalleryDB;

-- 1. Cars
-- Stores information about cars.

CREATE TABLE Cars (
    car_id INT NOT NULL AUTO_INCREMENT,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    model_year INT NOT NULL,
    fuel_type VARCHAR(30) NOT NULL,
    transmission VARCHAR(30) NOT NULL,
    body_type VARCHAR(30) NOT NULL,
    mileage INT NOT NULL,
    purchase_price DECIMAL(10,0) NOT NULL,
    purchase_date DATE NOT NULL,
    asking_price DECIMAL(10,0) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Available'
           CHECK (status IN ('Available', 'Sold')),	
    PRIMARY KEY (car_id)
) ENGINE=InnoDB;

-- 2. Customers (Parent table)
CREATE TABLE Customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(30) NOT NULL,
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB;

-- 3. Sales (Child of Cars and Customers)
CREATE TABLE Sales (
    sale_id INT NOT NULL AUTO_INCREMENT,
    car_id INT NOT NULL,
    customer_id INT NOT NULL,
    sale_date DATE NOT NULL,
    sale_price DECIMAL(10,0) NOT NULL,
    PRIMARY KEY (sale_id),
    UNIQUE KEY uq_sales_car (car_id),
    CONSTRAINT fk_sales_car
        FOREIGN KEY (car_id)
        REFERENCES Cars(car_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_sales_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. Extras (Parent catalog table)
CREATE TABLE Extras (
    extra_id INT NOT NULL AUTO_INCREMENT,
    extra_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (extra_id),
    UNIQUE KEY uq_extras_name (extra_name)
) ENGINE=InnoDB;

-- 5. CarExtras (Junction table for N:M relationship between Cars and Extras)
CREATE TABLE CarExtras (
    car_id INT NOT NULL,
    extra_id INT NOT NULL,
    PRIMARY KEY (car_id, extra_id),
    CONSTRAINT fk_carextras_car
        FOREIGN KEY (car_id)
        REFERENCES Cars(car_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_carextras_extra
        FOREIGN KEY (extra_id)
        REFERENCES Extras(extra_id)
        ON DELETE CASCADE
) ENGINE=InnoDB;


-- 6. Customer sales report view

CREATE OR REPLACE SQL SECURITY INVOKER
VIEW v_CustomerSalesReport AS
SELECT
    cu.customer_id,
    cu.full_name,
    COUNT(s.sale_id) AS total_sales,
    COALESCE(SUM(s.sale_price), 0.00) AS total_spent
FROM Customers AS cu
LEFT JOIN Sales AS s
    ON cu.customer_id = s.customer_id
GROUP BY cu.customer_id, cu.full_name;

-- 7. Index for car searches

CREATE INDEX idx_cars_status_brand
ON Cars (status, brand);


