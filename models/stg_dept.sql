{{ config(materialized='view') }}

SELECT
    DEPTNO AS DEPARTMENT_ID,
    TRIM(UPPER(DNAME)) AS DEPARTMENT_NAME,
    TRIM(UPPER(LOC)) AS DEPARTMENT_LOCATION
FROM {{ source('scott', 'dept') }}