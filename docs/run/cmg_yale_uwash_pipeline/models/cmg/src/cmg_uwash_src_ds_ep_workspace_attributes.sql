
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_ep_workspace_attributes__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWash_DS_EP_20250219_ANV5_202502201854/workspace_attributes-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."attribute" as varchar) as "attribute",
  cast("raw"."value" as varchar) as "value",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_ds_ep' as varchar) as source_snapshot,
  cast('f71051be-17e3-42bf-b534-5af0e3740937' as varchar) as source_snapshot_id
from raw
    );
    
  