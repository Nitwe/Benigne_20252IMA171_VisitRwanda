-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I

-- FUNCTION 1: Calculate total visitor bookings
CREATE OR REPLACE FUNCTION get_visitor_bookings (
    p_visitor_id IN NUMBER
)
RETURN NUMBER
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
END;
/

-- FUNCTION 2: Calculate visitor total spending
CREATE OR REPLACE FUNCTION get_visitor_spending (
    p_visitor_id IN NUMBER
)
RETURN NUMBER
AS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(TOTAL_AMOUNT), 0)
    INTO v_total
    FROM BOOKINGS
    WHERE VISITOR_ID = p_visitor_id;

    RETURN v_total;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/

-- FUNCTION 3: Calculate total tourism revenue
CREATE OR REPLACE FUNCTION get_tourism_revenue
RETURN NUMBER
AS
    v_revenue NUMBER;
BEGIN
    SELECT NVL(SUM(TOTAL_AMOUNT), 0)
    INTO v_revenue
    FROM BOOKINGS;

    RETURN v_revenue;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END;
/
