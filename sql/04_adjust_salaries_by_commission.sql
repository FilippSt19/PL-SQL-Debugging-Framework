/*
Project : PL/SQL Debugging Framework
File    : 04_adjust_salaries_by_commission.sql
Author  : Filip Stanciu
Purpose : Updates employee salaries based on commission_pct.
*/

CREATE OR REPLACE PROCEDURE adjust_salaries_by_commission IS

    v_new_salary  employees.salary%TYPE;
    v_increase_pct employees.commission_pct%TYPE;

BEGIN
    debug_utils.log_msg(
        'ADJUST_SALARIES_BY_COMMISSION',
        10,
        'Procedure started'
    );

    FOR emp IN (
        SELECT
            employee_id,
            salary,
            commission_pct
        FROM employees
        ORDER BY employee_id
    )
    LOOP
        debug_utils.log_msg(
            'ADJUST_SALARIES_BY_COMMISSION',
            20,
            'Processing employee ' || emp.employee_id
        );

        IF emp.commission_pct IS NOT NULL THEN
            v_increase_pct := emp.commission_pct;
        ELSE
            v_increase_pct := 0.02;
        END IF;

        v_new_salary := emp.salary * (1 + v_increase_pct);

        debug_utils.log_variable(
            'ADJUST_SALARIES_BY_COMMISSION',
            30,
            'old_salary',
            TO_CHAR(emp.salary)
        );

        debug_utils.log_variable(
            'ADJUST_SALARIES_BY_COMMISSION',
            40,
            'increase_pct',
            TO_CHAR(v_increase_pct)
        );

        debug_utils.log_variable(
            'ADJUST_SALARIES_BY_COMMISSION',
            50,
            'new_salary',
            TO_CHAR(v_new_salary)
        );

        UPDATE employees
        SET salary = v_new_salary
        WHERE employee_id = emp.employee_id;

        debug_utils.log_msg(
            'ADJUST_SALARIES_BY_COMMISSION',
            60,
            'Employee ' || emp.employee_id || ' updated'
        );
    END LOOP;

    debug_utils.log_msg(
        'ADJUST_SALARIES_BY_COMMISSION',
        70,
        'Procedure completed successfully'
    );

EXCEPTION
    WHEN OTHERS THEN
        debug_utils.log_error(
            'ADJUST_SALARIES_BY_COMMISSION',
            SQLERRM
        );

        RAISE;
END adjust_salaries_by_commission;
/
