{% macro get_month(date_variable) %}

MONTH(TO_TIMESTAMP({{date_variable}}))

{% endmacro %}