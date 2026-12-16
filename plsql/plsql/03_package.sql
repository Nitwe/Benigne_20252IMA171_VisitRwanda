-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I

-- PACKAGE SPECIFICATION
CREATE OR REPLACE PACKAGE visitrwanda_pkg AS

    PROCEDURE change_booking_status(
        p_booking_id IN NUMBER,
        p_status IN VARCHAR2
    );

    FUNCTION count_visitor_bookings(
        p_visitor_id IN NUMBER
    ) RETURN NUMBER;

END visitrwanda_pkg;
/

-- PACKAGE BODY
CREATE OR REPLACE PACKAGE BODY visitrwanda_pkg AS

    PROCEDURE change_booking_status(
        p_booking_id IN NUMBER,
        p_status IN VARCHAR2
    )
    AS
    BEGIN
        UPDATE BOOKINGS
        SET BOOKING_STATUS = p_status
        WHERE BOOKING_ID = p_booking_id;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20010, 'Booking not found');
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END change_booking_status;


    FUNCTION count_visitor_bookings(
        p_visitor_id IN NUMBER
    ) RETURN NUMBER
    AS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO v_count
        FROM BOOKINGS
        WHERE VISITOR_ID = p_visitor_id;

        RETURN v_count;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END count_visitor_bookings;

END visitrwanda_pkg;
/
