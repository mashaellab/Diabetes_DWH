/*
========================================================================

Purpose:
Load cleaned and transformed data from Bronze layer into Silver layer tables.


========================================================================
*/




/* _________________________________________________



   patient Table (silver.patient):


_________________________________________________*/

PRINT '>> TRUNCATE TABLE silver.patient '
TRUNCATE TABLE silver.patient;
PRINT '>> INSERT TABLE silver.patient '
;WITH earliest_lab AS ( --befor insesrt
    SELECT patient_id, MIN(lab_date) AS first_lab_date
    FROM bronze.lab_results
    GROUP BY patient_id
)
INSERT INTO silver.patient(
pt_id ,
pt_name ,
pt_gndr,
pt_birth_date ,
pt_diagnosis_date
	)


SELECT 
	pt_id ,
	pt_name ,
	CASE
		WHEN UPPER(TRIM(pt_gndr)) IN ('F','FEMALE')  THEN 'Female'
		WHEN UPPER(TRIM(pt_gndr)) IN ('M','MALE')  THEN 'Male'
		ELSE 'n/a'
    END AS pt_gndr ,
	pt_birth_date ,
    CASE 
        WHEN p.pt_diagnosis_date BETWEEN '1924-01-01' AND GETDATE()
             AND (p.pt_birth_date IS NULL OR p.pt_diagnosis_date >= p.pt_birth_date)
            THEN p.pt_diagnosis_date
        WHEN el.first_lab_date IS NOT NULL THEN el.first_lab_date
        ELSE NULL
    END AS pt_diagnosis_date

FROM bronze.patient p
LEFT JOIN earliest_lab el ON p.pt_id = el.patient_id



/* _________________________________________________



    dector Table (silver.doctor):



_________________________________________________*/


PRINT '>> TRUNCATE TABLE silver.doctor '
TRUNCATE TABLE silver.doctor;
PRINT '>> INSERT TABLE silver.doctor '

INSERT INTO silver.doctor(
   dr_id  ,
    dr_name ,
    dr_specialty)

SELECT
	 dr_id  ,
	 dr_name ,
    dr_specialty

FROM bronze.doctor






/* _________________________________________________



    lab_results (silver.lab_results):


_________________________________________________*/

PRINT '>> TRUNCATE TABLE silver.lab_results '
TRUNCATE TABLE silver.lab_results;
PRINT '>> INSERT TABLE silver.lab_results '

INSERT INTO silver.lab_results (

    lab_id ,
	patient_id ,
    lab_date ,
    lab_type ,
	lab_value,
	date_Key)


SELECT 
    lab_id ,
	patient_id ,
    lab_date ,
    lab_type ,
   CASE 
   WHEN lab_value >= 0 THEN lab_value
   ELSE 0
   END AS lab_value,
   date_Key = CONVERT(INT, FORMAT(lab_date, 'yyyyMMdd'))
FROM bronze.lab_results

/* _________________________________________________


    prescriptions (silver.prescriptions):


_________________________________________________*/

PRINT '>> TRUNCATE TABLE silver.prescriptions '
TRUNCATE TABLE silver.prescriptions;
PRINT '>> INSERT TABLE silver.prescriptions '

INSERT INTO silver.prescriptions (

    prescription_id ,
	patient_id ,
    doctor_id ,
    medication ,
	prescriptions_date ,
	duration_days,
	date_key)


SELECT 
    prescription_id ,
	patient_id ,
    doctor_id ,
    medication ,
	prescriptions_date ,
	duration_days ,
	date_Key = CONVERT(INT, FORMAT(prescriptions_date, 'yyyyMMdd'))
FROM bronze.prescriptions


/* _________________________________________________


    visits (silver.visits):


_________________________________________________*/

PRINT '>> TRUNCATE TABLE silver.visits '
TRUNCATE TABLE silver.visits;
PRINT '>> INSERT TABLE silver.visits '

INSERT INTO silver.visits(

    visit_id ,
	patient_id ,
    doctor_id ,
    visit_date ,
	visit_type ,
	department,
	date_Key )


SELECT 
    visit_id ,
	patient_id ,
    doctor_id ,
    visit_date ,
	visit_type ,
	department ,
	date_Key = CONVERT(INT, FORMAT(visit_date, 'yyyyMMdd'))
FROM bronze.visits

/* _________________________________________________


    date (silver.dim_date):


_________________________________________________*/

PRINT '>> TRUNCATE TABLE silver.visits '
TRUNCATE TABLE silver.dim_date;
PRINT '>> INSERT TABLE silver.visits '


;WITH dates AS (
    SELECT CAST('1900-01-01' AS DATE) AS dt
    UNION ALL
    SELECT DATEADD(DAY, 1, dt)
    FROM dates
    WHERE dt < GETDATE()
)
INSERT INTO silver.dim_date
SELECT
	CONVERT(INT, FORMAT(dt, 'yyyyMMdd')) AS date_Key,
    dt
FROM dates
OPTION (MAXRECURSION 0);
GO




