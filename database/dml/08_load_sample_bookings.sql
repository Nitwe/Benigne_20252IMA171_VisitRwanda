-- Student: Shimwa Nitwe Bénigne
-- ID: 20252IMA171
-- Group: I
-- Project: VisitRwanda
-- Purpose: Insert 100 sample tourism bookings

INSERT INTO BOOKINGS (
    VISITOR_ID,
    SERVICE_ID,
    VISIT_DATE,
    NUMBER_OF_PEOPLE,
    TOTAL_AMOUNT,
    BOOKING_STATUS
)
SELECT
    1,
    1,
    SYSDATE + LEVEL,
    1,
    50000,
    'CONFIRMED'
FROM DUAL
CONNECT BY LEVEL <= 100;

COMMIT;
