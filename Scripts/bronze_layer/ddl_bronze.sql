/*
===============================================================================
DDL Script: Create Bronze Layer Tables
===============================================================================
Script Purpose:
    This script defines the table structures for the 'bronze' schema in the 
    DataWarehouse database. It creates six staging tables to ingest raw, 
    untransformed data from two source systems:
      - CRM Source Tables: crm_cust_info, crm_prd_info, crm_sales_details
      - ERP Source Tables: erp_loc_a101, erp_cust_az12, erp_px_cat_g1v2

Usage Notes:
    - Run this script after initializing the 'DataWarehouse' database and 
      creating the 'bronze' schema.
    - Raw source column names and data types (including integer date keys) are 
      preserved as-is for initial ingestion before cleansing in the Silver layer.
===============================================================================
*/

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT          ,
    cst_key             NVARCHAR (50),
    cst_firstname       NVARCHAR (50),
    cst_lastname        NVARCHAR (50),
    cst_material_status NVARCHAR (50),
    cst_gnder           NVARCHAR (50),
    cst_create_date     DATE         
);
GO

CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     INT,
    prd_line     NVARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt   DATETIME
);
GO

CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);
GO

CREATE TABLE bronze.erp_loc_a101 (
    cid   NVARCHAR(50),
    cntry NVARCHAR(50)
);
GO

CREATE TABLE bronze.erp_cust_az12 (
    cid   NVARCHAR(50),
    bdate DATE,
    gen   NVARCHAR(50)
);
GO

CREATE TABLE bronze.erp_px_cat_g1v2 (
    id          NVARCHAR(50),
    cat         NVARCHAR(50),
    subcat      NVARCHAR(50),
    maintenance NVARCHAR(50)
);

-- bulk insert of all the tables 

