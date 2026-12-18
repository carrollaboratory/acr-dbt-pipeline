{% macro model_enum_concept(table_name, variable_name, enumeration_title) %}
    (
        select distinct nullif(enumeration_code, '')
        from {{ ref('model_enums') }}
        where table_name = '{{ table_name | replace("'", "''") }}'
          and variable_name = '{{ variable_name | replace("'", "''") }}'
          and enumeration_title = '{{ enumeration_title | replace("'", "''") }}'
    )
{% endmacro %}

{% macro hardcoded_concept(model_variable) %}
    (
        select nullif(concept_curie, '')
        from {{ ref('hardcoded_concepts') }}
        where model_variable = '{{ model_variable | replace("'", "''") }}'
    )
{% endmacro %}
