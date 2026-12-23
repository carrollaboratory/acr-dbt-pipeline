{% test accepted_id_prefix(model, column_name, prefixes) %}

select {{ column_name }}
from {{ model }}
where {{ column_name }} is not null
  and not (
    {% for prefix in prefixes %}
      {{ column_name }} like '{{ prefix }}%'
      {%- if not loop.last %} or {% endif -%}
    {% endfor %}
  )

{% endtest %}