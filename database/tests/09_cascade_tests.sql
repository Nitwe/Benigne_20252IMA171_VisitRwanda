-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I
-- Phase IV: Delete Rule Tests

-- Inspect foreign key delete rules
SELECT
    c.CONSTRAINT_NAME,
    c.TABLE_NAME,
    c.R_CONSTRAINT_NAME,
    c.DELETE_RULE
FROM USER_CONSTRAINTS c
WHERE c.CONSTRAINT_TYPE = 'R'
AND c.TABLE_NAME IN (
    'TOURISM_SERVICES',
    'BOOKINGS'
);

-- Check relationships before testing deletion
SELECT COUNT(*) AS TOTAL_BOOKINGS FROM BOOKINGS;
SELECT COUNT(*) AS TOTAL_SERVICES FROM TOURISM_SERVICES;
SELECT COUNT(*) AS TOTAL_VISITORS FROM VISITORS;

-- Actual CASCADE and SET NULL tests
-- must be performed after the corresponding
-- foreign key constraints are configured.
