
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."assay__dbt_tmp"
  
    
    as (
      select
  assay_id::text as "assay_id",
  case when assay_type in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_hmb_gso_cam"."concept") then assay_type end::text as "assay_type",
  assay_source::text as "assay_source",
  activity_definition_id::text as "activity_definition_id",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_hmb_gso_dev"."cmg_stb_assay"
    );
    
  