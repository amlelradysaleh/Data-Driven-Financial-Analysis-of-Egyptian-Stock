-- Create a  project database.

CREATE DATABASE egx_financial_analysis;

USE egx_financial_analysis;
SELECT DATABASE();

/*====================================================
  SECTION 02: DATA IMPORT & EXPLORATION
====================================================*/

-- Step 2.1: Rename imported tables using a consistent naming convention.

RENAME TABLE
    `efih balance sheet csv` TO efih_balance_sheet;
    RENAME TABLE
    `efih cash flow csv` TO efih_cash_flow;
    RENAME TABLE
    `efih income statement csv` TO efih_income_statement;
    RENAME TABLE
    `fwry balance sheet csv` TO fwry_balance_sheet;
    RENAME TABLE
    `fwry cash flow statment csv` TO fwry_cash_flow;
    RENAME TABLE
    `fwry income statment csv` TO fwry_income_statement;
    
USE egx_financial_analysis;

SHOW TABLES;

-- Step 2.3: Count records in all imported source tables.

SELECT 'EFIH Income Statement' AS Table_Name, COUNT(*) AS Total_Rows
FROM efih_income_statement
UNION ALL
SELECT 'EFIH Balance Sheet', COUNT(*)
FROM efih_balance_sheet
UNION ALL
SELECT 'EFIH Cash Flow', COUNT(*)
FROM efih_cash_flow
UNION ALL
SELECT 'FWRY Income Statement', COUNT(*)
FROM fwry_income_statement
UNION ALL
SELECT 'FWRY Balance Sheet', COUNT(*)
FROM fwry_balance_sheet
UNION ALL
SELECT 'FWRY Cash Flow', COUNT(*)
FROM fwry_cash_flow;


-- Review column names and data types in all six tables.

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'egx_financial_analysis'
  AND TABLE_NAME IN (
      'efih_income_statement',
      'efih_balance_sheet',
      'efih_cash_flow',
      'fwry_income_statement',
      'fwry_balance_sheet',
      'fwry_cash_flow'
  )
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;
    
    /*====================================================
  SECTION 03: DATA CLEANING
  Step 3.1: Check Identifier Column Names
====================================================*/

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    HEX(COLUMN_NAME) AS Column_Hex
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'egx_financial_analysis'
  AND TABLE_NAME IN (
      'efih_income_statement',
      'efih_balance_sheet',
      'efih_cash_flow',
      'fwry_income_statement',
      'fwry_balance_sheet',
      'fwry_cash_flow'
  )
  AND ORDINAL_POSITION <= 2
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;
    
    /*====================================================
  SECTION 03: DATA CLEANING
  STEP 3.1: STANDARDIZE COLUMN NAMES
====================================================*/

-- Rename identifier columns in EFIH and FWRY tables.

ALTER TABLE efih_income_statement
CHANGE COLUMN `ï»؟Company` Company TEXT;

ALTER TABLE efih_income_statement
CHANGE COLUMN `Period Ending` Financial_Item TEXT;


ALTER TABLE efih_balance_sheet
CHANGE COLUMN `ï»؟Company` Company TEXT;

ALTER TABLE efih_balance_sheet
CHANGE COLUMN `Period Ending` Financial_Item TEXT;


ALTER TABLE efih_cash_flow
CHANGE COLUMN `ï»؟Company` Company TEXT;

ALTER TABLE efih_cash_flow
CHANGE COLUMN `Period Ending` Financial_Item TEXT;

ALTER TABLE fwry_income_statement
CHANGE COLUMN `ï»؟Company` Company TEXT;

ALTER TABLE fwry_income_statement
CHANGE COLUMN `Period Ending` Financial_Item TEXT;


ALTER TABLE fwry_balance_sheet
CHANGE COLUMN `ï»؟Company` Company TEXT;

ALTER TABLE fwry_balance_sheet
CHANGE COLUMN `Period Ending` Financial_Item TEXT;


-- FWRY Cash Flow has a different original column order.

ALTER TABLE fwry_cash_flow
CHANGE COLUMN `ï»؟Period Ending` Financial_Item TEXT;


  -- STEP 3.2: REVIEW FINANCIAL PERIOD COLUMNS

-- Review all financial period column names.

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'egx_financial_analysis'
  AND TABLE_NAME IN (
      'efih_income_statement',
      'efih_balance_sheet',
      'efih_cash_flow',
      'fwry_income_statement',
      'fwry_balance_sheet',
      'fwry_cash_flow'
  )
  AND ORDINAL_POSITION > 2
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;
    
 
 --  STEP 3.3: CHECK FINANCIAL PERIOD COLUMNS

-- Count the financial period columns in each source table.

SELECT
    TABLE_NAME,
    COUNT(*) AS Period_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'egx_financial_analysis'
  AND TABLE_NAME IN (
      'efih_income_statement',
      'efih_balance_sheet',
      'efih_cash_flow',
      'fwry_income_statement',
      'fwry_balance_sheet',
      'fwry_cash_flow'
  )
  AND ORDINAL_POSITION > 2
GROUP BY TABLE_NAME
ORDER BY TABLE_NAME;

/*====================================================
  STEP 3.4: VALIDATE IDENTIFIER DATA
====================================================*/

-- Check missing Company and Financial Item values.

SELECT
    'efih_income_statement' AS Table_Name,
    COUNT(*) AS Total_Rows,
    SUM(Company IS NULL OR TRIM(Company) = '') AS Missing_Company,
    SUM(Financial_Item IS NULL OR TRIM(Financial_Item) = '') AS Missing_Item
FROM efih_income_statement
UNION ALL
SELECT
    'efih_balance_sheet',
    COUNT(*),
    SUM(Company IS NULL OR TRIM(Company) = ''),
    SUM(Financial_Item IS NULL OR TRIM(Financial_Item) = '')
FROM efih_balance_sheet
UNION ALL
SELECT
    'efih_cash_flow',
    COUNT(*),
    SUM(Company IS NULL OR TRIM(Company) = ''),
    SUM(Financial_Item IS NULL OR TRIM(Financial_Item) = '')
FROM efih_cash_flow
UNION ALL
SELECT
    'fwry_income_statement',
    COUNT(*),
    SUM(Company IS NULL OR TRIM(Company) = ''),
    SUM(Financial_Item IS NULL OR TRIM(Financial_Item) = '')
FROM fwry_income_statement
UNION ALL
SELECT
    'fwry_balance_sheet',
    COUNT(*),
    SUM(Company IS NULL OR TRIM(Company) = ''),
    SUM(Financial_Item IS NULL OR TRIM(Financial_Item) = '')
FROM fwry_balance_sheet
UNION ALL
SELECT
    'fwry_cash_flow',
    COUNT(*),
    SUM(Company IS NULL OR TRIM(Company) = ''),
    SUM(Financial_Item IS NULL OR TRIM(Financial_Item) = '')
FROM fwry_cash_flow;

-- Step 4.1: Review EFIH Income Statement period columns.

SHOW COLUMNS FROM efih_income_statement;


  -- STEP 4.1: GET EFIH INCOME STATEMENT PERIODS
-- Display all financial period columns in their original order.

SELECT
    COLUMN_NAME,
    COLUMN_TYPE,
    ORDINAL_POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'egx_financial_analysis'
  AND TABLE_NAME = 'efih_income_statement'
  AND ORDINAL_POSITION > 2
ORDER BY ORDINAL_POSITION;

-- Check the original values in EF​​IH Income Statement.
SELECT
    Financial_Item,
    Dec_2025
FROM efih_income_statement
WHERE Dec_2025 IS NOT NULL
LIMIT 20;

CREATE TABLE efih_income_statement_long (
    Company VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);

DESCRIBE efih_income_statement;
DESCRIBE efih_balance_sheet;
DESCRIBE fwry_income_statement;
DESCRIBE fwry_balance_sheet;

-- Test converting Dec_2025 values into numbers.
SELECT
    Financial_Item,
    Dec_2025,
    CAST(
        NULLIF(
            REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', ''),
            ''
        ) AS DECIMAL(18,2)
    ) AS Test_Value
FROM efih_income_statement
LIMIT 10;

SELECT COUNT(*) AS Current_Rows
FROM efih_income_statement_long;

-- Insert all 16 financial periods into the EFHI Income Statement Long table.

INSERT INTO efih_income_statement_long
(Company, Financial_Item, Financial_Period, Financial_Value)

SELECT Company, Financial_Item, '2025-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2025-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2025-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2025-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2024-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2024-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2024-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2024-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2023-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2023-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2023-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2023-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2022-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2022-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2022-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement

UNION ALL

SELECT Company, Financial_Item, '2022-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+(\\.[0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_income_statement;

SELECT *
FROM efih_income_statement_long
ORDER BY Financial_Period DESC;

-- Create the EFIH Balance Sheet Long Format table.

CREATE TABLE efih_balance_sheet_long (
    Company VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);

SHOW COLUMNS FROM efih_balance_sheet;

-- Insert EFIH Balance Sheet data into the Long Format table.

INSERT INTO efih_balance_sheet_long
(Company, Financial_Item, Financial_Period, Financial_Value)

SELECT Company, Financial_Item, '2025-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2025-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2025-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2025-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2023-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2023-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2023-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2023-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2022-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2022-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2022-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2022-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM efih_balance_sheet;

SHOW COLUMNS FROM efih_cash_flow;

-- Create the EFIH Cash Flow Long Format table.

CREATE TABLE efih_cash_flow_long (
    Company VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);

-- Insert EFIH Cash Flow data into the Long Format table.

INSERT INTO efih_cash_flow_long
(Company, Financial_Item, Financial_Period, Financial_Value)

SELECT Company, Financial_Item, '2025-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2025-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2025-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2025-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2024-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2024-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2024-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2024-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2023-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2022-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2022-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2022-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow

UNION ALL
SELECT Company, Financial_Item, '2022-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') AS DECIMAL(18,2)) ELSE NULL END
FROM efih_cash_flow;

-- Check the inserted number of rows.
SELECT COUNT(*) AS Total_Rows
FROM efih_cash_flow_long;

-- Create the FWRY Income Statement Long Format table.

CREATE TABLE fwry_income_statement_long (
    Company VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);

-- Check the original FWRY Income Statement columns.
SHOW COLUMNS FROM fwry_income_statement;

-- Insert FWRY Income Statement data into the Long Format table.

INSERT INTO fwry_income_statement_long
(Company, Financial_Item, Financial_Period, Financial_Value)

SELECT Company, Financial_Item, '2025-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL

SELECT Company, Financial_Item, '2025-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL

SELECT Company, Financial_Item, '2025-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL

SELECT Company, Financial_Item, '2025-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2024-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2024-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2024-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2024-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2023-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2023-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2023-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2023-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2022-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL

SELECT Company, Financial_Item, '2022-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2022-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement

UNION ALL
SELECT Company, Financial_Item, '2022-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '')
REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_income_statement;

-- Create the FWRY Balance Sheet Long Format table.
CREATE TABLE fwry_balance_sheet_long (
    Company VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);

-- Check the original FWRY Balance Sheet columns.
SHOW COLUMNS FROM fwry_balance_sheet;

-- Insert FWRY Balance Sheet data into the Long Format table.

INSERT INTO fwry_balance_sheet_long
(Company, Financial_Item, Financial_Period, Financial_Value)
SELECT Company, Financial_Item, '2025-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2025-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2025-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2025-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2025), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2024-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2024-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2024), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet

UNION ALL
SELECT Company, Financial_Item, '2023-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2023-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2023-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2023-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2023), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2022-12-31',
CASE WHEN REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Dec_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2022-09-30',
CASE WHEN REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Sep_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2022-06-30',
CASE WHEN REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Jun_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet
UNION ALL
SELECT Company, Financial_Item, '2022-03-31',
CASE WHEN REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') REGEXP '^-?[0-9]+([.][0-9]+)?$'
THEN CAST(REPLACE(REPLACE(TRIM(Mar_2022), ',', ''), '%', '') AS DECIMAL(18,2))
ELSE NULL END
FROM fwry_balance_sheet;

-- Check the columns of the original FWRY Cash Flow table.
SHOW COLUMNS FROM fwry_cash_flow;

-- Rename the March 2025 column in FWRY Cash Flow.
ALTER TABLE fwry_cash_flow
RENAME COLUMN `30/03/2025` TO `31/03/2025`;

ALTER TABLE fwry_cash_flow
RENAME COLUMN `30/03/2024` TO `31/03/2024`;
ALTER TABLE fwry_cash_flow
RENAME COLUMN `30/03/2023` TO `31/03/2023`;

ALTER TABLE fwry_cash_flow
RENAME COLUMN `30/03/2022` TO `31/03/2022`;

-- Create the FWRY Cash Flow Long Format table.
CREATE TABLE fwry_cash_flow_long (
    Company VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);

-- Insert FWRY Cash Flow data into the Long Format table.
INSERT INTO fwry_cash_flow_long
    (Company, Financial_Item, Financial_Period, Financial_Value)
SELECT Company, Financial_Item, '2025-12-31', `31/12/2025`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2025-09-30', `30/09/2025`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2025-06-30', `30/06/2025`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2025-03-31', `31/03/2025`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2024-12-31', `31/12/2024`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2024-09-30', `30/09/2024`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2024-06-30', `30/06/2024`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2024-03-31', `31/03/2024`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-12-31', `31/12/2023`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-09-30', `30/09/2023`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-06-30', `30/06/2023`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2023-03-31', `31/03/2023`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2022-12-31', `31/12/2022`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2022-09-30', `30/09/2022`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2022-06-30', `30/06/2022`
FROM fwry_cash_flow
UNION ALL
SELECT Company, Financial_Item, '2022-03-31', `31/03/2022`
FROM fwry_cash_flow;

-- Review the FWRY Cash Flow Long Format data.
SELECT *
FROM fwry_cash_flow_long
ORDER BY Financial_Period DESC
LIMIT 20;
SHOW TABLES;

-- Create the Master Table to combine all financial statements.
CREATE TABLE financial_data_all_new (
    Company VARCHAR(50),
    Statement_Type VARCHAR(50),
    Financial_Item VARCHAR(255),
    Financial_Period DATE,
    Financial_Value DECIMAL(18,2)
);
-- -- Insert EFIH Income Statement data into the Master Table.
INSERT INTO financial_data_all_new
    (Company, Statement_Type, Financial_Item, Financial_Period, Financial_Value)
SELECT
    Company,
    'Income Statement',
    Financial_Item,
    Financial_Period,
    Financial_Value
FROM efih_income_statement_long;

-- Insert EFIH Balance Sheet data into the Master Table.
INSERT INTO financial_data_all_new
    (Company, Statement_Type, Financial_Item, Financial_Period, Financial_Value)
SELECT
    Company,
    'Balance Sheet',
    Financial_Item,
    Financial_Period,
    Financial_Value
FROM efih_balance_sheet_long;

-- Insert EFIH Cash Flow data into the Master Table.
INSERT INTO financial_data_all_new
    (Company, Statement_Type, Financial_Item, Financial_Period, Financial_Value)
SELECT
    Company,
    'Cash Flow',
    Financial_Item,
    Financial_Period,
    Financial_Value
FROM efih_cash_flow_long;

-- Insert FWRY Income Statement data into the Master Table.
INSERT INTO financial_data_all_new
    (Company, Statement_Type, Financial_Item, Financial_Period, Financial_Value)
SELECT
    Company,
    'Income Statement',
    Financial_Item,
    Financial_Period,
    Financial_Value
FROM fwry_income_statement_long;

-- Insert FWRY Balance Sheet data into the Master Table.
INSERT INTO financial_data_all_new
    (Company, Statement_Type, Financial_Item, Financial_Period, Financial_Value)
SELECT
    Company,
    'Balance Sheet',
    Financial_Item,
    Financial_Period,
    Financial_Value
FROM fwry_balance_sheet_long;

-- Insert FWRY Cash Flow data into the Master Table.
INSERT INTO financial_data_all_new
    (Company, Statement_Type, Financial_Item, Financial_Period, Financial_Value)
SELECT
    Company,
    'Cash Flow',
    Financial_Item,
    Financial_Period,
    Financial_Value
FROM fwry_cash_flow_long;

-- STEP 8: Validate the Master Table.
SELECT
    Company,
    Statement_Type,
    COUNT(*) AS Total_Records
FROM financial_data_all_new
GROUP BY
    Company,
    Statement_Type
ORDER BY
    Company,
    Statement_Type;
    
    -- Check the total number of records in the Master Table.

SELECT COUNT(*) AS Total_Records
FROM financial_data_all_new;


-- Validate record counts by company and statement type.
SELECT
    Company,
    Statement_Type,
    COUNT(*) AS Total_Records
FROM financial_data_all_new
GROUP BY Company, Statement_Type
ORDER BY Company, Statement_Type;

-- Validate the total number of records.
SELECT COUNT(*) AS Total_Records
FROM financial_data_all_new;

-- Create Company Dimension.
CREATE TABLE dim_company (
    Company_ID INT AUTO_INCREMENT PRIMARY KEY,
    Company_Name VARCHAR(50) NOT NULL UNIQUE
);

-- Create Date Dimension.

CREATE TABLE dim_date (
    Financial_Date DATE PRIMARY KEY,
    Calendar_Year INT,
    Quarter_Number VARCHAR(2),
    Month_Number INT
);

-- Create Financial Item Dimension.
CREATE TABLE dim_financial_item (
    Financial_ID INT AUTO_INCREMENT PRIMARY KEY,
    Financial_Item VARCHAR(500) NOT NULL UNIQUE
);

-- Populate Company Dimension.
INSERT INTO dim_company (Company_Name)
SELECT DISTINCT Company
FROM financial_data_all_new;

-- Populate Date Dimension.
INSERT INTO dim_date (
    Financial_Date,
    Calendar_Year,
    Quarter_Number,
    Month_Number
)
SELECT DISTINCT
    Financial_Period,
    YEAR(Financial_Period),
    CONCAT('Q', QUARTER(Financial_Period)),
    MONTH(Financial_Period)
FROM financial_data_all_new
WHERE Financial_Period IS NOT NULL;

-- Populate Financial Item Dimension.
INSERT INTO dim_financial_item (Financial_Item)
SELECT DISTINCT
    CONCAT(Statement_Type, ' : ', Financial_Item)
FROM financial_data_all_new
WHERE Financial_Item IS NOT NULL;

-- Validate all Dimension tables.
SELECT COUNT(*) AS Company_Count
FROM dim_company;
SELECT COUNT(*) AS Date_Count
FROM dim_date;
SELECT COUNT(*) AS Financial_Item_Count
FROM dim_financial_item;

-- Validate the three Dimension tables.
SELECT 'dim_company' AS Dimension_Name, COUNT(*) AS Total_Records
FROM dim_company
UNION ALL
SELECT 'dim_date', COUNT(*)
FROM dim_date
UNION ALL
SELECT 'dim_financial_item', COUNT(*)
FROM dim_financial_item;

-- Create Fact Table with Foreign Key Relationships.
CREATE TABLE fact_financial_data (
    Company_ID INT NOT NULL,
    Financial_ID INT NOT NULL,
    Financial_Value DECIMAL(18,2),
    Financial_Date DATE NOT NULL,
    CONSTRAINT fk_fact_company
        FOREIGN KEY (Company_ID)
        REFERENCES dim_company(Company_ID),
    CONSTRAINT fk_fact_financial_item
        FOREIGN KEY (Financial_ID)
        REFERENCES dim_financial_item(Financial_ID),
    CONSTRAINT fk_fact_date
        FOREIGN KEY (Financial_Date)
        REFERENCES dim_date(Financial_Date)
);

-- Populate Fact Table using Dimension Keys.

INSERT INTO fact_financial_data (
    Company_ID,
    Financial_ID,
    Financial_Value,
    Financial_Date
)

SELECT
    c.Company_ID,
    f.Financial_ID,
    m.Financial_Value,
    d.Financial_Date
FROM financial_data_all_new m
JOIN dim_company c
    ON m.Company = c.Company_Name
JOIN dim_financial_item f
    ON CONCAT(m.Statement_Type, ' : ', m.Financial_Item)
       = f.Financial_Item
JOIN dim_date d
    ON m.Financial_Period = d.Financial_Date;
    
    -- Check the total number of Fact records.
SELECT COUNT(*) AS Total_Fact_Records
FROM fact_financial_data;

-- Review Fact Table relationships and financial data.
SELECT
    c.Company_Name,
    f.Financial_Item,
    d.Financial_Date,
    ft.Financial_Value
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
JOIN dim_date d
    ON ft.Financial_Date = d.Financial_Date
LIMIT 20;

-- Find Revenue-related items in both companies.
SELECT DISTINCT
    c.Company_Name,
    f.Financial_Item
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
WHERE f.Financial_Item LIKE '%Revenue%'
ORDER BY c.Company_Name, f.Financial_Item;

-- Review Foreign Key relationships in the Fact Table.
SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'fact_financial_data'
  AND REFERENCED_TABLE_NAME IS NOT NULL;
  
 -- Insight 1: Compare Revenue between EFIH and FWRY.
SELECT
    c.Company_Name AS Company,
    ft.Financial_Date,
    ft.Financial_Value AS Revenue
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
WHERE f.Financial_Item = 'Income Statement : Revenue'
ORDER BY ft.Financial_Date, c.Company_Name;

-- Insight 2: Annual Revenue Comparison.
SELECT
    c.Company_Name AS Company,
    YEAR(ft.Financial_Date) AS Financial_Year,
    ft.Financial_Value AS Annual_Revenue
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
WHERE f.Financial_Item = 'Income Statement : Revenue'
  AND ft.Financial_Date IN ('2024-12-31', '2025-12-31')
ORDER BY Financial_Year, Annual_Revenue DESC;    

  -- Insight 3: Compare Net Income in 2025.
SELECT
    c.Company_Name AS Company,
    ft.Financial_Value AS Net_Income_2025
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
WHERE f.Financial_Item = 'Income Statement : Net Income'
  AND ft.Financial_Date = '2025-12-31'
ORDER BY Net_Income_2025 DESC;
    

-- Insight 4: Compare Total Assets in Q4 2025.
SELECT
    c.Company_Name AS Company,
    ft.Financial_Date,
    ft.Financial_Value AS Total_Assets
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
WHERE f.Financial_Item = 'Balance Sheet : Total Assets'
  AND ft.Financial_Date = '2025-12-31'
ORDER BY Total_Assets DESC;

-- Insight 5: Compare Current Ratio in Q4 2025.
SELECT
    c.Company_Name AS Company,
    MAX(CASE
        WHEN f.Financial_Item = 'Balance Sheet : Total Current Assets'
        THEN ft.Financial_Value
    END) AS Current_Assets,
    MAX(CASE
        WHEN f.Financial_Item = 'Balance Sheet : Total Current Liabilities'
        THEN ft.Financial_Value
    END) AS Current_Liabilities,
    ROUND(
        MAX(CASE
            WHEN f.Financial_Item = 'Balance Sheet : Total Current Assets'
            THEN ft.Financial_Value
        END)
        /
        NULLIF(
            MAX(CASE
                WHEN f.Financial_Item = 'Balance Sheet : Total Current Liabilities'
                THEN ft.Financial_Value
            END), 0
        ),
        2
    ) AS Current_Ratio
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
WHERE ft.Financial_Date = '2025-12-31'
  AND f.Financial_Item IN (
      'Balance Sheet : Total Current Assets',
      'Balance Sheet : Total Current Liabilities'
  )
GROUP BY c.Company_Name
ORDER BY Current_Ratio DESC;

-- Insight 6: Compare Debt Ratio between EFIH and FWRY in Q4 2025.
SELECT
    c.Company_Name AS Company,
    MAX(CASE
        WHEN f.Financial_Item = 'Balance Sheet : Total Liabilities'
        THEN ft.Financial_Value
    END) AS Total_Liabilities,
    MAX(CASE
        WHEN f.Financial_Item = 'Balance Sheet : Total Assets'
        THEN ft.Financial_Value
    END) AS Total_Assets,

    ROUND(
        MAX(CASE
            WHEN f.Financial_Item = 'Balance Sheet : Total Liabilities'
            THEN ft.Financial_Value
        END)
        /
        NULLIF(
            MAX(CASE
                WHEN f.Financial_Item = 'Balance Sheet : Total Assets'
                THEN ft.Financial_Value
            END), 0
        ) * 100,
        2
    ) AS Debt_Ratio_Percentage
FROM fact_financial_data ft
JOIN dim_company c
    ON ft.Company_ID = c.Company_ID
JOIN dim_financial_item f
    ON ft.Financial_ID = f.Financial_ID
JOIN dim_date d
    ON ft.Financial_Date = d.Financial_Date
WHERE d.Financial_Date = '2025-12-31'
  AND f.Financial_Item IN (
      'Balance Sheet : Total Liabilities',
      'Balance Sheet : Total Assets'
  )
GROUP BY c.Company_Name
ORDER BY Debt_Ratio_Percentage;

DESCRIBE fact_financial_data;
DESCRIBE dim_date;

USE egx_financial_analysis;
