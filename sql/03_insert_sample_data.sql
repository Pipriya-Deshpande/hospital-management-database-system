-- ============================================================
-- Hospital Management Database System
-- Sample Data
-- ============================================================

USE Bradley_Hospital;

-- ============================================================
-- Roles and Permissions
-- ============================================================

INSERT INTO Role (Role_Name, Role_Description) VALUES
('Admin', 'System administrator with full access to manage all modules and settings'),
('Doctor', 'Medical doctor responsible for diagnosing and treating patients'),
('Pharmacist', 'Pharmacy staff handling prescriptions and medication inventory'),
('Nurse', 'Nursing staff providing patient care and assistance'),
('Receptionist', 'Front desk staff managing patient appointments and check-ins'),
('Lab Technician', 'Conducts and records lab tests and results');

INSERT INTO Permission (Role_ID, Permission_Name, Module) VALUES
(1, 'Manage Users', 'System Management'),
(1, 'View All Roles', 'System Management'),
(2, 'Access Patient Records', 'Patient Management'),
(2, 'Prescribe Medication', 'Prescription Management'),
(3, 'Dispense Medication', 'Pharmacy'),
(3, 'Update Inventory', 'Pharmacy');
-- ============================================================
-- Employees
-- ============================================================

INSERT INTO Employee
(Name, Position, Phone, Email, Start_Date, Salary, Role_ID)
VALUES
('Alice Admin', 'Administrator', '555-1111',
 'alice.admin@hospital.org', '2022-01-01', 70000, 1),

('Dr. John Smith', 'Cardiologist', '555-2222',
 'john.smith@hospital.org', '2021-02-15', 150000, 2),

('Paul Pharmacist', 'Pharmacist', '555-3333',
 'paul.pharm@hospital.org', '2020-03-10', 85000, 3),

('Emily Nurse', 'Nurse', '555-4444',
 'emily.nurse@hospital.org', '2021-05-01', 50000, 4),

('Linda Reception', 'Receptionist', '555-5555',
 'linda.recept@hospital.org', '2019-07-22', 40000, 5),

('Jim Reception', 'Receptionist', '555-0003',
 'jim.reception@hospital.org', '2020-06-20', 41000, 5),

('Alex Lab', 'Lab Technician', '555-0004',
 'alex.lab@hospital.org', '2021-07-25', 61000, 6),

('Susan Pharmacy', 'Pharmacist', '555-0005',
 'susan.pharm@hospital.org', '2019-10-10', 86000, 3);
-- ============================================================
-- System Users
-- ============================================================

INSERT INTO User
(Username, Password, Role_ID, Name, Mobile, Email, Address)
VALUES
('admin1', 'securePass123', 1, 'Alice Admin',
 '555-1111', 'alice.admin@hospital.org', '123 Admin St'),

('doc_john', 'docPass456', 2, 'Dr. John Smith',
 '555-2222', 'john.smith@hospital.org', '456 Doctor Ave'),

('pharm_paul', 'pharmPass789', 3, 'Paul Pharmacist',
 '555-3333', 'paul.pharm@hospital.org', '789 Pharmacy Ln'),

('nurse_emily', 'nursePass101', 4, 'Emily Nurse',
 '555-4444', 'emily.nurse@hospital.org', '101 Nurse St'),

('recept_linda', 'receptPass202', 5, 'Linda Reception',
 '555-5555', 'linda.recept@hospital.org', '555 Front Desk St'),

('lab_tech_mary', 'labPass303', 6, 'Mary Lab',
 '555-6666', 'mary.lab@hospital.org', '666 Lab St');


-- ============================================================
-- Patients
-- ============================================================

INSERT INTO Patient
(Name, Date_of_Birth, Gender, Address, Phone, Email)
VALUES
('John Doe', '1980-07-14', 'Male',
 '789 Patient St', '555-5551', 'john.doe@gmail.com'),

('Jane Smith', '1985-04-25', 'Female',
 '456 Patient Rd', '555-5552', 'jane.smith@gmail.com'),

('Sam Wilson', '1992-08-11', 'Male',
 '123 Patient Ln', '555-5553', 'sam.wilson@gmail.com'),

('Emily Clark', '1978-03-22', 'Female',
 '321 Patient Blvd', '555-5554', 'emily.clark@gmail.com'),

('Michael Brown', '1990-01-15', 'Male',
 '654 Patient Ave', '555-5555', 'michael.brown@gmail.com'),

('Sophia Lee', '1995-06-30', 'Female',
 '111 Patient Dr', '555-5556', 'sophia.lee@gmail.com');
-- ============================================================
-- Hospitals
-- ============================================================

INSERT INTO Hospital
(Hospital_Name, Type, Address, Contact_Number)
VALUES
('Central Hospital', 'General', '123 Hospital Way', '555-1111'),
('City Clinic', 'Outpatient', '456 Clinic St', '555-2222'),
('Northside Health', 'Specialty', '789 Northside Ave', '555-3333'),
('Downtown Medical Center', 'Emergency', '101 Downtown Blvd', '555-4444'),
('Eastside Pediatrics', 'Pediatrics', '202 Eastside Rd', '555-5555');


-- ============================================================
-- Insurance
-- ============================================================

INSERT INTO Insurance
(Company_Name, Start_Date, End_Date, Coverage_Details)
VALUES
('HealthSecure', '2023-01-01', '2023-12-31', 'Full Coverage'),
('MediCare', '2023-01-01', '2023-12-31', 'Partial Coverage'),
('LifeCare', '2023-01-01', '2023-12-31', 'Basic Coverage'),
('WellnessCo', '2023-01-01', '2023-12-31', 'Full Coverage'),
('PrimeHealth', '2023-01-01', '2023-12-31', 'Extended Coverage'),
('SilverCare', '2023-01-01', '2023-12-31', 'Partial Coverage');


-- ============================================================
-- Patient Orders
-- ============================================================

INSERT INTO Patient_Order
(Patient_ID, Employee_ID, Order_Date, Total_Amount)
VALUES
(1, 2, '2023-11-10', 150.00),
(2, 3, '2023-11-12', 200.00),
(3, 4, '2023-11-15', 75.00),
(4, 2, '2023-11-17', 120.00),
(5, 3, '2023-11-18', 90.00),
(6, 4, '2023-11-20', 110.00);


-- ============================================================
-- Billing
-- ============================================================

INSERT INTO Bill
(Patient_Order_ID, Insurance_Pay, Customer_Pay, Total_Amount)
VALUES
(1, 100.00, 50.00, 150.00),
(2, 120.00, 80.00, 200.00),
(3, 50.00, 25.00, 75.00),
(4, 90.00, 30.00, 120.00),
(5, 70.00, 20.00, 90.00),
(6, 80.00, 30.00, 110.00);


-- ============================================================
-- Ordered Drugs
-- ============================================================

INSERT INTO Ordered_Drugs
(Patient_Order_ID, Drug_Name, Quantity, Price)
VALUES
(1, 'Aspirin', 2, 30.00),
(1, 'Tylenol', 1, 90.00),
(2, 'Ibuprofen', 3, 20.00),
(2, 'Amoxicillin', 1, 140.00),
(3, 'Cough Syrup', 1, 25.00),
(3, 'Paracetamol', 1, 50.00);


-- ============================================================
-- Medicine Inventory
-- ============================================================

INSERT INTO Medicine
(Drug_Name, Batch_No, Type, Manufacturer, Stock_Qty, Expiry_Date)
VALUES
('Aspirin', 'BATCH001', 'Tablet', 'PharmaCorp', 100, '2024-01-01'),
('Tylenol', 'BATCH002', 'Capsule', 'HealthCorp', 50, '2024-06-01'),
('Ibuprofen', 'BATCH003', 'Tablet', 'MedicaInc', 200, '2024-09-01'),
('Amoxicillin', 'BATCH004', 'Capsule', 'PharmaPlus', 150, '2024-05-01'),
('Cough Syrup', 'BATCH005', 'Liquid', 'HealthWell', 80, '2024-02-01'),
('Paracetamol', 'BATCH006', 'Tablet', 'PharmaLife', 180, '2024-08-01');
-- ============================================================
-- Prescriptions
-- ============================================================

INSERT INTO Prescription
(Doctor_ID, Patient_ID, Prescription_Date, Refill_Limit)
VALUES
(1, 1, '2023-11-01', 2),
(1, 2, '2023-11-03', 3),
(2, 3, '2023-11-05', 1),
(3, 4, '2023-11-07', 2),
(4, 5, '2023-11-10', 2),
(5, 6, '2023-11-12', 1);


-- ============================================================
-- Prescription Drugs
-- ============================================================

INSERT INTO Prescription_Drug
(Prescription_ID, Drug_Name, Quantity, Refill_Limit)
VALUES
(1, 'Aspirin', 1, 2),
(2, 'Tylenol', 2, 3),
(3, 'Ibuprofen', 1, 1),
(4, 'Amoxicillin', 1, 2),
(5, 'Cough Syrup', 2, 2),
(6, 'Paracetamol', 1, 1);


-- ============================================================
-- Appointments
-- ============================================================

INSERT INTO Appointment
(Patient_ID, Doctor_ID, Appointment_Date, Status, Reason)
VALUES
(1, 1, '2023-11-01', 'Completed', 'Routine Checkup'),
(2, 1, '2023-11-02', 'Scheduled', 'Follow-up Consultation'),
(3, 2, '2023-11-05', 'Completed', 'Annual Physical'),
(4, 3, '2023-11-07', 'Scheduled', 'Consultation'),
(5, 4, '2023-11-10', 'Completed', 'Initial Consultation'),
(6, 5, '2023-11-12', 'Scheduled', 'Checkup');


-- ============================================================
-- Lab Tests
-- ============================================================

INSERT INTO Lab_Test
(Test_Name, Description, Normal_Range)
VALUES
('Blood Sugar', 'Blood sugar level test', '70-100 mg/dL'),
('Cholesterol', 'Total cholesterol level test', '0-200 mg/dL'),
('Hemoglobin', 'Hemoglobin level test', '12-16 g/dL'),
('Platelet Count', 'Platelet count test', '150-400 x 10^9/L'),
('WBC Count', 'White blood cell count test', '4-11 x 10^9/L'),
('RBC Count', 'Red blood cell count test', '4.5-5.9 x 10^6/uL');


-- ============================================================
-- Lab Results
-- ============================================================

INSERT INTO Lab_Result
(Patient_ID, Test_ID, Result_Value)
VALUES
(1, 1, '95 mg/dL'),
(1, 2, '180 mg/dL'),
(2, 1, '110 mg/dL'),
(2, 3, '14 g/dL'),
(3, 4, '250 x 10^9/L'),
(4, 5, '7 x 10^9/L');


-- ============================================================
-- Notifications
-- ============================================================

INSERT INTO Notification
(Type, Message, Date_Time, Employee_ID)
VALUES
('Order Alert', 'New order placed by John Doe',
 '2023-11-10 10:00:00', 2),

('Appointment Reminder', 'Appointment scheduled for Jane Smith',
 '2023-11-11 09:00:00', 3),

('Inventory Low', 'Low stock alert for Ibuprofen',
 '2023-11-12 11:00:00', 4),

('Lab Result Ready', 'Lab result for Sam Wilson available',
 '2023-11-13 14:00:00', 6),

('Billing Issue', 'Payment pending for John Doe',
 '2023-11-14 08:00:00', 8),

('Prescription Refill', 'Refill available for John Doe',
 '2023-11-15 12:00:00', 3);


-- ============================================================
-- Doctors
-- ============================================================

INSERT INTO Doctor
(Name, Specialization, Mobile, Email, License_Number, Address)
VALUES
('Dr. John Smith', 'Cardiologist', '555-1001',
 'john.smith@hospital.org', 'DOC1234', '456 Heart St'),

('Dr. Emily Clark', 'Dermatologist', '555-1002',
 'emily.clark@hospital.org', 'DOC2345', '123 Skin St'),

('Dr. Sarah Connor', 'Pediatrician', '555-1003',
 'sarah.connor@hospital.org', 'DOC3456', '789 Pediatric Ave'),

('Dr. Tom Hanks', 'Oncologist', '555-1004',
 'tom.hanks@hospital.org', 'DOC4567', '101 Cancer Blvd'),

('Dr. Lucy Heart', 'General Physician', '555-1005',
 'lucy.heart@hospital.org', 'DOC5678', '102 Health St'),

('Dr. David Banner', 'Neurologist', '555-1006',
 'david.banner@hospital.org', 'DOC6789', '203 Neuro Rd');
