/*
Project: VisitRwanda
Student: Shimwa Nitwe Benigne
Student ID: 20252IMA171
Group: I
Phase III: Admin User Configuration

The admin user is created during PDB creation.
This script configures the existing user.
*/

ALTER USER benigne_admin
DEFAULT TABLESPACE vrw_data
TEMPORARY TABLESPACE vrw_temp;

ALTER USER benigne_admin
QUOTA UNLIMITED ON vrw_data;

ALTER USER benigne_admin
QUOTA UNLIMITED ON vrw_idx;

