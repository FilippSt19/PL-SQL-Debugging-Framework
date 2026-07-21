# PL/SQL Debugging Framework

## Description

This project implements a reusable PL/SQL debugging framework together with a business procedure for updating employee salaries.

The framework allows:

- enabling/disabling debug mode;
- logging messages;
- logging variables;
- logging errors;
- monitoring procedure execution.

The business procedure updates employee salaries based on the commission percentage.

## Technologies

- Oracle Database 21c XE
- PL/SQL
- Oracle SQL Developer Extension for VS Code
- Docker / Rancher Desktop
- Git
- Visual Studio Code

## Project Structure

```
sql/
│
├── 00_create_employees.sql
├── 01_create_debug_log.sql
├── 02_debug_utils_spec.sql
├── 03_debug_utils_body.sql
├── 04_adjust_salaries_by_commission.sql
├── 05_test_debug_framework.sql
└── 06_cleanup.sql
```

### Debug Framework

- Enable debug mode
- Disable debug mode
- Log messages
- Log variables
- Log errors

### Business Procedure

- Updates salaries using commission percentage
- Uses default increase (2%) when commission is NULL
- Generates execution logs

## Database Objects

### Tables

- EMPLOYEES
- DEBUG_LOG

### Package

- DEBUG_UTILS

### Procedure

- ADJUST_SALARIES_BY_COMMISSION

## Author

Filip Stanciu
