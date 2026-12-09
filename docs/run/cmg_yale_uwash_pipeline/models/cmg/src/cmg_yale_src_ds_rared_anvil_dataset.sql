
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_rared_anvil_dataset__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_YALE_DS_RARED_20221020_ANV5_202409251714/anvil_dataset-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."dataset_id" as varchar) as "dataset_id",
  cast(array_to_string("raw"."consent_group", ',') as varchar) as "consent_group",
  cast(array_to_string("raw"."data_use_permission", ',') as varchar) as "data_use_permission",
  cast(array_to_string("raw"."owner", ',') as varchar) as "owner",
  cast(array_to_string("raw"."principal_investigator", ',') as varchar) as "principal_investigator",
  cast(array_to_string("raw"."registered_identifier", ',') as varchar) as "registered_identifier",
  cast("raw"."title" as varchar) as "title",
  cast(array_to_string("raw"."data_modality", ',') as varchar) as "data_modality",
  cast(array_to_string("raw"."source_datarepo_row_ids", ',') as varchar) as "source_datarepo_row_ids",
  cast('cmg_yale_ds_rared' as varchar) as source_snapshot,
  cast('e4bc2365-282a-4c51-afe3-971899f61f74' as varchar) as source_snapshot_id
from raw
    );
    
  