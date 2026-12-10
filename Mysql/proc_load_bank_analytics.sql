USE Loan_Analytics;

-- Enable local file loading
SET GLOBAL local_infile = 1;

-- 1. Load Dim_Client
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/dim_customer.csv'
INTO TABLE dim_customer
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Client_ID,
    Client_Name,
    Age,
    Age_T,
    DateofBirth,
    Gender_ID,
    Caste,
    Religion,
    Home_Ownership
);

-- 2. Load Dim_Branch
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/dim_branch.csv'
INTO TABLE Dim_Branch
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Center_ID,
    State_Abbr,
    State_Name,
    Region_Name,
    City,
    Bank_Name,
    Branch_Name,
    BH_Name
);

-- 3. Load Dim_Date
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/dim_date.csv'
INTO TABLE Dim_Date
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    @Disbursement_Date,
    Year,
    Quarter,
    Month,
    Month_Name
)
SET Disbursement_Date = STR_TO_DATE(@Disbursement_Date, '%d-%m-%Y');

-- 4. Load Fact_Loan
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/fact_loan.csv'
INTO TABLE Fact_Loan
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Account_ID,
    Client_ID,
    Product_ID,
    Center_ID,
    Loan_Status,
    Purpose_Category,
    Term,
    Grade,
    Sub_Grade,
    Loan_Amount,
    Funded_Amount,
    Funded_Amount_inv,
    Int_Rate,
    Disbursement_Date,
    Closed_Date,
    NextMeetingDate,
    Disbursement_Year,
    Is_Closed,
    Verification_Status,
    Transfer_Logic,
    Is_Delinquent_Loan,
    Is_Default_Loan,
    Delinq_2_Yrs,
    Total_Pymnt,
    Total_Pymnt_inv,
    Total_Rec_Prncp,
    Total_Fee,
    Total_Rec_int,
    Total_Rec_late_fee,
    Recoveries,
    Collection_Recovery_fee
);

