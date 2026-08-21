# Hospital Management Database System

A relational database project designed to integrate hospital operations, pharmacy management, patient and staff information, FDA drug data, and adverse-event reporting into a structured MySQL database.

The project focuses on relational database design, normalization, data integration, referential integrity, and SQL-based analysis across multiple healthcare data domains.

## Project Overview

Healthcare systems generate data across multiple independent areas such as patient management, pharmacy operations, prescriptions, billing, drug information, and adverse-event reporting.

This project integrates these areas into a unified relational database that supports structured storage, relationships between healthcare entities, and analytical SQL queries.

The database combines:

- People and patient management
- Pharmacy and prescription management
- Hospital operations
- Drugs@FDA data
- FDA Adverse Event Reporting System (FAERS) data

## Technologies Used

- MySQL
- SQL
- Relational Database Design
- ER Modeling
- Database Normalization
- Referential Integrity
- Drugs@FDA Dataset
- FAERS Dataset

## Database Architecture

The system contains multiple interconnected subsystems.

### People Management

Manages core hospital entities including:

- Patients
- Doctors
- Employees
- Users
- Roles and permissions
- Appointments
- Insurance
- Hospitals
- Laboratory tests and results

### Pharmacy Management

Supports medication and pharmacy-related operations including:

- Medicines
- Prescriptions
- Prescription drugs
- Patient orders
- Ordered drugs
- Billing
- Inventory-related notifications
- Medication disposal

### Drugs@FDA

Integrates FDA drug-approval information including:

- Applications
- Products
- Submissions
- Marketing status
- Submission classifications
- Application documents
- Therapeutic equivalence information

### FAERS

Integrates adverse-event information from the FDA Adverse Event Reporting System, including:

- Patient demographics
- Reported drugs
- Drug indications
- Adverse reactions
- Patient outcomes
- Therapy information
- Report sources

## ER Diagram

The merged ER model represents relationships across hospital management, pharmacy operations, Drugs@FDA, and FAERS data.

![Merged ER Diagram](diagrams/merged_er_diagram.png)

## SQL Analysis

The project includes analytical SQL queries using:

- Multi-table JOIN operations
- GROUP BY and HAVING
- Aggregate functions
- DISTINCT aggregation
- Date-based filtering
- CASE expressions
- Calculated fields
- Sorting and ranking
- Cross-subsystem analysis

Example analyses include:

- Identifying FDA drugs available in multiple dosage forms and strengths
- Comparing active ingredients across FDA submission classes
- Finding patients with outstanding balances
- Summarizing patient billing and insurance payments
- Analyzing drug indications and dosage-form variations
- Examining adverse reactions associated with drug records
- Comparing adverse-event outcomes across therapy-duration categories
- Identifying frequently reported reactions by patient age group

## Data Integrity

The schema uses relational database constraints including:

- Primary keys
- Foreign keys
- Unique constraints
- NOT NULL constraints
- CHECK constraints
- Composite keys

Foreign-key relationships connect entities across subsystems to maintain consistency between patients, doctors, prescriptions, orders, demographic records, and adverse-event information.

## Repository Structure

```text
hospital-management-database-system/
│
├── diagrams/
│   └── merged_er_diagram.png
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   ├── 04_load_external_data.sql
│   ├── 05_complex_queries.sql
│   └── 06_constraints_and_integrity.sql
│
├── .gitignore
└── README.md
```

## Running the Project

### 1. Create the database

Run:

```text
sql/01_create_database.sql
```

### 2. Create the tables

Run:

```text
sql/02_create_tables.sql
```

### 3. Insert sample hospital data

Run:

```text
sql/03_insert_sample_data.sql
```

### 4. Apply additional constraints

Run:

```text
sql/06_constraints_and_integrity.sql
```

### 5. Load external datasets

Update the local dataset paths inside:

```text
sql/04_load_external_data.sql
```

Then execute the script to load the Drugs@FDA and FAERS datasets.

### 6. Run analytical queries

Execute:

```text
sql/05_complex_queries.sql
```

to explore the analytical SQL examples.

## Dataset Sources

This project uses publicly available healthcare datasets from the U.S. Food and Drug Administration:

**Drugs@FDA** provides information about FDA-approved drug products, applications, submissions, and marketing status.

**FAERS (FDA Adverse Event Reporting System)** contains adverse-event and medication-error reports submitted to the FDA.

Large raw dataset files are not stored directly in this repository. The SQL loading script contains configurable paths for importing locally downloaded dataset files.

## Key Skills Demonstrated

- Relational database design
- SQL development
- Data modeling
- ER diagram design
- Database normalization
- Data integration
- Complex SQL joins
- Aggregation and analytical queries
- Data integrity and validation
- Healthcare data modeling
