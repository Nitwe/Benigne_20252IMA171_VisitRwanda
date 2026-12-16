# VisitRwanda – Data Dictionary

## 1. VISITORS

| Column | Data Type | Key | Required | Description |
|---|---|---|---|---|
| VISITOR_ID | NUMBER | PK | Yes | Unique visitor identifier |
| FIRST_NAME | VARCHAR2 | | Yes | Visitor's first name |
| LAST_NAME | VARCHAR2 | | Yes | Visitor's last name |
| NATIONALITY | VARCHAR2 | | No | Visitor's nationality |
| EMAIL | VARCHAR2 | | No | Visitor's email |
| PHONE_NUMBER | VARCHAR2 | | No | Visitor's phone number |
| REGISTRATION_DATE | DATE | | No | Visitor registration date |

## 2. DESTINATIONS

| Column | Data Type | Key | Required | Description |
|---|---|---|---|---|
| DESTINATION_ID | NUMBER | PK | Yes | Unique destination identifier |
| DESTINATION_NAME | VARCHAR2 | | Yes | Name of destination |
| LOCATION | VARCHAR2 | | Yes | Destination location |
| DESCRIPTION | VARCHAR2 | | No | Destination description |
| DESTINATION_TYPE | VARCHAR2 | | No | Type of destination |
| ENTRY_FEE | NUMBER | | No | Destination entry fee |
| CREATED_AT | DATE | | No | Record creation date |

## 3. TOURISM_SERVICES

| Column | Data Type | Key | Required | Description |
|---|---|---|---|---|
| SERVICE_ID | NUMBER | PK | Yes | Unique service identifier |
| SERVICE_NAME | VARCHAR2 | | Yes | Name of tourism service |
| SERVICE_TYPE | VARCHAR2 | | No | Type of service |
| DESCRIPTION | VARCHAR2 | | No | Service description |
| PRICE | NUMBER | | Yes | Service price |
| DESTINATION_ID | NUMBER | FK | No | Associated destination |

## 4. BOOKINGS

| Column | Data Type | Key | Required | Description |
|---|---|---|---|---|
| BOOKING_ID | NUMBER | PK | Yes | Unique booking identifier |
| VISITOR_ID | NUMBER | FK | Yes | Visitor making the booking |
| SERVICE_ID | NUMBER | FK | Yes | Booked tourism service |
| BOOKING_DATE | DATE | | No | Date booking was made |
| VISIT_DATE | DATE | | Yes | Planned visit date |
| NUMBER_OF_PEOPLE | NUMBER | | No | Number of visitors |
| TOTAL_AMOUNT | NUMBER | | No | Total booking cost |
| BOOKING_STATUS | VARCHAR2 | | No | Current booking status |

## 5. TOURISM_STATISTICS

| Column | Data Type | Key | Required | Description |
|---|---|---|---|---|
| STATISTIC_ID | NUMBER | PK | Yes | Unique statistics identifier |
| REPORT_MONTH | NUMBER | | Yes | Reporting month |
| REPORT_YEAR | NUMBER | | Yes | Reporting year |
| TOTAL_VISITORS | NUMBER | | No | Total visitors recorded |
| TOTAL_BOOKINGS | NUMBER | | No | Total bookings recorded |
| TOTAL_REVENUE | NUMBER | | No | Total tourism revenue |
| GENERATED_AT | DATE | | No | Report generation date |

## 6. Relationship Summary

- VISITORS (1) → BOOKINGS (Many)
- TOURISM_SERVICES (1) → BOOKINGS (Many)
- DESTINATIONS (1) → TOURISM_SERVICES (Many)
- TOURISM_STATISTICS stores aggregated tourism reporting information.

## 7. Normalization

The database is designed around the principles of Third Normal Form (3NF).

- First Normal Form (1NF): Each column contains atomic values.
- Second Normal Form (2NF): Non-key attributes depend on their complete primary key.
- Third Normal Form (3NF): Non-key attributes depend only on their table's primary key, avoiding unnecessary transitive dependencies.

Separating visitors, destinations, services, bookings and statistics reduces data duplication and improves data consistency.

## 8. Key Definitions

- PK: Primary Key – uniquely identifies each record.
- FK: Foreign Key – establishes a relationship between tables.
- Required: A value must be provided.
- Optional: A value may be NULL.
- VARCHAR2: Stores variable-length text.
- NUMBER: Stores numeric values.
- DATE: Stores date and time values.
