{% macro clean_text(column_name) %}
    {#- Trims whitespace and lowercases for consistency.
        DuckDB does not support initcap.
        Change cleaning logic here once — it propagates to every model. -#}
    lower(trim({{ column_name }}))
{% endmacro %}