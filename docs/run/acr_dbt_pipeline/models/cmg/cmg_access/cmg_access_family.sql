
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."family__dbt_tmp"
  
    
    as (
      select
  family_id::text as "family_id",
  family_type::text as "family_type",
  family_description::text as "family_description",
  case when consanguinity in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then consanguinity end::text as "consanguinity",
  family_study_focus::text as "family_study_focus",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_family"
    );
    
  