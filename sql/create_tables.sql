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

