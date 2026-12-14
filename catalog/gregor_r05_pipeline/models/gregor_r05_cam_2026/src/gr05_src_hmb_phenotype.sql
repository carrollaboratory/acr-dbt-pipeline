{{
  config(
    enabled = src_enabled('gr05_hmb', 'phenotype'),
    tags = src_tags('gr05_hmb')
  )
}}
{%- set snapshot = 'gr05_hmb' -%}
{%- set raw_path = parquet_snapshot_path(snapshot, 'phenotype') -%}
{%- set rename_map = parquet_snapshot_config(snapshot).get('column_renames', {}).get('phenotype', {}) -%}
with raw as (
  select *
  from {{ source('gr05_sources', 'gr05_hmb_phenotype') }}
)
select
  {{ normalize_parquet_columns(raw_path, rename_map=rename_map, source_alias='raw') }},
  cast('{{ snapshot }}' as varchar) as source_snapshot,
  cast('{{ parquet_snapshot_id(snapshot) }}' as varchar) as source_snapshot_id
from raw
