-- Define the expected record counts for each table
{% set expected_counts = {
  'customers': 5,
  'employees': 5,
  'stores': 5,
  'suppliers': 5,
  'products': 5,
  'orderitems': 5,
  'orders': 5
} %}

-- Test the count of records in each table
{% for table, expected_count in expected_counts.items() %}
  SELECT '{{ table }}' AS table_name,
         (SELECT COUNT(*) FROM {{ source('landing', table) }}) AS actual_count,
         {{ expected_count }} AS expected_count
  WHERE (SELECT COUNT(*) FROM {{ source('landing', table) }}) < {{ expected_count }}
  {% if not loop.last %} UNION ALL {% endif %}
{% endfor %}