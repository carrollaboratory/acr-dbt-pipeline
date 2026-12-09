
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_yale_src_ds_mc_sample__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/yale/ANVIL_CMG_YALE_DS_MC_20221026_ANV5_202409302315/sample-*.parquet')
)
-- this snapshot has no subject_id; build it from participant_id, then participant_id_2
select
  * exclude (participant_id, participant_id_2),
  coalesce(
    nullif(trim(cast(participant_id as varchar)), ''),
    nullif(trim(cast(participant_id_2 as varchar)), '')
  ) as subject_id
from (
  select
    cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."participant_id" as varchar) as "participant_id",
  cast("raw"."crai" as varchar) as "crai",
  cast("raw"."cram" as varchar) as "cram",
  cast("raw"."participant_id_2" as varchar) as "participant_id_2",
  cast("raw"."sample_source" as varchar) as "sample_source",
  cast("raw"."sequencing_center" as varchar) as "sequencing_center",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
    cast('cmg_yale_ds_mc' as varchar) as source_snapshot,
    cast('c720c477-dfe2-45e0-805f-94ed11d006b4' as varchar) as source_snapshot_id
  from raw
)
    );
    
  