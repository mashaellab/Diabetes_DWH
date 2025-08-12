# Diabetes Data Warehouse Project

## Overview
This project implements a structured Data Warehouse for diabetes patient data using a 3-layer architecture:
- **Bronze Layer:** Raw data ingestion (staging area)
- **Silver Layer:** Cleaned and transformed data
- **Gold Layer:** Analytical layer with dimension and fact views for reporting

---

## Layers Detail

### 1. Bronze Layer (Staging)
- Collects raw source data as-is without modification.
- Includes tables: `patient`, `doctor`, `lab_results`, `prescriptions`, `visits`.
- Serves as the landing zone for all incoming data.

### 2. Silver Layer (Cleaned & Transformed)
- Cleans and standardizes raw data from Bronze.
- Fixes data quality issues (e.g., normalizes gender values, replaces negative lab results with zero).
- Adds a unified `date_key` in `yyyyMMdd` format for consistent joins.
- Stores clean, well-structured tables ready for analytical use.

### 3. Gold Layer (Analytical Views)
- Creates dimension views: `dim_patient`, `dim_doctor`, `dim_date`.
- Creates fact views: `fact_lab_results`, `fact_visits`, `fact_prescriptions`.
- Includes a patient summary fact view (`fact_patient_summary`) aggregating counts and last dates for labs, visits, and prescriptions.
- These views enable straightforward, performant querying and reporting.


---

## How to Use
1. Load raw data into Bronze layer.
2. Run transformations and clean data into Silver layer.
3. Build Gold layer views for reporting.
4. Connect BI tools (e.g., Power BI) to Gold views for dashboards and analysis.
5. Extend Gold views as needed for custom metrics or new reports.


