
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."familyrelationship__dbt_tmp"
  
    
    as (
      select
  family_relationship_id::text as "family_relationship_id",
  family_member_id::text as "family_member_id",
  case when relation in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then relation end::text as "relation",
  subject_id::text as "subject_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_familyrelationship"
    );
    
  