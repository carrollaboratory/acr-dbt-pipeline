
    

    create  table
      "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."sample__dbt_tmp"
  
    
    as (
      select
  sample_id::text as "sample_id",
  biospecimen_collection_id::text as "biospecimen_collection_id",
  parent_sample_id::text as "parent_sample_id",
  case when sample_type in (select concept_curie from "acr_dbt_pipeline"."cmg_yale_ds_mc_cam"."concept") then sample_type end::text as "sample_type",
  subject_id::text as "subject_id",
  availability_status::text as "availability_status",
  quantity_number::text as "quantity_number",
  quantity_unit::text as "quantity_unit",
  access_policy_id::text as "access_policy_id",
  study_id::text as "study_id"
from "acr_dbt_pipeline"."cmg_yale_ds_mc_dev"."cmg_stb_sample"
where subject_id is not null
    );
    
  