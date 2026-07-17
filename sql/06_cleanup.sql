/*
Project : PL/SQL Debugging Framework
File    : 06_cleanup.sql
Author  : Filip Stanciu
Purpose : Removes all database objects created by the project.
*/

DROP PROCEDURE adjust_salaries_by_commission;

DROP PACKAGE debug_utils;

DROP TABLE debug_log PURGE;

DROP TABLE employees PURGE;