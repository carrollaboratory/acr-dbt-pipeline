{%- macro concept_or_source(concept_curie, source_columns=[]) -%}
coalesce(
    {{ concept_curie }}
    {%- for column in source_columns -%}
    , nullif(trim(cast({{ column }} as {{ dbt.type_string() }})), '')
    {%- endfor -%}
)
{%- endmacro -%}
