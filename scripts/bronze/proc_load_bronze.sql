/*
===============================================================================
Stored Procedure: bronze.load_bronze
===============================================================================
Purpose:
    Load raw data files into the Bronze schema tables.

How to run:
    EXEC bronze.load_bronze;

Note:
    Make sure the CSV file paths are accessible by the SQL Server instance.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	TRUNCATE TABLE bronze.patient --Clears existing data from all Bronze tables using TRUNCATE
	BULK INSERT bronze.patient --Loads fresh data from CSV files using BULK INSERT
	FROM 'C:\sql\Diabetes Monitoring DWH\dataset\patients.csv'
	WITH (
		FIRSTROW = 2, --Assumes CSV files have headers, so skips first row.
		FIELDTERMINATOR = ',',
		TABLOCK --Uses TABLOCK for performance optimization during bulk load.
		);

	TRUNCATE TABLE bronze.doctor
	BULK INSERT bronze.doctor
	FROM 'C:\sql\Diabetes Monitoring DWH\dataset\doctors.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

		
	TRUNCATE TABLE bronze.lab_results
	BULK INSERT bronze.lab_results
	FROM 'C:\sql\Diabetes Monitoring DWH\dataset\lab_results.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	TRUNCATE TABLE bronze.prescriptions
	BULK INSERT bronze.prescriptions
	FROM 'C:\sql\Diabetes Monitoring DWH\dataset\prescriptions.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	TRUNCATE TABLE bronze.visits
	BULK INSERT bronze.visits
	FROM 'C:\sql\Diabetes Monitoring DWH\dataset\visits.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

END 

EXEC bronze.load_bronze;