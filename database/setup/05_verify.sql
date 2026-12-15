/*
Project: VisitRwanda
Student: Shimwa Nitwe Benigne
Student ID: 20252IMA171
Group: I
Phase III: Database Verification
*/

-- Check current container
SHOW CON_NAME;

-- Check PDB status
SELECT NAME, OPEN_MODE
FROM V$PDBS;

-- Check administrator account
SELECT USERNAME, DEFAULT_TABLESPACE, TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'BENIGNE_ADMIN';

-- Check tablespaces
SELECT TABLESPACE_NAME, STATUS
FROM DBA_TABLESPACES;

-- Check datafile sizes and autoextend
SELECT TABLESPACE_NAME, BYTES, AUTOEXTENSIBLE, MAXBYTES
FROM DBA_DATA_FILES;

-- Check temporary tablespace files
SELECT TABLESPACE_NAME, BYTES, AUTOEXTENSIBLE, MAXBYTES
FROM DBA_TEMP_FILES;

-- Check archive log mode
SELECT LOG_MODE
FROM V$DATABASE;
