# Phase III – Database Setup

This folder contains the SQL scripts for creating and configuring the VisitRwanda Oracle database.

## Scripts
1. 01_create_pdb.sql – PDB creation.
2. 02_create_user.sql – Administrator user configuration.
3. 03_tablespaces.sql – Tablespace creation and configuration.
4. 04_archive_log.sql – Archive logging verification and explanation.
5. 05_verify.sql – Database verification queries.

## Environment Limitation
Oracle Live SQL uses a managed database environment and does not provide the SYSDBA privileges required to create an individual PDB or configure its tablespaces.

The scripts are prepared for execution in an Oracle environment with the necessary administrative privileges. They have not been executed in such an environment.
