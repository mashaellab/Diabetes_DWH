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
IF OBJECT_ID ('bronze.patient' ,'U') IS NOT NULL
	DROP TABLE bronze.patient;
GO 

-- CREATE TABLE

CREATE TABLE bronze.patient(
pt_id INT PRIMARY KEY,
pt_name NVARCHAR(50) ,
pt_gndr NVARCHAR(50) ,
pt_birth_date date ,
pt_diagnosis_date date
);
GO


IF OBJECT_ID('bronze.doctor', 'U') IS NOT NULL
    DROP TABLE bronze.doctor;
GO

CREATE TABLE bronze.doctor(
    dr_id   INT PRIMARY KEY,
    dr_name      NVARCHAR(50) ,
    dr_specialty       NVARCHAR(50) 
);
GO


IF OBJECT_ID('bronze.lab_results', 'U') IS NOT NULL
    DROP TABLE bronze.lab_results;
GO

CREATE TABLE bronze.lab_results (
    lab_id  INT PRIMARY KEY,
	patient_id  INT ,
    lab_date  DATE ,
    lab_type  NVARCHAR(50) ,
	lab_value DECIMAL
);
GO


IF OBJECT_ID('bronze.prescriptions', 'U') IS NOT NULL
    DROP TABLE bronze.prescriptions;
GO

CREATE TABLE bronze.prescriptions (
    prescription_id  INT PRIMARY KEY,
	patient_id  INT ,
    doctor_id  INT ,
    medication  NVARCHAR(50) ,
	prescriptions_date DATE ,
	duration_days INT 
);
GO

IF OBJECT_ID('bronze.visits', 'U') IS NOT NULL
    DROP TABLE bronze.visits;
GO

CREATE TABLE bronze.visits (
    visit_id  INT PRIMARY KEY,
	patient_id  INT ,
    doctor_id  INT ,
    visit_date  DATE ,
	visit_type NVARCHAR(50) ,
	department NVARCHAR(50) 
);
GO