/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads raw data into the 'bronze' schema from external 
    CSV files (CRM and ERP source systems). 
    It performs the following actions:
        - Truncates the target bronze tables before loading data (full refresh).
        - Uses the `BULK INSERT` command to load data from CSV files into 
          the corresponding bronze tables.
        - Tracks and prints the load duration for each table and the overall batch.
        - Includes TRY...CATCH error handling to log details if a load fails.

Parameters:
    None.
    This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    DECLARE @whole_start_time DATETIME, @whole_end_time DATETIME;
    DECLARE @start_time DATETIME, @end_time DATETIME;

    BEGIN TRY
        SET @whole_start_time = GETDATE();
        PRINT '============================================';
        PRINT 'LOADING BRONZE LAYER';
        PRINT '============================================';

        -- --------------------------------------------------------------------
        -- Load CRM Source Tables
        -- --------------------------------------------------------------------
        PRINT '============================================';
        PRINT 'LOADING CRM TABLES';
        PRINT '============================================';

        SET @start_time = GETDATE();
        PRINT '>> Truncating & Inserting: bronze.crm_cust_info';
        TRUNCATE TABLE bronze.crm_cust_info;
        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\rahul\Downloads\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -----------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating & Inserting: bronze.crm_prd_info';
        TRUNCATE TABLE bronze.crm_prd_info;
        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\rahul\Downloads\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -----------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating & Inserting: bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;
        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\rahul\Downloads\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -----------------';

        -- --------------------------------------------------------------------
        -- Load ERP Source Tables
        -- --------------------------------------------------------------------
        PRINT '============================================';
        PRINT 'LOADING ERP TABLES';
        PRINT '============================================';

        SET @start_time = GETDATE();
        PRINT '>> Truncating & Inserting: bronze.erp_custaz12';
        TRUNCATE TABLE bronze.erp_custaz12;
        BULK INSERT bronze.erp_custaz12
        FROM 'C:\Users\rahul\Downloads\datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -----------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating & Inserting: bronze.erp_loca101';
        TRUNCATE TABLE bronze.erp_loca101;
        BULK INSERT bronze.erp_loca101
        FROM 'C:\Users\rahul\Downloads\datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -----------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating & Inserting: bronze.erp_px_cat_g12';
        TRUNCATE TABLE bronze.erp_px_cat_g12;
        BULK INSERT bronze.erp_px_cat_g12
        FROM 'C:\Users\rahul\Downloads\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> LOAD DURATION: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -----------------';

    END TRY
    BEGIN CATCH
        PRINT '============================================';
        PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number:  ' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State:   ' + CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '============================================';
    END CATCH

    SET @whole_end_time = GETDATE();
    PRINT '============================================';
    PRINT '>> TOTAL LOAD DURATION: ' + CAST(DATEDIFF(second, @whole_start_time, @whole_end_time) AS NVARCHAR) + ' seconds';
    PRINT '============================================';
END
GO

-- Execute the stored procedure to load the Bronze layer
EXEC bronze.load_bronze;
GO
