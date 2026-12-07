
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subject__dbt_tmp"
  
    
    as (
      select distinct
    subject_gid::text as "subject_id",
    coalesce(
    subject_type_concept_curie, nullif(trim(cast(subject_type_source as TEXT)), ''))::text as "subject_type",
    coalesce(
    organism_type_concept_curie, nullif(trim(cast(organism_type_source as TEXT)), ''))::text as "organism_type",
    access_policy_gid::text as "access_policy_id",
    study_gid::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_int_subject"
where subject_id is not null
    );
    
  