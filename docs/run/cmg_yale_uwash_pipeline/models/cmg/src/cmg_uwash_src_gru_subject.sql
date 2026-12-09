
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_gru_subject__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWash_GRU_20250224_ANV5_202502241706/subject-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."affected_status" as varchar) as "affected_status",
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
  cast("raw"."ancestry" as varchar) as "ancestry",
  cast("raw"."disease_id" as varchar) as "disease_id",
  cast("raw"."disease_description" as varchar) as "disease_description",
  cast("raw"."congenital_status" as varchar) as "congenital_status",
  cast("raw"."ancestry_detail" as varchar) as "ancestry_detail",
  cast("raw"."dbgap_study_id" as varchar) as "dbgap_study_id",
  cast("raw"."dbgap_subject_id" as varchar) as "dbgap_subject_id",
  cast("raw"."pmid_id" as varchar) as "pmid_id",
  cast("raw"."solve_state" as varchar) as "solve_state",
  cast("raw"."prior_testing" as varchar) as "prior_testing",
  cast("raw"."age_at_last_observation" as varchar) as "age_at_last_observation",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_gru' as varchar) as source_snapshot,
  cast('db0c9cff-f3f9-4315-addb-6b6c9088b124' as varchar) as source_snapshot_id
from raw
    );
    
  