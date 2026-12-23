{{
  config(
    enabled = src_enabled('gr05_gru', 'participant'),
    tags = src_tags('gr05_gru')
  )
}}
{%- set snapshot = 'gr05_gru' -%}
{%- set raw_path = parquet_snapshot_path(snapshot, 'participant') -%}
{%- set rename_map = parquet_snapshot_config(snapshot).get('column_renames', {}).get('participant', {}) -%}
with raw as (
  select *
  from {{ source('gr05_sources', 'gr05_gru_participant') }}
)
select
  {{ normalize_parquet_columns(raw_path, rename_map=rename_map, source_alias='raw') }},
  cast('{{ snapshot }}' as varchar) as source_snapshot,
  cast('{{ parquet_snapshot_id(snapshot) }}' as varchar) as source_snapshot_id
from raw
