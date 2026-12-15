-- Project: VisitRwanda
-- Student: Shimwa Nitwe Bénigne
-- Student ID: 20252IMA171
-- Group: I
-- Phase IV: Staging Data Load

-- Staging table for importing raw tourism data
CREATE TABLE STG_VISITORS (
    VISITOR_ID       VARCHAR2(50),
    FIRST_NAME       VARCHAR2(100),
    LAST_NAME        VARCHAR2(100),
    NATIONALITY      VARCHAR2(100),
    EMAIL            VARCHAR2(150),
    PHONE_NUMBER     VARCHAR2(50),
    REGISTRATION_DATE VARCHAR2(50)
);

-- Raw data should be imported into this table
-- before cleaning and transferring it to VISITORS.
