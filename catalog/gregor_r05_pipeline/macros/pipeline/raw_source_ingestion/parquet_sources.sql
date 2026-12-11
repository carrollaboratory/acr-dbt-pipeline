{# Architecture-owned: returns the configured local Parquet snapshots. #}
{%- macro parquet_sources() -%}
  {{- return(var('parquet_sources', {})) -}}
{%- endmacro -%}
