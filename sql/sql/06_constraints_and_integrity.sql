-- ============================================================
-- Hospital Management Database System
-- Constraints and Referential Integrity
-- ============================================================

USE Bradley_Hospital;


-- ============================================================
-- People Management Constraints
-- ============================================================

ALTER TABLE Patient
    MODIFY Name VARCHAR(100) NOT NULL,
    MODIFY Date_of_Birth DATE NOT NULL;

ALTER TABLE Patient
    ADD CONSTRAINT fk_patient_insurance
    FOREIGN KEY (Insurance_ID)
    REFERENCES Insurance(Insurance_ID);


ALTER TABLE Doctor
    MODIFY Specialization VARCHAR(50) NOT NULL,
    ADD CONSTRAINT uq_doctor_license
    UNIQUE (License_Number);


ALTER TABLE Appointment
    MODIFY Appointment_Date DATE NOT NULL,
    MODIFY Status ENUM('Scheduled', 'Completed', 'Canceled') NOT NULL;


-- ============================================================
-- Pharmacy Management Constraints
-- ============================================================

ALTER TABLE Prescription
    MODIFY Prescription_Date DATE NOT NULL,
    MODIFY Refill_Limit INT NOT NULL,
    ADD CONSTRAINT chk_prescription_refill
    CHECK (Refill_Limit >= 0);


ALTER TABLE Patient_Order
    MODIFY Order_Date DATE NOT NULL,
    MODIFY Total_Amount DECIMAL(10,2) NOT NULL,
    ADD CONSTRAINT chk_order_total
    CHECK (Total_Amount >= 0);


ALTER TABLE Ordered_Drugs
    MODIFY Quantity INT NOT NULL,
    MODIFY Price DECIMAL(10,2) NOT NULL,
    ADD CONSTRAINT chk_ordered_drug_quantity
    CHECK (Quantity > 0);
-- ============================================================
-- FAERS Referential Integrity
-- ============================================================

ALTER TABLE Drug
    MODIFY drugname VARCHAR(147) NOT NULL,
    ADD CONSTRAINT chk_drug_dose
    CHECK (dose_amt IS NULL OR dose_amt > 0);


ALTER TABLE Therapy
    ADD CONSTRAINT fk_therapy_demographic
    FOREIGN KEY (primaryid)
    REFERENCES Demographic(primaryid),
    ADD CONSTRAINT chk_therapy_duration
    CHECK (dur IS NULL OR dur >= 0);


ALTER TABLE Indication
    MODIFY indi_pt VARCHAR(88) NOT NULL,
    ADD CONSTRAINT fk_indication_demographic
    FOREIGN KEY (primaryid)
    REFERENCES Demographic(primaryid);


ALTER TABLE Reaction
    MODIFY pt VARCHAR(88) NOT NULL,
    ADD CONSTRAINT fk_reaction_demographic
    FOREIGN KEY (primaryid)
    REFERENCES Demographic(primaryid);


ALTER TABLE Outcome
    ADD CONSTRAINT fk_outcome_demographic
    FOREIGN KEY (primaryid)
    REFERENCES Demographic(primaryid);


ALTER TABLE Report_Sources
    ADD CONSTRAINT fk_report_sources_demographic
    FOREIGN KEY (primaryid)
    REFERENCES Demographic(primaryid);
