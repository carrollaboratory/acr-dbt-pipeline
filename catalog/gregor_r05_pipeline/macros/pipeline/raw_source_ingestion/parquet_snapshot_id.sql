{# Architecture-owned: returns provenance for one configured snapshot. #}
{%- macro parquet_snapshot_id(name) -%}
  {{- return(parquet_snapshot_config(name).get('snapshot_id', '')) -}}
{%- endmacro -%}
