{#-
  Architecture-owned: stacks one table across the selected snapshots.

  Site and consent filters are applied via src_enabled(), allowing the same
  macro to union all snapshots, a single site, or a specific consent cohort.
  UNION ALL BY NAME matches columns by name and fills missing columns with NULL.
  disabled_srcs supplies Parquet schemas for additional columns, not rows.

  except: optional column name or list of column names to drop, e.g.
  union_enabled_srcs('subject', except=['notes', 'raw_payload']). It is applied
  once as DuckDB EXCLUDE around the union; DuckDB pushes the projection into
  every source scan, so excluded columns are not read. Each excluded column
  must exist in at least one unioned source.
-#}
{%- macro union_enabled_srcs(table_name, except=none) -%}
  {%- set except_cols = [except] if except is string else (except or []) -%}
  {%- set names = enabled_srcs() -%}
  {%- set active_names = [] -%}
  {%- for name in names -%}
    {%- if src_enabled(name, table_name) -%}
      {%- do active_names.append(name) -%}
    {%- endif -%}
  {%- endfor -%}
  {%- set disabled_names = var('disabled_srcs', []) or [] -%}
  {%- if disabled_names is string or disabled_names is mapping or disabled_names is not sequence -%}
    {{- exceptions.raise_compiler_error('vars.disabled_srcs must be a list of snapshot names') -}}
  {%- endif -%}
  {%- for name in disabled_names -%}
    {%- if name in names -%}
      {{- exceptions.raise_compiler_error(
        "Snapshot '" ~ name ~ "' cannot be in both enabled_srcs and disabled_srcs"
      ) -}}
    {%- endif -%}
  {%- endfor -%}
  {%- set active_sql -%}
    {%- for name in active_names %}
select * from {{ ref(src_model_name(name, table_name)) }}
      {%- if not loop.last %}
union all by name
      {%- endif -%}
    {%- endfor -%}
  {%- endset -%}
  {%- set missing_cols = [] -%}
  {%- set seen = [] -%}
  {%- if execute and disabled_names | length > 0 -%}
    {%- if active_names | length > 0 -%}
      {%- set active_columns = run_query('describe ' ~ active_sql) -%}
      {%- if active_columns is none or active_columns.rows | length == 0 -%}
        {{- exceptions.raise_compiler_error('No columns found for enabled ' ~ table_name ~ ' models') -}}
      {%- endif -%}
      {%- for row in active_columns.rows -%}
        {%- do seen.append(row[0] | lower) -%}
      {%- endfor -%}
    {%- endif -%}
    {%- set disabled_tables = var('disabled_src_tables', []) -%}
    {%- for name in disabled_names -%}
      {%- if (name ~ '.' ~ table_name) not in disabled_tables -%}
        {%- set rename_map = tdr_snapshot_config(name).get('column_renames', {}).get(table_name, {}) -%}
        {%- set path = tdr_snapshot_path(name, table_name) -%}
        {%- set columns = run_query(
          "describe select * from read_parquet('" ~ (path | replace("'", "''")) ~ "')"
        ) -%}
        {%- if columns is none or columns.rows | length == 0 -%}
          {{- exceptions.raise_compiler_error('No columns found for Parquet source ' ~ path) -}}
        {%- endif -%}
        {%- set source_seen = [] -%}
        {%- for row in columns.rows -%}
          {%- set override_name = rename_map.get(row[0], rename_map.get(row[0] | lower)) -%}
          {%- set col_name = snake_case_column_name(row[0] if override_name is none else override_name) -%}
          {%- if col_name in source_seen -%}
            {{- exceptions.raise_compiler_error(
              "Duplicate normalized column '" ~ col_name ~ "' in " ~ path
            ) -}}
          {%- endif -%}
          {%- do source_seen.append(col_name) -%}
          {%- if col_name | lower not in seen -%}
            {%- do seen.append(col_name | lower) -%}
            {%- do missing_cols.append((col_name, 'varchar')) -%}
          {%- endif -%}
        {%- endfor -%}
      {%- endif -%}
    {%- endfor -%}
  {%- endif -%}
  {%- if active_names | length == 0 -%}
    {%- if execute and missing_cols | length == 0 -%}
      {{- exceptions.raise_compiler_error(
        "No schema available for empty '" ~ table_name ~ "' table; configure an available"
        ~ " snapshot in vars.disabled_srcs with this table's Parquet export."
      ) -}}
    {%- endif -%}
    {%- for col in ['source_snapshot', 'source_snapshot_id'] -%}
      {%- if col not in seen -%}
        {%- do missing_cols.append((col, 'varchar')) -%}
      {%- endif -%}
    {%- endfor -%}
  {%- endif -%}
  {%- if except_cols | length > 0 %}
select * exclude (
  {%- for col in except_cols -%}
    {{ adapter.quote(col) }}{{ ", " if not loop.last }}
  {%- endfor -%}
) from (
  {%- endif -%}
{{ active_sql }}
  {%- if missing_cols | length > 0 %}
    {%- if active_names | length > 0 %}
union all by name
    {%- endif %}
select
    {%- for col_name, col_type in missing_cols %}
  cast(null as {{ col_type }}) as {{ adapter.quote(col_name) }}{{ "," if not loop.last }}
    {%- endfor %}
where false
  {%- endif -%}
  {%- if except_cols | length > 0 %}
)
  {%- endif -%}
{%- endmacro -%}
