SELECT ename as emp_name,
        sal as salary,
        sal+nvl(comm,0) as total_Sal FROM {{ source('scott', 'EMP') }}