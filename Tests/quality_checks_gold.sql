/*
*******************************************************************************
Quality Checks
*******************************************************************************
Script Purpose:
  This script performs quality checks to validate the integrity, consistency.
  and accuracy of the Gold Layer. These checks ensure:
  -Uniquness of surrogate keys in dimension tables.
  -Referential integrity between fact and dimension tables.
  -Validation of relationship in the data model for analytical purposes.
Usage Notes:
  -Run these checks after data loading silver layer.
  -Investigate and resolve any discprencies found during the checks.
*******************************************************************************
*/
--*******************************************************************************
--Checking 'gold.dim_customer'
--*******************************************************************************
--Check for uniqueness of customer key in gold.dim_customers
--Expectation: No Results
SELECT
  CUSTOMER_KEY,
  COUNT(*) AS DUPLICATE_COUNT
FROM GOLD.DIM_CUSTOMERS
GROUP BY CUSTOMER_KEY
HAVING COUNT(*)>1
--*******************************************************************************
--Checking 'gold.product_key'
--*******************************************************************************
--Check for uniqueness of product key in gold.dim_producrs
--Expectation: No Results
SELECT
  PRODUCT_KRY,
  COUNT(*) AS DUPLICATE_COUNT
FROM GOLD.DIM_PRODUCTS
GROUP BY PRODUCT_KEY
HAVING COUNT(*)>1;
--*******************************************************************************
--Checking 'gold.fact_sales'
--*******************************************************************************
--Check the data model connectivity between fact and dimension
SELECT * 
FROM GOLD.FACT_SALES F
LEFT JOIN GOLD.DIM_CUSTOMERS C
ON C.CUSTOMER_KEY=F.CUSTOMER_KEY
LEFT JOIN GOLD.DIM_PRODUCTS P
ON P.PRODUCT_KEY=F.PRODUCT_KEY
WHERE P.PRODUCT_KEY IS NULL

