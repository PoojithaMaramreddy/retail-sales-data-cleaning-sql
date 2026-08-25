-- ============================================================
-- RETAIL SALES DATA CLEANING PROJECT
-- Database: MySQL
-- Purpose: Clean and validate retail sales transaction data
-- ============================================================


USE poojitha;


-- ============================================================
-- 1. DATABASE & TABLE SETUP
-- ============================================================

SHOW TABLES;

SELECT *
FROM retail_store_sales
LIMIT 10;

RENAME TABLE retail_store_sales TO sales;

SELECT *
FROM sales
LIMIT 10;


-- ============================================================
-- 2. HANDLE EMPTY VALUES & STANDARDIZE DATA TYPES
-- ============================================================

-- Rename columns to SQL-friendly names

ALTER TABLE sales RENAME COLUMN `Transaction ID` TO transaction_id;
ALTER TABLE sales RENAME COLUMN `Customer ID` TO customer_id;
ALTER TABLE sales RENAME COLUMN `Price Per Unit` TO price_per_unit;
ALTER TABLE sales RENAME COLUMN `Total Spent` TO total_spent;
ALTER TABLE sales RENAME COLUMN `Payment Method` TO payment_method;
ALTER TABLE sales RENAME COLUMN `Transaction Date` TO transaction_date;
ALTER TABLE sales RENAME COLUMN `Discount Applied` TO discount_applied;

SELECT *
FROM sales
LIMIT 10;

DESC sales;

SET SQL_SAFE_UPDATES = 0;


-- Convert empty strings to NULL

UPDATE sales
SET price_per_unit = NULL
WHERE price_per_unit = '';

UPDATE sales
SET quantity = NULL
WHERE quantity = '';

UPDATE sales
SET total_spent = NULL
WHERE total_spent = '';

UPDATE sales
SET transaction_id = NULL
WHERE transaction_id = '';

UPDATE sales
SET customer_id = NULL
WHERE customer_id = '';

UPDATE sales
SET Category = NULL
WHERE Category = '';

UPDATE sales
SET Item = NULL
WHERE Item = '';

UPDATE sales
SET payment_method = NULL
WHERE payment_method = '';

UPDATE sales
SET Location = NULL
WHERE Location = '';

UPDATE sales
SET discount_applied = NULL
WHERE discount_applied = '';


-- Standardize data types

ALTER TABLE sales
MODIFY COLUMN price_per_unit DECIMAL(10,2);

ALTER TABLE sales
MODIFY COLUMN quantity INT;

ALTER TABLE sales
MODIFY COLUMN total_spent DECIMAL(10,2);

ALTER TABLE sales
MODIFY COLUMN transaction_date DATE;


-- ============================================================
-- 3. IDENTIFY MISSING VALUES
-- ============================================================

SELECT
    COUNT(*) - COUNT(transaction_id) AS transaction_id_nulls,
    COUNT(*) - COUNT(customer_id) AS customer_id_nulls,
    COUNT(*) - COUNT(Category) AS category_nulls,
    COUNT(*) - COUNT(Item) AS item_nulls,
    COUNT(*) - COUNT(price_per_unit) AS price_per_unit_nulls,
    COUNT(*) - COUNT(quantity) AS quantity_nulls,
    COUNT(*) - COUNT(total_spent) AS total_spent_nulls,
    COUNT(*) - COUNT(payment_method) AS payment_method_nulls,
    COUNT(*) - COUNT(Location) AS location_nulls,
    COUNT(*) - COUNT(transaction_date) AS transaction_date_nulls,
    COUNT(*) - COUNT(discount_applied) AS discount_applied_nulls
FROM sales;


-- Check rows where both Item and Price are missing

SELECT COUNT(*)
FROM sales
WHERE Item IS NULL
  AND price_per_unit IS NULL;


-- ============================================================
-- 4. HANDLE MISSING PRICE VALUES
-- ============================================================

START TRANSACTION;


-- Calculate missing prices using Total Spent / Quantity

UPDATE sales
SET price_per_unit = total_spent / quantity
WHERE price_per_unit IS NULL
  AND quantity IS NOT NULL
  AND total_spent IS NOT NULL;


-- Verify remaining missing prices

SELECT COUNT(*) - COUNT(price_per_unit) AS remaining_price_nulls
FROM sales;


SELECT COUNT(*)
FROM sales
WHERE price_per_unit IS NULL
  AND (total_spent / quantity) IS NOT NULL;


-- Review prices associated with missing items

SELECT DISTINCT
    Category,
    price_per_unit
FROM sales
WHERE Item IS NULL
ORDER BY Category, price_per_unit;

COMMIT;


-- ============================================================
-- 5. HANDLE MISSING ITEM VALUES
-- ============================================================

START TRANSACTION;


-- Patisserie

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_PAT'
    WHEN 6.50 THEN 'Item_2_PAT'
    WHEN 8.00 THEN 'Item_3_PAT'
    WHEN 9.50 THEN 'Item_4_PAT'
    WHEN 11.00 THEN 'Item_5_PAT'
    WHEN 12.50 THEN 'Item_6_PAT'
    WHEN 14.00 THEN 'Item_7_PAT'
    WHEN 15.50 THEN 'Item_8_PAT'
    WHEN 17.00 THEN 'Item_9_PAT'
    WHEN 18.50 THEN 'Item_10_PAT'
    WHEN 20.00 THEN 'Item_11_PAT'
    WHEN 21.50 THEN 'Item_12_PAT'
    WHEN 23.00 THEN 'Item_13_PAT'
    WHEN 24.50 THEN 'Item_14_PAT'
    WHEN 26.00 THEN 'Item_15_PAT'
    WHEN 27.50 THEN 'Item_16_PAT'
    WHEN 29.00 THEN 'Item_17_PAT'
    WHEN 30.50 THEN 'Item_18_PAT'
    WHEN 32.00 THEN 'Item_19_PAT'
    WHEN 33.50 THEN 'Item_20_PAT'
    WHEN 35.00 THEN 'Item_21_PAT'
    WHEN 36.50 THEN 'Item_22_PAT'
    WHEN 38.00 THEN 'Item_23_PAT'
    WHEN 39.50 THEN 'Item_24_PAT'
    WHEN 41.00 THEN 'Item_25_PAT'
END
WHERE Category = 'Patisserie'
  AND Item IS NULL;


-- Milk Products

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_MILK'
    WHEN 6.50 THEN 'Item_2_MILK'
    WHEN 8.00 THEN 'Item_3_MILK'
    WHEN 9.50 THEN 'Item_4_MILK'
    WHEN 11.00 THEN 'Item_5_MILK'
    WHEN 12.50 THEN 'Item_6_MILK'
    WHEN 14.00 THEN 'Item_7_MILK'
    WHEN 15.50 THEN 'Item_8_MILK'
    WHEN 17.00 THEN 'Item_9_MILK'
    WHEN 18.50 THEN 'Item_10_MILK'
    WHEN 20.00 THEN 'Item_11_MILK'
    WHEN 21.50 THEN 'Item_12_MILK'
    WHEN 23.00 THEN 'Item_13_MILK'
    WHEN 24.50 THEN 'Item_14_MILK'
    WHEN 26.00 THEN 'Item_15_MILK'
    WHEN 27.50 THEN 'Item_16_MILK'
    WHEN 29.00 THEN 'Item_17_MILK'
    WHEN 30.50 THEN 'Item_18_MILK'
    WHEN 32.00 THEN 'Item_19_MILK'
    WHEN 33.50 THEN 'Item_20_MILK'
    WHEN 35.00 THEN 'Item_21_MILK'
    WHEN 36.50 THEN 'Item_22_MILK'
    WHEN 38.00 THEN 'Item_23_MILK'
    WHEN 39.50 THEN 'Item_24_MILK'
    WHEN 41.00 THEN 'Item_25_MILK'
END
WHERE Category = 'Milk Products'
  AND Item IS NULL;


-- Food

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_FOOD'
    WHEN 6.50 THEN 'Item_2_FOOD'
    WHEN 8.00 THEN 'Item_3_FOOD'
    WHEN 9.50 THEN 'Item_4_FOOD'
    WHEN 11.00 THEN 'Item_5_FOOD'
    WHEN 12.50 THEN 'Item_6_FOOD'
    WHEN 14.00 THEN 'Item_7_FOOD'
    WHEN 15.50 THEN 'Item_8_FOOD'
    WHEN 17.00 THEN 'Item_9_FOOD'
    WHEN 18.50 THEN 'Item_10_FOOD'
    WHEN 20.00 THEN 'Item_11_FOOD'
    WHEN 21.50 THEN 'Item_12_FOOD'
    WHEN 23.00 THEN 'Item_13_FOOD'
    WHEN 24.50 THEN 'Item_14_FOOD'
    WHEN 26.00 THEN 'Item_15_FOOD'
    WHEN 27.50 THEN 'Item_16_FOOD'
    WHEN 29.00 THEN 'Item_17_FOOD'
    WHEN 30.50 THEN 'Item_18_FOOD'
    WHEN 32.00 THEN 'Item_19_FOOD'
    WHEN 33.50 THEN 'Item_20_FOOD'
    WHEN 35.00 THEN 'Item_21_FOOD'
    WHEN 36.50 THEN 'Item_22_FOOD'
    WHEN 38.00 THEN 'Item_23_FOOD'
    WHEN 39.50 THEN 'Item_24_FOOD'
    WHEN 41.00 THEN 'Item_25_FOOD'
END
WHERE Category = 'Food'
  AND Item IS NULL;


-- Butchers

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_BUT'
    WHEN 6.50 THEN 'Item_2_BUT'
    WHEN 8.00 THEN 'Item_3_BUT'
    WHEN 9.50 THEN 'Item_4_BUT'
    WHEN 11.00 THEN 'Item_5_BUT'
    WHEN 12.50 THEN 'Item_6_BUT'
    WHEN 14.00 THEN 'Item_7_BUT'
    WHEN 15.50 THEN 'Item_8_BUT'
    WHEN 17.00 THEN 'Item_9_BUT'
    WHEN 18.50 THEN 'Item_10_BUT'
    WHEN 20.00 THEN 'Item_11_BUT'
    WHEN 21.50 THEN 'Item_12_BUT'
    WHEN 23.00 THEN 'Item_13_BUT'
    WHEN 24.50 THEN 'Item_14_BUT'
    WHEN 26.00 THEN 'Item_15_BUT'
    WHEN 27.50 THEN 'Item_16_BUT'
    WHEN 29.00 THEN 'Item_17_BUT'
    WHEN 30.50 THEN 'Item_18_BUT'
    WHEN 32.00 THEN 'Item_19_BUT'
    WHEN 33.50 THEN 'Item_20_BUT'
    WHEN 35.00 THEN 'Item_21_BUT'
    WHEN 36.50 THEN 'Item_22_BUT'
    WHEN 38.00 THEN 'Item_23_BUT'
    WHEN 39.50 THEN 'Item_24_BUT'
    WHEN 41.00 THEN 'Item_25_BUT'
END
WHERE Category = 'Butchers'
  AND Item IS NULL;


-- Electric Household Essentials

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_EHE'
    WHEN 6.50 THEN 'Item_2_EHE'
    WHEN 8.00 THEN 'Item_3_EHE'
    WHEN 9.50 THEN 'Item_4_EHE'
    WHEN 11.00 THEN 'Item_5_EHE'
    WHEN 12.50 THEN 'Item_6_EHE'
    WHEN 14.00 THEN 'Item_7_EHE'
    WHEN 15.50 THEN 'Item_8_EHE'
    WHEN 17.00 THEN 'Item_9_EHE'
    WHEN 18.50 THEN 'Item_10_EHE'
    WHEN 20.00 THEN 'Item_11_EHE'
    WHEN 21.50 THEN 'Item_12_EHE'
    WHEN 23.00 THEN 'Item_13_EHE'
    WHEN 24.50 THEN 'Item_14_EHE'
    WHEN 26.00 THEN 'Item_15_EHE'
    WHEN 27.50 THEN 'Item_16_EHE'
    WHEN 29.00 THEN 'Item_17_EHE'
    WHEN 30.50 THEN 'Item_18_EHE'
    WHEN 32.00 THEN 'Item_19_EHE'
    WHEN 33.50 THEN 'Item_20_EHE'
    WHEN 35.00 THEN 'Item_21_EHE'
    WHEN 36.50 THEN 'Item_22_EHE'
    WHEN 38.00 THEN 'Item_23_EHE'
    WHEN 39.50 THEN 'Item_24_EHE'
    WHEN 41.00 THEN 'Item_25_EHE'
END
WHERE Category = 'Electric household essentials'
  AND Item IS NULL;


-- Beverages

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_BEV'
    WHEN 6.50 THEN 'Item_2_BEV'
    WHEN 8.00 THEN 'Item_3_BEV'
    WHEN 9.50 THEN 'Item_4_BEV'
    WHEN 11.00 THEN 'Item_5_BEV'
    WHEN 12.50 THEN 'Item_6_BEV'
    WHEN 14.00 THEN 'Item_7_BEV'
    WHEN 15.50 THEN 'Item_8_BEV'
    WHEN 17.00 THEN 'Item_9_BEV'
    WHEN 18.50 THEN 'Item_10_BEV'
    WHEN 20.00 THEN 'Item_11_BEV'
    WHEN 21.50 THEN 'Item_12_BEV'
    WHEN 23.00 THEN 'Item_13_BEV'
    WHEN 24.50 THEN 'Item_14_BEV'
    WHEN 26.00 THEN 'Item_15_BEV'
    WHEN 27.50 THEN 'Item_16_BEV'
    WHEN 29.00 THEN 'Item_17_BEV'
    WHEN 30.50 THEN 'Item_18_BEV'
    WHEN 32.00 THEN 'Item_19_BEV'
    WHEN 33.50 THEN 'Item_20_BEV'
    WHEN 35.00 THEN 'Item_21_BEV'
    WHEN 36.50 THEN 'Item_22_BEV'
    WHEN 38.00 THEN 'Item_23_BEV'
    WHEN 39.50 THEN 'Item_24_BEV'
    WHEN 41.00 THEN 'Item_25_BEV'
END
WHERE Category = 'Beverages'
  AND Item IS NULL;


-- Furniture

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_FUR'
    WHEN 6.50 THEN 'Item_2_FUR'
    WHEN 8.00 THEN 'Item_3_FUR'
    WHEN 9.50 THEN 'Item_4_FUR'
    WHEN 11.00 THEN 'Item_5_FUR'
    WHEN 12.50 THEN 'Item_6_FUR'
    WHEN 14.00 THEN 'Item_7_FUR'
    WHEN 15.50 THEN 'Item_8_FUR'
    WHEN 17.00 THEN 'Item_9_FUR'
    WHEN 18.50 THEN 'Item_10_FUR'
    WHEN 20.00 THEN 'Item_11_FUR'
    WHEN 21.50 THEN 'Item_12_FUR'
    WHEN 23.00 THEN 'Item_13_FUR'
    WHEN 24.50 THEN 'Item_14_FUR'
    WHEN 26.00 THEN 'Item_15_FUR'
    WHEN 27.50 THEN 'Item_16_FUR'
    WHEN 29.00 THEN 'Item_17_FUR'
    WHEN 30.50 THEN 'Item_18_FUR'
    WHEN 32.00 THEN 'Item_19_FUR'
    WHEN 33.50 THEN 'Item_20_FUR'
    WHEN 35.00 THEN 'Item_21_FUR'
    WHEN 36.50 THEN 'Item_22_FUR'
    WHEN 38.00 THEN 'Item_23_FUR'
    WHEN 39.50 THEN 'Item_24_FUR'
    WHEN 41.00 THEN 'Item_25_FUR'
END
WHERE Category = 'Furniture'
  AND Item IS NULL;


-- Computers and Electric Accessories

UPDATE sales
SET Item = CASE price_per_unit
    WHEN 5.00 THEN 'Item_1_CEA'
    WHEN 6.50 THEN 'Item_2_CEA'
    WHEN 8.00 THEN 'Item_3_CEA'
    WHEN 9.50 THEN 'Item_4_CEA'
    WHEN 11.00 THEN 'Item_5_CEA'
    WHEN 12.50 THEN 'Item_6_CEA'
    WHEN 14.00 THEN 'Item_7_CEA'
    WHEN 15.50 THEN 'Item_8_CEA'
    WHEN 17.00 THEN 'Item_9_CEA'
    WHEN 18.50 THEN 'Item_10_CEA'
    WHEN 20.00 THEN 'Item_11_CEA'
    WHEN 21.50 THEN 'Item_12_CEA'
    WHEN 23.00 THEN 'Item_13_CEA'
    WHEN 24.50 THEN 'Item_14_CEA'
    WHEN 26.00 THEN 'Item_15_CEA'
    WHEN 27.50 THEN 'Item_16_CEA'
    WHEN 29.00 THEN 'Item_17_CEA'
    WHEN 30.50 THEN 'Item_18_CEA'
    WHEN 32.00 THEN 'Item_19_CEA'
    WHEN 33.50 THEN 'Item_20_CEA'
    WHEN 35.00 THEN 'Item_21_CEA'
    WHEN 36.50 THEN 'Item_22_CEA'
    WHEN 38.00 THEN 'Item_23_CEA'
    WHEN 39.50 THEN 'Item_24_CEA'
    WHEN 41.00 THEN 'Item_25_CEA'
END
WHERE Category = 'Computers and electric accessories'
  AND Item IS NULL;


-- Verify missing items

SELECT COUNT(*) - COUNT(Item) AS remaining_item_nulls
FROM sales;

COMMIT;


-- ============================================================
-- 6. HANDLE MISSING QUANTITY VALUES
-- ============================================================

-- Inspect missing quantity and total spent

SELECT
    Category,
    Item,
    price_per_unit,
    quantity,
    total_spent
FROM sales
WHERE quantity IS NULL
   OR total_spent IS NULL
LIMIT 20;


-- Check quantity patterns

SELECT
    Item,
    quantity,
    COUNT(*) AS cnt
FROM sales
WHERE quantity IS NOT NULL
GROUP BY Item, quantity
ORDER BY Item, quantity;


-- Fill missing quantities using customer/category/item patterns

START TRANSACTION;

UPDATE sales s
JOIN (
    SELECT
        customer_id,
        Category,
        Item,
        MIN(quantity) AS min_quantity
    FROM sales
    GROUP BY customer_id, Category, Item
) x
ON s.customer_id = x.customer_id
AND s.Category = x.Category
AND s.Item = x.Item
SET s.quantity = x.min_quantity
WHERE s.quantity IS NULL;


-- Fill any remaining missing quantities using category/item patterns

UPDATE sales s
JOIN (
    SELECT
        Category,
        Item,
        MIN(quantity) AS min_quantity
    FROM sales
    WHERE quantity IS NOT NULL
    GROUP BY Category, Item
) x
ON s.Category = x.Category
AND s.Item = x.Item
SET s.quantity = x.min_quantity
WHERE s.quantity IS NULL;


SELECT COUNT(*) - COUNT(quantity) AS remaining_quantity_nulls
FROM sales;

COMMIT;


-- ============================================================
-- 7. CALCULATE MISSING TOTAL SPENT
-- ============================================================

UPDATE sales
SET total_spent = quantity * price_per_unit
WHERE total_spent IS NULL;


SELECT COUNT(*) - COUNT(total_spent) AS remaining_total_spent_nulls
FROM sales;


-- ============================================================
-- 8. FINAL DATA QUALITY VALIDATION
-- ============================================================

-- Final NULL check

SELECT
    COUNT(*) - COUNT(transaction_id) AS transaction_id_nulls,
    COUNT(*) - COUNT(customer_id) AS customer_id_nulls,
    COUNT(*) - COUNT(Category) AS category_nulls,
    COUNT(*) - COUNT(Item) AS item_nulls,
    COUNT(*) - COUNT(price_per_unit) AS price_per_unit_nulls,
    COUNT(*) - COUNT(quantity) AS quantity_nulls,
    COUNT(*) - COUNT(total_spent) AS total_spent_nulls,
    COUNT(*) - COUNT(payment_method) AS payment_method_nulls,
    COUNT(*) - COUNT(Location) AS location_nulls,
    COUNT(*) - COUNT(transaction_date) AS transaction_date_nulls,
    COUNT(*) - COUNT(discount_applied) AS discount_applied_nulls
FROM sales;


-- Standardize missing discount values

START TRANSACTION;

UPDATE sales
SET discount_applied = 'False'
WHERE discount_applied IS NULL;

SELECT DISTINCT discount_applied
FROM sales;

COMMIT;


SELECT
    discount_applied,
    COUNT(*) AS frequency
FROM sales
GROUP BY discount_applied;


-- Final category distribution

SELECT
    Category,
    COUNT(*) AS frequency
FROM sales
GROUP BY Category
ORDER BY frequency DESC;


-- Final payment method distribution

SELECT
    payment_method,
    COUNT(*) AS frequency
FROM sales
GROUP BY payment_method
ORDER BY frequency DESC;


-- Final location distribution

SELECT
    Location,
    COUNT(*) AS frequency
FROM sales
GROUP BY Location
ORDER BY frequency DESC;


-- Final row count

SELECT COUNT(*) AS total_rows
FROM sales;


-- Final dataset preview

SELECT *
FROM sales
LIMIT 20;