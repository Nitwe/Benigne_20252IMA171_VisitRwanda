-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I
-- Phase IV: Data Cleaning

-- Remove unwanted spaces
UPDATE STG_VISITORS
SET FIRST_NAME = TRIM(FIRST_NAME),
    LAST_NAME = TRIM(LAST_NAME),
    NATIONALITY = TRIM(NATIONALITY),
    EMAIL = TRIM(EMAIL),
    PHONE_NUMBER = TRIM(PHONE_NUMBER);

-- Standardize nationality values
UPDATE STG_VISITORS
SET NATIONALITY = 'Rwanda'
WHERE UPPER(TRIM(NATIONALITY)) IN ('RWANDAN', 'RWANDA');

-- Remove duplicate visitor IDs
DELETE FROM STG_VISITORS
WHERE ROWID NOT IN (
    SELECT MIN(ROWID)
    FROM STG_VISITORS
    GROUP BY VISITOR_ID
);
