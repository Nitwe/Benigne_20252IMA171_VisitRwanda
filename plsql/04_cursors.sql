-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I
-- Phase V: Explicit Cursor

CREATE OR REPLACE PROCEDURE DISPLAY_BOOKING_REPORT
AS
    CURSOR C_BOOKINGS IS
        SELECT BOOKING_ID, VISITOR_ID,
               TOTAL_AMOUNT, BOOKING_STATUS
        FROM BOOKINGS
        ORDER BY BOOKING_ID;

    V_BOOKING C_BOOKINGS%ROWTYPE;

BEGIN
    OPEN C_BOOKINGS;

    LOOP
        FETCH C_BOOKINGS INTO V_BOOKING;
        EXIT WHEN C_BOOKINGS%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            'Booking: ' || V_BOOKING.BOOKING_ID ||
            ' | Visitor: ' || V_BOOKING.VISITOR_ID ||
            ' | Amount: ' || V_BOOKING.TOTAL_AMOUNT ||
            ' | Status: ' || V_BOOKING.BOOKING_STATUS
        );
    END LOOP;

    CLOSE C_BOOKINGS;

EXCEPTION
    WHEN OTHERS THEN
        IF C_BOOKINGS%ISOPEN THEN
            CLOSE C_BOOKINGS;
        END IF;
        RAISE;
END;
/
