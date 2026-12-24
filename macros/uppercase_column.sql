{% macro uppercase_coulmn(column_name) %}
    upper({{ coulmn_name }})
{% endmacro %}