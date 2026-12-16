-- Student: Shimwa Nitwe Benigne
-- Student ID: 20252IMA171
-- Group: I
-- Project: VisitRwanda
-- Phase VI: Security and Auditing

-- 1. Create audit log table
CREATE TABLE VR_AUDIT_LOG (
    AUDIT_ID NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    DB_USER VARCHAR2(128),
    ACTION_DATE TIMESTAMP,
    TABLE_NAME VARCHAR2(50),
    OPERATION VARCHAR2(20),
    RESULT VARCHAR2(50),
    DETAILS VARCHAR2(200)
);

-- 2. Create procedure to record denied actions
CREATE OR REPLACE PROCEDURE VR_LOG_DENIED_ACTION (
    P_OPERATION IN VARCHAR2
)
AS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO VR_AUDIT_LOG (
        DB_USER,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        'BOOKINGS',
        P_OPERATION,
        'DENIED',
        'Booking changes are not allowed on weekdays'
    );

    COMMIT;
END;
/

-- 3. Create weekday restriction trigger
CREATE OR REPLACE TRIGGER VR_BOOKING_SECURITY_TRG
BEFORE INSERT OR UPDATE OR DELETE ON BOOKINGS
FOR EACH ROW
DECLARE
    V_OPERATION VARCHAR2(20);
BEGIN
    IF TRUNC(SYSDATE) - TRUNC(SYSDATE, 'IW') BETWEEN 0 AND 4 THEN

        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        VR_LOG_DENIED_ACTION(V_OPERATION);

        RAISE_APPLICATION_ERROR(
            -20010,
            'Booking changes are not allowed on weekdays.'
        );
    END IF;
END;
/
-- 4. Safe visitor search to prevent SQL injection

CREATE OR REPLACE PROCEDURE VR_SAFE_VISITOR_SEARCH (
    P_NAME IN VARCHAR2
)
AS
BEGIN
    FOR V IN (
        SELECT VISITOR_ID, FIRST_NAME, LAST_NAME
        FROM VISITORS
        WHERE FIRST_NAME = P_NAME
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            V.VISITOR_ID || ' - ' ||
            V.FIRST_NAME || ' ' || V.LAST_NAME
        );
    END LOOP;
END;
/
