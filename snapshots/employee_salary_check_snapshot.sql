{% snapshot employee_salary_check_snapshot %}

{{
    config(
        unique_key = 'empno',
        strategy = 'check',
        check_cols = ['ename','sal']
    )
}}

select 
    empno,
    ename,
    sal
    from {{source('scott','EMP_INCREMENTAL_SRC')}}

{% endsnapshot %}