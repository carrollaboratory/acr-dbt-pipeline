
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_hfa_sample__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWASH_DS_HFA_20250206_ANV5_202502201859/sample-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."sequencing_center" as varchar) as "sequencing_center",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_ds_hfa' as varchar) as source_snapshot,
  cast('98a13ebb-0a91-427e-bdd5-8f5833036d81' as varchar) as source_snapshot_id
from raw
    );
    
  