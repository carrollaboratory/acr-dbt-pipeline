
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_hmb_family__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_Yale_HMB_20221020_ANV5_202410011825/family-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."family_id" as varchar) as "family_id",
  cast("raw"."consanguinity" as varchar) as "consanguinity",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_yale_hmb' as varchar) as source_snapshot,
  cast('55d26ed5-f046-414f-8c8b-bdc941fa58aa' as varchar) as source_snapshot_id
from raw
    );
    
  