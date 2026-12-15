/*
Project: VisitRwanda
Student: Shimwa Nitwe Benigne
Student ID: 20252IMA171
Group: I
Phase III: Archive Logging
*/

-- Check current archive log mode
SELECT LOG_MODE
FROM V$DATABASE;

/*
ARCHIVELOG is a CDB-level setting, not a PDB-level setting.
It requires SYSDBA privileges and restarting the entire CDB.
A single PDB cannot independently enable archive logging.
The shared Live SQL environment must not be modified.
*/
