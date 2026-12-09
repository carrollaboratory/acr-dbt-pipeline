
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_irb_workspace_attributes__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_Yale_HMB_IRB_20240113_ANV5_202410011846/workspace_attributes-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."attribute" as varchar) as "attribute",
  cast("raw"."value" as varchar) as "value",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_yale_hmb_irb' as varchar) as source_snapshot,
  cast('39fd1d5b-2e6f-4035-beb3-05322174dd4b' as varchar) as source_snapshot_id
from raw
    );
    
  