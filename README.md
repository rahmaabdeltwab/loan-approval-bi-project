# Loan Approval BI Project

An end-to-end Business Intelligence and Predictive Analytics project in the **Banking & Finance** domain. It takes raw loan application data through ETL, a SQL Server star schema, an interactive Power BI dashboard, and a machine learning model that predicts loan approval.

## Business Problem

Which factors influence whether a loan application is approved or rejected, and can the decision be predicted from applicant and loan information?

The project answers:

1. What is the overall approval rate and the size of the loan portfolio?
2. Does credit history affect the approval decision?
3. Do property area and education level make a difference?
4. Which customer segments are approved more or less often than average?

## Workflow

```
Raw data (CSV)  ->  ETL (SSIS)  ->  SQL Server (Star Schema)  ->  Power BI (Dashboard + DAX)  ->  ML (Classification)
```

## Tools

- **SQL Server Integration Services (SSIS)** for ETL
- **SQL Server** for the database
- **Power BI** (Power BI Desktop, DAX) for the dashboard
- **Python** for the machine learning model

## Dataset

- 592 loan applications after cleaning.
- Main columns: Gender, Married, Dependents, Education, Self_Employed, ApplicantIncome, CoapplicantIncome, LoanAmount, Loan_Amount_Term, Credit_History, Property_Area, Loan_Status (target).
- **Source:** _add the dataset name, link and license here_

## Data Model (Star Schema)

![Star schema](Loan_Schema.png)

| Table | Type | Description |
|---|---|---|
| `Fact_Loans` | Fact | One row per loan: incomes, loan amount, term, status |
| `Dim_Customer` | Dimension | Gender, marital status, dependents, education, self-employment |
| `Dim_Property` | Dimension | Property area (Rural, Semiurban, Urban) |
| `Dim_CreditHistory` | Dimension | Credit history (0, 1, Unknown) |

Each dimension relates to `Fact_Loans` as one-to-many with single-direction filtering.

## Power BI Dashboard

A single interactive page (`overview`) with:

- 6 KPI cards: Total Loans, Approved Loans, Approval Rate, Rejection Rate, Total Loan Amount, Avg Loan Amount
- Donut chart of loan status
- Approval rate by Credit History, Property Area and Education
- 5 slicers: Property Area, Credit History, Education, Married, Self Employed

Main DAX measures: `Total Loans`, `Approved Loans`, `Rejected Loans`, `Approval Rate`, `Rejection Rate`, `Total Loan Amount`, `Approved Loan Amount`, `Avg Loan Amount`, `Avg Applicant Income`, `Overall Approval Rate`, `Approval Gap vs Overall`.

```dax
Approval Rate = DIVIDE ( [Approved Loans], [Total Loans] )

Overall Approval Rate = CALCULATE ( [Approval Rate], REMOVEFILTERS () )

Approval Gap vs Overall = [Approval Rate] - [Overall Approval Rate]
```

## Key Findings

- Overall approval rate: **69.43%** (411 of 592 applications).
- **Credit history is the strongest factor:** Good (1) 80.13%, Unknown 75.51%, Bad (0) only 8.24%.
- Property area: Semiurban 76.75%, Urban 67.54%, Rural 61.85%.
- Education: Graduate 71.18% vs Not Graduate 62.99%.

These results are descriptive and show relationships, not causes.

## Repository Contents

| File / Folder | Description |
|---|---|
| `loan_raw_data.csv` | Original (uncleaned) dataset |
| `loan_cleaned_data.csv` | Cleaned dataset |
| `Package.dtsx` | SSIS package (extract, clean, transform, load) |
| `Loan_ETL.slnx`, `Loan_ETL.dtproj`, `Project.params` | SSIS project files (open the `.slnx` in Visual Studio) |
| `Fact_Loans.csv`, `Dim_Customer.csv`, `Dim_Property.csv`, `Dim_CreditHistory.csv` | Output tables of the star schema |
| `loan_database_setup.sql` | SQL script that creates and populates the database |
| `Loan_Dashboard-1.pbix` | Power BI dashboard |
| `loan_prediction_simple.py` | Machine learning script for loan approval prediction |
| `Loan_Schema.png` | Star schema diagram |
| `BI_Documentation.pdf` | Final project documentation |

## How to Run

1. Run `loan_database_setup.sql` in SQL Server to create the database, or open `Loan_ETL.slnx` in Visual Studio and run `Package.dtsx` to load the cleaned data.
2. Open `Loan_Dashboard-1.pbix` in Power BI Desktop. If the data source path differs on your machine, update it from **Transform data > Data source settings**.
3. Run `loan_prediction_simple.py` with Python to train and evaluate the model.

## Team

| Member | Role |
|---|---|
| Lydia | Dataset, database design and ETL |
| Soheir | Power BI dashboard |
| Rahma Abdeltwab | DAX measures and business analysis |
| Alaa, Dalia, Rania | Machine learning |
