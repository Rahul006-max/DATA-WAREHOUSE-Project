/*
===============================================================================
Create Database and Schemas
===============================================================================
Script Purpose:
    This script initializes the 'datawarehouse' database and sets up its
    Medallion Architecture layers by creating three schemas:
        - bronze : Stores raw, unprocessed data as received from source systems.
        - silver : Stores cleaned, transformed, and standardized data.
        - gold   : Stores business-ready, aggregated data for reporting and analytics.

WARNING:
    Ensure you have the necessary permissions to create databases and schemas.
    If the 'datawarehouse' database already exists, running this script will fail.
===============================================================================
*/

-- Switch to the master database to create a new database
USE master;
GO

-- Create the main Data Warehouse database
CREATE DATABASE datawarehouse;
GO

-- Switch context to the newly created database
USE datawarehouse;
GO

-- Create the Medallion Architecture schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
