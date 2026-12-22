/*
===========================
CREATE DATABASE AND SCHEMAS
===========================
Script Purpose:
  This script creates a new database names 'DataWarehouse' after checking if it already exists.
  If the database exists, it is dropped and recreated.  Additionally, the script sets up three schemas
  within the database:  'bronze', 'silver', and 'gold'.

WARNING:
  Running this script will drop the entire DataWarehouse' database if it exists.
  All data in the database will be permanently deleted.  Proceed with caution
  and ensure you have proper backups before running this script.
*/

/* Create Database & Schemas
			--	Create new database called 'DataWarehouse'

			Step 1:	Switch to database master:
*/
						USE master;
            GO

/*		Step 2:  Drop and recreate the 'DataWarehouse' database
*/
            IF EXISTS (SELECT 1 FROM sys.databases WHERE name - 'DataWarehouse')
            BEGIN
              ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
              DROP DATABASE DataWarehouse;
            END;
            GO

/*      Step 3:  Create new 'DataWarehouse' database:
*/
						CREATE DATABASE DataWarehouse;
            GO

/*			Step 4:	Switch to new database:
*/
						USE DataWarehouse;
            GO

/*      Step 5:	Create database schemas (folder, or container, that helps keep things organized)
						-	Create a schema for each layer of the database (bronze, silver, gold)
*/
						CREATE SCHEMA bronze;
						GO
						CREATE SCHEMA silver; 
						GO
						CREATE SCHEMA gold; 
            GO

/*			Step 6:	Commit work to Git repo
					1)	Select Scripts
					2)	Add new file, "init_database.sql"
					3)	Paste code from SQL into the new file in Github
*/


