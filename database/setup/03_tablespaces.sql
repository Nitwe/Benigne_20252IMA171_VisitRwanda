/*
Project: VisitRwanda
Student: Shimwa Nitwe Benigne
Student ID: 20252IMA171
Group: I
Phase III: Tablespace Configuration
*/

CREATE TABLESPACE vrw_data
DATAFILE SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE vrw_idx
DATAFILE SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE vrw_temp
TEMPFILE SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set default and temporary tablespaces
ALTER USER benigne_admin
DEFAULT TABLESPACE vrw_data
TEMPORARY TABLESPACE vrw_temp;

-- Set unlimited quotas
ALTER USER benigne_admin QUOTA UNLIMITED ON vrw_data;
ALTER USER benigne_admin QUOTA UNLIMITED ON vrw_idx;
