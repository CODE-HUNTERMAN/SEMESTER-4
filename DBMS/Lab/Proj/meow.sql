DROP TABLE TREATMENTDISEASE CASCADE CONSTRAINTS;
DROP TABLE TREATMENT CASCADE CONSTRAINTS;
DROP TABLE TESTRESULT CASCADE CONSTRAINTS;
DROP TABLE PATIENTINSURANCE CASCADE CONSTRAINTS;
DROP TABLE LABTEST CASCADE CONSTRAINTS;
DROP TABLE INSURANCE CASCADE CONSTRAINTS;
DROP TABLE EMPLOYEE CASCADE CONSTRAINTS;
DROP TABLE DISEASE CASCADE CONSTRAINTS;
DROP TABLE DEPARTMENT CASCADE CONSTRAINTS;
DROP TABLE ADDRESS CASCADE CONSTRAINTS;
DROP TABLE PATIENT CASCADE CONSTRAINTS;
Drop table Appointment cascade constraints;

 
-- PATIENT Table (Create first since other tables re
rence it)
CREATE TABLE PATIENT (
    PatientID NUMBER PRIMARY KEY,
    FirstName VARCHAR2(50),
    LastName VARCHAR2(50),
    DOB DATE,
    Phone VARCHAR2(15)
);

-- ADDRESS Table (References PATIENT)
CREATE TABLE ADDRESS (
    AddressID NUMBER PRIMARY KEY,
    PatientID NUMBER,
    Street VARCHAR2(100),
    City VARCHAR2(50),
    State VARCHAR2(50),
    ZipCode VARCHAR2(10),
    CONSTRAINT fk_address_patient FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID)
);

-- DEPARTMENT Table
CREATE TABLE DEPARTMENT (
    DepartmentID NUMBER PRIMARY KEY,
    DeptName VARCHAR2(50),
    Location VARCHAR2(100)
);

-- EMPLOYEE Table (References DEPARTMENT)
CREATE TABLE EMPLOYEE (
    EmployeeID NUMBER PRIMARY KEY,
    DepartmentID NUMBER,
    FirstName VARCHAR2(50),
    LastName VARCHAR2(50),
    Role VARCHAR2(50),
    HireDate DATE,
    CONSTRAINT fk_employee_dept FOREIGN KEY (DepartmentID) REFERENCES DEPARTMENT(DepartmentID)
);


-- INSURANCE Table
CREATE TABLE INSURANCE (
    InsuranceID NUMBER PRIMARY KEY,
    ProviderName VARCHAR2(100),
    PolicyNumber VARCHAR2(50),
    CoverageDetails CLOB
);

-- PATIENTINSURANCE Table (References PATIENT and INSURANCE)
CREATE TABLE PATIENTINSURANCE (
    PatientInsID NUMBER PRIMARY KEY,
    PatientID NUMBER NOT NULL,
    InsuranceID NUMBER NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE,
    CONSTRAINT fk_pi_patient FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    CONSTRAINT fk_pi_insurance FOREIGN KEY (InsuranceID) REFERENCES INSURANCE(InsuranceID)
);

-- LABTEST Table
CREATE TABLE LABTEST (
    LabTestID NUMBER PRIMARY KEY,
    TestName VARCHAR2(100),
    TestType VARCHAR2(50),
    NormalRange VARCHAR2(50),
);


-- TESTRESULT Table (Weak Entity Set depending on LABTEST)
CREATE TABLE TESTRESULT (
    ResultID NUMBER, -- Weak key
    LabTestID NUMBER NOT NULL,
    TreatmentID NUMBER NOT NULL,
    TestDate TIMESTAMP NOT NULL,
    ResultValue VARCHAR2(100),
    PRIMARY KEY (ResultID, LabTestID), -- Composite primary key
    CONSTRAINT fk_result_labtest FOREIGN KEY (LabTestID) REFERENCES LABTEST(LabTestID),
    CONSTRAINT fk_result_treatment FOREIGN KEY (TreatmentID) REFERENCES TREATMENT(TreatmentID)
);

-- APPOINTMENT Table (References PATIENT and EMPLOYEE)
CREATE TABLE APPOINTMENT (
    AppointmentID NUMBER PRIMARY KEY,
    PatientID NUMBER,
    EmployeeID NUMBER,
    AppointmentDate TIMESTAMP,
    Status VARCHAR2(20) DEFAULT 'Scheduled',
    CONSTRAINT fk_appoint_patient FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    CONSTRAINT fk_appoint_employee FOREIGN KEY (EmployeeID) REFERENCES EMPLOYEE(EmployeeID)
);

-- TREATMENT Table
CREATE TABLE TREATMENT (
    TreatmentID NUMBER PRIMARY KEY,
    TreatmentDate DATE,
    DiagnosisNotes CLOB,
    PatientID NUMBER,
    EmployeeID NUMBER,
    CONSTRAINT fk_treatment_employee FOREIGN KEY (EmployeeID) REFERENCES EMPLOYEE(EmployeeID)
);

-- DISEASE Table
CREATE TABLE DISEASE (
    DiseaseID NUMBER PRIMARY KEY,
    DiseaseName VARCHAR2(100),
    Description CLOB, 
    ICDCode VARCHAR2(20)
);

-- TREATMENTDISEASE Table (Many-to-Many Bridge)
CREATE TABLE TREATMENTDISEASE (
    TreatmentDiseaseID NUMBER PRIMARY KEY,
    TreatmentID NUMBER,
    DiseaseID NUMBER,
    CONSTRAINT fk_td_treatment FOREIGN KEY (TreatmentID) REFERENCES TREATMENT(TreatmentID),
    CONSTRAINT fk_td_disease FOREIGN KEY (DiseaseID) REFERENCES DISEASE(DiseaseID)
);


-- Procedure sp_BookAppointment
CREATE OR REPLACE PROCEDURE sp_BookAppointment (
    p_PatientID IN NUMBER,
    p_DoctorID IN NUMBER,
    p_AppointmentDate IN TIMESTAMP,
    p_Notes IN CLOB,
    p_Message OUT VARCHAR2
) AS
    v_AppointmentID NUMBER;
    v_Count NUMBER;
BEGIN
    -- Validate Patient ID
    SELECT COUNT(*) INTO v_Count
    FROM PATIENT
    WHERE PatientID = p_PatientID;
    
    IF v_Count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Invalid Patient ID');
    END IF;
    
    -- Validate Doctor ID
    SELECT COUNT(*) INTO v_Count
    FROM EMPLOYEE
    WHERE EmployeeID = p_DoctorID AND Role = 'Doctor';
    
    IF v_Count = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Invalid Doctor ID or not a Doctor');
    END IF;
    
    -- Check for scheduling conflicts
    SELECT COUNT(*) INTO v_Count
    FROM APPOINTMENT
    WHERE EmployeeID = p_DoctorID
    AND AppointmentDate = p_AppointmentDate
    AND Status NOT IN ('Cancelled', 'No-Show');
    
    IF v_Count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Doctor is already booked at this time');
    END IF;
    
    -- Generate AppointmentID manually
    SELECT NVL(MAX(AppointmentID), 0) + 1 INTO v_AppointmentID FROM APPOINTMENT;
    
    -- Begin transaction
    INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status)
    VALUES (v_AppointmentID, p_PatientID, p_DoctorID, p_AppointmentDate, 'Scheduled');
    
    COMMIT;
    
    p_Message := 'Appointment booked successfully. ID: ' || v_AppointmentID;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_Message := 'Error: Appointment booking failed - ' || SQLERRM;
END;
/

-- Procedure sp_RegisterPatient
CREATE OR REPLACE PROCEDURE sp_RegisterPatient (
    p_FirstName IN VARCHAR2,
    p_LastName IN VARCHAR2,
    p_DOB IN DATE,
    p_Phone IN VARCHAR2,
    p_PatientID OUT NUMBER,
    p_Message OUT VARCHAR2
) AS
BEGIN
    -- Generate new PatientID
    SELECT NVL(MAX(PatientID), 0) + 1 INTO p_PatientID FROM PATIENT;
    
    -- Insert new patient
    INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone)
    VALUES (p_PatientID, p_FirstName, p_LastName, p_DOB, p_Phone);
    
    COMMIT;
    
    p_Message := 'Patient registered successfully. ID: ' || p_PatientID;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_Message := 'Error: Patient registration failed - ' || SQLERRM;
END;
/

-- Procedure sp_CancelAppointment
CREATE OR REPLACE PROCEDURE sp_CancelAppointment (
    p_AppointmentID IN NUMBER,
    p_Message OUT VARCHAR2
) AS
    v_Count NUMBER;
BEGIN
    -- Validate Appointment ID
    SELECT COUNT(*) INTO v_Count
    FROM APPOINTMENT
    WHERE AppointmentID = p_AppointmentID;
    
    IF v_Count = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Invalid Appointment ID');
    END IF;
    
    -- Update appointment status
    UPDATE APPOINTMENT
    SET Status = 'Cancelled'
    WHERE AppointmentID = p_AppointmentID;
    
    COMMIT;
    
    p_Message := 'Appointment cancelled successfully. ID: ' || p_AppointmentID;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        p_Message := 'Error: Appointment cancellation failed - ' || SQLERRM;
END;
/

-- Insert Sample Data (Manually assign IDs)
-- DEPARTMENT (6 rows)
INSERT INTO DEPARTMENT (DepartmentID, DeptName, Location) VALUES (1, 'Cardiology', 'Building A');
INSERT INTO DEPARTMENT (DepartmentID, DeptName, Location) VALUES (2, 'Pediatrics', 'Building B');
INSERT INTO DEPARTMENT (DepartmentID, DeptName, Location) VALUES (3, 'Orthopedics', 'Building C');
INSERT INTO DEPARTMENT (DepartmentID, DeptName, Location) VALUES (4, 'Neurology', 'Building D');
INSERT INTO DEPARTMENT (DepartmentID, DeptName, Location) VALUES (5, 'Oncology', 'Building E');
INSERT INTO DEPARTMENT (DepartmentID, DeptName, Location) VALUES (6, 'Dermatology', 'Building F');

-- EMPLOYEE (6 rows, all Doctors)
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (1, 1, 'John', 'Doe', 'Doctor', TO_DATE('2020-01-15', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (2, 2, 'Jane', 'Smith', 'Doctor', TO_DATE('2019-06-20', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (7, 2, 'Laura', 'Johnson', 'Doctor', TO_DATE('2021-08-15', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (8, 2, 'Mark', 'Anderson', 'Doctor', TO_DATE('2020-11-10', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (3, 3, 'Michael', 'Brown', 'Doctor', TO_DATE('2018-03-10', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (4, 4, 'Sarah', 'Davis', 'Doctor', TO_DATE('2021-09-05', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (5, 5, 'Robert', 'Wilson', 'Doctor', TO_DATE('2017-12-12', 'YYYY-MM-DD'));
INSERT INTO EMPLOYEE (EmployeeID, DepartmentID, FirstName, LastName, Role, HireDate) 
VALUES (6, 6, 'Emily', 'Taylor', 'Doctor', TO_DATE('2022-02-18', 'YYYY-MM-DD'));

-- PATIENT (6 rows)
INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone) 
VALUES (1, 'Alice', 'Johnson', TO_DATE('1990-05-10', 'YYYY-MM-DD'), '555-100-1000');
INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone) 
VALUES (2, 'Bob', 'Williams', TO_DATE('1985-08-22', 'YYYY-MM-DD'), '555-200-2000');
INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone) 
VALUES (3, 'Charlie', 'Brown', TO_DATE('1995-03-15', 'YYYY-MM-DD'), '555-300-3000');
INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone) 
VALUES (4, 'Diana', 'Lee', TO_DATE('1988-11-30', 'YYYY-MM-DD'), '555-400-4000');
INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone) 
VALUES (5, 'Eve', 'Martinez', TO_DATE('1992-07-12', 'YYYY-MM-DD'), '555-500-5000');
INSERT INTO PATIENT (PatientID, FirstName, LastName, DOB, Phone) 
VALUES (6, 'Frank', 'Garcia', TO_DATE('1980-04-25', 'YYYY-MM-DD'), '555-600-6000');

-- ADDRESS (6 rows)
INSERT INTO ADDRESS (AddressID, PatientID, Street, City, State, ZipCode) 
VALUES (1, 1, '123 Main St', 'Springfield', 'IL', '62704');
INSERT INTO ADDRESS (AddressID, PatientID, Street, City, State, ZipCode) 
VALUES (2, 2, '456 Oak Ave', 'Springfield', 'IL', '62705');
INSERT INTO ADDRESS (AddressID, PatientID, Street, City, State, ZipCode) 
VALUES (3, 3, '789 Pine Rd', 'Chicago', 'IL', '60601');
INSERT INTO ADDRESS (AddressID, PatientID, Street, City, State, ZipCode) 
VALUES (4, 4, '321 Elm St', 'Peoria', 'IL', '61602');
INSERT INTO ADDRESS (AddressID, PatientID, Street, City, State, ZipCode) 
VALUES (5, 5, '654 Maple Dr', 'Rockford', 'IL', '61101');
INSERT INTO ADDRESS (AddressID, PatientID, Street, City, State, ZipCode) 
VALUES (6, 6, '987 Cedar Ln', 'Aurora', 'IL', '60505');

-- INSURANCE (5 rows)
INSERT INTO INSURANCE (InsuranceID, ProviderName, PolicyNumber, CoverageDetails) 
VALUES (1, 'BlueCross', 'HP123456', 'Full coverage for hospitalization');
INSERT INTO INSURANCE (InsuranceID, ProviderName, PolicyNumber, CoverageDetails) 
VALUES (2, 'UnitedHealth', 'MC789012', 'Basic health coverage');
INSERT INTO INSURANCE (InsuranceID, ProviderName, PolicyNumber, CoverageDetails) 
VALUES (3, 'Aetna Inc', 'AE345678', 'Premium healthcare plan');
INSERT INTO INSURANCE (InsuranceID, ProviderName, PolicyNumber, CoverageDetails) 
VALUES (4, 'Cigna Corporation', 'CI901234', 'Family coverage plan');
INSERT INTO INSURANCE (InsuranceID, ProviderName, PolicyNumber, CoverageDetails) 
VALUES (5, 'Humana Inc', 'HU567890', 'Senior care coverage');

-- PATIENTINSURANCE (6 rows)
INSERT INTO PATIENTINSURANCE (PatientInsID, PatientID, InsuranceID, StartDate, EndDate) 
VALUES (1, 1, 1, TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2025-12-31', 'YYYY-MM-DD'));
INSERT INTO PATIENTINSURANCE (PatientInsID, PatientID, InsuranceID, StartDate, EndDate) 
VALUES (2, 2, 2, TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2025-12-31', 'YYYY-MM-DD'));
INSERT INTO PATIENTINSURANCE (PatientInsID, PatientID, InsuranceID, StartDate, EndDate) 
VALUES (3, 3, 3, TO_DATE('2024-02-01', 'YYYY-MM-DD'), TO_DATE('2026-01-31', 'YYYY-MM-DD'));
INSERT INTO PATIENTINSURANCE (PatientInsID, PatientID, InsuranceID, StartDate, EndDate) 
VALUES (4, 4, 4, TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2026-02-14', 'YYYY-MM-DD'));
INSERT INTO PATIENTINSURANCE (PatientInsID, PatientID, InsuranceID, StartDate, EndDate) 
VALUES (5, 5, 5, TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2026-02-28', 'YYYY-MM-DD'));
INSERT INTO PATIENTINSURANCE (PatientInsID, PatientID, InsuranceID, StartDate, EndDate) 
VALUES (6, 6, 1, TO_DATE('2024-03-15', 'YYYY-MM-DD'), TO_DATE('2026-03-14', 'YYYY-MM-DD'));

-- DISEASE (6 rows)
INSERT INTO DISEASE (DiseaseID, DiseaseName, Description, ICDCode) 
VALUES (1, 'Hypertension', 'High blood pressure condition', 'I10');
INSERT INTO DISEASE (DiseaseID, DiseaseName, Description, ICDCode) 
VALUES (2, 'Flu', 'Seasonal influenza', 'J10');
INSERT INTO DISEASE (DiseaseID, DiseaseName, Description, ICDCode) 
VALUES (3, 'Diabetes', 'Chronic blood sugar disorder', 'E11');
INSERT INTO DISEASE (DiseaseID, DiseaseName, Description, ICDCode) 
VALUES (4, 'Arthritis', 'Joint inflammation', 'M19');
INSERT INTO DISEASE (DiseaseID, DiseaseName, Description, ICDCode) 
VALUES (5, 'Migraine', 'Recurring headaches', 'G43');
INSERT INTO DISEASE (DiseaseID, DiseaseName, Description, ICDCode) 
VALUES (6, 'Eczema', 'Skin condition', 'L30');

-- TREATMENT (6 rows)
INSERT INTO TREATMENT (TreatmentID, TreatmentDate, DiagnosisNotes, PatientID, EmployeeID) 
VALUES (1, TO_DATE('2025-04-27', 'YYYY-MM-DD'), 'Patient has high blood pressure, prescribed medication', 1, 1);
INSERT INTO TREATMENT (TreatmentID, TreatmentDate, DiagnosisNotes, PatientID, EmployeeID) 
VALUES (2, TO_DATE('2025-04-27', 'YYYY-MM-DD'), 'Patient has flu symptoms, antiviral prescribed', 2, 2);
INSERT INTO TREATMENT (TreatmentID, TreatmentDate, DiagnosisNotes, PatientID, EmployeeID) 
VALUES (3, TO_DATE('2025-04-28', 'YYYY-MM-DD'), 'Diabetes management, insulin adjusted', 3, 3);
INSERT INTO TREATMENT (TreatmentID, TreatmentDate, DiagnosisNotes, PatientID, EmployeeID) 
VALUES (4, TO_DATE('2025-04-28', 'YYYY-MM-DD'), 'Joint inflammation, anti-inflammatory prescribed', 4, 4);
INSERT INTO TREATMENT (TreatmentID, TreatmentDate, DiagnosisNotes, PatientID, EmployeeID) 
VALUES (5, TO_DATE('2025-04-29', 'YYYY-MM-DD'), 'Migraine assessment, pain relievers prescribed', 5, 5);
INSERT INTO TREATMENT (TreatmentID, TreatmentDate, DiagnosisNotes, PatientID, EmployeeID) 
VALUES (6, TO_DATE('2025-04-29', 'YYYY-MM-DD'), 'Eczema treatment, topical creams prescribed', 6, 6);

-- TREATMENTDISEASE (6 rows)
INSERT INTO TREATMENTDISEASE (TreatmentDiseaseID, TreatmentID, DiseaseID) VALUES (1, 1, 1);
INSERT INTO TREATMENTDISEASE (TreatmentDiseaseID, TreatmentID, DiseaseID) VALUES (2, 2, 2);
INSERT INTO TREATMENTDISEASE (TreatmentDiseaseID, TreatmentID, DiseaseID) VALUES (3, 3, 3);
INSERT INTO TREATMENTDISEASE (TreatmentDiseaseID, TreatmentID, DiseaseID) VALUES (4, 4, 4);
INSERT INTO TREATMENTDISEASE (TreatmentDiseaseID, TreatmentID, DiseaseID) VALUES (5, 5, 5);
INSERT INTO TREATMENTDISEASE (TreatmentDiseaseID, TreatmentID, DiseaseID) VALUES (6, 6, 6);

-- LABTEST (6 rows)
INSERT INTO LABTEST (LabTestID, TestName, TestType, NormalRange) 
VALUES (1, 'Blood Pressure Test', 'Cardiovascular', '120/80 mmHg');
INSERT INTO LABTEST (LabTestID, TestName, TestType, NormalRange) 
VALUES (2, 'Flu Test', 'Pathogen', 'Negative');
INSERT INTO LABTEST (LabTestID, TestName, TestType, NormalRange) 
VALUES (3, 'Blood Sugar Test', 'Metabolic', '70-99 mg/dL');
INSERT INTO LABTEST (LabTestID, TestName, TestType, NormalRange) 
VALUES (4, 'Joint Fluid Test', 'Inflammatory', 'No inflammation');
INSERT INTO LABTEST (LabTestID, TestName, TestType, NormalRange) 
VALUES (5, 'Headache Assessment', 'Neurological', 'No pain');
INSERT INTO LABTEST (LabTestID, TestName, TestType, NormalRange) 
VALUES (6, 'Skin Biopsy', 'Dermatological', 'Normal tissue');


-- TESTRESULT (6 rows)
INSERT INTO TESTRESULT (ResultID, LabTestID, TreatmentID, TestDate, ResultValue) 
VALUES (1, 1, 1, TO_TIMESTAMP('2025-04-27 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '140/90 mmHg');
INSERT INTO TESTRESULT (ResultID, LabTestID, TreatmentID, TestDate, ResultValue) 
VALUES (2, 2, 2, TO_TIMESTAMP('2025-04-27 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Positive');
INSERT INTO TESTRESULT (ResultID, LabTestID, TreatmentID, TestDate, ResultValue) 
VALUES (3, 3, 3, TO_TIMESTAMP('2025-04-28 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '180');
INSERT INTO TESTRESULT (ResultID, LabTestID, TreatmentID, TestDate, ResultValue) 
VALUES (4, 4, 4, TO_TIMESTAMP('2025-04-28 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1'); -- Inflammation Detected (mapped to numeric value 1)
INSERT INTO TESTRESULT (ResultID, LabTestID, TreatmentID, TestDate, ResultValue) 
VALUES (5, 5, 5, TO_TIMESTAMP('2025-04-29 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2'); -- Moderate Pain (mapped to numeric value 2)
INSERT INTO TESTRESULT (ResultID, LabTestID, TreatmentID, TestDate, ResultValue) 
VALUES (6, 6, 6, TO_TIMESTAMP('2025-04-29 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1'); -- Eczema Confirmed (mapped to numeric value 1)

DECLARE
    CURSOR test_cursor IS
        SELECT t.TestName, 
               CASE 
                   WHEN t.TestName = 'Blood Pressure Test' THEN NULL -- Skipping non-numeric values
                   WHEN t.TestName = 'Flu Test' THEN NULL -- Skipping non-numeric values
                   ELSE AVG(TO_NUMBER(r.ResultValue)) 
               END as AvgValue
        FROM LABTEST t
        JOIN TESTRESULT r ON t.LabTestID = r.LabTestID
        WHERE t.TestName NOT IN ('Blood Pressure Test', 'Flu Test') -- Exclude non-numeric tests
        GROUP BY t.TestName;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Average Test Results:');
    DBMS_OUTPUT.PUT_LINE('---------------------');
    
    FOR rec IN test_cursor LOOP
        IF rec.AvgValue IS NOT NULL THEN
            DBMS_OUTPUT.PUT_LINE(rec.TestName || ': ' || ROUND(rec.AvgValue, 2));
        ELSE
            DBMS_OUTPUT.PUT_LINE(rec.TestName || ': Non-numeric results, cannot calculate average');
        END IF;
    END LOOP;
END;


-- APPOINTMENT (6 rows)
INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status) 
VALUES (1, 1, 1, TO_TIMESTAMP('2025-04-28 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Scheduled');
INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status) 
VALUES (2, 2, 2, TO_TIMESTAMP('2025-04-28 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Scheduled');
INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status) 
VALUES (3, 3, 3, TO_TIMESTAMP('2025-04-29 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Scheduled');
INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status) 
VALUES (4, 4, 4, TO_TIMESTAMP('2025-04-29 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Scheduled');
INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status) 
VALUES (5, 5, 5, TO_TIMESTAMP('2025-04-30 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Scheduled');
INSERT INTO APPOINTMENT (AppointmentID, PatientID, EmployeeID, AppointmentDate, Status) 
VALUES (6, 6, 6, TO_TIMESTAMP('2025-04-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Scheduled');

-- Test sp_BookAppointment (Additional test for Patient 4 with Doctor 1)
DECLARE
    v_Message VARCHAR2(4000);
BEGIN
    sp_BookAppointment(
        p_PatientID => 4,
        p_DoctorID => 1,
        p_AppointmentDate => TO_TIMESTAMP('2025-05-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'),
        p_Notes => 'Follow-up checkup',
        p_Message => v_Message
    );
    DBMS_OUTPUT.PUT_LINE(v_Message);
END;
/

-- Test sp_BookAppointment (Additional test for Patient 5 with Doctor 2)
DECLARE
    v_Message VARCHAR2(4000);
BEGIN
    sp_BookAppointment(
        p_  PatientID => 5,
        p_DoctorID => 2,
        p_AppointmentDate => TO_TIMESTAMP('2025-05-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'),
        p_Notes => 'Second opinion',
        p_Message => v_Message
    );
    DBMS_OUTPUT.PUT_LINE(v_Message);
END;
/

-- Test sp_RegisterPatient (Additional test)
DECLARE
    v_PatientID NUMBER;
    v_Message VARCHAR2(4000);
BEGIN
    sp_RegisterPatient(
        p_FirstName => 'Grace',
        p_LastName => 'Adams',
        p_DOB => TO_DATE('1998-06-20', 'YYYY-MM-DD'),
        p_Phone => '555-123-4567',
        p_PatientID => v_PatientID,
        p_Message => v_Message
    );
    DBMS_OUTPUT.PUT_LINE(v_Message);
END;
/

-- Test sp_CancelAppointment (Cancel an appointment)
DECLARE
    v_Message VARCHAR2(4000);
BEGIN
    sp_CancelAppointment(
        p_AppointmentID => 1,
        p_Message => v_Message
    );
    DBMS_OUTPUT.PUT_LINE(v_Message);
END;
/

-- Query to Display Patient Details
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Patient Details ---');
END;
/
SELECT p.PatientID, p.FirstName, p.LastName, p.DOB, p.Phone, 
       a.Street, a.City, a.State, a.ZipCode,
       i.ProviderName, pi.StartDate, pi.EndDate
FROM PATIENT p
LEFT JOIN ADDRESS a ON p.PatientID = a.PatientID
LEFT JOIN PATIENTINSURANCE pi ON p.PatientID = pi.PatientID
LEFT JOIN INSURANCE i ON pi.InsuranceID = i.InsuranceID;

-- Query to Display Doctor Details Treating Each Patient
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Doctors Treating Patients ---');
END;
/
SELECT p.PatientID, p.FirstName || ' ' || p.LastName AS PatientName,
       e.EmployeeID, e.FirstName || ' ' || e.LastName AS DoctorName,
       d.DeptName AS Department, a.AppointmentDate, a.Status
FROM PATIENT p
LEFT JOIN APPOINTMENT a ON p.PatientID = a.PatientID
LEFT JOIN EMPLOYEE e ON a.EmployeeID = e.EmployeeID
LEFT JOIN DEPARTMENT d ON e.DepartmentID = d.DepartmentID
WHERE e.Role = 'Doctor' OR e.EmployeeID IS NULL;






-- Select all data from ADDRESS table
SELECT * FROM ADDRESS;

-- Select all data from APPOINTMENT table
SELECT * FROM APPOINTMENT;

-- Select all data from DEPARTMENT table
SELECT * FROM DEPARTMENT;

-- Select all data from DISEASE table
SELECT * FROM DISEASE;

-- Select all data from EMPLOYEE table
SELECT * FROM EMPLOYEE;

-- Select all data from INSURANCE table
SELECT * FROM INSURANCE;

-- Select all data from LABTEST table
SELECT * FROM LABTEST;

-- Select all data from PATIENT table
SELECT * FROM PATIENT;

-- Select all data from PATIENTINSURANCE table
SELECT * FROM PATIENTINSURANCE;

-- Select all data from TESTRESULT table
SELECT * FROM TESTRESULT;

-- Select all data from TREATMENT table
SELECT * FROM TREATMENT;

-- Select all data from TREATMENTDISEASE table
SELECT * FROM TREATMENTDISEASE;

