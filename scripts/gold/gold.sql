/* _________________________________________________



    patient Dimension View (gold.dim_patient)

    
    
_________________________________________________*/

CREATE OR ALTER VIEW gold.dim_patient AS
SELECT 
    pt_id AS patient_id,
    pt_name AS patient_name,
    pt_gndr AS gender,
    pt_birth_date AS birthday,
    pt_diagnosis_date AS diagnosis_date
FROM silver.patient;

/* _________________________________________________



    doctor Dimension View (gold.dim_doctor)



_________________________________________________*/


CREATE OR ALTER VIEW gold.dim_doctor AS
SELECT 
    dr_id AS doctor_id,
    dr_name AS doctor_name,
    dr_specialty AS specialty
FROM silver.doctor;



/* _________________________________________________



    lab_results fact View (gold.lab_results)

    
    
_________________________________________________*/

CREATE OR ALTER VIEW gold.fact_lab_results AS
SELECT 
    lab_id,
    patient_id AS patient_name,
    lab_date,
    lab_type,
    lab_value,
	date_key
FROM silver.lab_results

/* _________________________________________________



   visits fact View (gold.fact_visits)

    
    
_________________________________________________*/

CREATE OR ALTER VIEW gold.fact_visits AS
SELECT 
    v.visit_id,
    v.patient_id AS patient_name,
    v.doctor_id AS doctor_name,
    v.visit_date,
    v.visit_type,
    v.department,
	v.date_key 
FROM silver.visits v



/* _________________________________________________



   prescriptions fact View (gold.fact_prescriptions)

    
    
_________________________________________________*/


CREATE OR ALTER VIEW gold.fact_prescriptions AS
SELECT 
    pr.prescription_id,
    pr.patient_id AS patient_name,
    pr.doctor_id AS doctor_name,
    pr.medication,
    pr.prescriptions_date,
    pr.duration_days,
	pr.date_key
FROM silver.prescriptions pr






/* _________________________________________________



   dim_date View (gold.dim_date)

    
    
_________________________________________________*/




CREATE OR ALTER VIEW gold.dim_date AS
SELECT 
	date_key,
	full_date
FROM silver.dim_date





/* _________________________________________________



   fact lab_results View (gold.fact_lab_results)



_________________________________________________*/



CREATE VIEW gold.fact_patient_summary AS
SELECT 
    p.pt_id,
    p.pt_name,
    p.pt_gndr,
    p.pt_birth_date,
    p.pt_diagnosis_date,

    COUNT(DISTINCT l.lab_id) AS total_labs,
    MAX(l.lab_date) AS last_lab_date,

    COUNT(DISTINCT v.visit_id) AS total_visits,
    MAX(v.visit_date) AS last_visit_date,

    COUNT(DISTINCT pr.prescription_id) AS total_prescriptions,
    MAX(pr.prescriptions_date) AS last_prescription_date

FROM silver.patient p
LEFT JOIN silver.lab_results l ON p.pt_id = l.patient_id
LEFT JOIN silver.visits v ON p.pt_id = v.patient_id
LEFT JOIN silver.prescriptions pr ON p.pt_id = pr.patient_id
GROUP BY 
    p.pt_id, p.pt_name, p.pt_gndr, p.pt_birth_date, p.pt_diagnosis_date;
