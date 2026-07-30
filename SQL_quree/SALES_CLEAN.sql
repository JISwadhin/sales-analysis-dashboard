SELECT * FROM SALES_CLEAN;
SELECT COUNT(*) FROM SALES_CLEAN;
--Step 1 :- To check for duplicates



--Step 1 :- To check for duplicates

-- INSERT DUPLICATE COLUMN IN THIS DATA TABLE 
SELECT *,
	ROW_NUMBER() OVER(
		PARTITION BY 
		transaction_id,
		customer_id,
		customer_name,
		email,
		purchase_date,
		product_id,
		category,
		price,
		quantity,
		total_amount,
		payment_method,
		delivery_status,
		customer_address
	ORDER BY 
		transaction_id
	)
FROM SALES_CLEAN;



-- SHOW DUPLICATE ROW 

WITH DUPLICATE_DATA AS (
	SELECT *,
		ROW_NUMBER() OVER(
			PARTITION BY 
				transaction_id,
				customer_id,
				customer_name,
				email,
				purchase_date,
				product_id,
				category,
				price,
				quantity,
				total_amount,
				payment_method,
				delivery_status,
				customer_address
			ORDER BY 
				transaction_id
		) AS ROW_NUM
	FROM 
		SALES_CLEAN
)
SELECT * 
FROM DUPLICATE_DATA
WHERE ROW_NUM>1;






-- DELETE DUPLICATE ROW QUREE?


WITH DUPLICATE_DATA AS(
	SELECT CTID,
		ROW_NUMBER() OVER(
			PARTITION BY 
				transaction_id,
				customer_id,
				customer_name,
				email,
				purchase_date,
				product_id,
				category,
				price,
				quantity,
				total_amount,
				payment_method,
				delivery_status,
				customer_address
			ORDER BY 
				CTID
		) AS ROW_NUM
	FROM 
		SALES_CLEAN
)

DELETE FROM SALES_CLEAN
WHERE CTID IN(
	SELECT CTID 
	FROM DUPLICATE_DATA 
	WHERE ROW_NUM > 1
);



SELECT * 
FROM DUPLICATE_DATA 
WHERE ROW_NUM > 1;








