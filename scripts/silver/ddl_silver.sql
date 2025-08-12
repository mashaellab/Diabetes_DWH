/*
========================================================================
Purpose:
This script creates the Bronze layer tables in the Data Warehouse.

What is Bronze (Raw Layer)?
- This layer holds raw, unprocessed source data exactly as received.
- Data is stored here without transformations or cleaning.
- Tables use snake_case naming convention, e.g., `crm_customer_info`.

========================================================================
*/

-- Check if the table exists, and if it does, drop it
IF OBJECT_ID ('silver.patient' ,'U') IS NOT NULL
	DROP TABLE silver.patient;
GO 

-- CREATE TABLE

CREATE TABLE silver.patient(
pt_id INT PRIMARY KEY,
pt_name NVARCHAR(50) NOT NULL,
pt_gndr NVARCHAR(50) NOT NULL,
pt_birth_date date NOT NULL,
pt_diagnosis_date date,
);
GO


IF OBJECT_ID('silver.doctor', 'U') IS NOT NULL
    DROP TABLE silver.doctor;
GO

CREATE TABLE silver.doctor(
    dr_id   INT PRIMARY KEY,
    dr_name      NVARCHAR(50) NOT NULL,
    dr_specialty       NVARCHAR(50) NOT NULL
);
GO


IF OBJECT_ID('silver.lab_results', 'U') IS NOT NULL
    DROP TABLE silver.lab_results;
GO

CREATE TABLE silver.lab_results (
    lab_id  INT PRIMARY KEY,
	patient_id  INT NOT NULL,
    lab_date  DATE NOT NULL,
    lab_type  NVARCHAR(50) NOT NULL,
	lab_value DECIMAL NOT NULL,
	date_Key INT
);
GO


IF OBJECT_ID('silver.prescriptions', 'U') IS NOT NULL
    DROP TABLE silver.prescriptions;
GO

CREATE TABLE silver.prescriptions (
    prescription_id  INT PRIMARY KEY,
	patient_id  INT NOT NULL,
    doctor_id  INT NOT NULL,
    medication  NVARCHAR(50) NOT NULL,
	prescriptions_date DATE NOT NULL,
	duration_days INT NOT NULL ,
	date_key INT
);
GO

IF OBJECT_ID('silver.visits', 'U') IS NOT NULL
    DROP TABLE silver.visits;
GO

CREATE TABLE silver.visits (
    visit_id  INT PRIMARY KEY,
	patient_id  INT NOT NULL,
    doctor_id  INT NOT NULL,
    visit_date  DATE NOT NULL,
	visit_type NVARCHAR(50) NOT NULL,
	department NVARCHAR(50) NOT NULL,
	date_Key INT
);
GO


IF OBJECT_ID('silver.dim_date', 'U') IS NOT NULL
    DROP TABLE silver.dim_date;
GO

CREATE TABLE silver.dim_date (
	date_Key INT PRIMARY KEY,
    full_date DATE 
);
GO
