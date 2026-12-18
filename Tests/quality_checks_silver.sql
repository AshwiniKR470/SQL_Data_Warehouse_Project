/*
****************************************************************************************************
Quality Checks
****************************************************************************************************
Script Purpose:
  This script performs various quality checs for data consistency, accuracy, and standardization 
  across the 'silver' schemas. It includes checks for:
  -Null or duplicate primary keys.
  -Unwanted spaces in string fields.
  -Data standardization and consistency.
  -Invalid date ranges and orders.
  -Data consistency between related fields.
Usage Notes:
  -Run these checks after data loading silver Layer.
  -Investigate and resolve any discrepancies found during the checks.
===================================================================================================
/*
--=================================================================================================
--Checking 'silver.crm_cust_info'
--=================================================================================================
--1.Check For Nulls or Duplicates in Primary key
--Expectation:No Result
SELECT
CST_ID,
COUNT(*)
FROM SILVER.CRM_CUST_INFO
GROUP BY CST_ID
HAVING COUNT(*)>1 OR CST_ID IS NULL

--2.Check for Unwanted Spaces
--Expectation: No Results
SELECT CST_FIRSTNAME
FROM SILVER.CRM_CUST_INFO
WHERE CST_FIRSTNAME!=TRIM(CST_FIRSTNAME)
SELECT CST_LASTNAME
FROM SILVER.CRM_CUST_INFO
WHERE CST_LASTNAME!=TRIM(CST_LASTNAME)

--3.Data Standardization and Consistency
SELECT DISTINCT CST_GNDR
FROM SILVER.CRM_CUST_INFO

--=================================================================================================
--Checking 'silver.crm_prd_info'
--=================================================================================================
--1.Check for Nulls or Duplcates in Primary Key
--Expectation: No Result
SELECT 
PRD_ID,
COUNT(*)
FROM SILVER.CRM_PRD_INFO
GROUP BY PRD_ID
HAVING COUNT(*)>1 OR PRD_ID IS NULL

--2.Check for Unwanted spaces
--Expectation: No results
SELECT PRD_KEY
FROM SILVER.CRM_PRD_INFO
WHERE PRD_KEY!=TRIM(PRD_KEY)

SELECT PRD_NM
FROM SILVER.CRM_PRD_INFO
WHERE PRD_NM!=TRIM(PRD_NM)

--3.Checks for NULLS or Negative Numbers
--Expectation: No Results
SELECT PRD_COST
FROM SILVER.CRM_PRD_INFO
WHERE PRD_COST<0 OR PRD_COST IS NULL

--4.Data Standardization and Consistency
SELECT DISTINCT PRD_LINE
FROM SILVER.CRM_PRD_INFO

--5.Check for Invalid Date Orders
SELECT *
FROM SILVER.CRM_PRD_INFO
WHERE PRD_END_DT<PRD_START_DT

--=================================================================================================
--Checking 'silver.crm_sales_details'
--=================================================================================================
--1.Check for Invalid Date Orders
SELECT *
FROM SILVER.CRM_SALES_DETAILS
WHERE SLS_ORDER_DT>SLS_SHIP_DT OR SLS_ORDER_DT>SLS_DUE_DT

--2.Check Data Consistenct: Between Sales, Quantity and Price
SELECT DISTINCT 
	SLS_SALES,
	SLS_QUANTITY,
	SLS_PRICE
FROM SILVER.CRM_SALES_DETAILS
WHERE SLS_SALES!=SLS_QUANTITY * SLS_PRICE
OR SLS_SALES IS NULL OR SLS_QUANTITY IS NULL OR SLS_PRICE IS NULL
OR SLS_SALES<=0 OR SLS_QUANTITY<=0 OR SLS_PRICE<=0
ORDER BY SLS_SALES,SLS_QUANTITY,SLS_PRICE;

--=================================================================================================
--Checking 'silver.erp_cust_az12'
--=================================================================================================
--1.Identify Out-Of-Range Dates
SELECT DISTINCT 
BDATE
FROM SILVER.ERP_CUST_AZ12
WHERE BDATE<'1924-01-01' OR BDATE>GETDATE()

--2.Data Standardization and consistency
SELECT DISTINCT
	GEN
FROM SILVER.ERP_CUST_AZ12

--=================================================================================================
--Checking 'silver.erp_loc_a101'
--=================================================================================================
--Finding the unmatching rows between CRM and ERP
SELECT
	REPLACE (CID,'-','') CID,
	CNTRY
FROM BRONZE.ERP_LOC_A101
WHERE REPLACE (CID,'-','') NOT IN (SELECT CST_KEY FROM SILVER.CRM_CUST_INFO)

--2.Data Standardization and consistency
SELECT DISTINCT CNTRY
FROM BRONZE.ERP_LOC_A101
ORDER BY CNTRY

--=================================================================================================
--Checking 'silver.erp_px_cat_g1v2'
--=================================================================================================
  --1.Check for unwanted spaces
  SELECT * 
  FROM BRONZE.ERP_PX_CAT_G1V2
  WHERE CAT!=TRIM(CAT) OR SUBCAT!=TRIM(SUBCAT)OR MAINTENANCE!=TRIM(MAINTENANCE)

  --2.Data Standardization and Consistency
  SELECT DISTINCT CAT
  FROM BRONZE.ERP_PX_CAT_G1V2

 SELECT DISTINCT SUBCAT
 FROM BRONZE.ERP_PX_CAT_G1V2

 SELECT DISTINCT MAINTENANCE
 FROM BRONZE.ERP_PX_CAT_G1V2




