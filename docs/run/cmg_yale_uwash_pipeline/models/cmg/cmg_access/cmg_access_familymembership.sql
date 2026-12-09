
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."familymembership__dbt_tmp"
  
    
    as (
      select
  family_membership_id::text as "family_membership_id",
  family_id::text as "family_id",
  subject_id::text as "subject_id",
  case when family_role in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."concept") then family_role end::text as "family_role",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_familymembership"
    );
    
  