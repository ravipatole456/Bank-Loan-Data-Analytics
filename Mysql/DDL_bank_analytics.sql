use banking_data;
-- ============================================
-- Drop Table If Exists
DROP TABLE IF EXISTS Fact_Loan;
-- ============================================

-- Create Fact Table
CREATE TABLE Fact_Loan (
    Account_ID VARCHAR(30) PRIMARY KEY,
    Client_ID INT,
    Product_ID VARCHAR(20),
    Center_ID INT,
    Loan_Status VARCHAR(30),
    Purpose_Category VARCHAR(50),
    Term VARCHAR(20),
    Grade VARCHAR(5),
    Sub_Grade VARCHAR(5),
    Loan_Amount DECIMAL(18,2),
    Funded_Amount DECIMAL(18,2),
    Funded_Amount_inv DECIMAL(18,2),
    Int_Rate DECIMAL(10,4),
    Disbursement_Date DATE,
    Closed_Date DATE,
    NextMeetingDate DATE,
    Disbursement_Year INT,
    Is_Closed VARCHAR(10),
    Verification_Status VARCHAR(30),
    Transfer_Logic VARCHAR(10),
    Is_Delinquent_Loan VARCHAR(10),
    Is_Default_Loan VARCHAR(10),
    Delinq_2_Yrs INT,
    Total_Pymnt DECIMAL(18,2),
    Total_Pymnt_inv DECIMAL(18,2),
    Total_Rec_Prncp DECIMAL(18,2),
    Total_Fee DECIMAL(18,2),
    Total_Rec_int DECIMAL(18,2),
    Total_Rec_late_fee DECIMAL(18,2),
    Recoveries DECIMAL(18,2),
    Collection_Recovery_fee DECIMAL(18,2)
);

-- =================================================
-- Drop Table If Exists
DROP TABLE IF EXISTS Dim_Customer;
-- =================================================
-- Create Dimension Table
CREATE TABLE Dim_Customer (
    Client_ID INT PRIMARY KEY,
    Client_Name VARCHAR(100),
    Age VARCHAR(20),
    Age_T INT,
    DateofBirth DATE,
    Gender_ID VARCHAR(20),
    Caste VARCHAR(30),
    Religion VARCHAR(30),
    Home_Ownership VARCHAR(50)
);

-- ==================================================
-- Drop Table If Exists
DROP TABLE IF EXISTS Dim_Branch;
-- ==================================================
-- Create Dimension Table
CREATE TABLE Dim_Branch (
    Center_ID INT PRIMARY KEY,
    State_Abbr VARCHAR(10),
    State_Name VARCHAR(100),
    Region_Name VARCHAR(100),
    City VARCHAR(100),
    Bank_Name VARCHAR(100),
    Branch_Name VARCHAR(100),
    BH_Name VARCHAR(100)
);

-- ==================================================
-- Drop Table If Exists
DROP TABLE IF EXISTS Dim_Date;
-- ==================================================
-- Create Dimension Table
CREATE TABLE Dim_Date (
    Disbursement_Date DATE PRIMARY KEY,
    Year INT,
    Quarter INT,
    Month INT,
    Month_Name VARCHAR(20)
);