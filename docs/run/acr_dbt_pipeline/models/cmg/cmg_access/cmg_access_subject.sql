
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."subject__dbt_tmp"
  
    
    as (
      select
  subject_id::text as "subject_id",
  case when subject_type in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then subject_type end::text as "subject_type",
  case when organism_type in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then organism_type end::text as "organism_type",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_subject"
    );
    
  