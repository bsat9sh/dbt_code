{% snapshot employee_salary_snapshot %}
{{
    config(
        unique_key = 'EMPNO',
        strategy = 'timestamp',
        updated_at = 'UPDATED_AT'
    )
}}

select 
    empno,
    ename,
    sal,
    updated_at
    from {{source('scott','EMP_INCREMENTAL_SRC')}}

{% endsnapshot %}