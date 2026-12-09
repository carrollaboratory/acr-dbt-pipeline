
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_rared_sample__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_YALE_DS_RARED_20221020_ANV5_202409251714/sample-*.parquet')
)
-- this snapshot carries both subject_id and Participant_id; fill subject_id from Participant_id
select
  * exclude (subject_id, participant_id),
  coalesce(
    nullif(trim(cast(subject_id as varchar)), ''),
    nullif(trim(cast(participant_id as varchar)), '')
  ) as subject_id
from (
  select
    cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."Participant_id" as varchar) as "participant_id",
  cast("raw"."crai" as varchar) as "crai",
  cast("raw"."cram" as varchar) as "cram",
  cast("raw"."sample_source" as varchar) as "sample_source",
  cast("raw"."sequencing_center" as varchar) as "sequencing_center",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
    cast('cmg_yale_ds_rared' as varchar) as source_snapshot,
    cast('e4bc2365-282a-4c51-afe3-971899f61f74' as varchar) as source_snapshot_id
  from raw
)
    );
    
  