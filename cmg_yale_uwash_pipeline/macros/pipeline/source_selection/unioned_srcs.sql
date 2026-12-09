{# Returns the harmonization's complete snapshot. #}
{%- macro unioned_srcs() -%}
  {%- set configured_names = tdr_parquet_sources().keys() | list -%}
  {%- set names = var('unioned_srcs', configured_names) -%}
  {%- if names is none -%}
    {%- set names = configured_names -%}
  {%- elif names is string or names is mapping or names is not sequence -%}
    {{- exceptions.raise_compiler_error('vars.unioned_srcs must be a list of snapshot names') -}}
  {%- endif -%}
  {%- if names | length == 0 -%}
    {%- set names = configured_names -%}
  {%- endif -%}
  {%- if names | length == 0 -%}
    {{- exceptions.raise_compiler_error('No configured Parquet snapshots are available to union') -}}
  {%- endif -%}
  {%- for name in names -%}
    {%- do tdr_snapshot_config(name) -%}
  {%- endfor -%}
  {{- return(names) -}}
{%- endmacro -%}
