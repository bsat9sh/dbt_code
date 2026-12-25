SELECT
    '{{ target.name }}' AS TARGET_NAME,
    '{{ target.database }}' AS DATABASE_NAME,
    '{{ target.schema }}' AS SCHEMA_NAME,
    CURRENT_WAREHOUSE() AS WAREHOUSE_NAME,
    CURRENT_ROLE() AS ROLE_NAME;