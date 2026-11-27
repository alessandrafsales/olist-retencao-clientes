-- Queries Create Tables
-- Objetivo: Criação das tabelas, importação dos dados csv e identificação das chaves.
--------------------------------------------------------------------------------------
CREATE TABLE customers ( 
 	customer_id VARCHAR(255) PRIMARY KEY,  
 	customer_unique_id VARCHAR(255),  
 	customer_zip_code_prefix VARCHAR(10),  
 	customer_city VARCHAR(255),  
 	customer_state CHAR(2) 
); 

CREATE TABLE orders ( 
 	order_id VARCHAR(50) PRIMARY KEY,  
 	customer_id VARCHAR(50),  
 	order_status VARCHAR(50),  
 	order_purchase_timestamp TIMESTAMP,  
 	order_approved_at TIMESTAMP,  
 	order_delivered_carrier_date TIMESTAMP,  
 	order_delivered_customer_date TIMESTAMP,  
 	order_estimated_delivery_date TIMESTAMP  
); 

--------------------------------------------------------------------------------------
-- Executar depois de importar os CSVs (customers antes de orders).
-- Constraints
ALTER TABLE orders
ADD FOREIGN KEY (customer_id) REFERENCES customers (customer_id);