/*
Project : PL/SQL Debugging Framework
File    : 05_test_debug_framework.sql
Author  : Filip Stanciu
Purpose : Tests the debugging framework and salary adjustment procedure.
*/

-- Reset sample data

UPDATE employees
SET salary =
    CASE employee_id
        WHEN 101 THEN 5000
        WHEN 102 THEN 4200
        WHEN 103 THEN 6100
        WHEN 104 THEN 3800
        WHEN 105 THEN 7000
        WHEN 106 THEN 4500
    END;

DELETE FROM debug_log;

COMMIT;


-- Test DEBUG_UTILS package


BEGIN

    debug_utils.enable_debug;

    debug_utils.log_msg(
        'TEST_MODULE',
        10,
        'Primul mesaj de debug'
    );

    debug_utils.log_variable(
        'TEST_MODULE',
        20,
        'salary',
        '5000'
    );

    debug_utils.log_error(
        'TEST_MODULE',
        'ORA-01403: no data found'
    );

END;
/

-- Employees BEFORE procedure

SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    commission_pct
FROM employees
ORDER BY employee_id;


-- Execute business procedure

BEGIN

    debug_utils.enable_debug;

    adjust_salaries_by_commission;

    COMMIT;

END;
/

-- Employees AFTER procedure

SELECT
    employee_id,
    first_name,
    last_name,
    salary,
    commission_pct
FROM employees
ORDER BY employee_id;

-- Debug log

SELECT
    log_id,
    log_time,
    module_name,
    line_no,
    log_message,
    session_id
FROM debug_log
ORDER BY log_id;