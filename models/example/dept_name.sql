select
    e.ename as employee_name,
    e.sal as salary,
    e.deptno as dept_number,
    d.dname as dept_name,
    d.deptno as dept_number2
from {{ source("scott", "EMP") }} e
left join {{ source("scott", "DEPT") }} d
on e.deptno=d.deptno
