{{
  config(
    enabled = src_enabled('cmg_yale_ds_bpeakd', 'file_inventory'),
    tags = src_tags('cmg_yale_ds_bpeakd')
  )
}}
{%- set snapshot = 'cmg_yale_ds_bpeakd' -%}
{%- set raw_path = tdr_snapshot_path(snapshot, 'file_inventory') -%}
with raw as (
  select *
  from {{ source('cmg_sources', snapshot ~ '_file_inventory') }}
)
select
  {{ normalize_parquet_columns(raw_path, source_alias='raw') }},
  cast('{{ snapshot }}' as varchar) as source_snapshot,
  cast('{{ tdr_snapshot_id(snapshot) }}' as varchar) as source_snapshot_id
from raw
