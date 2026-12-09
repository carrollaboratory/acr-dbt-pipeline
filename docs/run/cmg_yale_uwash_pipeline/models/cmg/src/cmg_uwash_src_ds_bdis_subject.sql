
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_uwash_src_ds_bdis_subject__dbt_tmp"
  
    
    as (
      with raw as (
  select *
  from read_parquet('/home/rstudio/pipelines/data/cmg_yale_uwash/uwash/ANVIL_CMG_UWASH_DS_BDIS_20250206_ANV5_202502201850/subject-*.parquet')
)
select
  cast("raw"."datarepo_row_id" as varchar) as "datarepo_row_id",
  cast("raw"."subject_id" as varchar) as "subject_id",
  cast("raw"."affected_status" as varchar) as "affected_status",
  cast("raw"."ancestry" as varchar) as "ancestry",
  cast("raw"."ancestry_detail" as varchar) as "ancestry_detail",
  cast("raw"."dbgap_submission" as varchar) as "dbgap_submission",
  cast("raw"."family_id" as varchar) as "family_id",
  cast("raw"."hpo_present" as varchar) as "hpo_present",
  cast("raw"."maternal_id" as varchar) as "maternal_id",
  cast("raw"."multiple_datasets" as varchar) as "multiple_datasets",
  cast("raw"."paternal_id" as varchar) as "paternal_id",
  cast("raw"."phenotype_description" as varchar) as "phenotype_description",
  cast("raw"."proband_relationship" as varchar) as "proband_relationship",
  cast("raw"."project_id" as varchar) as "project_id",
  cast("raw"."sample_id" as varchar) as "sample_id",
  cast("raw"."sequencing_center" as varchar) as "sequencing_center",
  cast("raw"."sex" as varchar) as "sex",
  cast("raw"."disease_id" as varchar) as "disease_id",
  cast("raw"."ingest_provenance" as varchar) as "ingest_provenance",
  cast('cmg_uwash_ds_bdis' as varchar) as source_snapshot,
  cast('4312ca34-388a-4d28-baa3-b64ec6eaf7af' as varchar) as source_snapshot_id
from raw
    );
    
  