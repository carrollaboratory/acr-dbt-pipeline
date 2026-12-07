
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."demographics__dbt_tmp"
  
    
    as (
      select
  subject_id::text as "subject_id",
  case when sex in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then sex end::text as "sex",
  case when ethnicity in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then ethnicity end::text as "ethnicity",
  age_at_last_vital_status::integer as "age_at_last_vital_status",
  vital_status::text as "vital_status",
  age_at_first_engagement::integer as "age_at_first_engagement",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_demographics"
    );
    
  