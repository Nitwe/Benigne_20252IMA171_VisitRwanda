# VisitRwanda – Tourism Booking Database System

## 1. Project Information

- **Student:** Shimwa Nitwe Bénigne
- **Student ID:** 20252IMA171
- **Group:** I
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Instructor:** Eric Maniraguha
- **Project:** VisitRwanda

## 2. Project Overview

VisitRwanda is a tourism booking database system designed to manage visitors, tourist destinations, tourism services, bookings, and tourism statistics.

The system organizes tourism information and supports booking management, reporting, and data analysis using Oracle SQL and PL/SQL.

## 3. Problem Statement

Tourism booking information needs to be organized and managed efficiently. Poorly structured records can make it difficult to manage visitors, services, bookings, and generate useful reports.

VisitRwanda addresses this problem through a relational database system.

## 4. Project Objectives

- Manage visitor information.
- Store tourism destinations and services.
- Record and manage bookings.
- Generate tourism statistics.
- Apply database constraints and relationships.
- Use PL/SQL procedures, functions, packages, and triggers.
- Improve data security and auditing.

## 5. Business Process

The booking process involves:

1. Tourist
2. Booking System
3. Payment Service
4. Booking Officer

Business process documents:

- `docs/business_process/Booking_Process.drawio`
- `docs/business_process/VisitRwanda_Business_Process_Explanation.pdf`

## 6. Database Design

The database contains five main tables:

| Table | Purpose |
|---|---|
| VISITORS | Stores visitor information |
| DESTINATIONS | Stores tourism destinations |
| TOURISM_SERVICES | Stores available tourism services |
| BOOKINGS | Stores visitor bookings |
| TOURISM_STATISTICS | Stores tourism statistics |

Database design documents and ERD: `docs/design/`

## 7. Database Implementation

The project uses Oracle SQL and PL/SQL.

Database implementation includes:
- Tables and relationships.
- Primary and foreign keys.
- Constraints.
- Indexes.
- Views.
- Data validation.
- Staging table preparation.

## 8. PL/SQL Implementation

The project includes:

### Procedures
- UPDATE_VISITOR_CONTACT
- UPDATE_BOOKING_STATUS
- UPDATE_SERVICE_PRICE

### Functions
- GET_VISITOR_BOOKINGS
- GET_VISITOR_SPENDING
- GET_TOTAL_REVENUE

### Package
- VR_BOOKING_PACKAGE

### Cursor
- DISPLAY_BOOKING_REPORT

### Analytical Functions
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- SUM() OVER()

More details are available in `plsql/README.md`.

## 9. Security and Auditing

Security implementation includes:
- Weekday restrictions on booking modifications.
- Audit logging of denied booking operations.
- SQL injection protection through parameterized SQL.

The separate database-user privilege test is restricted by Oracle Live SQL permissions.

## 10. Execution Environment

The project was developed and tested using Oracle Live SQL.

**Important limitation:** Oracle Live SQL does not provide the user's own administrable PDB or the permissions needed to create separate database users. Therefore, the own-PDB demonstration requirement remains unresolved.

## 11. Innovation

The planned innovation component is an interactive tourism analytics dashboard connected to the Oracle database.

Implementation and live database connection remain pending.

## 12. Challenges

- Restricted database administration permissions in Oracle Live SQL.
- Inability to create a personal PDB in the available environment.
- Limited access to database-user and privilege-management features.

## 13. Future Improvements

- Deploy the project on an administrable Oracle PDB.
- Connect an interactive dashboard to the database.
- Expand tourism analytics and reporting.
- Implement additional database access controls.

## 14. References

1. Oracle. (n.d.). *Oracle Database Documentation*. https://docs.oracle.com/en/database/

2. Oracle. (n.d.). *Oracle Live SQL*. https://livesql.oracle.com/

3. Wilson, R. (n.d.). *Hotel Booking Demand Dataset*. Kaggle. https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand

4. Object Management Group. (n.d.). *Business Process Model and Notation (BPMN)*. https://www.omg.org/spec/BPMN/

5. GitHub. (n.d.). *GitHub Documentation*. https://docs.github.com/
