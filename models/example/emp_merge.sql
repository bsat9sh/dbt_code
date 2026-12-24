{{
    config(
        materialized ='incremental',
        unique_key='EMPNO',
        incremental_strategy='merge'
    )
}}

select 
    empno,
    ename,
    job,
    sal,
    deptno
    from {{source('scott','EMP')}}