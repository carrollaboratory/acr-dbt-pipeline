
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_thal_irb_sample__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_Yale_DS_THAL_IRB_20240113_ANV5_202410011814/sample-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."sample_source" as varchar) as "sample_source",
  cast("raw"."sequencing_center" as varchar) as "sequencing_center",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_yale_ds_thal_irb' as varchar) as source_snapshot,
  cast('c68d1d19-aac9-4042-ab62-5f40837fe10d' as varchar) as source_snapshot_id
from raw
    );
    
  