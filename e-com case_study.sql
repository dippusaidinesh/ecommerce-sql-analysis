CREATE DATABASE ecommerce;

USE ecommerce;
CREATE TABLE Customers_ (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    signup_date DATETIME NOT NULL
);

CREATE TABLE Orders_ (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    order_date DATETIME NOT NULL,
    ship_date DATETIME NOT NULL,
    delivery_date DATETIME NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(5,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    warehouse_location VARCHAR(50) NOT NULL,
    delivery_time_days INT NOT NULL,

    FOREIGN KEY (customer_id) REFERENCES Customers_(customer_id)
);

-- STEP 1: Extract Date & Time Parts
-- 1.1 Extract Year, Month, Day from order_date
SELECT 
    order_id,
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DAY(order_date) AS order_day
FROM Orders_;
--  Finding: Helps in monthly/yearly sales analysis.

-- 1.2 Extract Hour, Minute, Second
SELECT 
    order_id,
    order_date,
    HOUR(order_date) AS order_hour,
    MINUTE(order_date) AS order_minute,
    SECOND(order_date) AS order_second
FROM Orders_;
-- Finding: Useful for peak order time analysis.

-- STEP 2: Current Date & Time
-- 2.1 Get current system date & time
SELECT NOW() AS current_datetime;
-- Finding: Used for real-time comparisons.

-- 2.2 Current Date only
SELECT CURDATE() AS 'current_date' ;
-- Finding: Useful for filtering today's records.

-- STEP 3: Date Difference Functions
-- 3.1 Delivery Delay (Actual)
SELECT 
    order_id,
    order_date,
    delivery_date,
    DATEDIFF(delivery_date, order_date) AS actual_delivery_days
FROM orders_;
-- Finding: Helps evaluate delivery performance.

-- 3.2 Compare with Expected Delivery
SELECT 
    order_id,
    delivery_time_days,
    DATEDIFF(delivery_date, order_date) AS actual_days,
    (DATEDIFF(delivery_date, order_date) - delivery_time_days) AS delay
FROM orders_;
-- Finding:  Positive → delayed | Negative → early delivery

-- STEP 4: Date Formatting
-- 4.1 Format date
SELECT 
    order_id,
    order_date,
    DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_date
FROM orders_;
-- Finding: Useful for reporting & dashboards.

-- 4.2 Month Name & Day Name
SELECT 
    order_id,
    order_date,
    MONTHNAME(order_date) AS month_name,
    DAYNAME(order_date) AS day_name
FROM orders_;
-- Finding: Helps identify which day has more sales.

-- STEP 5: Add & Subtract Dates
-- 5.1 Add days (Expected Delivery Date)
SELECT 
    order_id,
    order_date,
    DATE_ADD(order_date, INTERVAL delivery_time_days DAY) AS expected_delivery
FROM orders_;
-- Finding: Calculates expected delivery date dynamically.

-- 5.2 Subtract days
SELECT 
    order_id,
    order_date,
    DATE_SUB(order_date, INTERVAL 7 DAY) AS one_week_before
FROM orders_;
-- Finding: Useful for weekly comparisons.

-- STEP 6: Time Difference
-- 6.1 Time between shipping and delivery
SELECT 
    order_id,
    ship_date,
    delivery_date,
    TIMESTAMPDIFF(DAY, ship_date, delivery_date) AS shipping_duration
FROM orders_;
--  Finding: Helps track logistics efficiency.

-- STEP 8: Week & Quarter Analysis
-- 8.1 Week number
SELECT 
    order_id,
    order_date,
    WEEK(order_date) AS week_number
FROM orders_;
-- Finding: Useful for weekly sales tracking.

-- 8.2 Quarter
SELECT 
    order_id,
    order_date,
    QUARTER(order_date) AS quarter
FROM orders_;
-- Finding: Useful for quarterly business analysis.

-- 10. Orders in specific year
SELECT *
FROM orders_
WHERE YEAR(order_date) = 2024;
-- Finding: Useful for year-wise reporting.