{{
    config
        (materialized = 'incremental',
        unique_key='EMPNO',
        incremental_strategy = 'merge')
}}

select 
    empno,
    ename,
    job,
    mgr,
    hiredate,
    sal,
    comm,
    deptno,
    updated_at
    from {{source('scott','EMP_INCREMENTAL_SRC')}}

{% if is_incremental()%}

where updated_at >= (
    select coalesce(
        max(updated_at),
        '1900-01-01'::timestamp_ntz
        )
        from {{this}}
)

{% endif %}