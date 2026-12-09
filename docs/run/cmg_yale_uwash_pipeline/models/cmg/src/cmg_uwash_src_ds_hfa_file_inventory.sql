
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_hfa_file_inventory__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWASH_DS_HFA_20250206_ANV5_202502201859/file_inventory-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."file_id" as varchar) as "file_id",
  cast("raw"."name" as varchar) as "name",
  cast("raw"."path" as varchar) as "path",
  cast("raw"."uri" as varchar) as "uri",
  cast("raw"."content_type" as varchar) as "content_type",
  cast("raw"."full_extension" as varchar) as "full_extension",
  cast("raw"."size_in_bytes" as varchar) as "size_in_bytes",
  cast("raw"."crc32c" as varchar) as "crc32c",
  cast("raw"."md5_hash" as varchar) as "md5_hash",
  cast("raw"."file_ref" as varchar) as "file_ref",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_ds_hfa' as varchar) as source_snapshot,
  cast('98a13ebb-0a91-427e-bdd5-8f5833036d81' as varchar) as source_snapshot_id
from raw
    );
    
  