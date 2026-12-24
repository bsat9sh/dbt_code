{{
    config(materialized = 'incremental',
    incremental_strategy = 'append')
}}

select
        * 
    from {{source('scott','EMP_INCREMENTAL_SRC')}}

{% if is_incremental() %}
    where updated_at > (
        select coalesce(
            max(updated_at),
            '1900-01-01'::timestamp_ntz
        )
    from {{ this }}
    )
{% endif %}