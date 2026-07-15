/* 
Project : PL/SQL Debugging Framework
File    : 02_debug_utils_spec.sql
Author  : Filip Stanciu
Purpose : Package specification for the debugging framework.
Created : 2026-07-15
*/

CREATE OR REPLACE PACKAGE debug_utils is --global debug flag
       
        g_debug_mode BOOLEAN := FALSE;

        PROCEDURE enable_debug;
        PROCEDURE disable_debug;
        PROCEDURE log_msg( 
            p_message VARCHAR2
        );

         PROCEDURE log_variable(
        p_name  VARCHAR2,
        p_value VARCHAR2
        );

         PROCEDURE log_error(
        p_proc VARCHAR2,
        p_err  VARCHAR2
        );

END debug_utils;
/



