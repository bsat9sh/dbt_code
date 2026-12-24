select 
    EMP_ID,
    EMP_NAME,
    DEPARTMENT,
    CITY,
    SALARY,
    EMP_STATUS
    from {{source('test_practice1','EMPLOYEES_SRC')}}