SELECT 
    cst_id,
    COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;


SELECT *
FROM silver.crm_cust_info
WHERE cst_id IS NULL;

SELECT cst_firstname
FROM silver.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname)

SELECT DISTINCT cst_gndr
FROM silver.crm_cust_info

SELECT * FROM silver.crm_cust_info


TRUNCATE TABLE silver.crm_cust_info



---- bronze.crm_prd_info layer quality check 
    SELECT 
        prd_id,
        COUNT(*)
    FROM bronze.crm_prd_info
    GROUP BY prd_id
    HAVING COUNT(*) > 1 OR prd_id IS NULL;

    SELECT prd_cost
    FROM bronze.crm_prd_info
    WHERE prd_cost < 0 OR prd_cost is NULL

    -- data standardization & consistency
    SELECT DISTINCT prd_line
    FROM bronze.crm_prd_info

    -- Check for Invalid Date Orders
    SELECT * 
    FROM bronze.crm_prd_info
    WHERE prd_end_dt < prd_start_dt


    SELECT
    prd_id,
    prd_key,
    prd_nm,
    prd_start_dt,
    prd_end_dt
    FROM bronze.crm_prd_info
    WHERE prd_key IN ('AC-HE-HL-U509-R', 'AC-HE-HL-U509')


---- bronze.crm_sales_details layer quality check 
SELECT 
NULLIF(sls_order_dt,0) sls_order_dt
FROM bronze.crm_sales_details
WHERE sls_order_dt <= 0 OR len(sls_order_dt) != 8


---- Quality Check 
SELECT 
    prd_id,
    COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

SELECT prd_id
FROM silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);


SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL

SELECT DISTINCT prd_line
FROM silver.crm_prd_info

SELECT * 
from silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt

SELECT * FROM silver.crm_sales_details


TRUNCATE TABLE silver.crm_cust_info