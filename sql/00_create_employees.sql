/*
Project : PL/SQL Debugging Framework
File    : 00_create_employees.sql
Author  : Filip Stanciu
Purpose : Creates the EMPLOYEES table and inserts sample data.
Created : 2026-07-15
*/

CREATE TABLE employees (
    employee_id     NUMBER PRIMARY KEY,
    first_name      VARCHAR2(50),
    last_name       VARCHAR2(50),
    salary          NUMBER(10,2),
    commission_pct  NUMBER(4,2)
);

INSERT INTO employees VALUES (101, 'John',   'Smith',    5000, 0.10);
INSERT INTO employees VALUES (102, 'Maria',  'Popescu',  4200, NULL);
INSERT INTO employees VALUES (103, 'David',  'Jones',    6100, 0.15);
INSERT INTO employees VALUES (104, 'Ana',    'Ionescu',  3800, NULL);
INSERT INTO employees VALUES (105, 'George', 'Brown',    7000, 0.20);
INSERT INTO employees VALUES (106, 'Elena',  'Marin',    4500, NULL);

COMMIT;

