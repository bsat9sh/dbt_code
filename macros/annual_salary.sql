{% macro annual_salary(monthly_salary) %}
    ({{ monthly_salary }} * 12)
{% endmacro %}