
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_chdef_subject__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWash_DS_CHDEF_20250224_ANV5_202502241753/subject-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."affected_status" as varchar) as "affected_status",
  cast("raw"."ancestry" as varchar) as "ancestry",
  cast("raw"."dbgap_submission" as varchar) as "dbgap_submission",
  cast("raw"."family_id" as varchar) as "family_id",
  cast("raw"."multiple_datasets" as varchar) as "multiple_datasets",
  cast("raw"."phenotype_description" as varchar) as "phenotype_description",
  cast("raw"."proband_relationship" as varchar) as "proband_relationship",
  cast("raw"."project_id" as varchar) as "project_id",
  cast("raw"."sex" as varchar) as "sex",
  cast("raw"."hpo_present" as varchar) as "hpo_present",
  cast("raw"."maternal_id" as varchar) as "maternal_id",
  cast("raw"."paternal_id" as varchar) as "paternal_id",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_ds_chdef' as varchar) as source_snapshot,
  cast('10e413c2-729c-4802-a387-6763a7798d8f' as varchar) as source_snapshot_id
from raw
    );
    
  