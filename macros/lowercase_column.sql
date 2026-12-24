{% macro lowercase_column(column_name) %}
    LOWER({{ column_name }})
{% endmacro %}