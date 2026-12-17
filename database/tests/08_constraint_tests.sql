-- Student: Shimwa Nitwe Bénigne
-- ID: 20252IMA171
-- Group: I
-- Project: VisitRwanda
-- Purpose: Demonstrate constraint enforcement

SET SERVEROUTPUT ON;

-- TEST 1: NOT NULL constraint
BEGIN
    INSERT INTO VISITORS (
        FIRST_NAME,
        LAST_NAME
    )
    VALUES (
        NULL,
        'Test'
    );

    DBMS_OUTPUT.PUT_LINE('FAIL: NOT NULL constraint was not enforced.');

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -1400 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: NOT NULL constraint enforced.');
        ELSE
            RAISE;
        END IF;
END;
/

-- TEST 2: FOREIGN KEY constraint
BEGIN
    INSERT INTO BOOKINGS (
        VISITOR_ID,
        SERVICE_ID,
        VISIT_DATE
    )
    VALUES (
        999999,
        1,
        SYSDATE
    );

    DBMS_OUTPUT.PUT_LINE('FAIL: Foreign key constraint was not enforced.');

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2291 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Foreign key constraint enforced.');
        ELSE
            RAISE;
        END IF;
END;
/
