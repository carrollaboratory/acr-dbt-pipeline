{# Architecture-owned: resolves a snapshot/table pair to a local Parquet glob. #}
{%- macro parquet_snapshot_path(name, table_name) -%}
  {%- set snapshot = parquet_snapshot_config(name) -%}
  {%- set path = snapshot.get('path', '') | trim -%}
  {%- if not path -%}
    {{- exceptions.raise_compiler_error(
      "Parquet path is empty for snapshot '" ~ name ~ "'"
    ) -}}
  {%- endif -%}
  {%- if '{table}' not in path -%}
    {{- exceptions.raise_compiler_error(
      "Parquet path for snapshot '" ~ name ~ "' must contain the {table} placeholder"
    ) -}}
  {%- endif -%}
  {%- if not table_name -%}
    {{- exceptions.raise_compiler_error(
      "A table name is required for Parquet snapshot '" ~ name ~ "'"
    ) -}}
  {%- endif -%}
  {%- if '://' in path -%}
    {{- exceptions.raise_compiler_error(
      "Parquet path for snapshot '" ~ name ~ "' must be local, not a URL: " ~ path
    ) -}}
  {%- endif -%}
  {%- set path = parquet_root(snapshot.get('root', '')) ~ '/' ~ path.lstrip('/') -%}
  {%- set export_table = snapshot.get('table_names', {}).get(table_name, table_name) -%}
  {{- return(path | replace('{table}', export_table)) -}}
{%- endmacro -%}
