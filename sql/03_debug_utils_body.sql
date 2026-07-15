PROCEDURE log_variable(
    p_module_name IN VARCHAR2,
    p_line_no     IN NUMBER,
    p_name        IN VARCHAR2,
    p_value       IN VARCHAR2
) IS
BEGIN
    RAISE_APPLICATION_ERROR(
        -20001,
        'AM INTRAT IN LOG_VARIABLE'
    );
END log_variable;