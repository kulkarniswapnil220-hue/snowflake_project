{% macro upper_column(col_name) %}
    upper({{ col_name }})
{% endmacro %}