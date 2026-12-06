CREATE DATABASE LoanDB;
GO
USE LoanDB;
GO

CREATE TABLE stg_Loans (
    Loan_ID            VARCHAR(50),
    Gender             VARCHAR(50),
    Married            VARCHAR(50),
    Dependents         VARCHAR(50),
    Education          VARCHAR(50),
    Self_Employed      VARCHAR(50),
    ApplicantIncome    VARCHAR(50),
    CoapplicantIncome  VARCHAR(50),
    LoanAmount         VARCHAR(50),
    Loan_Amount_Term   VARCHAR(50),
    Credit_History     VARCHAR(50),
    Property_Area      VARCHAR(50),
    Loan_Status        VARCHAR(50)
);


CREATE TABLE Clean_Loans
(
    Loan_ID VARCHAR(50),
    Gender VARCHAR(20),
    Married VARCHAR(20),
    Dependents VARCHAR(20),
    Education VARCHAR(50),
    Self_Employed VARCHAR(20),
    ApplicantIncome INT,
    CoapplicantIncome FLOAT,
    LoanAmount INT,
    Loan_Amount_Term INT,
    Credit_History VARCHAR(20),
    Property_Area VARCHAR(50),
    Loan_Status VARCHAR(20)
);


CREATE TABLE Dim_Customer
(
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,

    Gender VARCHAR(20),
    Married VARCHAR(20),
    Dependents VARCHAR(20),
    Education VARCHAR(50),
    Self_Employed VARCHAR(20)
);


CREATE TABLE Dim_CreditHistory
(
    CreditHistoryKey INT IDENTITY(1,1) PRIMARY KEY,

    Credit_History VARCHAR(20)
);


CREATE TABLE Dim_Property
(
    PropertyKey INT IDENTITY(1,1) PRIMARY KEY,

    Property_Area VARCHAR(50)
);


CREATE TABLE Fact_Loans
(
    Loan_ID VARCHAR(50) PRIMARY KEY,

    CustomerKey INT,
    CreditHistoryKey INT,
    PropertyKey INT,

    ApplicantIncome INT,
    CoapplicantIncome FLOAT,
    LoanAmount INT,
    Loan_Amount_Term INT,

    Loan_Status VARCHAR(10),

    CONSTRAINT FK_FactLoans_Customer
        FOREIGN KEY (CustomerKey)
        REFERENCES Dim_Customer(CustomerKey),

    CONSTRAINT FK_FactLoans_CreditHistory
        FOREIGN KEY (CreditHistoryKey)
        REFERENCES Dim_CreditHistory(CreditHistoryKey),

    CONSTRAINT FK_FactLoans_Property
        FOREIGN KEY (PropertyKey)
        REFERENCES Dim_Property(PropertyKey)
);

INSERT INTO Dim_Customer
(
    Gender,
    Married,
    Dependents,
    Education,
    Self_Employed
)
SELECT DISTINCT
    Gender,
    Married,
    Dependents,
    Education,
    Self_Employed
FROM Clean_Loans;


INSERT INTO Dim_CreditHistory
(
    Credit_History
)
SELECT DISTINCT
    Credit_History
FROM Clean_Loans;


INSERT INTO Dim_Property
(
    Property_Area
)
SELECT DISTINCT
    Property_Area
FROM Clean_Loans; 


INSERT INTO Fact_Loans
(
    Loan_ID,
    CustomerKey,
    CreditHistoryKey,
    PropertyKey,
    ApplicantIncome,
    CoapplicantIncome,
    LoanAmount,
    Loan_Amount_Term,
    Loan_Status
)
SELECT
    c.Loan_ID,
    dc.CustomerKey,
    dch.CreditHistoryKey,
    dp.PropertyKey,
    c.ApplicantIncome,
    c.CoapplicantIncome,
    c.LoanAmount,
    c.Loan_Amount_Term,
    c.Loan_Status
FROM Clean_Loans c

INNER JOIN Dim_Customer dc
    ON c.Gender = dc.Gender
    AND c.Married = dc.Married
    AND c.Dependents = dc.Dependents
    AND c.Education = dc.Education
    AND c.Self_Employed = dc.Self_Employed

INNER JOIN Dim_CreditHistory dch
    ON c.Credit_History = dch.Credit_History

INNER JOIN Dim_Property dp
    ON c.Property_Area = dp.Property_Area;

