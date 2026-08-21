-- ============================================================
-- External Dataset Loading
-- Drugs@FDA and FAERS
-- ============================================================

USE Bradley_Hospital;

-- NOTE:
-- Replace the example file paths below with the local paths
-- where the Drugs@FDA and FAERS datasets are stored.
-- MySQL must be configured to allow LOCAL INFILE.


-- ============================================================
-- Drugs@FDA Dataset
-- ============================================================

LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/ActionTypes_Lookup.txt'
INTO TABLE ActionTypes_Lookup
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ActionTypes_LookupID,
    ActionTypes_LookupDescription,
    SupplCategoryLevel1Code,
    SupplCategoryLevel2Code
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/ApplicationDocs.txt'
INTO TABLE ApplicationDocs
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplicationDocsID,
    ApplicationDocsTypeID,
    ApplNo,
    SubmissionType,
    SubmissionNo,
    ApplicationDocsTitle,
    ApplicationDocsURL,
    ApplicationDocsDate
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/Applications.txt'
INTO TABLE Applications
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplNo,
    ApplType,
    ApplPublicNotes,
    SponsorName
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/ApplicationDocsType_Lookup.txt'
INTO TABLE ApplicationDocsType_Lookup
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplicationDocsType_Lookup_ID,
    ApplicationDocsType_Lookup_Description
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/Products.txt'
INTO TABLE Products
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplNo,
    ProductNo,
    Form,
    Strength,
    ReferenceDrug,
    DrugName,
    ActiveIngredient,
    ReferenceStandard
);
LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/Submissions.txt'
INTO TABLE Submissions
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplNo,
    SubmissionClassCodeID,
    SubmissionType,
    SubmissionNo,
    SubmissionStatus,
    SubmissionStatusDate,
    SubmissionsPublicNotes,
    ReviewPriority
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/MarketingStatus_Lookup.txt'
INTO TABLE MarketingStatus_Lookup
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    MarketingStatusID,
    MarketingStatusDescription
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/MarketingStatus.txt'
INTO TABLE MarketingStatus
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplNo,
    ProductNo,
    MarketingStatusID
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/SubmissionClass_Lookup.txt'
INTO TABLE SubmissionClass_Lookup
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    SubmissionClassCodeID,
    SubmissionClassCode,
    SubmissionClassCodeDescription
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/SubmissionPropertyType.txt'
INTO TABLE SubmissionPropertyType
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    SubmissionPropertyTypeID,
    ApplNo,
    SubmissionType,
    SubmissionNo,
    SubmissionPropertyTypeCode
);


LOAD DATA LOCAL INFILE '/path/to/DrugsFDA/TE.txt'
INTO TABLE TE
FIELDS TERMINATED BY '\t'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    ApplNo,
    ProductNo,
    MarketingStatusID,
    TECode
);
-- ============================================================
-- FAERS Dataset
-- FDA Adverse Event Reporting System
-- ============================================================

LOAD DATA LOCAL INFILE '/path/to/FAERS/DEMO24Q2.txt'
INTO TABLE Demographic
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    caseversion,
    i_f_code,
    event_dt,
    mfr_dt,
    init_fda_dt,
    fda_dt,
    rept_cod,
    auth_num,
    mfr_num,
    mfr_sndr,
    lit_ref,
    age,
    age_cod,
    age_grp,
    sex,
    e_sub,
    wt,
    wt_cod,
    rept_dt,
    to_mfr,
    occp_cod,
    reporter_country,
    occr_country
);


LOAD DATA LOCAL INFILE '/path/to/FAERS/DRUG24Q2.txt'
INTO TABLE Drug
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    drug_seq,
    role_cod,
    drugname,
    prod_ai,
    val_vbm,
    route,
    dose_vbm,
    cum_dose_chr,
    cum_dose_unit,
    dechal,
    rechal,
    lot_num,
    exp_dt,
    nda_num,
    dose_amt,
    dose_unit,
    dose_form,
    dose_freq
);


LOAD DATA LOCAL INFILE '/path/to/FAERS/INDI24Q2.txt'
INTO TABLE Indication
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    indi_drug_seq,
    indi_pt
);


LOAD DATA LOCAL INFILE '/path/to/FAERS/OUTC24Q2.txt'
INTO TABLE Outcome
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    outc_cod
);


LOAD DATA LOCAL INFILE '/path/to/FAERS/REAC24Q2.txt'
INTO TABLE Reaction
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    pt,
    drug_rec_act
);


LOAD DATA LOCAL INFILE '/path/to/FAERS/THER24Q2.txt'
INTO TABLE Therapy
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    dsg_drug_seq,
    start_dt,
    end_dt,
    dur,
    dur_cod
);
-- ============================================================
-- FAERS Report Sources
-- ============================================================

LOAD DATA LOCAL INFILE '/path/to/FAERS/RPSR24Q2.txt'
INTO TABLE Report_Sources
FIELDS TERMINATED BY '$'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    primaryid,
    caseid,
    rpsr_cod
);
