-- ============================================================
-- STORED PROCEDURE: silver.load_silver
-- PURPOSE:
-- Load cleaned and transformed data from Bronze into Silver.
-- This procedure performs a FULL REFRESH of all six Silver tables.
-- ============================================================
/*
===============================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
===============================================================================
Script Purpose:
    This stored procedure performs the ETL (Extract, Transform, Load) process to
    populate the 'silver' schema tables from the 'bronze' schema.
    Actions Performed:
        - Truncates Silver tables.
        - Inserts transformed and cleansed data from Bronze into Silver tables.

Parameters:
    None.
      This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC Silver.load_silver;
===============================================================================
*/

CREATE OR ALTER PROCEDURE silver.load_silver
AS
BEGIN
    -- SET NOCOUNT ON;
    -- Suppresses "(N rows affected)" messages.
    -- Uncomment to reduce unnecessary row-count messages.

    ------------------------------------------------------------
    -- 1. DECLARE VARIABLES FOR EXECUTION TIME TRACKING
    ------------------------------------------------------------

    DECLARE
        @batch_start_time DATETIME2(3), -- Stores complete batch start time
        @batch_end_time DATETIME2(3),   -- Stores complete batch end time
        @start_time DATETIME2(3),       -- Stores individual table start time
        @end_time DATETIME2(3);         -- Stores individual table end time

    BEGIN TRY

        -- Capture the starting time of the entire Silver load.
        SET @batch_start_time = GETDATE();

        PRINT '==========================================';
        PRINT 'Starting Silver Layer Load';
        PRINT '==========================================';


        ------------------------------------------------------------
        -- 2. CRM CUSTOMER INFORMATION
        -- SOURCE:      bronze.crm_cust_info
        -- DESTINATION: silver.crm_cust_info
        ------------------------------------------------------------

        -- Start measuring the execution time for this table.
        SET @start_time = GETDATE();

        -- Remove existing records because we are performing a full refresh.
        PRINT '>> Truncating Table: silver.crm_cust_info';
        TRUNCATE TABLE silver.crm_cust_info;

        PRINT '>> Inserting Data Into: silver.crm_cust_info';

        -- Specify the destination columns.
        INSERT INTO silver.crm_cust_info (
            cst_id,
            cst_key,
            cst_firstname,
            cst_lastname,
            cst_marital_status,
            cst_gndr,
            cst_create_date
        )

        SELECT
            cst_id,
            cst_key,

            -- Remove leading and trailing spaces from first name.
            TRIM(cst_firstname),

            -- Remove leading and trailing spaces from last name.
            TRIM(cst_lastname),

            -- Standardize marital status into readable descriptions.
            -- UPPER() handles lowercase/uppercase differences.
            -- TRIM() removes unwanted surrounding spaces.
            CASE
                WHEN UPPER(TRIM(cst_marital_status)) = 'S'
                    THEN 'Single'
                WHEN UPPER(TRIM(cst_marital_status)) = 'M'
                    THEN 'Married'
                ELSE 'n/a'
            END AS cst_marital_status,

            -- Standardize gender into readable descriptions.
            CASE
                WHEN UPPER(TRIM(cst_gndr)) = 'F'
                    THEN 'Female'
                WHEN UPPER(TRIM(cst_gndr)) = 'M'
                    THEN 'Male'
                ELSE 'n/a'
            END AS cst_gndr,

            cst_create_date

        FROM (
            -- Assign a row number to each customer record.
            SELECT *,
                ROW_NUMBER() OVER (
                    -- Group records belonging to the same customer.
                    PARTITION BY cst_id

                    -- Place the most recently created record first.
                    ORDER BY cst_create_date DESC
                ) AS flag_last

            FROM bronze.crm_cust_info

            -- Exclude records that do not have a customer ID.
            WHERE cst_id IS NOT NULL

        ) t

        -- Keep only the latest record for each customer.
        WHERE flag_last = 1;

        -- Capture the completion time for this table.
        SET @end_time = GETDATE();

        -- Calculate and display the table loading duration in milliseconds.
        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '>> --------------------------------------';


        ------------------------------------------------------------
        -- 3. CRM PRODUCT INFORMATION
        -- SOURCE:      bronze.crm_prd_info
        -- DESTINATION: silver.crm_prd_info
        ------------------------------------------------------------

        SET @start_time = GETDATE();

        -- Remove existing Silver product records for full refresh.
        PRINT '>> Truncating Table: silver.crm_prd_info';
        TRUNCATE TABLE silver.crm_prd_info;

        PRINT '>> Inserting Data Into: silver.crm_prd_info';

        INSERT INTO silver.crm_prd_info (
            prd_id,
            cat_id,
            prd_key,
            prd_nm,
            prd_cost,
            prd_line,
            prd_start_dt,
            prd_end_dt
        )

        SELECT
            prd_id,

            -- Extract the first five characters of the product key.
            -- Replace the hyphen with an underscore.
            -- Example: AC-HL becomes AC_HL.
            REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_') AS cat_id,

            -- Extract the product-specific portion of the original key.
            -- Example: AC-HL-15 becomes 15.
            SUBSTRING(prd_key, 7, LEN(prd_key)) AS prd_key,

            prd_nm,

            -- Replace NULL product costs with zero.
            ISNULL(prd_cost, 0) AS prd_cost,

            -- Convert product-line codes into readable descriptions.
            CASE UPPER(TRIM(prd_line))
                WHEN 'M' THEN 'Mountain'
                WHEN 'R' THEN 'Road'
                WHEN 'S' THEN 'Other Sales'
                WHEN 'T' THEN 'Touring'
                ELSE 'n/a'
            END AS prd_line,

            -- Convert product start date to DATE data type.
            -- Removes the time portion, if present.
            CAST(prd_start_dt AS DATE) AS prd_start_dt,

            -- Calculate the end date for each product version.
            CAST(
                LEAD(prd_start_dt) OVER (
                    -- Group versions belonging to the same product key.
                    PARTITION BY prd_key

                    -- Arrange product versions by start date.
                    ORDER BY prd_start_dt

                    -- LEAD() retrieves the next version's start date.
                ) - 1 AS DATE

                -- Subtract one day to calculate the previous version's end date.
                -- The latest version has NULL when no next version exists.
            ) AS prd_end_dt

        FROM bronze.crm_prd_info;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '>> --------------------------------------';


        ------------------------------------------------------------
        -- 4. CRM SALES DETAILS
        -- SOURCE:      bronze.crm_sales_details
        -- DESTINATION: silver.crm_sales_details
        ------------------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: silver.crm_sales_details';
        TRUNCATE TABLE silver.crm_sales_details;

        PRINT '>> Inserting Data Into: silver.crm_sales_details';

        INSERT INTO silver.crm_sales_details (
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,
            sls_order_dt,
            sls_ship_dt,
            sls_due_dt,
            sls_sales,
            sls_quantity,
            sls_price
        )

        SELECT
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,

            -- Validate and convert order date.
            -- Source date is stored as an integer in YYYYMMDD format.
            -- Zero or incorrectly sized dates are treated as NULL.
            -- TRY_CONVERT() returns NULL instead of throwing a conversion error.
            -- Style 112 represents YYYYMMDD format.
            CASE
                WHEN sls_order_dt = 0
                    OR LEN(CAST(sls_order_dt AS VARCHAR(8))) <> 8
                    THEN NULL
                ELSE TRY_CONVERT(
                    DATE, CAST(sls_order_dt AS VARCHAR(8)), 112
                )
            END AS sls_order_dt,

            -- Apply the same validation to shipping date.
            CASE
                WHEN sls_ship_dt = 0
                    OR LEN(CAST(sls_ship_dt AS VARCHAR(8))) <> 8
                    THEN NULL
                ELSE TRY_CONVERT(
                    DATE, CAST(sls_ship_dt AS VARCHAR(8)), 112
                )
            END AS sls_ship_dt,

            -- Apply the same validation to due date.
            CASE
                WHEN sls_due_dt = 0
                    OR LEN(CAST(sls_due_dt AS VARCHAR(8))) <> 8
                    THEN NULL
                ELSE TRY_CONVERT(
                    DATE, CAST(sls_due_dt AS VARCHAR(8)), 112
                )
            END AS sls_due_dt,

            -- Validate sales amount.
            -- If sales is NULL, zero/negative, or inconsistent,
            -- recalculate using quantity multiplied by absolute price.
            CASE
                WHEN sls_sales IS NULL
                    OR sls_sales <= 0
                    OR sls_sales <> sls_quantity * ABS(sls_price)
                    THEN sls_quantity * ABS(sls_price)
                ELSE sls_sales
            END AS sls_sales,

            -- Keep the original quantity.
            sls_quantity,

            -- Validate selling price.
            -- If price is NULL or non-positive, calculate price
            -- by dividing sales by quantity.
            -- NULLIF prevents division by zero.
            CASE
                WHEN sls_price IS NULL OR sls_price <= 0
                    THEN sls_sales / NULLIF(sls_quantity, 0)
                ELSE sls_price
            END AS sls_price

        FROM bronze.crm_sales_details;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '>> --------------------------------------';


        ------------------------------------------------------------
        -- 5. ERP CUSTOMER INFORMATION
        -- SOURCE:      bronze.erp_cust_az12
        -- DESTINATION: silver.erp_cust_az12
        ------------------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: silver.erp_cust_az12';
        TRUNCATE TABLE silver.erp_cust_az12;

        PRINT '>> Inserting Data Into: silver.erp_cust_az12';

        INSERT INTO silver.erp_cust_az12 (
            cid,
            bdate,
            gen
        )

        SELECT

            -- Remove the NAS prefix when it exists in the customer ID.
            -- Example: NAS12345 becomes 12345.
            CASE
                WHEN cid LIKE 'NAS%'
                    THEN SUBSTRING(cid, 4, LEN(cid))
                ELSE cid
            END AS cid,

            -- Check whether the birth date is in the future.
            -- Future birth dates are invalid and converted to NULL.
            -- Valid dates are converted to DATE.
            CASE
                WHEN bdate > CAST(GETDATE() AS DATE)
                    THEN NULL
                ELSE CAST(bdate AS DATE)
            END AS bdate,

            -- Clean gender values.
            -- CHAR(13) represents a carriage-return character found in the CSV.
            -- REPLACE removes the hidden character.
            -- TRIM removes surrounding spaces.
            -- UPPER standardizes letter case.
            CASE
                WHEN UPPER(TRIM(REPLACE(gen, CHAR(13), '')))
                    IN ('F', 'FEMALE') THEN 'FEMALE'
                WHEN UPPER(TRIM(REPLACE(gen, CHAR(13), '')))
                    IN ('M', 'MALE') THEN 'MALE'
                ELSE 'n/a'
            END AS gen

        FROM bronze.erp_cust_az12;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '>> --------------------------------------';


        ------------------------------------------------------------
        -- 6. ERP LOCATION INFORMATION
        -- SOURCE:      bronze.erp_loc_a101
        -- DESTINATION: silver.erp_loc_a101
        ------------------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: silver.erp_loc_a101';
        TRUNCATE TABLE silver.erp_loc_a101;

        PRINT '>> Inserting Data Into: silver.erp_loc_a101';

        INSERT INTO silver.erp_loc_a101 (
            cid,
            cntry
        )

        SELECT

            -- Remove hyphens from customer IDs.
            REPLACE(cid, '-', '') AS cid,

            -- Standardize country names.
            -- Remove carriage-return characters and surrounding spaces
            -- before comparing country codes.
            CASE
                WHEN TRIM(REPLACE(cntry, CHAR(13), '')) = 'DE'
                    THEN 'Germany'

                WHEN TRIM(REPLACE(cntry, CHAR(13), '')) IN ('US', 'USA')
                    THEN 'United States'

                -- Convert NULL or blank country values to n/a.
                WHEN TRIM(REPLACE(cntry, CHAR(13), '')) = ''
                    OR cntry IS NULL
                    THEN 'n/a'

                -- Keep other country names after cleaning.
                ELSE TRIM(REPLACE(cntry, CHAR(13), ''))
            END AS cntry

        FROM bronze.erp_loc_a101;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '>> --------------------------------------';


        ------------------------------------------------------------
        -- 7. ERP PRODUCT CATEGORY INFORMATION
        -- SOURCE:      bronze.erp_px_cat_g1v2
        -- DESTINATION: silver.erp_px_cat_g1v2
        ------------------------------------------------------------

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: silver.erp_px_cat_g1v2';
        TRUNCATE TABLE silver.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: silver.erp_px_cat_g1v2';

        INSERT INTO silver.erp_px_cat_g1v2 (
            id,
            cat,
            subcat,
            maintenance
        )

        SELECT
            id,
            cat,
            subcat,

            -- Remove carriage-return characters and unwanted spaces
            -- from the maintenance column.
            TRIM(REPLACE(maintenance, CHAR(13), '')) AS maintenance

        FROM bronze.erp_px_cat_g1v2;

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '>> --------------------------------------';


        ------------------------------------------------------------
        -- 8. BATCH COMPLETION
        ------------------------------------------------------------

        -- Capture the completion time of the complete Silver load.
        SET @batch_end_time = GETDATE();

        PRINT '==========================================';
        PRINT 'Loading Silver Layer is Completed';

        -- Calculate total duration for all six Silver table loads.
        PRINT 'Total Load Duration: '
            + CAST(DATEDIFF(MILLISECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(20))
            + ' milliseconds';

        PRINT '==========================================';

    END TRY

    ------------------------------------------------------------
    -- 9. ERROR HANDLING
    ------------------------------------------------------------

    BEGIN CATCH

        -- If an error occurs in TRY, execution moves here.
        PRINT '==========================================';
        PRINT 'ERROR OCCURRED DURING LOADING SILVER LAYER';

        -- Display the actual SQL Server error message.
        PRINT 'Error Message: ' + ERROR_MESSAGE();

        -- Display SQL Server error number.
        PRINT 'Error Number: '
            + CAST(ERROR_NUMBER() AS NVARCHAR(20));

        -- Display SQL Server error state.
        PRINT 'Error State: '
            + CAST(ERROR_STATE() AS NVARCHAR(20));

        PRINT '==========================================';

        -- Re-throw the error to the caller.
        -- This prevents the error from being silently swallowed.
        THROW;

    END CATCH

END;
GO

-- ============================================================
-- EXECUTION ORDER
-- IMPORTANT:
-- First load raw records into Bronze.
-- Then execute Silver transformations.
-- ============================================================

EXEC bronze.load_bronze;
GO

EXEC silver.load_silver;
GO