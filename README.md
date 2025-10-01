# MySQL Individual Database Backup Script (Windows)

This Windows batch script automatically backs up **all MySQL databases** into **separate SQL files**, with filenames including the database name and a timestamp. Designed for MySQL with a **blank root password**.

## Features

* Backups each database into its own `.sql` file.
* Filenames format: `databasename_YYYYMMDD_HHMM.sql`.
* Skips system databases (`mysql`, `information_schema`, `performance_schema`, `sys`) by default.
* Configurable backup folder and MySQL credentials.
* Can be run manually or scheduled with **Task Scheduler**.

## Requirements

* Windows OS
* MySQL installed and accessible from command line (`mysql` and `mysqldump` in PATH)
* Blank MySQL root password (or modify the script for a non-empty password)

## Setup & Usage

1. **Edit the script** `backup_mysql.bat` to set your configuration:

   ```bat
   set USER=root
   set PASSWORD=
   set BACKUP_DIR=C:\mysql_backups
   ```

   * `USER`: MySQL username (default: root)
   * `PASSWORD`: MySQL password (blank in this script)
   * `BACKUP_DIR`: folder where backups will be saved

2. **Save** the script.

3. **Run the script**:

   * Double-click `backup_mysql.bat` **or**
   * Open Command Prompt, navigate to the script folder, and run:

     ```cmd
     backup_mysql.bat
     ```

4. **Check the backup folder**. Each database will have its own SQL file with timestamped filename:

   ```
   mydatabase_20251001_1215.sql
   testdb_20251001_1215.sql
   ```
