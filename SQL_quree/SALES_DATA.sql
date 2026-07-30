DROP TABLE IF EXISTS SALES;

CREATE TABLE SALES(
	transaction_id INT ,
	customer_id INT ,
	customer_name VARCHAR(150),
	email VARCHAR(150),
	purchase_date DATE,
	product_id INT,
	category VARCHAR(100),
	price NUMERIC(10,2),
	quantity INT,
	total_amount NUMERIC(10,2),
	payment_method VARCHAR(100),
	delivery_status VARCHAR(100),
	customer_address VARCHAR(100)
);

SET DATESTYLE = 'ISO, DMY';

COPY SALES
FROM 'E:\SQL PROJECT\Data Cleaning All Project\Sales_data_cleaning\sales.csv'
DELIMITER ','
CSV HEADER;


SELECT * FROM SALES;

-- DROP TABLE IF EXISTS SALES_CLEAN;

-- CREATE TABLE SALES_CLEAN AS SELECT 
-- FROM SALES;

-- SELECT * FROM SALES_CLEAN;



CREATE TABLE SALES_CLEAN
(LIKE SALES INCLUDING ALL);

INSERT INTO SALES_CLEAN
SELECT * 
FROM SALES;

SELECT * FROM SALES_CLEAN;

SELECT COUNT(*) FROM SALES_CLEAN;

