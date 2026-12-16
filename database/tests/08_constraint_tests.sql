-- Student: Shimwa Nitwe Bénigne
-- ID: 20252IMA171
-- Group: I
-- Project: VisitRwanda
-- Purpose: Demonstrate constraint enforcement

-- Test 1: NOT NULL constraint
INSERT INTO VISITORS (
    VISITOR_ID, FIRST_NAME, LAST_NAME
)
VALUES (999999, NULL, 'Test');

-- Test 2: Foreign key constraint
INSERT INTO BOOKINGS (
    VISITOR_ID, SERVICE_ID, VISIT_DATE
)
VALUES (999999, 1, SYSDATE);
