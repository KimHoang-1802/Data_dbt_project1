-- Macros để phân loại theo ngưỡng
{% macro categorize_by_threshold(column_name, high_threshold, medium_threshold) %}
case
    when {{ column_name }} >= {{ high_threshold }} then 'High'
    when {{ column_name }} >= {{ medium_threshold }} then 'Medium'
    else 'Low'
  end
{% endmacro %}