
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_hmb_sample__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWASH_HMB_20250219_ANV5_202502201916/sample-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."sample_source" as varchar) as "sample_source",
  cast("raw"."sequencing_center" as varchar) as "sequencing_center",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_hmb' as varchar) as source_snapshot,
  cast('1cd2be27-fc8b-4779-9398-d06979ce43c3' as varchar) as source_snapshot_id
from raw
    );
    
  