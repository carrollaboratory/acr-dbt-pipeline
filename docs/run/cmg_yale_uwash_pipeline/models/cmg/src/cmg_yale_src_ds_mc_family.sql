
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_mc_family__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_YALE_DS_MC_20221026_ANV5_202409302315/family-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."family_id" as varchar) as "family_id",
  cast("raw"."consanguinity" as varchar) as "consanguinity",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_yale_ds_mc' as varchar) as source_snapshot,
  cast('c720c477-dfe2-45e0-805f-94ed11d006b4' as varchar) as source_snapshot_id
from raw
    );
    
  