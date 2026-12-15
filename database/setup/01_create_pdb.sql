/*
Project: VisitRwanda
Student: Shimwa Nitwe Benigne
Student ID: 20252IMA171
Group: I
Phase III: PDB Creation

Prepared for an Oracle environment with SYSDBA privileges.
Not executable in the restricted Live SQL environment.
*/

CREATE PLUGGABLE DATABASE i_20252ima171_benigne_vrw_db
ADMIN USER benigne_admin
IDENTIFIED BY "Replace_With_Your_Lab_Password"
ROLES = (DBA);

ALTER PLUGGABLE DATABASE i_20252ima171_benigne_vrw_db OPEN;

ALTER PLUGGABLE DATABASE i_20252ima171_benigne_vrw_db SAVE STATE;
