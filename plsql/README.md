# VisitRwanda – Phase V: PL/SQL Development

**Student:** Shimwa Nitwe Bénigne  
**Student ID:** 20252IMA171  
**Group:** I

## 1. Procedures
Three procedures were created:
- `UPDATE_VISITOR_CONTACT` – updates visitor contact details.
- `UPDATE_BOOKING_STATUS` – changes a booking's status.
- `UPDATE_SERVICE_PRICE` – updates tourism service prices.

## 2. Functions
Three functions were created:
- `GET_VISITOR_BOOKINGS` – counts bookings made by a visitor.
- `GET_VISITOR_SPENDING` – calculates a visitor's total spending.
- `GET_TOTAL_REVENUE` – calculates total tourism revenue.

## 3. Package
`VR_BOOKING_PACKAGE` contains:
- A procedure to change booking status.
- A function to count visitor bookings.

## 4. Explicit Cursor
`DISPLAY_BOOKING_REPORT` uses an explicit cursor to retrieve and display booking information.

## 5. Analytical Functions
The project uses:
- `ROW_NUMBER()`
- `RANK()`
- `DENSE_RANK()`
- `SUM() OVER()`

These functions support booking ranking and visitor spending analysis.

## 6. Exception Handling
Exception handling is included in the procedures, functions, package subprograms, and cursor procedure to handle errors.

## 7. Transactions
COMMIT is used after successful updates, while ROLLBACK is used when update procedures encounter errors.

## 8. Phase VI: Security and Auditing

The project implements security and auditing features to protect booking records and monitor denied database operations.

### 8.1 Booking Security Trigger
The `VR_BOOKING_SECURITY_TRG` trigger restricts INSERT, UPDATE, and DELETE operations on the BOOKINGS table during weekdays.

### 8.2 Audit Logging
The `VR_AUDIT_LOG` table stores records of denied booking operations, including the database user, date, operation, result, and details.

The `VR_LOG_DENIED_ACTION` procedure uses an autonomous transaction to preserve audit records independently of the main transaction.

### 8.3 SQL Injection Protection
The `VR_SAFE_VISITOR_SEARCH` procedure uses a parameterized PL/SQL query to search visitor records safely.

### 8.4 Environment Limitations
Separate database-user privilege testing could not be completed because Oracle Live SQL restricts database administration privileges. The project therefore does not claim to demonstrate a separate-user access-control configuration.
