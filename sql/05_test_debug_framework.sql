/*
Project : PL/SQL Debugging Framework
File    : 05_test_debug_framework.sql
Purpose : Tests the debugging framework.
*/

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