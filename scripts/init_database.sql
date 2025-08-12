/*
========================================================================
Script Purpose: 
This script handles the creation of the DataWareHouse database and its core schemas.

just for learn :)

========================================================================
*/

USE master;
GO

IF EXISTS ( SELECT 1 FROM sys.databases WHERE NAME = 'Diabetes') -- Checks if the 'DataWareHouse' database exists.
BEGIN
	ALTER DATABASE Diabetes SET SINGLE_USER WITH ROLLBACK IMMEDIATE; -- If yes, sets it to SINGLE_USER mode to disconnect all sessions.
	DROP DATABASE Diabetes ; -- Drops the existing database to allow clean creation.
END
GO


CREATE DATABASE Diabetes; --Creates a new 'DataWareHouse' database.
GO

USE Diabetes;
GO

-- Creates three schemas to represent the DWH layers:

CREATE SCHEMA bronze; --(raw data layer)
GO

CREATE SCHEMA silver; --(cleaned/transformed data layer)
GO

CREATE SCHEMA gold; --(business models and reporting layer)
GO

