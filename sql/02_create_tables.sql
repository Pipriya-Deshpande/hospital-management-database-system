-- ============================================================
-- Hospital Management Database System
-- People and Hospital Management Subsystem
-- ============================================================

USE Bradley_Hospital;

-- Role Table
CREATE TABLE Role (
    Role_ID INT PRIMARY KEY AUTO_INCREMENT,
    Role_Name VARCHAR(50) NOT NULL,
    Role_Description VARCHAR(255)
);

-- Permission Table
CREATE TABLE Permission (
    Permission_ID INT PRIMARY KEY AUTO_INCREMENT,
    Role_ID INT,
    Permission_Name VARCHAR(50),
    Module VARCHAR(50),
    FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

-- User Table
CREATE TABLE User (
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL,
    Role_ID INT,
    Name VARCHAR(100),
    Mobile VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255),
    FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

-- Employee Table
CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Position VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Start_Date DATE,
    End_Date DATE,
    Salary DECIMAL(10, 2),
    Role_ID INT,
    FOREIGN KEY (Role_ID) REFERENCES Role(Role_ID)
);

-- Patient Table
CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Date_of_Birth DATE,
    Gender ENUM('Male', 'Female', 'Other'),
    Address VARCHAR(255),
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Insurance_ID INT
);

-- Insurance Table
CREATE TABLE Insurance (
    Insurance_ID INT PRIMARY KEY AUTO_INCREMENT,
    Company_Name VARCHAR(100) NOT NULL,
    Start_Date DATE,
    End_Date DATE,
    Coverage_Details VARCHAR(255)
);

-- Doctor Table
CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50),
    Mobile VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    License_Number VARCHAR(50),
    Address VARCHAR(255)
);

-- Hospital Table
CREATE TABLE Hospital (
    Hospital_ID INT PRIMARY KEY AUTO_INCREMENT,
    Hospital_Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50),
    Address VARCHAR(255),
    Contact_Number VARCHAR(15)
);
-- ============================================================
-- Pharmacy and Clinical Management Tables
-- ============================================================

-- Patient Order Table
CREATE TABLE Patient_Order (
    Patient_Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT,
    Employee_ID INT,
    Order_Date DATE,
    Total_Amount DECIMAL(10, 2),
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

-- Bill Table
CREATE TABLE Bill (
    Bill_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_Order_ID INT,
    Insurance_Pay DECIMAL(10, 2),
    Customer_Pay DECIMAL(10, 2),
    Total_Amount DECIMAL(10, 2),
    FOREIGN KEY (Patient_Order_ID)
        REFERENCES Patient_Order(Patient_Order_ID)
);

-- Ordered Drugs Table
CREATE TABLE Ordered_Drugs (
    Ordered_Drug_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_Order_ID INT,
    Drug_Name VARCHAR(100),
    Quantity INT,
    Price DECIMAL(10, 2),
    FOREIGN KEY (Patient_Order_ID)
        REFERENCES Patient_Order(Patient_Order_ID)
);
-- ============================================================
-- Medication, Prescription, Appointment, and Lab Tables
-- ============================================================

-- Medicine Table
CREATE TABLE Medicine (
    Medicine_ID INT PRIMARY KEY AUTO_INCREMENT,
    Drug_Name VARCHAR(100) NOT NULL,
    Batch_No VARCHAR(50),
    Type VARCHAR(50),
    Manufacturer VARCHAR(100),
    Stock_Qty INT,
    Expiry_Date DATE
);

-- Disposal Table
CREATE TABLE Disposal (
    Disposal_ID INT PRIMARY KEY AUTO_INCREMENT,
    Medicine_ID INT,
    Disposal_Date DATE,
    Disposal_Type VARCHAR(50),
    Company VARCHAR(100),
    FOREIGN KEY (Medicine_ID) REFERENCES Medicine(Medicine_ID)
);

-- Notification Table
CREATE TABLE Notification (
    Notification_ID INT PRIMARY KEY AUTO_INCREMENT,
    Type VARCHAR(50),
    Message TEXT,
    Date_Time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Employee_ID INT,
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

-- Prescription Table
CREATE TABLE Prescription (
    Prescription_ID INT PRIMARY KEY AUTO_INCREMENT,
    Doctor_ID INT,
    Patient_ID INT,
    Prescription_Date DATE,
    Refill_Limit INT,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID)
);

-- Prescription Drug Table
CREATE TABLE Prescription_Drug (
    Prescription_Drug_ID INT PRIMARY KEY AUTO_INCREMENT,
    Prescription_ID INT,
    Drug_Name VARCHAR(100),
    Quantity INT,
    Refill_Limit INT,
    FOREIGN KEY (Prescription_ID)
        REFERENCES Prescription(Prescription_ID)
);

-- Appointment Table
CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT,
    Doctor_ID INT,
    Appointment_Date DATE,
    Status ENUM('Scheduled', 'Completed', 'Canceled'),
    Reason VARCHAR(255),
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID)
);

-- Lab Test Table
CREATE TABLE Lab_Test (
    Test_ID INT PRIMARY KEY AUTO_INCREMENT,
    Test_Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Normal_Range VARCHAR(50)
);

-- Lab Result Table
CREATE TABLE Lab_Result (
    Result_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT,
    Test_ID INT,
    Appointment_ID INT,
    Result_Value VARCHAR(50),
    Test_Date DATE,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Test_ID) REFERENCES Lab_Test(Test_ID),
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID)
);
-- ============================================================
-- Drugs@FDA Subsystem
-- ============================================================

-- Action Types Lookup Table
CREATE TABLE ActionTypes_Lookup (
    ActionTypes_LookupID INT NOT NULL,
    ActionTypes_LookupDescription VARCHAR(100) NOT NULL,
    SupplCategoryLevel1Code VARCHAR(100) NULL,
    SupplCategoryLevel2Code VARCHAR(100) NULL,
    PRIMARY KEY (ActionTypes_LookupID)
);

-- Application Documents Table
CREATE TABLE ApplicationDocs (
    ApplicationDocsID INT NOT NULL,
    ApplicationDocsTypeID INT NOT NULL,
    ApplNo CHAR(6) NOT NULL,
    SubmissionType CHAR(10) NOT NULL,
    SubmissionNo INT NOT NULL,
    ApplicationDocsTitle VARCHAR(100) NULL,
    ApplicationDocsURL VARCHAR(200) NULL,
    ApplicationDocsDate DATETIME NULL,
    PRIMARY KEY (ApplicationDocsID)
);

-- Applications Table
CREATE TABLE Applications (
    ApplNo CHAR(6) NOT NULL,
    ApplType CHAR(5) NOT NULL,
    ApplPublicNotes VARCHAR(255) NULL,
    SponsorName CHAR(255) NULL,
    PRIMARY KEY (ApplNo)
);

-- Application Document Type Lookup
CREATE TABLE ApplicationDocsType_Lookup (
    ApplicationDocsType_Lookup_ID INT PRIMARY KEY,
    ApplicationDocsType_Lookup_Description VARCHAR(200) NOT NULL
);

-- Products Table
CREATE TABLE Products (
    ApplNo CHAR(6) NOT NULL,
    ProductNo CHAR(6) NOT NULL,
    Form VARCHAR(255) NULL,
    Strength VARCHAR(240) NULL,
    ReferenceDrug INT NULL,
    DrugName VARCHAR(125) NULL,
    ActiveIngredient VARCHAR(255) NULL,
    ReferenceStandard INT NULL,
    PRIMARY KEY (ApplNo, ProductNo)
);

-- Submissions Table
CREATE TABLE Submissions (
    ApplNo CHAR(6) NOT NULL,
    SubmissionClassCodeID INT NULL,
    SubmissionType CHAR(10) NOT NULL,
    SubmissionNo INT NOT NULL,
    SubmissionStatus CHAR(2) NULL,
    SubmissionStatusDate DATETIME NULL,
    SubmissionsPublicNotes VARCHAR(255) NULL,
    ReviewPriority VARCHAR(20) NULL,
    PRIMARY KEY (ApplNo, SubmissionNo, SubmissionType),
    FOREIGN KEY (ApplNo) REFERENCES Applications(ApplNo)
);

-- Marketing Status Lookup
CREATE TABLE MarketingStatus_Lookup (
    MarketingStatusID INT NOT NULL,
    MarketingStatusDescription VARCHAR(200) NOT NULL,
    PRIMARY KEY (MarketingStatusID)
);

-- Marketing Status Table
CREATE TABLE MarketingStatus (
    ApplNo CHAR(6) NOT NULL,
    ProductNo CHAR(6) NOT NULL,
    MarketingStatusID INT NOT NULL,
    PRIMARY KEY (ApplNo, ProductNo, MarketingStatusID)
);

-- Submission Class Lookup
CREATE TABLE SubmissionClass_Lookup (
    SubmissionClassCodeID INT PRIMARY KEY,
    SubmissionClassCode VARCHAR(50) NOT NULL,
    SubmissionClassCodeDescription VARCHAR(500) NULL
);

-- Submission Property Type
CREATE TABLE SubmissionPropertyType (
    SubmissionPropertyTypeID INT NOT NULL,
    ApplNo CHAR(6) NOT NULL,
    SubmissionType CHAR(10) NOT NULL,
    SubmissionNo INT NOT NULL,
    SubmissionPropertyTypeCode VARCHAR(50) NOT NULL,
    PRIMARY KEY (
        ApplNo,
        SubmissionType,
        SubmissionPropertyTypeCode,
        SubmissionPropertyTypeID
    )
);

-- Therapeutic Equivalence Table
CREATE TABLE TE (
    ApplNo CHAR(6) NOT NULL,
    ProductNo CHAR(3) NOT NULL,
    MarketingStatusID INT NOT NULL,
    TECode VARCHAR(100) NOT NULL,
    PRIMARY KEY (
        ApplNo,
        ProductNo,
        MarketingStatusID,
        TECode
    )
);
-- ============================================================
-- FAERS Subsystem
-- FDA Adverse Event Reporting System
-- ============================================================

-- Demographic Table
CREATE TABLE Demographic (
    primaryid DOUBLE,
    caseid BIGINT,
    caseversion INT,
    i_f_code CHAR(1),
    event_dt DATE,
    mfr_dt DATE,
    mfr_dt_num FLOAT,
    init_fda_dt DATE,
    fda_dt DATE,
    rept_cod CHAR(5),
    auth_num VARCHAR(71),
    mfr_num VARCHAR(89),
    mfr_sndr VARCHAR(55),
    lit_ref VARCHAR(500),
    age BIGINT,
    age_cod CHAR(3),
    age_grp CHAR(1),
    sex CHAR(3),
    e_sub CHAR(1),
    wt FLOAT,
    wt_cod CHAR(3),
    rept_dt DATE,
    to_mfr CHAR(1),
    occp_cod CHAR(2),
    reporter_country VARCHAR(21),
    occr_country CHAR(2),
    PRIMARY KEY (primaryid)
);

-- Drug Table
CREATE TABLE Drug (
    primaryid DOUBLE,
    caseid BIGINT,
    drug_seq INT,
    role_cod CHAR(2),
    drugname VARCHAR(147),
    prod_ai VARCHAR(300),
    val_vbm TINYINT,
    route VARCHAR(37),
    dose_vbm VARCHAR(238),
    cum_dose_chr DOUBLE,
    cum_dose_unit CHAR(5),
    dechal CHAR(1),
    rechal CHAR(1),
    lot_num VARCHAR(36),
    exp_dt DATE,
    nda_num DOUBLE,
    dose_amt FLOAT,
    dose_unit CHAR(7),
    dose_form VARCHAR(48),
    dose_freq VARCHAR(10),
    PRIMARY KEY (primaryid, drug_seq)
);

-- Indication Table
CREATE TABLE Indication (
    primaryid DOUBLE,
    caseid BIGINT,
    indi_drug_seq INT,
    indi_pt VARCHAR(88),
    PRIMARY KEY (primaryid, indi_pt, indi_drug_seq)
);

-- Outcome Table
CREATE TABLE Outcome (
    primaryid DOUBLE,
    caseid BIGINT,
    outc_cod VARCHAR(2),
    PRIMARY KEY (primaryid, outc_cod)
);

-- Reaction Table
CREATE TABLE Reaction (
    primaryid DOUBLE,
    caseid BIGINT,
    pt VARCHAR(88),
    drug_rec_act VARCHAR(255),
    PRIMARY KEY (primaryid, pt)
);

-- Therapy Table
CREATE TABLE Therapy (
    primaryid DOUBLE,
    caseid BIGINT,
    dsg_drug_seq INT,
    start_dt DATE,
    end_dt DATE,
    dur FLOAT,
    dur_cod VARCHAR(3),
    PRIMARY KEY (primaryid, dsg_drug_seq, dur, dur_cod)
);
-- Report Sources Table
CREATE TABLE Report_Sources (
    primaryid DOUBLE NOT NULL,
    caseid BIGINT,
    rpsr_cod VARCHAR(10) NOT NULL,

    PRIMARY KEY (primaryid, rpsr_cod),

    FOREIGN KEY (primaryid)
        REFERENCES Demographic(primaryid)
);
