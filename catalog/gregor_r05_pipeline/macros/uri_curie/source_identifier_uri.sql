{#-
  ACR-local macro (not from dbt_pipeline_utils).
  Mints a URI for a study-local source id:
    <base_uri><study>/<class_name>/<id>
  The study is the unversioned dbGaP phs id and class_name is the lowercase
  CAM class, so a subject and a sample with the same id get different URIs.
  The id and study are trimmed and have % space / ? # percent-encoded. A blank
  id or study gives NULL.
-#}
{%- macro _encode_uri_segment(expr) -%}
replace(replace(replace(replace(replace(trim(cast({{ expr }} as {{ dbt.type_string() }})), '%', '%25'), ' ', '%20'), '/', '%2F'), '?', '%3F'), '#', '%23')
{%- endmacro -%}

{%- macro source_identifier_uri(id_column, study_column, class_name, base_uri='https://identifier.includedcc.org/source/') -%}
case
    when nullif(trim(cast({{ id_column }} as {{ dbt.type_string() }})), '') is null then null
    when nullif(trim(cast({{ study_column }} as {{ dbt.type_string() }})), '') is null then null
    else '{{ base_uri }}' || {{ _encode_uri_segment(study_column) }} || '/{{ class_name }}/' || {{ _encode_uri_segment(id_column) }}
end
{%- endmacro -%}
