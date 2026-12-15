/*
Project: VisitRwanda
Student: Shimwa Nitwe Benigne
Student ID: 20252IMA171
Group: I
Phase III: Admin User Configuration

Prepared for execution inside the created PDB.
*/

-- Connect to your PDB as an administrator first.

CREATE USER benigne_admin
IDENTIFIED BY "Replace_With_Your_Lab_Password";

GRANT DBA TO benigne_admin;

ALTER USER benigne_admin
DEFAULT TABLESPACE vrw_data
TEMPORARY TABLESPACE vrw_temp;

ALTER USER benigne_admin
QUOTA UNLIMITED ON vrw_data;

ALTER USER benigne_admin
QUOTA UNLIMITED ON vrw_idx;
