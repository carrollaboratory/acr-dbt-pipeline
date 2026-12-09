
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_gso_workspace_attributes__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_Yale_HMB_GSO_20221020_ANV5_202410011834/workspace_attributes-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."attribute" as varchar) as "attribute",
  cast("raw"."value" as varchar) as "value",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_yale_hmb_gso' as varchar) as source_snapshot,
  cast('5ee23a8c-e9d7-49b9-b23e-ecf1c1cf51a1' as varchar) as source_snapshot_id
from raw
    );
    
  