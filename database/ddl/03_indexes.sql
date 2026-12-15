-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I
-- Phase IV: Indexes

-- Foreign key indexes
CREATE INDEX idx_service_destination
ON TOURISM_SERVICES(DESTINATION_ID);

CREATE INDEX idx_booking_visitor
ON BOOKINGS(VISITOR_ID);

CREATE INDEX idx_booking_service
ON BOOKINGS(SERVICE_ID);

-- Frequently searched columns
CREATE INDEX idx_booking_date
ON BOOKINGS(BOOKING_DATE);

CREATE INDEX idx_visitor_nationality
ON VISITORS(NATIONALITY);

-- Composite index
CREATE INDEX idx_booking_visitor_date
ON BOOKINGS(VISITOR_ID, BOOKING_DATE);
