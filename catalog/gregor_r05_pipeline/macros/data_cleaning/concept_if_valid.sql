{#-
  Access-stage counterpart of concept_or_source. Returns the value only when it
  is a concept_curie in the access Concept table, otherwise NULL, so the access
  stage holds only concepts that join. STB keeps the source-string fallback.
  To change this for every coded access column, change this macro.
-#}
{%- macro concept_if_valid(column) -%}
case when {{ column }} in (select concept_curie from {{ ref('gr05_access_concept') }}) then {{ column }} end
{%- endmacro -%}
