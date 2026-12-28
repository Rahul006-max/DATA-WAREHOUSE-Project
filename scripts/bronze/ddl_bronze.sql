/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates the tables in the 'bronze' schema to store raw data 
    ingested from CRM and ERP source systems.
    It performs the following actions:
        - Checks if each table already exists in the 'bronze' schema and drops 
          it if found (ensuring a clean re-creation).
        - Re-creates the tables with the required column names and data types 
          matching the incoming CSV source files.

WARNING:
    Running this script will DROP and RE-CREATE all tables listed below, 
    permanently deleting any existing data in them.
===============================================================================
*/

-- ----------------------------------------------------------------------------
-- CRM Source Tables
-- ----------------------------------------------------------------------------

IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;
GO

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATETIME
);
GO

IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;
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

IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;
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

-- ----------------------------------------------------------------------------
-- ERP Source Tables
-- (Note: Rename 'crm_' to 'erp_' below to match your bronze.load_bronze procedure)
-- ----------------------------------------------------------------------------

IF OBJECT_ID('bronze.crm_custaz12', 'U') IS NOT NULL
    DROP TABLE bronze.crm_custaz12;
GO

CREATE TABLE bronze.crm_custaz12 (
    c_id  NVARCHAR(50),
    bdate DATE,
    gen   NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.crm_loca101', 'U') IS NOT NULL
    DROP TABLE bronze.crm_loca101;
GO

CREATE TABLE bronze.crm_loca101 (
    c_id  NVARCHAR(50),
    cntry NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.crm_px_cat_g12', 'U') IS NOT NULL
    DROP TABLE bronze.crm_px_cat_g12;
GO

CREATE TABLE bronze.crm_px_cat_g12 (
    id          NVARCHAR(50),
    cat         NVARCHAR(50),
    subcat      NVARCHAR(50),
    maintenance NVARCHAR(50)
);
GO
