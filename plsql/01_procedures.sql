-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I

-- PROCEDURE 1: Update visitor contact information
CREATE OR REPLACE PROCEDURE update_visitor_contact (
    p_visitor_id IN NUMBER,
    p_email IN VARCHAR2,
    p_phone IN VARCHAR2
)
AS
BEGIN
    UPDATE VISITORS
    SET EMAIL = p_email,
        PHONE_NUMBER = p_phone
    WHERE VISITOR_ID = p_visitor_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Visitor not found');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/

-- PROCEDURE 2: Update booking status
CREATE OR REPLACE PROCEDURE update_booking_status (
    p_booking_id IN NUMBER,
    p_status IN VARCHAR2
)
AS
BEGIN
    UPDATE BOOKINGS
    SET BOOKING_STATUS = p_status
    WHERE BOOKING_ID = p_booking_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Booking not found');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/

-- PROCEDURE 3: Update tourism service price
CREATE OR REPLACE PROCEDURE update_service_price (
    p_service_id IN NUMBER,
    p_new_price IN NUMBER
)
AS
BEGIN
    IF p_new_price < 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Price cannot be negative');
    END IF;

    UPDATE TOURISM_SERVICES
    SET PRICE = p_new_price
    WHERE SERVICE_ID = p_service_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Service not found');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/
