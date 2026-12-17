## Scripts and Execution Order

The following scripts are prepared for an Oracle environment with the required administrative privileges.

1. `01_create_pdb.sql` – Create and open the project pluggable database.
2. `03_tablespaces.sql` – Create the data, index, and temporary tablespaces.
3. `02_create_user.sql` – Configure the administrator account and tablespace quotas.
4. `04_archive_log.sql` – Check the database archive logging mode.
5. `05_verify.sql` – Verify the PDB, administrator account, tablespaces, and archive logging configuration.

**Important:** These scripts have not been executed because Oracle Live SQL does not provide the required SYSDBA privileges. They are provided as implementation documentation, not evidence of a successfully configured PDB.
