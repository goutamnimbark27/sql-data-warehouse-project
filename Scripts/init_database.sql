/*
===============================================================================
Create Database and Schemas
===============================================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' and sets up 
    three schemas within the database: 'bronze', 'silver', and 'gold'.
===============================================================================
*/

-- Create a Database DataWarehouse for the project
CREATE DATABASE DataWarehouse;
GO

-- Switch to the DataWarehouse database
USE DataWarehouse;
GO

-- Create Schemas for Database
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO




-- Create a Database Datawarehouse for the project 
Create database DataWarehouse ;

-- Create Schema's For DataBase
Create schema bronze;
GO
Create schema silver;
GO
Create schema gold;

