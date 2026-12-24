SELECT *
FROM {{ ref('employees') }}
WHERE SALARY <= 0
   OR SALARY IS NULL