
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_gru_family__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWash_GRU_20250224_ANV5_202502241706/family-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."family_id" as varchar) as "family_id",
  cast("raw"."consanguinity" as varchar) as "consanguinity",
  cast("raw"."family_history" as varchar) as "family_history",
  cast("raw"."pedigree_detail" as varchar) as "pedigree_detail",
  cast("raw"."pedigree_image" as varchar) as "pedigree_image",
  cast("raw"."consanguinity_detail" as varchar) as "consanguinity_detail",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_gru' as varchar) as source_snapshot,
  cast('db0c9cff-f3f9-4315-addb-6b6c9088b124' as varchar) as source_snapshot_id
from raw
    );
    
  