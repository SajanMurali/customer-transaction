CREATE DATABASE Customer_DB; 

USE Customer_DB;

CREATE TABLE Customer_transaction(
Transaction_ID INT primary key,
Customer_Name VARCHAR(100),
E_mail VARCHAR(100),
Phone_Number VARCHAR(20),
Purchase_amount DECIMAL(10,2),
Purchase_Date date,
Payment_Method VARCHAR(50),
Status VARCHAR(20)
);


-- Q1. Fill missing email address with a placeholder
SET SQL_SAFE_UPDATES = 0 ;

UPDATE customer_transaction
SET e_mail = 'unknown@example.com'
WHERE e_mail = '';

SELECT * FROM Customer_transaction;

-- Q2. Identify and remove duplicate records based on phonenumber 

DELETE FROM customer_transaction
WHERE Transaction_ID NOT IN
(SELECT * FROM (
SELECT MIN(Transaction_ID)
FROM customer_transaction
GROUP BY Phone_Number) AS temp_table);


-- Q3. Fix email format issues 

UPDATE customer_transaction
SET E_mail = concat(e_mail,'.com')
WHERE E_mail NOT LIKE '%.com'


-- Q4. Standardize payment method names

UPDATE customer_transaction
SET Payment_Method = 'Credit Card'
WHERE Payment_Method LIKE '%card%';

-- Q5. Remove Failed transacitons from dataset.

DELETE FROM customer_transaction 
WHERE Status = 'Failed';

SELECT * FROM Customer_transaction;

-- Q6. Replace Negative Purchaseamount with null.alter

UPDATE customer_transaction
SET Purchase_amount = null
WHERE Purchase_amount <=0;

-- Q7. Capitalize the firstletter in  Customername

UPDATE customer_transaction
SET Customer_Name = CONCAT(
    UPPER(LEFT(Customer_Name, 1)),
    LOWER(SUBSTRING(Customer_Name, 2))
)
WHERE Customer_Name IS NOT NULL;
