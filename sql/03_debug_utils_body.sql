/*
Project : PL/SQL Debugging Framework
File    : 03_debug_utils_body.sql
Author  : Filip Stanciu
Purpose : Package body for the debugging framework.
*/

CREATE OR REPLACE PACKAGE BODY debug_utils IS

    PROCEDURE enable_debug IS
    BEGIN
        g_debug_mode := TRUE;
    END enable_debug;


    PROCEDURE disable_debug IS
    BEGIN
        g_debug_mode := FALSE;
    END disable_debug;


    PROCEDURE log_msg(
        p_module_name IN VARCHAR2,
        p_line_no     IN NUMBER,
        p_message     IN VARCHAR2
    ) IS
    BEGIN
        IF g_debug_mode THEN
            INSERT INTO debug_log (
                module_name,
                line_no,
                log_message
            )
            VALUES (
                p_module_name,
                p_line_no,
                p_message
            );
        END IF;
    END log_msg;


    PROCEDURE log_variable(
        p_module_name IN VARCHAR2,
        p_line_no     IN NUMBER,
        p_name        IN VARCHAR2,
        p_value       IN VARCHAR2
    ) IS
    BEGIN
        log_msg(
            p_module_name,
            p_line_no,
            p_name || ' = ' || p_value
        );
    END log_variable;


    PROCEDURE log_error(
        p_proc IN VARCHAR2,
        p_err  IN VARCHAR2
    ) IS
    BEGIN
        log_msg(
            p_proc,
            0,
            'ERROR: ' || p_err
        );
    END log_error;

END debug_utils;
/
